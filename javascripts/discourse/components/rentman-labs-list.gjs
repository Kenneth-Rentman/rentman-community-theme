// Rentman Labs. Rendered in two places by the rail connectors, below Events:
//
//   above-right-sidebar-blocks  -> desktop, right rail
//   before-list-area            -> mobile, above the topic list
//
// WHY THIS EXISTS. Beta programmes live as SUB-categories of one parent, and
// that parent is deliberately kept out of the homepage grid — nine tiles make
// a ragged third row. That left Labs reachable only from the bottom of the
// sidebar taxonomy, which on this site is not a surface anonymous visitors
// even have: the sidebar renders zero sections when logged out.
//
// WHAT IT LISTS. The PROGRAMMES, not the container. "AI Assistant Beta" is
// the thing someone wants to click; "Rentman Labs" is the shelf it sits on.
//
// Read from site.categories rather than a configured list of links, so a new
// beta appears the moment its sub-category exists — no theme deploy. Same
// principle as the icon pool in assets/icons-sprite.svg.
//
// Renders nothing when the parent has no sub-categories. A block pointing at
// an empty section reads as abandoned, which is worse for recruiting into a
// beta than being hard to find.

import Component from "@glimmer/component";
import { service } from "@ember/service";
import dIcon from "discourse/helpers/d-icon";

export default class RentmanLabsList extends Component {
  @service site;

  // Matched on slug or numeric id, the same contract as
  // `category_grid_excluded`, so the two settings behave alike.
  get parent() {
    const want = String(settings.labs_category ?? "")
      .trim()
      .toLowerCase();

    if (!want) {
      return null;
    }

    return (this.site.categories ?? []).find(
      (c) =>
        !c.parent_category_id &&
        (String(c.slug).toLowerCase() === want || String(c.id) === want)
    );
  }

  get programmes() {
    const parent = this.parent;

    if (!parent) {
      return [];
    }

    return (this.site.categories ?? [])
      .filter((c) => c.parent_category_id === parent.id)
      .sort((a, b) => (a.position ?? 0) - (b.position ?? 0))
      .map((c) => ({
        id: c.id,
        name: c.name,
        // Canonical sub-category path is /c/<parent>/<child>/<id>. The bare
        // /c/<child>/<id> redirects, but linking to the redirect costs a
        // round trip on every click.
        url: `/c/${parent.slug}/${c.slug}/${c.id}`,
        // Same contract as the grid: honour the icon only when the category
        // is actually set to icon style.
        icon: c.style_type === "icon" ? c.icon : null,
      }));
  }

  // The heading follows the category, so renaming it in admin renames the
  // block. One less thing to keep in sync.
  get heading() {
    return this.parent?.name ?? "Rentman Labs";
  }

  get lead() {
    return String(settings.labs_block_lead ?? "").trim();
  }

  get show() {
    return this.programmes.length > 0;
  }

  <template>
    {{#if this.show}}
      <section class="rm-labs">
        {{! Same motif as "Events." and "Leaderboard." — the orange full stop
            comes from CSS, since this is a plain heading. }}
        <h3 class="rm-labs__title">{{this.heading}}</h3>

        {{#if this.lead}}
          <p class="rm-labs__lead">{{this.lead}}</p>
        {{/if}}

        <ul class="rm-labs__list">
          {{#each this.programmes key="id" as |programme|}}
            <li class="rm-labs__item">
              <a class="rm-labs__link" href={{programme.url}}>
                <span class="rm-labs__ic" aria-hidden="true">
                  {{#if programme.icon}}{{dIcon programme.icon}}{{/if}}
                </span>
                <span class="rm-labs__name">{{programme.name}}</span>
              </a>
            </li>
          {{/each}}
        </ul>
      </section>
    {{/if}}
  </template>
}

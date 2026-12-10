// Mobile mount: above the topic list.
//
// `before-list-area` is declared in core's discovery/layout.gjs with no mobile
// gate, so unlike the rail it renders on a phone. Guarded on `site.mobileView`
// so this does not double up with the rail mount on desktop — including at
// narrow desktop widths, where the rail is still in the DOM.
//
// mobileView is user-agent based, so a narrow desktop window does NOT get this
// branch. That case is handled in CSS instead: the rail stays, and only the
// leaderboard inside it is hidden.
//
// WHY THE RAIL IS HIDDEN ON MOBILE AT ALL. It stacks above the topic list when
// the layout collapses, and a phone user would scroll past the whole
// leaderboard before reaching a single topic. That reasoning holds for a
// ten-row podium and not for a few short lines, which is why events and Labs
// come back here and the leaderboard stays hidden.
//
// Same order as the desktop mount, for the same reason — see that connector.

import Component from "@glimmer/component";
import { service } from "@ember/service";
import RentmanEventsList from "../../components/rentman-events-list";
import RentmanLabsList from "../../components/rentman-labs-list";

export default class RentmanRailBlocksMobile extends Component {
  @service site;

  <template>
    {{#if this.site.mobileView}}
      <div class="rm-rail-mobile">
        <RentmanEventsList />
        <RentmanLabsList />
      </div>
    {{/if}}
  </template>
}

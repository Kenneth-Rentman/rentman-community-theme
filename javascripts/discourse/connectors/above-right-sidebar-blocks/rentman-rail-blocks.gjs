// Desktop mount: top of the right rail, above the leaderboard.
//
// `above-right-sidebar-blocks` is discourse-right-sidebar-blocks' own outlet
// and renders above every block, so the rail's `blocks` setting does not need
// to know we exist. This outlet only exists on desktop — the rail component
// returns early on mobileView — which is why there is a second mount.
//
// BOTH blocks render from ONE connector on purpose. Two sibling connectors in
// the same outlet would leave their order up to module-resolution order, which
// is not a documented contract. Events is time-sensitive and Labs is evergreen,
// so Events leads; stating that here makes it a decision rather than a
// coincidence that happens to hold while the filenames sort that way.
//
// Each component decides for itself whether to render at all, so an empty rail
// collapses to nothing rather than to a stack of empty headings.

import RentmanEventsList from "../../components/rentman-events-list";
import RentmanLabsList from "../../components/rentman-labs-list";

<template>
  <RentmanEventsList />
  <RentmanLabsList />
</template>

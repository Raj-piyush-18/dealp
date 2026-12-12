# DealFlow UI refinement notes

## Product task
Help small and midsize businesses find a supplier, buyer, or production partner that can meet concrete terms, review why the match qualifies, and start a connection.

## Baseline and constraints
- Read the existing responsive HTML/CSS/JS dashboard, C++ route contract, and synthetic company fields.
- Preserve the navy, cool-neutral, green identity and the existing search/profile/connection flows.
- Keep the project dependency-free and keep all data claims tied to the API. Demo companies remain clearly synthetic.
- Image generation and Uizze MCP reference tools were not available. The local page could not be rendered because the browser tool blocks `file:` URLs and the local backend listener was inaccessible, so no screenshot target or visual pass is claimed.

## Research notes
- [Worcon supplier search](https://www.wor-con.com/): the product separates buyer/supplier navigation and makes company search and profiles visible. Adopted: keep the active company and match discovery close together, with capability/region details on each result.
- [FOURSOURCE supplier discovery](https://foursource.com/general-page/): its public supplier flow describes company profiles and connection requests as distinct steps, and gives quantity/delivery fields in sourcing requests. Adopted: keep requirement entry reviewable and make the connection action explicit. DealFlow does not copy their verified-certificate claims; its demo profiles remain explicitly synthetic.
- The HubSpot image-search result description emphasized scannable company names and profile attributes. Its source page was a tutorial wrapper; the exact screen image was not available for inspection, so no visual detail or screen-flow behavior was inferred from it.

## Checkable direction
- Current location stays obvious in the left rail and company selector.
- Requirement intake remains the main work area; use one quiet metric strip rather than four competing dashboard cards.
- One green interaction accent, cool gray neutrals, consistent 4/8/12px shape scale (with circular avatars/status pills), coherent line icons, readable match reasons, and visible keyboard focus.
- Keep the existing layout semantic and responsive; no changes to API/data/auth contracts.


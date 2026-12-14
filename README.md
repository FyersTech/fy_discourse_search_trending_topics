# FYERS Search Trending Topics v5

Displays up to six admin-curated topics in the Discourse search dropdown while the search term is empty.

## v5 icon update
Replaced the plain ↗ character with a small outlined trend-line arrow icon (rising line with arrowhead), closer to the reference shown by the user.

## v4 presentation update\n- Removed unnecessary vertical margins and reduced row padding so the section height follows the number of configured topics naturally.\n- Added a small up-right trend arrow beside each topic, matching the reference styling.\n- No fixed height is applied to the trending list.\n\n## v3 fix
The v2 ID validator contained an over-escaped digit regex (`/^\\d+$/`), which rejected every normal numeric topic ID. It now uses `/^\\d+$/` in the JavaScript source so numeric IDs pass validation and the `/t/{id}.json` requests are issued.

## v2 fix
The previous version referenced `settings` from JavaScript without importing the theme's settings module. In a theme component connector, that can throw a runtime `ReferenceError` before topics load. v2 explicitly imports `settings` from `virtual:theme` and reads the search term from the connector's `outletArgs`.

## Behaviour
- Uses Discourse's `search-menu-results-top` plugin outlet.
- Appears when the search menu is open and the search term is empty.
- Disappears when a visitor starts typing.
- Fetches current topic title and category from the configured topic IDs.
- Preserves the order entered by the admin.
- Each item links to its original topic.

## Install/update
1. Admin → Customize → Themes → Components.
2. Open the existing **FYERS Search Trending Topics** component.
3. Use **Export** first if you want a backup, then upload/import this v5 ZIP as the updated component (or replace its files through the theme editor).
4. Keep it attached to the **Material Design Theme**.
5. Set `trending_topic_ids` to: `22929, 13742, 12253, 23471`.
6. Save and hard-refresh the community page.
7. Click the search input without typing.

If the section still does not render, capture the browser console error and the Discourse version. This ZIP has been inspected and archive-validated, but not compiled or run on your staging instance.
\n\nNote: the component's own height is content-driven. Any remaining blank space below it may be reserved by Discourse 2026.7.0's native search dropdown/initial-options layout rather than this component. The package has not been compiled or staged against your instance.\n
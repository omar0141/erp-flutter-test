# Atlas ERP — Flutter Orders Console (demo)

A responsive, enterprise-styled ERP screen built with Flutter. Black-on-white
"console" aesthetic, right-click context menus, sortable/filterable/grouped
data grid on desktop, and a card-based mobile layout — same data, same
controller, two purpose-built UIs.

> Single page for now (Orders), wired with dummy data, as a starting point
> for the rest of the ERP.

## Two design systems, one breakpoint

`lib/screens/orders_page.dart` measures the available width with
`LayoutBuilder` and switches at **900px**:

- **≥ 900px → `DesktopOrdersView`**: fixed sidebar, top bar with global
  search, stats strip, and a full `OmDataGrid` table — multi-select,
  column/row right-click menus, quick-filter chips, grouping, frozen
  columns, pagination, an aggregation row, and a slide-in detail panel.
- **< 900px → `MobileOrdersView`**: app bar + search, `OmMobileDataGrid`
  rendering custom themed cards (`viewType: list`), a FAB to add an order,
  and a draggable bottom sheet for order details.

Both share the *same* `OmDataGridController` and dataset, the same color
tokens (`lib/theme`), and the same `OrderDetailContent` widget — so the
desktop panel and the mobile sheet always show identical information.

## Project structure

```
lib/
  main.dart
  theme/
    app_colors.dart      # color tokens (black primary, white surfaces)
    status_styles.dart    # status/priority badge colors + labels
    app_theme.dart        # ThemeData + OmDataGridTheme, both from the same tokens
  data/
    dummy_orders.dart     # static dummy dataset
  widgets/
    common.dart            # avatar, search field, status pill
    order_grid_columns.dart# OmGridColumnModel definitions + per-row context menu
    app_sidebar.dart        # desktop nav rail
    app_topbar.dart          # desktop top bar
    stats_row.dart            # desktop stats strip
    desktop_orders_view.dart   # desktop shell + slide-in detail panel
    mobile_orders_view.dart     # mobile shell + card builder + bottom sheet
    order_detail_content.dart    # shared detail body
  screens/
    orders_page.dart        # state owner: data, controller, config, layout switch
```

## Running locally

```bash
flutter pub get
flutter run -d chrome      # web
flutter run                # any connected device/simulator
```

Resize the window (or use Chrome's device toolbar) to see the layout switch
at 900px.

## Why dummy data, and how to wire it up to something real

`lib/data/dummy_orders.dart` is a plain `List<Map<String, dynamic>>`. To
swap in a real backend (e.g. your Django API), replace the initial value of
`_orders` in `orders_page.dart` with data you fetch, then call
`_controller.updateData(_orders)` whenever it changes — that's the same
method already used after every mutation (duplicate/cancel/bulk actions),
so the wiring is already in place.

## Deploying to GitHub Pages (automatic)

`.github/workflows/deploy.yml` builds the Flutter web app and publishes
`build/web` to the `gh-pages` branch on every push to `main`, using
[`subosito/flutter-action`](https://github.com/subosito/flutter-action) and
[`peaceiris/actions-gh-pages`](https://github.com/peaceiris/actions-gh-pages).

After the first successful run:

1. Go to **Settings → Pages** in the repo.
2. Under "Build and deployment", set **Source** to "Deploy from a branch",
   branch **gh-pages**, folder **/(root)**.
3. The app will be live at
   `https://<your-username>.github.io/erp-flutter-test/`.

The build's `--base-href` flag is already set to `/erp-flutter-test/` to
match this repo name. If you rename the repo, update that flag in the
workflow file to match.

## Notes on the `om_data_grid` integration

- All visual theming flows from `AppTheme.gridTheme` (an `OmDataGridTheme`)
  into `OmDataGridConfiguration.fromTheme(...)`, so the grid never uses its
  own default colors — it inherits the same black/white tokens as the rest
  of the app.
- Status and Priority are `OmGridRowTypeEnum.state` columns with
  `stateConfig` built directly from `theme/status_styles.dart`, so the same
  badge colors appear in the grid, the mobile cards, and the detail panel.
- The grid-level right-click menu (`contextMenuItems`) adds bulk actions
  ("Mark as Delivered", "Delete selected") on top of the package's built-in
  items (copy, sort, filter-by-selection, visualize/chart, equation column).
- The last column (`actions`) is `OmGridRowTypeEnum.contextMenu` and is
  pinned via `footerFrozenColumnCount: 1`, giving a per-row right-click menu
  (View / Duplicate / Cancel) that stays visible while scrolling horizontally.

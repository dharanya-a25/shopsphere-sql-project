# Entity Relationship Diagram

```mermaid
erDiagram
    customers ||--o{ orders : places
    customers ||--o{ reviews : writes
    customers ||--o{ web_sessions : browses
    promotions ||--o{ orders : applied_to
    orders ||--|{ order_items : contains
    orders ||--o{ payments : paid_by
    orders ||--o| shipments : shipped_as
    products ||--o{ order_items : sold_in
    products ||--o{ reviews : receives
    products ||--o{ inventory_movements : tracked_by
    products ||--o{ web_events : viewed_in
    products ||--o{ price_history : audited_in
    categories ||--o{ products : classifies
    categories ||--o{ categories : parent_of
    suppliers ||--o{ products : supplies
    web_sessions ||--o{ web_events : generates
```

# Shape Examples — PHP

> *What this file is for:* the PHP surface for `shape-catalog.md`. It renders the current catalog shapes as anti/positive pairs.
>
> These are archetypes, not a program. Placeholder namespaces. Comment bodies. No framework. The anti and the positive use parallel identifiers; the difference is the shape.
>
> The catalog is the source of truth for shape names, signatures, and sources. This file shows the PHP form. The ledger routes here when the project uses PHP.

## Coverage

| Shape | Status |
|---|---|
| `UnitOrSeam` | rendered |
| `OneMeaningOrFused` | rendered |
| `LogicInView` | rendered |
| `OneTruthOrCopies` | rendered |
| `ContractOrSharedArtifact` | rendered |
| `SparseCutOrTangle` | rendered |
| `SliceOrRewrite` | rendered |
| `PrimitiveOrValue` | rendered |
| `RecordOrModel` | rendered |
| `GodOrSliced` | rendered |
| `EarnedOrEmpty` | pending |
| `RealOrNominal` | pending |
| `OneOwnerOrShared` | pending |
| `OneOutcomeOrDrift` | pending |
| `EvidenceOrLabel` | pending |
| `MudOrSize` | pending |
| `ObservedOrAsserted` | pending |

## Reading the snippets

- `// ANTI —` names the failure shape and its effect.
- `// POSITIVE —` names the shape that keeps the boundary honest.
- `/* ... */` marks a body that does not matter to the shape.
- Identifiers are roles, not real class names. The snippet does not run as a set.

## UnitOrSeam

### Anti

```php
<?php
// ANTI — the deployment unit is treated as the context
namespace App\OrderService;

final class SalesOrder { /* ... */ }
final class FulfillmentOrder { /* ... */ }

final class OrderService
{
    public function accept(SalesOrder $order): void { /* ... */ }
    public function dispatch(FulfillmentOrder $order): void { /* ... */ }
}
```

### Positive

```php
<?php
// POSITIVE — the language locates the seam; the unit aligns later
namespace App\Sales;

final class Order { /* sales meaning */ }

final class AcceptOrder
{
    public function handle(Order $order): void { /* ... */ }
}

namespace App\Fulfillment;

final class Order { /* fulfillment meaning */ }

final class DispatchOrder
{
    public function handle(Order $order): void { /* ... */ }
}
```

## OneMeaningOrFused

### Anti

```php
<?php
// ANTI — one namespace, one term, two meanings, one rule
namespace App\Orders;

final class Order
{
    public function __construct(
        public SalesOrder|FulfillmentOrder $order,
    ) {}
}

final class OrderTotal
{
    public function total(Order $order): Money
    {
        return $order->salesTotal() + $order->fulfillmentCost(); // two policies
    }
}
```

### Positive

```php
<?php
// POSITIVE — one meaning per namespace; translation at the edge
namespace App\Sales;

final class Order
{
    public function __construct(public SalesOrder $order) {}
}

namespace App\Fulfillment;

final class Order
{
    public function __construct(public FulfillmentOrder $order) {}
}

namespace App\Fulfillment\Boundary;

final class SalesOrderTranslator
{
    public function translate(SalesOrder $order): FulfillmentOrder
    {
        return new FulfillmentOrder(/* mapped fields */);
    }
}
```

## LogicInView

### Anti

```php
<?php
// ANTI — business rules in the view layer
/** @var array<int, array<string, mixed>> $orders */
?>
<h1>Orders</h1>
<?php foreach ($orders as $order): ?>
    <?php
        $total = 0;
        foreach ($order['lines'] as $line) {
            $total += $line['price'] * $line['qty'];
            if ($line['qty'] > 10) {
                $total -= $line['price'] * $line['qty'] * 0.1; // volume discount
            }
        }
        $priority = $total > 1000; // routing policy
    ?>
    <tr>
        <td><?= $order['id'] ?></td>
        <td><?= $total ?></td>
        <td><?= $priority ? 'priority' : 'standard' ?></td>
    </tr>
<?php endforeach; ?>
```

### Positive

```php
<?php
// POSITIVE — the rule stays in the domain and application layer
namespace App\Orders\Application;

final class OrderSummary
{
    public function __construct(
        public readonly string $id,
        public readonly Money $total,
        public readonly string $status,
    ) {}
}

final class ListOrders
{
    public function __construct(private OrderRepository $orders) {}

    /** @return OrderSummary[] */
    public function handle(): array
    {
        return array_map(
            fn (Order $order) => new OrderSummary(
                $order->id(),
                $order->total()->afterVolumeDiscount(),
                $order->priorityStatus(),
            ),
            $this->orders->all(),
        );
    }
}
```

```php
<?php
// POSITIVE — the template only renders the prepared model
/** @var App\Orders\Application\OrderSummary[] $orders */
?>
<h1>Orders</h1>
<?php foreach ($orders as $order): ?>
    <tr>
        <td><?= $order->id ?></td>
        <td><?= $order->total->format() ?></td>
        <td><?= $order->status ?></td>
    </tr>
<?php endforeach; ?>
```

## OneTruthOrCopies

### Anti

```php
<?php
// ANTI — two writers, no authoritative source
namespace App\Sales;

final class OrderRepository
{
    public function updateTotal(string $orderId, Money $total): void
    {
        $this->db->update('orders', ['total' => $total], ['id' => $orderId]);
    }
}

namespace App\Billing;

final class InvoiceRepository
{
    public function updateTotal(string $orderId, Money $total): void
    {
        $this->db->update('orders', ['total' => $total], ['id' => $orderId]); // same column
    }
}
```

### Positive

```php
<?php
// POSITIVE — one writer, one source; the other side derives
namespace App\Sales;

final class OrderTotal
{
    public function __construct(private OrderRepository $orders) {}

    public function update(string $orderId, Money $total): void
    {
        $this->orders->updateTotal($orderId, $total); // sole writer
    }
}

namespace App\Billing;

final class InvoiceTotal
{
    public function __construct(private OrderTotalReader $orders) {}

    public function for(string $orderId): Money
    {
        return $this->orders->total($orderId); // derived read
    }
}
```

## ContractOrSharedArtifact

### Anti

```php
<?php
// ANTI — two contexts write one table; no contract owner, no direction
namespace App\Sales;

final class OrderRepository
{
    public function save(Order $order): void
    {
        $this->db->upsert('orders', $order->toArray());
    }
}

namespace App\Fulfillment;

final class FulfillmentRepository
{
    public function save(Fulfillment $fulfillment): void
    {
        $this->db->update('orders', $fulfillment->toArray()); // same row
    }
}
```

### Positive

```php
<?php
// POSITIVE — one contract at the edge; each context owns its model
namespace App\Sales;

interface OrderAccepted
{
    public function orderId(): string;
    public function acceptedAt(): DateTimeImmutable;
}

namespace App\Fulfillment;

final class AcceptedOrderListener
{
    public function handle(OrderAccepted $event): void
    {
        // translate the contract into the fulfillment model
    }
}
```

## SparseCutOrTangle

### Anti

```php
<?php
// ANTI — cyclic dependencies; the runtime order is hidden
namespace App\Sales;

final class OrderService
{
    public function accept(Order $order): void
    {
        (new \App\Fulfillment\FulfillmentService())->reserve($order);
    }
}

namespace App\Fulfillment;

final class FulfillmentService
{
    public function reserve(Order $order): void
    {
        (new \App\Sales\OrderService())->recalculate($order); // cycle
    }
}
```

### Positive

```php
<?php
// POSITIVE — one-way dependency through a contract
namespace App\Sales;

interface OrderAccepted
{
    public function orderId(): string;
}

final class OrderService
{
    public function __construct(private OrderAcceptedPublisher $publisher) {}

    public function accept(Order $order): void
    {
        $this->publisher->publish(new OrderAcceptedEvent($order->id()));
    }
}

namespace App\Fulfillment;

final class AcceptedOrderListener
{
    public function handle(OrderAccepted $event): void
    {
        // no call back into Sales
    }
}
```

## SliceOrRewrite

### Anti

```php
<?php
// ANTI — big-bang rewrite; new model, new store, no adapter
namespace App\Orders\New;

final class OrderService
{
    public function accept(Order $order): void
    {
        // new database, new model, old code retired on release day
    }
}
```

### Positive

```php
<?php
// POSITIVE — ACL first, one slice, the system stays green
namespace App\Orders\Legacy;

interface OrderPort
{
    public function accept(Order $order): void;
}

final class LegacyOrderAdapter implements OrderPort
{
    public function accept(Order $order): void
    {
        // translate the local model to the legacy call
    }
}

namespace App\Orders\New;

final class AcceptOrder
{
    public function __construct(private OrderPort $legacy) {}

    public function handle(Order $order): void
    {
        $this->legacy->accept($order);
    }
}
```

## PrimitiveOrValue

### Anti

```php
<?php
// ANTI — raw primitives carry the language in comments and validation
namespace App\Orders;

final class Order
{
    public function __construct(
        public string $status,   // "new" | "paid" | "shipped"
        public int $totalCents,  // currency? rounding?
        public string $phone,    // format? country?
    ) {}
}
```

### Positive

```php
<?php
// POSITIVE — each type names the term and holds its invariant
namespace App\Orders;

enum OrderStatus: string
{
    case New = 'new';
    case Paid = 'paid';
    case Shipped = 'shipped';
}

final class Money
{
    public function __construct(
        private int $cents,
        private string $currency,
    ) {
        // invariant: valid currency; non-negative cents
    }
}

final class PhoneNumber
{
    public function __construct(private string $value)
    {
        // invariant: normalized format; country code
    }
}

final class Order
{
    public function __construct(
        public OrderStatus $status,
        public Money $total,
        public PhoneNumber $phone,
    ) {}
}
```

## RecordOrModel

### Anti

```php
<?php
// ANTI — the model is a record; the rule lives in a service
namespace App\Orders;

final class Order
{
    public function __construct(
        public array $lines = [],
        public string $status = 'new',
    ) {}
}

final class OrderService
{
    public function total(Order $order): Money
    {
        $total = 0;
        foreach ($order->lines as $line) {
            $total += $line['price'] * $line['qty'];
        }

        return new Money($total);
    }
}
```

### Positive

```php
<?php
// POSITIVE — the model owns its invariants; the service coordinates
namespace App\Orders;

final class Order
{
    public function __construct(
        private array $lines,
        private OrderStatus $status,
    ) {}

    public function total(): Money
    {
        $total = 0;
        foreach ($this->lines as $line) {
            $total += $line->net();
        }

        return new Money($total);
    }

    public function accept(): void
    {
        // invariant: only a new order can be accepted
    }
}

final class AcceptOrder
{
    public function __construct(private OrderRepository $orders) {}

    public function handle(Order $order): void
    {
        $order->accept();
        $this->orders->save($order);
    }
}
```

## GodOrSliced

### Anti

```php
<?php
// ANTI — one class carries unrelated responsibilities
namespace App\Orders;

final class OrderManager
{
    public function accept(Order $order): void { /* ... */ }
    public function reserveStock(Order $order): void { /* ... */ }
    public function invoice(Order $order): void { /* ... */ }
    public function ship(Order $order): void { /* ... */ }
    public function refund(Order $order): void { /* ... */ }
    public function report(): array { /* ... */ }
}
```

### Positive

```php
<?php
// POSITIVE — responsibilities are sliced; each class has one reason to change
namespace App\Orders;

final class AcceptOrder
{
    public function handle(Order $order): void { /* ... */ }
}

namespace App\Inventory;

final class ReserveStock
{
    public function handle(Order $order): void { /* ... */ }
}

namespace App\Billing;

final class InvoiceOrder
{
    public function handle(Order $order): void { /* ... */ }
}

namespace App\Shipping;

final class ShipOrder
{
    public function handle(Order $order): void { /* ... */ }
}
```

# Shapes — PHP

> *What this file is for:* recognise boundary and model shapes in PHP code while you map the current state. Each section names the shape and its question, states what to look for, and shows the anti and the positive form.
>
> These pairs are recognition aids, not rules.
>
> Archetypes, not a program. Placeholder namespaces. Comment bodies. Native PHP, no framework. The anti and the positive use parallel identifiers; the difference is the shape. A shape is a prompt to look for evidence, not a verdict.
>
> `// ANTI —` names the failure shape and its effect. `// POSITIVE —` names the shape that keeps the boundary honest. `/* ... */` marks a body that does not matter to the shape.

## UnitOrSeam

*Is the boundary a technical unit, or a language seam?*

**Look for:** a namespace named after a deployment unit, a team, or a repository folder that holds terms from several business outcomes.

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

*Does one term carry one meaning?*

**Look for:** a union type or two same-named properties, and one method that reads both meanings.

```php
<?php
// ANTI — one namespace, one term, two meanings, one rule
namespace App\Orders;

final class Order
{
    public function __construct(
        public SalesOrder|FulfillmentOrder $order, // two meanings
    ) {}

    public function salesTotal(): Money { /* sales policy */ }
    public function fulfillmentCost(): Money { /* fulfillment policy */ }
}

final class OrderTotal
{
    public function total(Order $order): Money
    {
        return $order->salesTotal()->add($order->fulfillmentCost()); // two policies
    }
}
```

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

*Does the view decide, or does it render a decision made elsewhere?*

**Look for:** totals, discounts, eligibility, or status computed in a template; the same rule copied into each surface.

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

*Is there one writer and one source per fact?*

**Look for:** two repositories writing one column, one rule reimplemented in two contexts, or one column carrying two lifecycles. A read replica or a published projection is a derived view, not a second writer.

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

*Is the integration an explicit contract?*

**Look for:** two contexts writing one table, a shared package with no versioned contract and no named owner, or a contract whose callers must know storage or SQL. A jointly governed and compatibility-tested Shared Kernel is not the anti.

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

```php
<?php
// POSITIVE — one contract at the edge; each context owns its model
namespace App\Sales;

interface OrderAccepted
{
    public function orderId(): string;
    public function acceptedAt(): \DateTimeImmutable;
}

namespace App\Fulfillment;

final class AcceptedOrderListener
{
    public function handle(\App\Sales\OrderAccepted $event): void
    {
        // translate the contract into the fulfillment model
    }
}
```

## SparseCutOrTangle

*Do dependencies point one way?*

**Look for:** cyclic imports or calls, direct instantiation across a boundary, event order that only runtime reveals, and shared mutable state.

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
    public function handle(\App\Sales\OrderAccepted $event): void
    {
        // no call back into Sales
    }
}
```

## SliceOrRewrite

*Is the change incremental?*

**Look for:** a big-bang replacement, a new model and a new store with no adapter, and team changes before the contexts are visible.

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

```php
<?php
// POSITIVE — ACL first, one slice, the system stays green
namespace App\Orders\New;

interface OrderPort
{
    public function accept(Order $order): void;
}

final class AcceptOrder
{
    public function __construct(private OrderPort $legacy) {}

    public function handle(Order $order): void
    {
        $this->legacy->accept($order);
    }
}

namespace App\Orders\Legacy;

final class LegacyOrderAdapter implements \App\Orders\New\OrderPort
{
    public function accept(\App\Orders\New\Order $order): void
    {
        // translate the local model to the legacy call
    }
}
```

## PrimitiveOrValue

*Does the type carry the meaning, or is it a raw primitive?*

**Look for:** magic strings and integers, booleans that encode a state, a money amount, phone number, or identifier passed as a primitive, and validation repeated at call sites. A primitive at an API or storage edge is not this shape.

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

*Is the object a record, or does it carry the rule?*

**Look for:** accessors only, a service that computes the model's total, and a method that reads another object's data more than its own.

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

*Is one object one responsibility, or all responsibilities?*

**Look for:** a class with many unrelated public methods, referenced by most modules, that changes again with every unrelated feature. Size alone is not the property.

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

<?php

namespace Tests\Unit;

use App\Models\Bank;
use App\Models\Category;
use App\Models\Donors;
use App\Models\Product;
use App\Models\User;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Support\Facades\Hash;
use Tests\TestCase;

class ModelsTest extends TestCase
{
    public function test_user_fillable_attributes(): void
    {
        $this->assertSame(['name', 'email', 'password'], (new User())->getFillable());
    }

    public function test_user_hides_sensitive_attributes(): void
    {
        $user = new User(['name' => 'Ana', 'email' => 'ana@example.com', 'password' => 'secret']);
        $array = $user->toArray();

        $this->assertArrayNotHasKey('password', $array);
        $this->assertArrayNotHasKey('remember_token', $array);
        $this->assertSame('Ana', $array['name']);
    }

    public function test_user_password_is_hashed(): void
    {
        $user = new User(['password' => 'secret123']);

        $this->assertNotSame('secret123', $user->password);
        $this->assertTrue(Hash::check('secret123', $user->password));
    }

    public function test_donor_fillable_attributes(): void
    {
        $this->assertSame(['name', 'address', 'ruc', 'phone', 'status'], (new Donors())->getFillable());
    }

    public function test_bank_fillable_attributes(): void
    {
        $this->assertSame(['address', 'ruc', 'email', 'phone', 'status'], (new Bank())->getFillable());
    }

    public function test_product_belongs_to_category(): void
    {
        $relation = (new Product())->category();

        $this->assertInstanceOf(BelongsTo::class, $relation);
        $this->assertInstanceOf(Category::class, $relation->getRelated());
        $this->assertSame('category_id', $relation->getForeignKeyName());
    }

    public function test_product_mass_assignment_ignores_unknown_fields(): void
    {
        $product = new Product(['detail' => 'Arroz', 'status' => 1, 'hack' => 'x']);

        $this->assertSame('Arroz', $product->detail);
        $this->assertNull($product->getAttribute('hack'));
    }
}

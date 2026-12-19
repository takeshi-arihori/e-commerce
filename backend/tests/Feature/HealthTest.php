<?php

namespace Tests\Feature;

use Illuminate\Support\Facades\DB;
use Tests\TestCase;

class HealthTest extends TestCase
{
    protected function setUp(): void
    {
        parent::setUp();

        config([
            'database.default' => 'pgsql',
            'database.connections.pgsql.host' => env('DB_HOST', 'db'),
            'database.connections.pgsql.port' => '5432',
            'database.connections.pgsql.database' => 'ecommerce',
            'database.connections.pgsql.username' => 'ecommerce',
            'database.connections.pgsql.password' => 'ecommerce',
        ]);

        DB::purge('pgsql');
    }

    public function test_health_returns_ok_when_database_is_reachable(): void
    {
        $response = $this->getJson('/health');

        $response
            ->assertOk()
            ->assertJson([
                'status' => 'ok',
                'service' => 'backend',
                'database' => 'ok',
            ]);
    }
}

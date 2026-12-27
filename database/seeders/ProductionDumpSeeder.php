<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use RuntimeException;

class ProductionDumpSeeder extends Seeder
{
    public function run(): void
    {
        $path = database_path('seeders/data/production.sql');
        if (! is_file($path)) {
            return;
        }

        $lines = file($path, FILE_IGNORE_NEW_LINES);
        if ($lines === false) {
            throw new RuntimeException("Tidak dapat membaca dump produksi: {$path}");
        }

        $protected = ['users', 'stores', 'store_user'];

        DB::statement('SET FOREIGN_KEY_CHECKS=0');
        $statement = '';
        $table = null;
        foreach ($lines as $line) {
            if ($statement === '' && preg_match('/^INSERT INTO `([^`]+)`/', $line, $match)) {
                $table = $match[1];
                $statement = $line;

                continue;
            }
            if ($statement !== '') {
                $statement .= "\n".$line;
                if (str_ends_with(trim($line), ';')) {
                    if (! in_array($table, $protected, true)) {
                        try {
                            $sql = preg_replace('/^INSERT INTO/', 'INSERT IGNORE INTO', $statement);
                            if ($sql === null) {
                                throw new RuntimeException('Format INSERT dump produksi tidak valid.');
                            }
                            DB::connection()->getPdo()->exec($sql);
                        } catch (\Throwable $exception) {
                            $this->command?->warn("Lewati tabel {$table}: {$exception->getMessage()}");
                        }
                    }

                    $statement = '';
                    $table = null;
                }
            }
        }
        DB::statement('SET FOREIGN_KEY_CHECKS=1');
    }
}

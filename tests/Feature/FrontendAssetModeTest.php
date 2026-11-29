<?php

namespace Tests\Feature;

use App\Providers\AppServiceProvider;
use Illuminate\Foundation\Vite as ViteManager;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Facades\Vite;
use Tests\TestCase;

class FrontendAssetModeTest extends TestCase
{
    private string $assetDirectory;

    protected function setUp(): void
    {
        parent::setUp();

        $this->assetDirectory = sys_get_temp_dir().'/tulola-assets-'.bin2hex(random_bytes(8));
        File::ensureDirectoryExists($this->assetDirectory.'/build');
        File::put($this->assetDirectory.'/hot', 'http://localhost:5174');
        File::put($this->assetDirectory.'/build/manifest.json', json_encode([
            'resources/js/app.tsx' => ['file' => 'assets/app-test.js', 'src' => 'resources/js/app.tsx', 'isEntry' => true],
        ], JSON_THROW_ON_ERROR));
        $this->app->usePublicPath($this->assetDirectory);
        Vite::swap(new ViteManager);
    }

    protected function tearDown(): void
    {
        File::deleteDirectory($this->assetDirectory);

        parent::tearDown();
    }

    public function test_build_mode_keeps_compiled_assets_when_the_dev_server_rewrites_hot_file(): void
    {
        config(['frontend.use_build' => true]);
        (new AppServiceProvider($this->app))->boot();
        File::put($this->assetDirectory.'/hot', 'http://localhost:5999');

        $html = (string) Vite::getFacadeRoot()(['resources/js/app.tsx']);

        $this->assertStringContainsString('/build/assets/app-test.js', $html);
        $this->assertStringNotContainsString('@vite/client', $html);
        $this->assertStringNotContainsString('localhost:5999', $html);
        $this->assertSame('', (string) Vite::reactRefresh());
    }

    public function test_default_mode_keeps_hot_module_reloading_available(): void
    {
        config(['frontend.use_build' => false]);
        (new AppServiceProvider($this->app))->boot();

        $html = (string) Vite::getFacadeRoot()(['resources/js/app.tsx']);

        $this->assertStringContainsString('http://localhost:5174/@vite/client', $html);
        $this->assertStringContainsString('http://localhost:5174/resources/js/app.tsx', $html);
        $this->assertStringNotContainsString('/build/assets/app-test.js', $html);
    }
}

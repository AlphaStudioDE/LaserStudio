import {_electron,expect} from '@playwright/test';
import assert from 'node:assert/strict';
import {resolve} from 'node:path';
const executablePath=resolve('mounted/Laser Studio.app/Contents/MacOS/Laser Studio');
const app=await _electron.launch({executablePath,args:[],env:{...process.env,LASER_STUDIO_ACCEPTANCE_FIXTURE:'1',LASER_STUDIO_TEST_DIRECTORY:resolve('test-profile')}});
try{
 const page=await app.firstWindow();
 const errors=[];
 page.on('pageerror',e=>errors.push(e.message));
 assert.equal(await app.evaluate(({app})=>app.getVersion()),'0.108.0');
 assert.equal(await app.evaluate(()=>process.arch),process.env.ARCH);
 await page.waitForSelector('[data-organized=true]');
 for(const mode of ['simple','normal','advanced']){
 const b=page.locator('.studio-levels [data-level='+mode+']');
 await b.click();await expect(b).toHaveAttribute('aria-pressed','true');
 }
 await expect(page.locator('#quickEngrave button').first()).toHaveCSS('background-color','rgb(165, 15, 29)');
 await expect(page.locator('#laser-root')).toHaveCSS('color','rgb(255, 255, 255)');
 await page.locator('[data-pane=design]').hover();
 await page.locator('#addRect').click();
 await expect(page.locator('#canvas [data-id]').first()).toBeAttached();
 assert.equal(await page.evaluate(async()=> (await window.laserDesktop.usbState()).connected),false);
 assert.deepEqual(errors,[]);
 console.log('Mounted DMG passed offline UI checks',process.arch);
}finally{await app.close()}

"""Capture the live offline viewer and narrate three checked dashboard states."""
from pathlib import Path
import subprocess
import tempfile
from playwright.sync_api import sync_playwright
root=Path(__file__).resolve().parents[1]
out=root/"reports/screenshots"
out.mkdir(exist_ok=True,parents=True)
demo=root/"demo"
demo.mkdir(exist_ok=True)
with sync_playwright() as pw:
    browser=pw.chromium.launch(args=["--no-sandbox"])
    page=browser.new_page(viewport={"width":1440,"height":810})
    page.goto((root/"PocketLedger.html").as_uri())
    assert "17,323" in page.locator("#kpis").inner_text()
    page.screenshot(path=out/"Offline_Overview.png")
    page.get_by_role("button",name="Budget review").click()
    assert "949" in page.locator("#view").inner_text()
    page.screenshot(path=out/"Offline_Budget_Review.png")
    page.get_by_role("button",name="Reset").click()
    page.locator("#trace").click()
    assert page.locator("tbody tr").count()==2 and "T0154" in page.locator("tbody").inner_text()
    page.screenshot(path=out/"Offline_Refund_Trace.png")
    browser.close()
scenes=[
("Offline_Overview","Pocket Ledger follows six months of fictional spending. One hundred and fifty five postings give eighteen thousand six hundred and twenty two rupees in purchases. After a refund, net spend is seventeen thousand three hundred and twenty three rupees. The trend shows net spend. The category mix shows purchases."),
("Offline_Budget_Review","August exceeded its limit by fourteen hundred and fifty four rupees. October exceeded its limit by nine hundred and forty nine. Look at the posting date before comparing months. A later refund can make November look cheaper without erasing the October breach."),
("Offline_Refund_Trace","The earphones were bought on October thirty first. The November first credit links to the same purchase. That brings November net spending to one thousand and eighty five rupees. Six monthly totals were independently checked on a real Oracle database.")]
with tempfile.TemporaryDirectory() as tmp:
    tmp=Path(tmp)
    for i,(name,narration) in enumerate(scenes):
        wav=tmp/f"{i}.wav";clip=tmp/f"{i}.mp4"
        subprocess.run(["espeak","-s","155","-w",str(wav),narration],check=True)
        subprocess.run(["ffmpeg","-loglevel","error","-loop","1","-framerate","10","-i",str(out/(name+".png")),"-i",str(wav),"-c:v","libx264","-preset","fast","-pix_fmt","yuv420p","-c:a","aac","-shortest",str(clip)],check=True)
    listing=tmp/"clips.txt"
    listing.write_text("".join("file '"+str(tmp/f"{i}.mp4")+"'\n" for i in range(len(scenes))))
    subprocess.run(["ffmpeg","-y","-loglevel","error","-f","concat","-safe","0","-i",str(listing),"-c","copy","-movflags","+faststart",str(demo/"PocketLedger_Demo.mp4")],check=True)

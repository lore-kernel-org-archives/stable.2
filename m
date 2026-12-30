Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610308;
	b=Z8A4ucqMi86gJ5A89qehgZ7F8g5zHJzU0Z8aI1V83F5r22p29uG7Np4qG7TapD6qp8he
	 xScZXV1UPb39qp/QDNzUpWsWBEPVIJ47+hBBYP98eyCBv+wb/+3jsA/gReX0RxjjbDPRm
	 fk5ma2auz+rPDOQqFvYJ2f51GFBwoOT9Och3PMEI4kAEJTqTYLtoSdRLTWGQHC/8SWh8n
	 ohC1EB6DhSpgZplzthwl4sThawluYGTK4jvfjTuvEZ+N/FWwSHzguLhkBbJXfPv5/0qg2
	 aDABSScFqcC8wrbfWJHf5docd13XGK8ouKGtTAugv0R1zQfXfWg+/P8DOOg9yf7QQdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9mtWZ4ZONdAUswZiC1CjneoeIj4g579kSMnYGfRdEwA=;
	b=5XxFOX2ZxcjONB4PF0Sw7BzPJcsJtQEIpwN50JgtqT/4MafsHictQ87mBfrSAOd7cxRq
	 66N3ttD416Ui4xxPNg0o2c61gMG4EQIwJ/yYA8KaLsb8Kj/56M1XFREtC8G9JYhhLqchR
	 x2xoqNxMLg2LF91f9zEf+VXaYyt7iTDOWmzjUv1CJ7nY8za6xTzzDn3shjXDEBmEPG8YB
	 4ZBHcqFAj4U2fdU0ZKnJjyj1JVK64N41/sAsug/wlQOM58Yk2F3zA6+jZ97/ybpoZGoEU
	 lQ4dbBt85gRXh6tekOCa60PXc6qB85FsVoVuw0nMHQIrubpdOP6M5Z4LQBNv+i+r+BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pc6k9jct;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBE9606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 05:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BBE9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pc6k9jct
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ffcf1681so9181285c88.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 21:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798610307; x=1799215107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9mtWZ4ZONdAUswZiC1CjneoeIj4g579kSMnYGfRdEwA=;
        b=Pc6k9jctR9FC6GPmgyHWkkYC1CRVJ+B5cl/SfShIGhAu1vZwWk4vEyDTl/TCD+FLuN
         7MLdgPDS8pbhO6Q38d+m7DbX/wMt7nKS3OHrDyKUwJ4uxTU6PV67GxfLALveAVAKezIV
         62yar+LxvqxC8ud50Z6SRg1D0LGnmcxFsdknjP6c64lw2J+/dEPwA6Nhh6t+BGeVYZoV
         VkGBIjGWPIfX2lk2lPzC8Ti+A6tMp2qT0fOGzn5ycBXfpDJ9a0FfabQPZouf/ix+AzRC
         6LYhgOQK6knG6+Hl3VO4KSWKKIiB/SOWB4GKvYA3gM5ON8nOaYUlM+oP9bEt5OsxtabB
         TClw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798610307; x=1799215107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9mtWZ4ZONdAUswZiC1CjneoeIj4g579kSMnYGfRdEwA=;
        b=oNTeBj2NXFCYlgNM0Jlf5cbwt1yPpRqtICgP2lPqvt7eIXh+Nr4NIdFXqGZYVwGlKp
         x1TDWZx9o3/2Wv95h/Q1tNvQnofkHm2UVEECvaEec+ZcO21w+o6isDKLI+tbLT1RyPIh
         6X1zZ4QfeGJvLElf7fBVvWbMV2HWqqzmCrdomHTMWomyH3oq0OuDCanPgsfzEtWgt39q
         4mVkUlkrMkyLhKXYF2ulhnxNaHzWb62HvK5+4OrBrQD5moZDQ72fvI8CMFNA+Rrpa19w
         QCukfB6RAq3Gfc2Hdy4nnIOt/NTTEfeOxC1xc0gVPYVx6COHgYD1iXmG2iZqkRRW/MwS
         txWw==
X-Forwarded-Encrypted: i=1; AL+hErG9a77q92KXxsO6PjTh9EMe8OVl4XutbWnpeBem1evAzrD7qevqud/mitF7uofNW2+PjeKZWWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHy5U+Gv/EwJPoXcOx6cbgQQCLa0zBn7un3oigndc5t6VUoGhyi
	S7xqiGO1BqsCyRb1m24YKUcjvkjYO4WTtnYLQ1L/2RUGxcnwtko/2aeC
X-Gm-Gg: AZFdTZfXUxIsJLBmOCgYYSAa/xoojuAZ/A7Y3B9GM/fkjHJZQNXcthgGeeuXYXj3IEU
	ZO/pKgKcIMXKy9WKKFhv0vPPO3x7x0HRwJy7YyiDGCrzo9Jy/ZF5R3DjFHP4qh56r4onONM/ErE
	SAkxx8M553dtI8iK7APpEuf0x+d36GYurZ4PIdiEKaWFvFDA5vf9ww9zZVKZXyzuj7fie+mhE9x
	1wdTsN2aVJV3qZqcY8pIn4lZsNAFIsVStozN6G7NLO5IIcFdbo5Wst7O/hEHGek3oc2iGNJ8Cy8
	eMOHSgP8NEz2r0YaSVia+hV76OXoZ18ESjhajD70ZX9yGkZ/7pPgWZO54eG1ahjjYiyY7mR0aOz
	jQH9y2Pd784owjaVd063vR6d+Pg5UQyi1lME2IvCZZEoYmFEb1J+9dCVV99D0vOi7Kvp/YNri5t
	AS6BINm3oNR3h+HnEThEGztMoKBiuiQditvwAfCcFto/TI8SELbBNMPNvSFQBDqvefWk43+qVYu
	7h8c00aViQTFM+LpA3p6/dFvhHMAy4u9eaSLcnLjLeYKUxy6fIqshD76SpMQnCCjJdRumAJZD3p
	OHSs5qQFJmn3Gk48ZZGsm4H/sKKwoUL1A5jqj2F7WCrWn4rqXZ2QgnPCgyVtX9w4sPVYYyn7zyk
	6OXBabR8V84rz4dMU0eu8f51EztuaEK1RxbXXZYK6WROuOiWLM7lQxdsU
X-Received: by 2002:a05:701a:694c:20b0:1b7:7b48:31b6 with SMTP id a92af1059eb24-1c9ba356197mr24278573c88.31.1798610307072;
        Tue, 29 Dec 2026 21:58:27 -0800 (PST)
Received: from Gris-Laptop.cdoffice.cucloud.cn ([112.193.201.195])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm106907158c88.8.2026.12.29.21.58.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:58:26 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Gris Ge <cnfourt@gmail.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 4/5] ASoC: rt721-sdca: clear jack on card teardown
Date: Wed, 30 Dec 2026 13:57:57 +0800
Message-ID: <20261230055803.9701-5-cnfourt@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230055803.9701-4-cnfourt@gmail.com>
References: <20261230055803.9701-1-cnfourt@gmail.com>
 <20261230055803.9701-2-cnfourt@gmail.com>
 <20261230055803.9701-3-cnfourt@gmail.com>
 <20261230055803.9701-4-cnfourt@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The machine card owns `ctx->sdw_headset`. rt721-sdca can stay bound
after the card is removed, so a pending jack work item can report
through the freed jack and fault in `snd_jack_report()`.

A card is also torn down when any of its component drivers is unbound,
not just when the machine driver is removed. That path bypasses
`asoc_sdw_rt_sdca_jack_exit()`, so the codec keeps a pointer to the freed
jack. The SoundWire driver `.remove` callback already cancels the work
unconditionally, but it does not run on this path. The resulting oops
kills the worker while the work item is still marked running, and later
`cancel_delayed_work_sync()` calls from machine teardown and runtime
suspend wait forever in `__flush_work()`.

Clear the jack, cancel both delayed jack work items, disable the
hardware jack and button interrupts, and release stale HIDTX ownership
from the rt721-sdca `set_jack(NULL)` path, which card teardown invokes
before disconnecting the card. Call that path from the component
`.remove` callback as a fallback, serialize the `hs_jack` update against
the interrupt callback, jack init and work handlers with
disable_irq_lock, clear all software jack state including
`last_real_JD` even if runtime PM resume fails or an interrupt I/O
error occurs, check card instantiation in the button polling work, and
do not re-arm jack work once the jack is gone. Release any stale HIDTX
ownership on rebind as well.

Keep runtime PM enabled until after the devm component release so the
component `.remove` path can disable the hardware interrupts even if the
device is runtime-suspended, and serialize the `first_hw_init`
transition with jack teardown.

Use `devm_mutex_init()` for the codec mutexes so they remain valid
until after the component `.remove` callback runs; the SoundWire
driver's `.remove` callback executes before the devm component release.

Fixes: 86ce355c1f9a ("ASoC: rt721-sdca: Add RT721 SDCA driver")
Cc: stable@vger.kernel.org
Signed-off-by: Gris Ge <cnfourt@gmail.com>
---
 sound/soc/codecs/rt721-sdca-sdw.c |  59 ++++++-----
 sound/soc/codecs/rt721-sdca.c     | 169 +++++++++++++++++++++++-------
 sound/soc/codecs/rt721-sdca.h     |  12 +++
 3 files changed, 175 insertions(+), 65 deletions(-)

diff --git a/sound/soc/codecs/rt721-sdca-sdw.c b/sound/soc/codecs/rt721-sdca-sdw.c
index ee29f57272e3..a7f125a7f227 100644
--- a/sound/soc/codecs/rt721-sdca-sdw.c
+++ b/sound/soc/codecs/rt721-sdca-sdw.c
@@ -245,17 +245,20 @@ static int rt721_sdca_update_status(struct sdw_slave *slave,
 		rt721->hw_init = false;
 
 	if (status == SDW_SLAVE_ATTACHED) {
-		if (rt721->hs_jack) {
-		/*
-		 * Due to the SCP_SDCA_INTMASK will be cleared by any reset, and then
-		 * if the device attached again, we will need to set the setting back.
-		 * It could avoid losing the jack detection interrupt.
-		 * This also could sync with the cache value as the rt721_sdca_jack_init set.
-		 */
-			sdw_write_no_pm(rt721->slave, SDW_SCP_SDCA_INTMASK1,
-				SDW_SCP_SDCA_INTMASK_SDCA_0);
-			sdw_write_no_pm(rt721->slave, SDW_SCP_SDCA_INTMASK2,
-				SDW_SCP_SDCA_INTMASK_SDCA_8);
+		scoped_guard(mutex, &rt721->disable_irq_lock) {
+			if (READ_ONCE(rt721->hs_jack)) {
+				/*
+				 * Due to the SCP_SDCA_INTMASK will be cleared by any
+				 * reset, and then if the device attached again, we will
+				 * need to set the setting back. It could avoid losing the
+				 * jack detection interrupt. This also could sync with the
+				 * cache value as the rt721_sdca_jack_init set.
+				 */
+				sdw_write_no_pm(rt721->slave, SDW_SCP_SDCA_INTMASK1,
+					SDW_SCP_SDCA_INTMASK_SDCA_0);
+				sdw_write_no_pm(rt721->slave, SDW_SCP_SDCA_INTMASK2,
+					SDW_SCP_SDCA_INTMASK_SDCA_8);
+			}
 		}
 	}
 
@@ -349,11 +352,6 @@ static int rt721_sdca_interrupt_callback(struct sdw_slave *slave,
 	int count = 0, retry = 3;
 	unsigned int sdca_cascade, scp_sdca_stat1, scp_sdca_stat2 = 0;
 
-	if (rt721->imp_sensing_ongoing && rt721->wf_id == RT721_S)
-		dev_info(&slave->dev,
-			"%s: IRQ arrived DURING impedance sensing\n",
-			__func__);
-
 	if (cancel_delayed_work_sync(&rt721->jack_detect_work)) {
 		dev_warn(&slave->dev, "%s the pending delayed_work was cancelled", __func__);
 		/* avoid the HID owner doesn't change to device */
@@ -370,6 +368,11 @@ static int rt721_sdca_interrupt_callback(struct sdw_slave *slave,
 	 */
 	mutex_lock(&rt721->disable_irq_lock);
 
+	if (rt721->imp_sensing_ongoing && rt721->wf_id == RT721_S)
+		dev_info(&slave->dev,
+			"%s: IRQ arrived DURING impedance sensing\n",
+			__func__);
+
 	ret = sdw_read_no_pm(rt721->slave, SDW_SCP_SDCA_INT1);
 	if (ret < 0)
 		goto io_error;
@@ -431,7 +434,8 @@ static int rt721_sdca_interrupt_callback(struct sdw_slave *slave,
 	ret = sdw_read_no_pm(rt721->slave, SDW_SCP_SDCA_INT1);
 	ret = sdw_read_no_pm(rt721->slave, SDW_SCP_SDCA_INT2);
 
-	if (status->sdca_cascade && !rt721->disable_irq) {
+	if (status->sdca_cascade && READ_ONCE(rt721->hs_jack) &&
+	    !rt721->disable_irq) {
 		unsigned int delay_ms = 280;
 
 		if (rt721->imp_sensing_ongoing && rt721->wf_id == RT721_S)
@@ -441,11 +445,16 @@ static int rt721_sdca_interrupt_callback(struct sdw_slave *slave,
 			&rt721->jack_detect_work, msecs_to_jiffies(delay_ms));
 	}
 
+	if (!READ_ONCE(rt721->hs_jack))
+		rt721_sdca_clear_jack_state(rt721);
+
 	mutex_unlock(&rt721->disable_irq_lock);
 
 	return 0;
 
 io_error:
+	if (!READ_ONCE(rt721->hs_jack))
+		rt721_sdca_clear_jack_state(rt721);
 	mutex_unlock(&rt721->disable_irq_lock);
 	pr_err_ratelimited("IO error in %s, ret %d\n", __func__, ret);
 	return ret;
@@ -480,12 +489,6 @@ static void rt721_sdca_sdw_remove(struct sdw_slave *slave)
 
 	cancel_delayed_work_sync(&rt721->jack_detect_work);
 	cancel_delayed_work_sync(&rt721->jack_btn_check_work);
-
-	if (rt721->first_hw_init)
-		pm_runtime_disable(&slave->dev);
-
-	mutex_destroy(&rt721->calibrate_mutex);
-	mutex_destroy(&rt721->disable_irq_lock);
 }
 
 static void rt721_sdca_sdw_shutdown(struct sdw_slave *slave)
@@ -571,10 +574,12 @@ static int rt721_sdca_dev_resume(struct device *dev)
 	if (!slave->unattach_request) {
 		scoped_guard(mutex, &rt721->disable_irq_lock) {
 			if (rt721->disable_irq) {
-				sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK1,
-						SDW_SCP_SDCA_INTMASK_SDCA_0);
-				sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK2,
-						SDW_SCP_SDCA_INTMASK_SDCA_8);
+				if (READ_ONCE(rt721->hs_jack)) {
+					sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK1,
+							SDW_SCP_SDCA_INTMASK_SDCA_0);
+					sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK2,
+							SDW_SCP_SDCA_INTMASK_SDCA_8);
+				}
 				rt721->disable_irq = false;
 			}
 		}
diff --git a/sound/soc/codecs/rt721-sdca.c b/sound/soc/codecs/rt721-sdca.c
index 8bca6b553977..b1465180636d 100644
--- a/sound/soc/codecs/rt721-sdca.c
+++ b/sound/soc/codecs/rt721-sdca.c
@@ -9,6 +9,7 @@
 #include <linux/bitops.h>
 #include <sound/core.h>
 #include <linux/delay.h>
+#include <linux/device.h>
 #include <linux/init.h>
 #include <sound/initval.h>
 #include <sound/jack.h>
@@ -106,12 +107,16 @@ static void rt721_sdca_jack_detect_handler(struct work_struct *work)
 {
 	struct rt721_sdca_priv *rt721 =
 		container_of(work, struct rt721_sdca_priv, jack_detect_work.work);
+	struct snd_soc_jack *hs_jack;
 	unsigned int sta_mode = 0;
 	int btn_type = 0;
 	int retry, retry_loop = 40;
 	int real_JD;
 
-	if (!rt721->hs_jack)
+	guard(mutex)(&rt721->disable_irq_lock);
+
+	hs_jack = READ_ONCE(rt721->hs_jack);
+	if (!hs_jack)
 		return;
 
 	if (!rt721->component->card || !rt721->component->card->instantiated)
@@ -170,10 +175,10 @@ static void rt721_sdca_jack_detect_handler(struct work_struct *work)
 					__func__, rt721->jack_type);
 				rt721->imp_sensing_done = true;
 				rt721->last_real_JD = real_JD;
-				snd_soc_jack_report(rt721->hs_jack, rt721->jack_type,
-					SND_JACK_HEADSET |
-					SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-					SND_JACK_BTN_2 | SND_JACK_BTN_3);
+				snd_soc_jack_report(hs_jack, rt721->jack_type,
+						    SND_JACK_HEADSET |
+						    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+						    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 				return;
 			}
 
@@ -258,7 +263,7 @@ static void rt721_sdca_jack_detect_handler(struct work_struct *work)
 			mask |= SND_JACK_BTN_0 | SND_JACK_BTN_1 |
 				SND_JACK_BTN_2 | SND_JACK_BTN_3;
 
-		snd_soc_jack_report(rt721->hs_jack, rt721->jack_type, mask);
+		snd_soc_jack_report(hs_jack, rt721->jack_type, mask);
 		return;
 	}
 
@@ -273,20 +278,22 @@ static void rt721_sdca_jack_detect_handler(struct work_struct *work)
 		"in %s, scp_sdca_stat1=0x%x, scp_sdca_stat2=0x%x\n", __func__,
 		rt721->scp_sdca_stat1, rt721->scp_sdca_stat2);
 
-	snd_soc_jack_report(rt721->hs_jack, rt721->jack_type | btn_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
+	snd_soc_jack_report(hs_jack, rt721->jack_type | btn_type,
+			    SND_JACK_HEADSET |
+			    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+			    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 	if (btn_type) {
 		/* button released */
-		snd_soc_jack_report(rt721->hs_jack, rt721->jack_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
-
-		mod_delayed_work(system_power_efficient_wq,
-			&rt721->jack_btn_check_work, msecs_to_jiffies(200));
+		snd_soc_jack_report(hs_jack, rt721->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
+
+		if (READ_ONCE(rt721->hs_jack) && rt721->component->card &&
+		    rt721->component->card->instantiated)
+			mod_delayed_work(system_power_efficient_wq,
+				&rt721->jack_btn_check_work, msecs_to_jiffies(200));
 	}
 }
 
@@ -294,10 +301,20 @@ static void rt721_sdca_btn_check_handler(struct work_struct *work)
 {
 	struct rt721_sdca_priv *rt721 =
 		container_of(work, struct rt721_sdca_priv, jack_btn_check_work.work);
+	struct snd_soc_jack *hs_jack;
 	int btn_type = 0, ret, idx;
 	unsigned int det_mode, offset, val;
 	unsigned char buf[3];
 
+	guard(mutex)(&rt721->disable_irq_lock);
+
+	hs_jack = READ_ONCE(rt721->hs_jack);
+	if (!hs_jack)
+		return;
+
+	if (!rt721->component->card || !rt721->component->card->instantiated)
+		return;
+
 	ret = regmap_read(rt721->regmap,
 		SDW_SDCA_CTL(FUNC_NUM_JACK_CODEC, RT721_SDCA_ENT_GE49,
 			RT721_SDCA_CTL_DETECTED_MODE, 0), &det_mode);
@@ -331,20 +348,22 @@ static void rt721_sdca_btn_check_handler(struct work_struct *work)
 	}
 
 	dev_dbg(&rt721->slave->dev, "%s, btn_type=0x%x\n",	__func__, btn_type);
-	snd_soc_jack_report(rt721->hs_jack, rt721->jack_type | btn_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
+	snd_soc_jack_report(hs_jack, rt721->jack_type | btn_type,
+			    SND_JACK_HEADSET |
+			    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+			    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 	if (btn_type) {
 		/* button released */
-		snd_soc_jack_report(rt721->hs_jack, rt721->jack_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
-
-		mod_delayed_work(system_power_efficient_wq,
-			&rt721->jack_btn_check_work, msecs_to_jiffies(200));
+		snd_soc_jack_report(hs_jack, rt721->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
+
+		if (READ_ONCE(rt721->hs_jack) && rt721->component->card &&
+		    rt721->component->card->instantiated)
+			mod_delayed_work(system_power_efficient_wq,
+				&rt721->jack_btn_check_work, msecs_to_jiffies(200));
 	}
 
 	return;
@@ -750,7 +769,13 @@ static void rt721u_sdca_jack_preset(struct rt721_sdca_priv *rt721)
 static void rt721_sdca_jack_init(struct rt721_sdca_priv *rt721)
 {
 	guard(mutex)(&rt721->calibrate_mutex);
-	if (rt721->hs_jack) {
+	guard(mutex)(&rt721->disable_irq_lock);
+
+	if (READ_ONCE(rt721->hs_jack)) {
+		/* Return any stale HIDTX ownership left while no card was bound. */
+		rt_sdca_button_detect(rt721->regmap, RT721_SDCA_ENT_HID01,
+			RT721_BUF_ADDR_HID1, RT721_SDCA_HID_ID);
+
 		sdw_write_no_pm(rt721->slave, SDW_SCP_SDCA_INTMASK1,
 			SDW_SCP_SDCA_INTMASK_SDCA_0);
 		sdw_write_no_pm(rt721->slave, SDW_SCP_SDCA_INTMASK2,
@@ -768,6 +793,23 @@ static void rt721_sdca_jack_init(struct rt721_sdca_priv *rt721)
 			RT721_XU_REL_CTRL, 0x0000);
 		rt_sdca_index_update_bits(rt721->mbq_regmap, RT721_HDA_SDCA_FLOAT,
 			RT721_GE_REL_CTRL1, 0x4000, 0x4000);
+	} else {
+		/* disable SDCA jack and button interrupts */
+		sdw_update_no_pm(rt721->slave, SDW_SCP_SDCA_INTMASK1,
+			SDW_SCP_SDCA_INTMASK_SDCA_0, 0);
+		sdw_update_no_pm(rt721->slave, SDW_SCP_SDCA_INTMASK2,
+			SDW_SCP_SDCA_INTMASK_SDCA_8, 0);
+
+		rt_sdca_index_update_bits(rt721->mbq_regmap, RT721_HDA_SDCA_FLOAT,
+			RT721_GE_REL_CTRL1, 0x4000, 0x0000);
+
+		rt721_sdca_clear_jack_state(rt721);
+
+		/* Return any pending HIDTX ownership to the device. */
+		rt_sdca_button_detect(rt721->regmap, RT721_SDCA_ENT_HID01,
+			RT721_BUF_ADDR_HID1, RT721_SDCA_HID_ID);
+
+		dev_dbg(&rt721->slave->dev, "in %s disable\n", __func__);
 	}
 }
 
@@ -777,7 +819,21 @@ static int rt721_sdca_set_jack_detect(struct snd_soc_component *component,
 	struct rt721_sdca_priv *rt721 = snd_soc_component_get_drvdata(component);
 	int ret;
 
-	rt721->hs_jack = hs_jack;
+	scoped_guard(mutex, &rt721->disable_irq_lock) {
+		WRITE_ONCE(rt721->hs_jack, hs_jack);
+		if (!hs_jack)
+			rt721_sdca_clear_jack_state(rt721);
+	}
+	if (!hs_jack) {
+		cancel_delayed_work_sync(&rt721->jack_detect_work);
+		cancel_delayed_work_sync(&rt721->jack_btn_check_work);
+		scoped_guard(mutex, &rt721->disable_irq_lock)
+			rt721_sdca_clear_jack_state(rt721);
+	}
+
+	scoped_guard(mutex, &rt721->disable_irq_lock)
+		if (!rt721->first_hw_init)
+			return 0;
 
 	ret = pm_runtime_resume_and_get(component->dev);
 	if (ret < 0) {
@@ -797,6 +853,17 @@ static int rt721_sdca_set_jack_detect(struct snd_soc_component *component,
 	return 0;
 }
 
+/*
+ * The jack belongs to the card but this component can outlive it: the card is
+ * torn down when any of its component drivers is unbound. Drop the card-owned
+ * jack pointer and drain the delayed jack work before the card, its DAPM
+ * context and the snd_jack it owns are freed.
+ */
+static void rt721_sdca_component_remove(struct snd_soc_component *component)
+{
+	rt721_sdca_set_jack_detect(component, NULL, NULL);
+}
+
 /* For SDCA control DAC/ADC Gain */
 static int rt721_sdca_set_gain_put(struct snd_kcontrol *kcontrol,
 		struct snd_ctl_elem_value *ucontrol)
@@ -1758,6 +1825,7 @@ static int rt721_sdca_probe(struct snd_soc_component *component)
 
 static const struct snd_soc_component_driver soc_sdca_dev_rt721 = {
 	.probe = rt721_sdca_probe,
+	.remove = rt721_sdca_component_remove,
 	.controls = rt721_sdca_controls,
 	.num_controls = ARRAY_SIZE(rt721_sdca_controls),
 	.dapm_widgets = rt721_sdca_dapm_widgets,
@@ -1766,6 +1834,7 @@ static const struct snd_soc_component_driver soc_sdca_dev_rt721 = {
 	.num_dapm_routes = ARRAY_SIZE(rt721_sdca_audio_map),
 	.set_jack = rt721_sdca_set_jack_detect,
 	.endianness = 1,
+	.jack_cleanup_on_unbind = 1,
 };
 
 static int rt721_sdca_set_sdw_stream(struct snd_soc_dai *dai, void *sdw_stream,
@@ -1976,10 +2045,19 @@ static struct snd_soc_dai_driver rt721_sdca_dai[] = {
 	}
 };
 
+static void rt721_sdca_disable_runtime_pm(void *data)
+{
+	struct rt721_sdca_priv *rt721 = data;
+
+	if (rt721->pm_runtime_enabled)
+		pm_runtime_disable(&rt721->slave->dev);
+}
+
 int rt721_sdca_init(struct device *dev, struct regmap *regmap,
 			struct regmap *mbq_regmap, struct sdw_slave *slave)
 {
 	struct rt721_sdca_priv *rt721;
+	int ret;
 
 	rt721 = devm_kzalloc_obj(dev, *rt721);
 	if (!rt721)
@@ -1993,8 +2071,12 @@ int rt721_sdca_init(struct device *dev, struct regmap *regmap,
 	regcache_cache_only(rt721->regmap, true);
 	regcache_cache_only(rt721->mbq_regmap, true);
 
-	mutex_init(&rt721->calibrate_mutex);
-	mutex_init(&rt721->disable_irq_lock);
+	ret = devm_mutex_init(dev, &rt721->calibrate_mutex);
+	if (ret)
+		return ret;
+	ret = devm_mutex_init(dev, &rt721->disable_irq_lock);
+	if (ret)
+		return ret;
 
 	INIT_DELAYED_WORK(&rt721->jack_detect_work, rt721_sdca_jack_detect_handler);
 	INIT_DELAYED_WORK(&rt721->jack_btn_check_work, rt721_sdca_btn_check_handler);
@@ -2012,6 +2094,10 @@ int rt721_sdca_init(struct device *dev, struct regmap *regmap,
 		rt721->fu1e_mixer_mute[2] = rt721->fu1e_mixer_mute[3] = true;
 	rt721->wf_id = -1;
 
+	ret = devm_add_action_or_reset(dev, rt721_sdca_disable_runtime_pm, rt721);
+	if (ret)
+		return ret;
+
 	return devm_snd_soc_register_component(dev,
 			&soc_sdca_dev_rt721, rt721_sdca_dai, ARRAY_SIZE(rt721_sdca_dai));
 }
@@ -2028,6 +2114,8 @@ static void rt721_sdca_reset(struct rt721_sdca_priv *rt721)
 int rt721_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 {
 	struct rt721_sdca_priv *rt721 = dev_get_drvdata(dev);
+	bool first_hw_init = rt721->first_hw_init;
+	bool init_jack;
 	int val;
 
 	rt721->disable_irq = false;
@@ -2039,7 +2127,7 @@ int rt721_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 
 	regcache_cache_only(rt721->regmap, false);
 	regcache_cache_only(rt721->mbq_regmap, false);
-	if (rt721->first_hw_init) {
+	if (first_hw_init) {
 		regcache_cache_bypass(rt721->regmap, true);
 		regcache_cache_bypass(rt721->mbq_regmap, true);
 	} else {
@@ -2058,6 +2146,7 @@ int rt721_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 		pm_runtime_mark_last_busy(&slave->dev);
 
 		pm_runtime_enable(&slave->dev);
+		rt721->pm_runtime_enabled = true;
 	}
 
 	pm_runtime_get_noresume(&slave->dev);
@@ -2070,7 +2159,7 @@ int rt721_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 		dev_dbg(&slave->dev, "wf_id = %d hw_vid = %d\n", rt721->wf_id, rt721->hw_vid);
 	}
 
-	if (!rt721->first_hw_init)
+	if (!first_hw_init)
 		rt721_sdca_reset(rt721);
 
 	rt721_sdca_dmic_preset(rt721);
@@ -2080,16 +2169,20 @@ int rt721_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 	else
 		rt721u_sdca_jack_preset(rt721);
 
-	if (rt721->hs_jack && (!rt721->first_hw_init))
+	scoped_guard(mutex, &rt721->disable_irq_lock) {
+		rt721->first_hw_init = true;
+		init_jack = READ_ONCE(rt721->hs_jack);
+	}
+
+	if (init_jack)
 		rt721_sdca_jack_init(rt721);
 
-	if (rt721->first_hw_init) {
+	if (first_hw_init) {
 		regcache_cache_bypass(rt721->regmap, false);
 		regcache_mark_dirty(rt721->regmap);
 		regcache_cache_bypass(rt721->mbq_regmap, false);
 		regcache_mark_dirty(rt721->mbq_regmap);
-	} else
-		rt721->first_hw_init = true;
+	}
 
 	/* Mark Slave initialization complete */
 	rt721->hw_init = true;
diff --git a/sound/soc/codecs/rt721-sdca.h b/sound/soc/codecs/rt721-sdca.h
index 2ae68ce3fde2..8ccca67e3053 100644
--- a/sound/soc/codecs/rt721-sdca.h
+++ b/sound/soc/codecs/rt721-sdca.h
@@ -23,6 +23,7 @@ struct  rt721_sdca_priv {
 	struct sdw_bus_params params;
 	bool hw_init;
 	bool first_hw_init;
+	bool pm_runtime_enabled;
 	struct mutex calibrate_mutex;
 	struct mutex disable_irq_lock;
 	bool disable_irq;
@@ -48,6 +49,17 @@ struct  rt721_sdca_priv {
 	int hw_vid;
 };
 
+static inline void rt721_sdca_clear_jack_state(struct rt721_sdca_priv *rt721)
+{
+	rt721->jack_type = 0;
+	rt721->scp_sdca_stat1 = 0;
+	rt721->scp_sdca_stat2 = 0;
+	rt721->int_cnt = 0;
+	rt721->imp_sensing_ongoing = false;
+	rt721->imp_sensing_done = false;
+	rt721->last_real_JD = -1;
+}
+
 struct rt721_sdca_dmic_kctrl_priv {
 	unsigned int reg_base;
 	unsigned int count;
-- 
2.98.0


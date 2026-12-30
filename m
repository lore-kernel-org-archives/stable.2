Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610305;
	b=Gpas15Pl4ZNAwv184AgC4ycSfJUnYMtT6Zk3OxEyRPgh/d9idux1JWLqENmJpfZ7inQO
	 gNEH4ikNXvb/3SYBIanMNjhiI03mNkPq4ZQ/9+wH2LYBZs+50xjLpQ9+hy+WjXR5I9cpy
	 ADXf/TEXKRGpALCJ/jzNID6k+YR0tio9cFKipDLeGswZdLg86gWBtkf286sc5KswPcGV+
	 CKAG5Y58chf6kV3AARZzq19kLaAf34U3kdv7qFsODd+FthZboKVQ4TH4BbVTxsLWMzRp0
	 eOwzZ5Bd8e84QFfB5aQjfMYAaTHOa5Ry/Oka24D20/tKHThwHgEXUoDkMu+cvipR36w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q7eiSATxFu1+DXiF226iCzpxs30x0jSg+xw9XGlGHJE=;
	b=numUhEQnHuYJtVgJi3j8ubQMsST909VuloB6mlUs5VdjTRlzfHXAhQoeV6WWBvPnRL+G
	 i0a3mluNeXP1oEZmqulUW3R/Q0XhjtivB1h+hrpd3nkvab3EzMidbzFc2odB4BMp7hmxF
	 MuJfInuxQamfDTxCw0HraitiC9j2RW9g1Cx+/4nHVvftMVEmt07/w+z/z77scnlvYqk37
	 HDq1Ewa+fnI7FGhTX0mYZJkFGHerFfo/2nGPCQkdsaFefQUycJFYTqlNb0PbXzUYPve03
	 axSxdJ3x1XAtGYht431ijHqGHMSeED5dKtiGAR97CsI3yUbvXPF58IQB2sbZJ6XlJcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=meYD7d7N;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E16606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 05:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8E16606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=meYD7d7N
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a2a394335so9086442eec.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 21:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798610304; x=1799215104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q7eiSATxFu1+DXiF226iCzpxs30x0jSg+xw9XGlGHJE=;
        b=meYD7d7NDziAnamytV+TT5r72d5bdHIIsK5HhAIrMnVc3IqO60eOOmCbkigDQu+Zoz
         xZ8Rn+2miyO0Vqg/LX4mqu/a0mvqibGgs7+uPCL7fo2wW72ASDvl2LTCyr7AwKiaikAo
         Px/jhma4Nl/30l5bOHoJMOWe71kj3lgof9U9ZzupF1wLbDCIhg3SoF8LnV1bKWyyq9TD
         t9msjJY2nZPMZ9Fdmh2RDZ1Q16FWgK/+Ori8huQzF5Zux2+zrcsfV1x0n3FOIfZmFpz/
         /wilKXNNk20Fh2Z3xnyYDt15nw1QsD/CMv191vlSLmCzeXaw0xg650DJdlXuKX99mEH2
         srDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798610304; x=1799215104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q7eiSATxFu1+DXiF226iCzpxs30x0jSg+xw9XGlGHJE=;
        b=Z/hAGB66RqLFYWQjGaNJjjFRXtm6w6ES0VLb11y4bV9NsQe298KpaobikTB19pkCp1
         Eh4EcpBtCeWdNDwXvapMLDLXK4PkCYYnRMhn8IoCpSGCI8B/qOtbF7OD41OnCQVEM03k
         Jjc8n9DTQguN7uxucOidybpXCB9HUu9ZHyVFZm/bXf/qbkoqIgoqJwk3aygjk+Z4/h3A
         LlXAKRNh/Kvh9N+Ofs7OX7RDMrh5OOzrdKHUXqptj4oE573uTXYxLZsDFFn9bbLqv2zg
         ldlvZxWA3QuW3v2DdZP9a2+0mBVyjBFMrB79KYlpDLgzYH0i9esR7Chl8fizXFEDaqiP
         krEA==
X-Forwarded-Encrypted: i=1; AL+hErFshQBYV8FlSxBL1NSrY6oEC319p4A4tuol8ZFUQOR4rQhGUPNQYJWh9x7ZEqmJM9JNqM5hP8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE947haFLlk1RJJueMq4kXkWas3pvo5ggbAu11yC5Veo0K8WGmI
	HNZ8+fQ31rQhG4WFdHf43EpKQlkVQzwaeAcMDZ3SfR810gVsdjnq1i3H
X-Gm-Gg: AZFdTZe+mxy2PtE2dWU9Sz+oLdGMXCIfbLBzLQ2q+fzzHRGh7YSpVk7ZjAdRPOg4d1f
	UbdbpKfs437Gh/9LJ0EbWomIEljzEhGHfrpwj7su8f4r+I4GOmrXq6yO78SB3RfzZBUV28tdDB2
	Q0cRdt4HMzJIPGtWXhypE5v3tPlNEtwJFy/57KOQjvG6+9fx23HGQZc16w41+w6jXzgljlLtnVQ
	7D8nUQKtC0xjSAm7wTh30N7U9OMnEwaWnqgl90cgkzuSGqjWYmnDIoSzu8+iE1FzuqLnWFMDb37
	1Pb19GVKffhXhyOuP1Q0DnlNU9lKISe/gQ6EOGb39+CHllkMcWHh36wK2Dgsdmtl9Roo8+nHJj5
	2oaC0S0kiuxC3oPRywcaPqdoeM92W/4ftaQQnStTvXfpilYpz/vQhRJnEd7NqlZ6bKZwhu3wyUd
	HFoLDOnKk4aWG0+t6aOTS7jRKbgvfkooF43bqHoLgWHLNhecDwoglQzedFDUjsrdarZVMmY4ogG
	3z0UQRI9JA/AbJBto/KNrXN7CyshnH/vrOqSrcx8y7gzsqBegVNd5MZdEZ1UFDUKw17bMbDcnTR
	ycdVhDCiBafe8KmfKl1K1Rk9KddxvO6o9zODp3mWZZ5jLVwlFQNWn1imDHhM0FaMF/SVYSy0Owv
	avTqDjwq5jLFEjp4PG0Hf/uBoTT3FvQDQliY=
X-Received: by 2002:a05:7300:80c8:b0:38d:ae9:2fcb with SMTP id 5a478bee46e88-38d0ae936ddmr30998216eec.26.1798610303614;
        Tue, 29 Dec 2026 21:58:23 -0800 (PST)
Received: from Gris-Laptop.cdoffice.cucloud.cn ([112.193.201.195])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm106907158c88.8.2026.12.29.21.58.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:58:23 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Gris Ge <cnfourt@gmail.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 3/5] ASoC: rt712-sdca: clear jack on card teardown
Date: Wed, 30 Dec 2026 13:57:56 +0800
Message-ID: <20261230055803.9701-4-cnfourt@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230055803.9701-3-cnfourt@gmail.com>
References: <20261230055803.9701-1-cnfourt@gmail.com>
 <20261230055803.9701-2-cnfourt@gmail.com>
 <20261230055803.9701-3-cnfourt@gmail.com>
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

The machine card owns `ctx->sdw_headset`. rt712-sdca can stay bound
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
from the rt712-sdca `set_jack(NULL)` path, which card teardown invokes
before disconnecting the card. Call that path from the component
`.remove` callback as a fallback, serialize the `hs_jack` update against
the interrupt callback, jack init and work handlers with
disable_irq_lock, clear software jack state even if runtime PM resume
fails or an interrupt I/O error occurs, check card instantiation in the
button polling work, and do not re-arm jack work once the jack is gone.
Release any stale HIDTX ownership on rebind as well.

Keep runtime PM enabled until after the devm component release so the
component `.remove` path can disable the hardware interrupts even if the
device is runtime-suspended, and serialize the `first_hw_init`
transition with jack teardown.

Use `devm_mutex_init()` for the codec mutexes so they remain valid
until after the component `.remove` callback runs; the SoundWire
driver's `.remove` callback executes before the devm component release.

Fixes: 6c39710da75c ("ASoC: rt712-sdca: Add RT712 SDCA driver for Jack and Amp topology")
Cc: stable@vger.kernel.org
Signed-off-by: Gris Ge <cnfourt@gmail.com>
---
 sound/soc/codecs/rt712-sdca-sdw.c |  49 +++++----
 sound/soc/codecs/rt712-sdca.c     | 163 +++++++++++++++++++++---------
 sound/soc/codecs/rt712-sdca.h     |   7 ++
 3 files changed, 151 insertions(+), 68 deletions(-)

diff --git a/sound/soc/codecs/rt712-sdca-sdw.c b/sound/soc/codecs/rt712-sdca-sdw.c
index c0385644cd22..65326fc836fe 100644
--- a/sound/soc/codecs/rt712-sdca-sdw.c
+++ b/sound/soc/codecs/rt712-sdca-sdw.c
@@ -170,17 +170,20 @@ static int rt712_sdca_update_status(struct sdw_slave *slave,
 		rt712->hw_init = false;
 
 	if (status == SDW_SLAVE_ATTACHED) {
-		if (rt712->hs_jack) {
-			/*
-			 * Due to the SCP_SDCA_INTMASK will be cleared by any reset, and then
-			 * if the device attached again, we will need to set the setting back.
-			 * It could avoid losing the jack detection interrupt.
-			 * This also could sync with the cache value as the rt712_sdca_jack_init set.
-			 */
-			sdw_write_no_pm(rt712->slave, SDW_SCP_SDCA_INTMASK1,
-				SDW_SCP_SDCA_INTMASK_SDCA_0);
-			sdw_write_no_pm(rt712->slave, SDW_SCP_SDCA_INTMASK2,
-				SDW_SCP_SDCA_INTMASK_SDCA_8);
+		scoped_guard(mutex, &rt712->disable_irq_lock) {
+			if (READ_ONCE(rt712->hs_jack)) {
+				/*
+				 * Due to the SCP_SDCA_INTMASK will be cleared by any
+				 * reset, and then if the device attached again, we will
+				 * need to set the setting back. It could avoid losing the
+				 * jack detection interrupt. This also could sync with the
+				 * cache value as the rt712_sdca_jack_init set.
+				 */
+				sdw_write_no_pm(rt712->slave, SDW_SCP_SDCA_INTMASK1,
+					SDW_SCP_SDCA_INTMASK_SDCA_0);
+				sdw_write_no_pm(rt712->slave, SDW_SCP_SDCA_INTMASK2,
+					SDW_SCP_SDCA_INTMASK_SDCA_8);
+			}
 		}
 	}
 
@@ -345,15 +348,21 @@ static int rt712_sdca_interrupt_callback(struct sdw_slave *slave,
 			"%s scp_sdca_stat1=0x%x, scp_sdca_stat2=0x%x\n", __func__,
 			rt712->scp_sdca_stat1, rt712->scp_sdca_stat2);
 
-	if (status->sdca_cascade && !rt712->disable_irq)
+	if (status->sdca_cascade && READ_ONCE(rt712->hs_jack) &&
+	    !rt712->disable_irq)
 		mod_delayed_work(system_power_efficient_wq,
 			&rt712->jack_detect_work, msecs_to_jiffies(30));
 
+	if (!READ_ONCE(rt712->hs_jack))
+		rt712_sdca_clear_jack_state(rt712);
+
 	mutex_unlock(&rt712->disable_irq_lock);
 
 	return 0;
 
 io_error:
+	if (!READ_ONCE(rt712->hs_jack))
+		rt712_sdca_clear_jack_state(rt712);
 	mutex_unlock(&rt712->disable_irq_lock);
 	pr_err_ratelimited("IO error in %s, ret %d\n", __func__, ret);
 	return ret;
@@ -388,12 +397,6 @@ static void rt712_sdca_sdw_remove(struct sdw_slave *slave)
 
 	cancel_delayed_work_sync(&rt712->jack_detect_work);
 	cancel_delayed_work_sync(&rt712->jack_btn_check_work);
-
-	pm_runtime_disable(&slave->dev);
-
-	mutex_destroy(&rt712->calibrate_mutex);
-	mutex_destroy(&rt712->disable_irq_lock);
-	mutex_destroy(&rt712->gc_lock);
 }
 
 static const struct sdw_device_id rt712_sdca_id[] = {
@@ -465,10 +468,12 @@ static int rt712_sdca_dev_resume(struct device *dev)
 	if (!slave->unattach_request) {
 		scoped_guard(mutex, &rt712->disable_irq_lock) {
 			if (rt712->disable_irq) {
-				sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK1,
-						SDW_SCP_SDCA_INTMASK_SDCA_0);
-				sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK2,
-						SDW_SCP_SDCA_INTMASK_SDCA_8);
+				if (READ_ONCE(rt712->hs_jack)) {
+					sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK1,
+							SDW_SCP_SDCA_INTMASK_SDCA_0);
+					sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK2,
+							SDW_SCP_SDCA_INTMASK_SDCA_8);
+				}
 				rt712->disable_irq = false;
 			}
 		}
diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
index d2ca67390b04..5f980eba2e52 100644
--- a/sound/soc/codecs/rt712-sdca.c
+++ b/sound/soc/codecs/rt712-sdca.c
@@ -236,7 +236,6 @@ static void rt712_sdca_gpio_init(struct rt712_sdca_priv *rt712)
 {
 	int ret;
 
-	mutex_init(&rt712->gc_lock);
 	rt712->gpio_chip = rt712_sdca_template_chip;
 	rt712->gpio_chip.parent = &rt712->slave->dev;
 	rt712->gpio_chip.fwnode = dev_fwnode(&rt712->slave->dev);
@@ -470,9 +469,13 @@ static void rt712_sdca_jack_detect_handler(struct work_struct *work)
 {
 	struct rt712_sdca_priv *rt712 =
 		container_of(work, struct rt712_sdca_priv, jack_detect_work.work);
+	struct snd_soc_jack *hs_jack;
 	int btn_type = 0, ret;
 
-	if (!rt712->hs_jack)
+	guard(mutex)(&rt712->disable_irq_lock);
+
+	hs_jack = READ_ONCE(rt712->hs_jack);
+	if (!hs_jack)
 		return;
 
 	if (!rt712->component->card || !rt712->component->card->instantiated)
@@ -496,7 +499,7 @@ static void rt712_sdca_jack_detect_handler(struct work_struct *work)
 			mask |= SND_JACK_BTN_0 | SND_JACK_BTN_1 |
 				SND_JACK_BTN_2 | SND_JACK_BTN_3;
 
-		snd_soc_jack_report(rt712->hs_jack, rt712->jack_type, mask);
+		snd_soc_jack_report(hs_jack, rt712->jack_type, mask);
 		return;
 	}
 
@@ -511,20 +514,22 @@ static void rt712_sdca_jack_detect_handler(struct work_struct *work)
 		"in %s, scp_sdca_stat1=0x%x, scp_sdca_stat2=0x%x\n", __func__,
 		rt712->scp_sdca_stat1, rt712->scp_sdca_stat2);
 
-	snd_soc_jack_report(rt712->hs_jack, rt712->jack_type | btn_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
+	snd_soc_jack_report(hs_jack, rt712->jack_type | btn_type,
+			    SND_JACK_HEADSET |
+			    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+			    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 	if (btn_type) {
 		/* button released */
-		snd_soc_jack_report(rt712->hs_jack, rt712->jack_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
-
-		mod_delayed_work(system_power_efficient_wq,
-			&rt712->jack_btn_check_work, msecs_to_jiffies(200));
+		snd_soc_jack_report(hs_jack, rt712->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
+
+		if (READ_ONCE(rt712->hs_jack) && rt712->component->card &&
+		    rt712->component->card->instantiated)
+			mod_delayed_work(system_power_efficient_wq,
+				&rt712->jack_btn_check_work, msecs_to_jiffies(200));
 	}
 }
 
@@ -532,10 +537,20 @@ static void rt712_sdca_btn_check_handler(struct work_struct *work)
 {
 	struct rt712_sdca_priv *rt712 =
 		container_of(work, struct rt712_sdca_priv, jack_btn_check_work.work);
+	struct snd_soc_jack *hs_jack;
 	int btn_type = 0, ret, idx;
 	unsigned int det_mode, offset, val;
 	unsigned char buf[3];
 
+	guard(mutex)(&rt712->disable_irq_lock);
+
+	hs_jack = READ_ONCE(rt712->hs_jack);
+	if (!hs_jack)
+		return;
+
+	if (!rt712->component->card || !rt712->component->card->instantiated)
+		return;
+
 	ret = regmap_read(rt712->regmap,
 		SDW_SDCA_CTL(FUNC_NUM_JACK_CODEC, RT712_SDCA_ENT_GE49, RT712_SDCA_CTL_DETECTED_MODE, 0),
 		&det_mode);
@@ -598,20 +613,22 @@ static void rt712_sdca_btn_check_handler(struct work_struct *work)
 	}
 
 	dev_dbg(&rt712->slave->dev, "%s, btn_type=0x%x\n",	__func__, btn_type);
-	snd_soc_jack_report(rt712->hs_jack, rt712->jack_type | btn_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
+	snd_soc_jack_report(hs_jack, rt712->jack_type | btn_type,
+			    SND_JACK_HEADSET |
+			    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+			    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 	if (btn_type) {
 		/* button released */
-		snd_soc_jack_report(rt712->hs_jack, rt712->jack_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
-
-		mod_delayed_work(system_power_efficient_wq,
-			&rt712->jack_btn_check_work, msecs_to_jiffies(200));
+		snd_soc_jack_report(hs_jack, rt712->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
+
+		if (READ_ONCE(rt712->hs_jack) && rt712->component->card &&
+		    rt712->component->card->instantiated)
+			mod_delayed_work(system_power_efficient_wq,
+				&rt712->jack_btn_check_work, msecs_to_jiffies(200));
 	}
 
 	return;
@@ -623,8 +640,12 @@ static void rt712_sdca_btn_check_handler(struct work_struct *work)
 static void rt712_sdca_jack_init(struct rt712_sdca_priv *rt712)
 {
 	guard(mutex)(&rt712->calibrate_mutex);
+	guard(mutex)(&rt712->disable_irq_lock);
+
+	if (READ_ONCE(rt712->hs_jack)) {
+		/* Return any stale HIDTX ownership left while no card was bound. */
+		rt712_sdca_button_detect(rt712);
 
-	if (rt712->hs_jack) {
 		/* Enable HID1 event & set button RTC mode */
 		rt712_sdca_index_write(rt712, RT712_VENDOR_HDA_CTL,
 			RT712_UMP_HID_CTL5, 0xfff0);
@@ -667,6 +688,17 @@ static void rt712_sdca_jack_init(struct rt712_sdca_priv *rt712)
 		rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
 			RT712_GE_RELATED_CTL1, 0x0c00, 0x0000);
 
+		/* disable SDCA jack and button interrupts */
+		sdw_update_no_pm(rt712->slave, SDW_SCP_SDCA_INTMASK1,
+			SDW_SCP_SDCA_INTMASK_SDCA_0, 0);
+		sdw_update_no_pm(rt712->slave, SDW_SCP_SDCA_INTMASK2,
+			SDW_SCP_SDCA_INTMASK_SDCA_8, 0);
+
+		rt712_sdca_clear_jack_state(rt712);
+
+		/* Return any pending HIDTX ownership to the device. */
+		rt712_sdca_button_detect(rt712);
+
 		dev_dbg(&rt712->slave->dev, "in %s disable\n", __func__);
 	}
 }
@@ -677,10 +709,21 @@ static int rt712_sdca_set_jack_detect(struct snd_soc_component *component,
 	struct rt712_sdca_priv *rt712 = snd_soc_component_get_drvdata(component);
 	int ret;
 
-	rt712->hs_jack = hs_jack;
+	scoped_guard(mutex, &rt712->disable_irq_lock) {
+		WRITE_ONCE(rt712->hs_jack, hs_jack);
+		if (!hs_jack)
+			rt712_sdca_clear_jack_state(rt712);
+	}
+	if (!hs_jack) {
+		cancel_delayed_work_sync(&rt712->jack_detect_work);
+		cancel_delayed_work_sync(&rt712->jack_btn_check_work);
+		scoped_guard(mutex, &rt712->disable_irq_lock)
+			rt712_sdca_clear_jack_state(rt712);
+	}
 
-	if (!rt712->first_hw_init)
-		return 0;
+	scoped_guard(mutex, &rt712->disable_irq_lock)
+		if (!rt712->first_hw_init)
+			return 0;
 
 	ret = pm_runtime_resume_and_get(component->dev);
 	if (ret < 0) {
@@ -701,6 +744,17 @@ static int rt712_sdca_set_jack_detect(struct snd_soc_component *component,
 	return 0;
 }
 
+/*
+ * The jack belongs to the card but this component can outlive it: the card is
+ * torn down when any of its component drivers is unbound. Drop the card-owned
+ * jack pointer and drain the delayed jack work before the card, its DAPM
+ * context and the snd_jack it owns are freed.
+ */
+static void rt712_sdca_component_remove(struct snd_soc_component *component)
+{
+	rt712_sdca_set_jack_detect(component, NULL, NULL);
+}
+
 /* For SDCA control DAC/ADC Gain */
 static int rt712_sdca_set_gain_put(struct snd_kcontrol *kcontrol,
 		struct snd_ctl_elem_value *ucontrol)
@@ -1623,6 +1677,7 @@ static int rt712_sdca_dmic_probe(struct snd_soc_component *component)
 
 static const struct snd_soc_component_driver soc_sdca_dev_rt712 = {
 	.probe = rt712_sdca_probe,
+	.remove = rt712_sdca_component_remove,
 	.controls = rt712_sdca_controls,
 	.num_controls = ARRAY_SIZE(rt712_sdca_controls),
 	.dapm_widgets = rt712_sdca_dapm_widgets,
@@ -1631,6 +1686,7 @@ static const struct snd_soc_component_driver soc_sdca_dev_rt712 = {
 	.num_dapm_routes = ARRAY_SIZE(rt712_sdca_audio_map),
 	.set_jack = rt712_sdca_set_jack_detect,
 	.endianness = 1,
+	.jack_cleanup_on_unbind = 1,
 };
 
 static const struct snd_soc_component_driver soc_sdca_dev_rt712_dmic = {
@@ -1865,8 +1921,15 @@ int rt712_sdca_init(struct device *dev, struct regmap *regmap,
 	regcache_cache_only(rt712->regmap, true);
 	regcache_cache_only(rt712->mbq_regmap, true);
 
-	mutex_init(&rt712->calibrate_mutex);
-	mutex_init(&rt712->disable_irq_lock);
+	ret = devm_mutex_init(dev, &rt712->calibrate_mutex);
+	if (ret)
+		return ret;
+	ret = devm_mutex_init(dev, &rt712->disable_irq_lock);
+	if (ret)
+		return ret;
+	ret = devm_mutex_init(dev, &rt712->gc_lock);
+	if (ret)
+		return ret;
 
 	INIT_DELAYED_WORK(&rt712->jack_detect_work, rt712_sdca_jack_detect_handler);
 	INIT_DELAYED_WORK(&rt712->jack_btn_check_work, rt712_sdca_btn_check_handler);
@@ -1892,6 +1955,17 @@ int rt712_sdca_init(struct device *dev, struct regmap *regmap,
 	/* JD source uses JD1 in default */
 	rt712->jd_src = RT712_JD1;
 
+	/* set autosuspend parameters */
+	pm_runtime_set_autosuspend_delay(dev, 3000);
+	pm_runtime_use_autosuspend(dev);
+
+	/* make sure the device does not suspend immediately */
+	pm_runtime_mark_last_busy(dev);
+
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		return ret;
+
 	if (slave->id.part_id != RT712_PART_ID_713)
 		ret =  devm_snd_soc_register_component(dev,
 				&soc_sdca_dev_rt712, rt712_sdca_dai, ARRAY_SIZE(rt712_sdca_dai));
@@ -1912,15 +1986,6 @@ int rt712_sdca_init(struct device *dev, struct regmap *regmap,
 		rt712->dmic_function_found = true;
 	}
 
-	/* set autosuspend parameters */
-	pm_runtime_set_autosuspend_delay(dev, 3000);
-	pm_runtime_use_autosuspend(dev);
-
-	/* make sure the device does not suspend immediately */
-	pm_runtime_mark_last_busy(dev);
-
-	pm_runtime_enable(dev);
-
 	/* important note: the device is NOT tagged as 'active' and will remain
 	 * 'suspended' until the hardware is enumerated/initialized. This is required
 	 * to make sure the ASoC framework use of pm_runtime_get_sync() does not silently
@@ -2079,6 +2144,8 @@ static void rt712_sdca_reset(struct rt712_sdca_priv *rt712)
 int rt712_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 {
 	struct rt712_sdca_priv *rt712 = dev_get_drvdata(dev);
+	bool first_hw_init = rt712->first_hw_init;
+	bool init_jack;
 	unsigned int val;
 	struct sdw_slave_prop *prop = &slave->prop;
 
@@ -2089,7 +2156,7 @@ int rt712_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 
 	regcache_cache_only(rt712->regmap, false);
 	regcache_cache_only(rt712->mbq_regmap, false);
-	if (rt712->first_hw_init) {
+	if (first_hw_init) {
 		regcache_cache_bypass(rt712->regmap, true);
 		regcache_cache_bypass(rt712->mbq_regmap, true);
 	} else {
@@ -2103,7 +2170,7 @@ int rt712_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 
 	pm_runtime_get_noresume(&slave->dev);
 
-	if (!rt712->first_hw_init)
+	if (!first_hw_init)
 		rt712_sdca_reset(rt712);
 
 	rt712_sdca_index_read(rt712, RT712_VENDOR_REG, RT712_JD_PRODUCT_NUM, &val);
@@ -2129,22 +2196,26 @@ int rt712_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 		rt712_sdca_vb_io_init(rt712);
 	}
 
+	scoped_guard(mutex, &rt712->disable_irq_lock) {
+		rt712->first_hw_init = true;
+		init_jack = READ_ONCE(rt712->hs_jack);
+	}
+
 	/*
 	 * if set_jack callback occurred early than io_init,
 	 * we set up the jack detection function now
 	 */
-	if (rt712->hs_jack && (!rt712->first_hw_init))
+	if (init_jack)
 		rt712_sdca_jack_init(rt712);
 
 	rt712_sdca_index_write(rt712, RT712_VENDOR_REG, RT712_SW_CONFIG1, 0x0001);
 
-	if (rt712->first_hw_init) {
+	if (first_hw_init) {
 		regcache_cache_bypass(rt712->regmap, false);
 		regcache_mark_dirty(rt712->regmap);
 		regcache_cache_bypass(rt712->mbq_regmap, false);
 		regcache_mark_dirty(rt712->mbq_regmap);
-	} else
-		rt712->first_hw_init = true;
+	}
 
 	/* Mark Slave initialization complete */
 	rt712->hw_init = true;
diff --git a/sound/soc/codecs/rt712-sdca.h b/sound/soc/codecs/rt712-sdca.h
index 80c50bf2dc90..57e4cb6f31de 100644
--- a/sound/soc/codecs/rt712-sdca.h
+++ b/sound/soc/codecs/rt712-sdca.h
@@ -50,6 +50,13 @@ struct  rt712_sdca_priv {
 	struct mutex gc_lock;
 };
 
+static inline void rt712_sdca_clear_jack_state(struct rt712_sdca_priv *rt712)
+{
+	rt712->jack_type = 0;
+	rt712->scp_sdca_stat1 = 0;
+	rt712->scp_sdca_stat2 = 0;
+}
+
 struct rt712_dmic_kctrl_priv {
 	unsigned int reg_base;
 	unsigned int count;
-- 
2.98.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336898;
	b=w4KCNvWOvguLN9QM79GbpQjlxZxuuy9d8OztJfQC3yMcsk+dQY5yn/CRtKKvHAPtVL25
	 y4x7qP5vIT1I/8NE7lHzp0Y/zIOsA9Hre+I4v0DFDDWYmTntG32j6oIqcSgAx+d8ffWN/
	 wUIh+OMtDzw4XNlIJT0oisNT44QHgPXtTrAMdCpAFjqFAa9N+f574lY4i71VYhQvFaiFK
	 SDxFSdocz3iyhLw4yZUiHwSET8fG0+tSWhGBtTZDo3/VEp7YnDa1nJofsqQ77mwDvggKB
	 P6ZvXb65eeE/lBgL4ud70EU3n3Z2s27rB6zFCcBaslsGRJw881xTO2hQax+Ii6agcLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Scx4EzQE7iUJyvxhGLSwOHJuuy1/1i4HKgHf69Ootmc=;
	b=phPSK/GoruWCCN/gy4xtI7bl4oV7DV+/lz71EBWOh+auTppqr2VMtxJPvOepKltc3igp
	 Lm6rtm+EleD1fbhuXuB3v/6qJ5rkH1b9Y5wv9bf9Bg49Hs+a/t6kl76q25cOH9KIcTb2O
	 oNuD5qghgqogS5SJlEI0zadd/VPVyt12lAhD3GOHbzjdeGgcDFx3lGm1WYi9aFi5iHnPy
	 RqcF9xGNdQjaMHunkz5z+UFXBRXKI4ed0G9absOSwdOwBd6+6Cw4AZLPF576FuzL2x7zX
	 MMnsQ6cLJI9HopDtXlJP7p4fN8QqyB24l7leK5+5CmkYUQCiTRMmIB2zlN061R9rQXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bL2L6vcK;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF47606A31F
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 02:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bL2L6vcK
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38adaf3b69aso4552922eec.0
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 18:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798336898; x=1798941698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Scx4EzQE7iUJyvxhGLSwOHJuuy1/1i4HKgHf69Ootmc=;
        b=bL2L6vcKil0U1xBcGf0XeJPyHXDxdFKd0r9GBKNYRFL6u3yD1GlFlF6nM8QX0/0keH
         EW3FXlKVxIqVw8pSVcYVTf+zAlkyjbdHvScCJyKU4VJJ4uZrfHM0BxLv+Pqpe7uO/el6
         ezKV8YTeSNY/k9AX6PJBrfwuBvPS2BPA2uRhCcDbESiqnDBZReIv8SsH4cd627zU7cfJ
         rqxfQl9N3xFc5ivtv4mpgRcIhaXhCPT8ADkQtc4dqiPZzNAGkVXZPA0Bp4Cxan+0PZrz
         S7R/R1KmRKShFdd7s3qCyh0W2W44Voo4x+jvPd8MqTNUUP76n7iHt7rtYfBQGjqhwvvK
         neOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798336898; x=1798941698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Scx4EzQE7iUJyvxhGLSwOHJuuy1/1i4HKgHf69Ootmc=;
        b=Up8g4ThpDG4LAXy/FYkQfIX6VXySMH8MeA/WS8ZIayK75dJPp531BgSFDk0QcXdYD2
         Blbc7jX/zXMq/oeBUBwEGmG131rYJk5OnF+9kH3UJ/t2ZAdK7K8PADJvhKQhYhklSBfS
         sgJHRHFobFEt1NaKW9eLXqxtnm4hYN86J4Qg95oaCqlKUkoKQ2d6EnFb+0GSy+Pu4FEp
         SxA/aQ0FKFderNNN2+aeDF2OVReflWBEvxBG23N+ETCCT7lvMgTJF896cUCJlwY+KdP7
         q2GkDMAJxvZoe75Nxk2U23f7Y4X5+V0gC+w3GF3h8K588KvmBW7BcfkSKKAadh35Pn6z
         XwOw==
X-Forwarded-Encrypted: i=1; AL+hErG7zBHS8x0WZJ/E2sBiAB4pHKfDjvZHT9/hSSFGyZ0+BEHw6ZCsxtz0Ebsk1v+I+h/uhvyg1JA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFXVMXstdQn3jxu50EtuerNokpYU7jXtusredvXG9M4/upqh8l
	Trl8SN7tHv6FLyPw+ELbqCcadOUZiQw+V+8TpWPt1xmbyMlzkYLtsrbvEbd0Nbbb
X-Gm-Gg: AZFdTZcmNAlmsm0+EhoCn2c1YQPtfY2HfAV5xTMWmNJ5F6Fhe9xV78PsrzP7VEPka7D
	JNijkr8FOv67aN8Nlx663/CEZeN3pX8b1YrSAq0pJXaxfY/hmp/fjK0GzC9G5T1U9UNWinz0ODL
	bI+RXYRW7VM+EF7ZqPofWxzmMzC079uLG296A+IrGmrwaFXf23E5a3DLUHlSQ9RDkX8SCq8+cqU
	t1U/A6rnmTijP1eL0U/atamIznFkXuw5zUX0tKM4Hryxometq3dfXjxZL8fqCZatLMd8D6rbgTZ
	mByspIWzLGCpUCkwNRbc4rGu3l0ZcjQWCr/pzWqGNFbbR5EDJhvaHDGLTGJ8vPGKj8Crkzlg1Fj
	dovZmMN24JaS5sswQYVxBik9le2+r/s8xQuSl6aM6sXrrJuHA3vXZ6YYulWbxgibxAaQaqBw6Y5
	BGtF+y/I34OQo3I8r7/C3YanWIm1CpglEM1Q88Epy3u8Q06ktq+Nq3GOsas/+RYNuNnCH9ZjXFS
	Fdy5xtnNcAlyPZeQVgl2s03Iaksj1q9IfW12em2cMDKfx8PvDlfs4uuC0KhxWyr2GGvom+/iP+G
	GO6Z2Qt+WCy6mtD9wP5jezw7D/7wVt5Gea3CCpWYLelzk9bDSr6T157vdY6w+f/xqbdNDUP6EG7
	0o96beiKjYUZC9h4B
X-Received: by 2002:a05:7300:7312:b0:385:fa10:ee3d with SMTP id 5a478bee46e88-38b182e1c5fmr21532000eec.19.1798336897562;
        Sat, 26 Dec 2026 18:01:37 -0800 (PST)
Received: from Gris-Laptop (gia.grisge.info. [67.230.185.89])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm90969340eec.24.2026.12.26.18.01.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:01:37 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Gris Ge <cnfourt@gmail.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 5/5] ASoC: rt722-sdca: clear jack on card teardown
Date: Sun, 27 Dec 2026 10:01:04 +0800
Message-ID: <20261227020107.258375-6-cnfourt@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227020107.258375-1-cnfourt@gmail.com>
References: <20261227020107.258375-1-cnfourt@gmail.com>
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

The machine card owns `ctx->sdw_headset`. rt722-sdca can stay bound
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
from the rt722-sdca `set_jack(NULL)` path, which card teardown invokes
before disconnecting the card. Call that path from the component
`.remove` callback as a fallback, serialize the `hs_jack` update against
the interrupt callback, check card instantiation in the button polling
work, and do not re-arm jack work once the jack is gone. Release any
stale HIDTX ownership on rebind as well.

Use `devm_mutex_init()` for the codec mutexes so they remain valid
until after the component `.remove` callback runs; the SoundWire
driver's `.remove` callback executes before the devm component release.

Fixes: 7f5d6036ca00 ("ASoC: rt722-sdca: Add RT722 SDCA driver")
Cc: stable@vger.kernel.org
Signed-off-by: Gris Ge <cnfourt@gmail.com>
---
 sound/soc/codecs/rt722-sdca-sdw.c |  14 ++--
 sound/soc/codecs/rt722-sdca.c     | 110 ++++++++++++++++++++++--------
 2 files changed, 90 insertions(+), 34 deletions(-)

diff --git a/sound/soc/codecs/rt722-sdca-sdw.c b/sound/soc/codecs/rt722-sdca-sdw.c
index 5218025fb6ea..699bca4f7d76 100644
--- a/sound/soc/codecs/rt722-sdca-sdw.c
+++ b/sound/soc/codecs/rt722-sdca-sdw.c
@@ -259,7 +259,7 @@ static int rt722_sdca_update_status(struct sdw_slave *slave,
 		rt722->hw_init = false;
 
 	if (status == SDW_SLAVE_ATTACHED) {
-		if (rt722->hs_jack) {
+		if (READ_ONCE(rt722->hs_jack)) {
 		/*
 		 * Due to the SCP_SDCA_INTMASK will be cleared by any reset, and then
 		 * if the device attached again, we will need to set the setting back.
@@ -438,10 +438,17 @@ static int rt722_sdca_interrupt_callback(struct sdw_slave *slave,
 			"%s scp_sdca_stat1=0x%x, scp_sdca_stat2=0x%x\n", __func__,
 			rt722->scp_sdca_stat1, rt722->scp_sdca_stat2);
 
-	if (status->sdca_cascade && !rt722->disable_irq)
+	if (status->sdca_cascade && READ_ONCE(rt722->hs_jack) &&
+	    !rt722->disable_irq)
 		mod_delayed_work(system_power_efficient_wq,
 			&rt722->jack_detect_work, msecs_to_jiffies(280));
 
+	if (!READ_ONCE(rt722->hs_jack)) {
+		rt722->jack_type = 0;
+		rt722->scp_sdca_stat1 = 0;
+		rt722->scp_sdca_stat2 = 0;
+	}
+
 	mutex_unlock(&rt722->disable_irq_lock);
 
 	return 0;
@@ -482,9 +489,6 @@ static void rt722_sdca_sdw_remove(struct sdw_slave *slave)
 
 	if (rt722->first_hw_init)
 		pm_runtime_disable(&slave->dev);
-
-	mutex_destroy(&rt722->calibrate_mutex);
-	mutex_destroy(&rt722->disable_irq_lock);
 }
 
 static const struct sdw_device_id rt722_sdca_id[] = {
diff --git a/sound/soc/codecs/rt722-sdca.c b/sound/soc/codecs/rt722-sdca.c
index 40942779aadc..5811ff9c1610 100644
--- a/sound/soc/codecs/rt722-sdca.c
+++ b/sound/soc/codecs/rt722-sdca.c
@@ -255,9 +255,10 @@ static void rt722_sdca_jack_detect_handler(struct work_struct *work)
 {
 	struct rt722_sdca_priv *rt722 =
 		container_of(work, struct rt722_sdca_priv, jack_detect_work.work);
+	struct snd_soc_jack *hs_jack = READ_ONCE(rt722->hs_jack);
 	int btn_type = 0, ret;
 
-	if (!rt722->hs_jack)
+	if (!hs_jack)
 		return;
 
 	if (!rt722->component->card || !rt722->component->card->instantiated)
@@ -281,7 +282,7 @@ static void rt722_sdca_jack_detect_handler(struct work_struct *work)
 			mask |= SND_JACK_BTN_0 | SND_JACK_BTN_1 |
 				SND_JACK_BTN_2 | SND_JACK_BTN_3;
 
-		snd_soc_jack_report(rt722->hs_jack, rt722->jack_type, mask);
+		snd_soc_jack_report(hs_jack, rt722->jack_type, mask);
 		return;
 	}
 
@@ -296,20 +297,22 @@ static void rt722_sdca_jack_detect_handler(struct work_struct *work)
 		"in %s, scp_sdca_stat1=0x%x, scp_sdca_stat2=0x%x\n", __func__,
 		rt722->scp_sdca_stat1, rt722->scp_sdca_stat2);
 
-	snd_soc_jack_report(rt722->hs_jack, rt722->jack_type | btn_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
+	snd_soc_jack_report(hs_jack, rt722->jack_type | btn_type,
+			    SND_JACK_HEADSET |
+			    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+			    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 	if (btn_type) {
 		/* button released */
-		snd_soc_jack_report(rt722->hs_jack, rt722->jack_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
-
-		mod_delayed_work(system_power_efficient_wq,
-			&rt722->jack_btn_check_work, msecs_to_jiffies(200));
+		snd_soc_jack_report(hs_jack, rt722->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
+
+		if (READ_ONCE(rt722->hs_jack) && rt722->component->card &&
+		    rt722->component->card->instantiated)
+			mod_delayed_work(system_power_efficient_wq,
+				&rt722->jack_btn_check_work, msecs_to_jiffies(200));
 	}
 }
 
@@ -317,10 +320,17 @@ static void rt722_sdca_btn_check_handler(struct work_struct *work)
 {
 	struct rt722_sdca_priv *rt722 =
 		container_of(work, struct rt722_sdca_priv, jack_btn_check_work.work);
+	struct snd_soc_jack *hs_jack = READ_ONCE(rt722->hs_jack);
 	int btn_type = 0, ret, idx;
 	unsigned int det_mode, offset, val;
 	unsigned char buf[3];
 
+	if (!hs_jack)
+		return;
+
+	if (!rt722->component->card || !rt722->component->card->instantiated)
+		return;
+
 	ret = regmap_read(rt722->regmap,
 		SDW_SDCA_CTL(FUNC_NUM_JACK_CODEC, RT722_SDCA_ENT_GE49,
 			RT722_SDCA_CTL_DETECTED_MODE, 0), &det_mode);
@@ -350,20 +360,22 @@ static void rt722_sdca_btn_check_handler(struct work_struct *work)
 		rt722->jack_type = 0;
 
 	dev_dbg(&rt722->slave->dev, "%s, btn_type=0x%x\n",	__func__, btn_type);
-	snd_soc_jack_report(rt722->hs_jack, rt722->jack_type | btn_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
+	snd_soc_jack_report(hs_jack, rt722->jack_type | btn_type,
+			    SND_JACK_HEADSET |
+			    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+			    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 	if (btn_type) {
 		/* button released */
-		snd_soc_jack_report(rt722->hs_jack, rt722->jack_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
-
-		mod_delayed_work(system_power_efficient_wq,
-			&rt722->jack_btn_check_work, msecs_to_jiffies(200));
+		snd_soc_jack_report(hs_jack, rt722->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
+
+		if (READ_ONCE(rt722->hs_jack) && rt722->component->card &&
+		    rt722->component->card->instantiated)
+			mod_delayed_work(system_power_efficient_wq,
+				&rt722->jack_btn_check_work, msecs_to_jiffies(200));
 	}
 
 	return;
@@ -375,7 +387,10 @@ static void rt722_sdca_btn_check_handler(struct work_struct *work)
 static void rt722_sdca_jack_init(struct rt722_sdca_priv *rt722)
 {
 	guard(mutex)(&rt722->calibrate_mutex);
-	if (rt722->hs_jack) {
+	if (READ_ONCE(rt722->hs_jack)) {
+		/* Return any stale HIDTX ownership left while no card was bound. */
+		rt722_sdca_button_detect(rt722);
+
 		/* set SCP_SDCA_IntMask1[0]=1 */
 		sdw_write_no_pm(rt722->slave, SDW_SCP_SDCA_INTMASK1,
 			SDW_SCP_SDCA_INTMASK_SDCA_0);
@@ -396,6 +411,21 @@ static void rt722_sdca_jack_init(struct rt722_sdca_priv *rt722)
 		/* trigger GE interrupt */
 		rt722_sdca_index_update_bits(rt722, RT722_VENDOR_HDA_CTL,
 			RT722_GE_RELATED_CTL2, 0x4000, 0x4000);
+	} else {
+		/* disable SDCA jack and button interrupts */
+		sdw_update_no_pm(rt722->slave, SDW_SCP_SDCA_INTMASK1,
+			SDW_SCP_SDCA_INTMASK_SDCA_0, 0);
+		sdw_update_no_pm(rt722->slave, SDW_SCP_SDCA_INTMASK2,
+			SDW_SCP_SDCA_INTMASK_SDCA_8, 0);
+
+		rt722->jack_type = 0;
+		rt722->scp_sdca_stat1 = 0;
+		rt722->scp_sdca_stat2 = 0;
+
+		/* Return any pending HIDTX ownership to the device. */
+		rt722_sdca_button_detect(rt722);
+
+		dev_dbg(&rt722->slave->dev, "in %s disable\n", __func__);
 	}
 }
 
@@ -405,7 +435,12 @@ static int rt722_sdca_set_jack_detect(struct snd_soc_component *component,
 	struct rt722_sdca_priv *rt722 = snd_soc_component_get_drvdata(component);
 	int ret;
 
-	rt722->hs_jack = hs_jack;
+	scoped_guard(mutex, &rt722->disable_irq_lock)
+		WRITE_ONCE(rt722->hs_jack, hs_jack);
+	if (!hs_jack) {
+		cancel_delayed_work_sync(&rt722->jack_detect_work);
+		cancel_delayed_work_sync(&rt722->jack_btn_check_work);
+	}
 
 	ret = pm_runtime_resume_and_get(component->dev);
 	if (ret < 0) {
@@ -425,6 +460,17 @@ static int rt722_sdca_set_jack_detect(struct snd_soc_component *component,
 	return 0;
 }
 
+/*
+ * The jack belongs to the card but this component can outlive it: the card is
+ * torn down when any of its component drivers is unbound. Drop the card-owned
+ * jack pointer and drain the delayed jack work before the card, its DAPM
+ * context and the snd_jack it owns are freed.
+ */
+static void rt722_sdca_component_remove(struct snd_soc_component *component)
+{
+	rt722_sdca_set_jack_detect(component, NULL, NULL);
+}
+
 static int rt722_cae_load(struct rt722_sdca_priv *rt722)
 {
 	struct device *dev = &rt722->slave->dev;
@@ -1500,6 +1546,7 @@ static int rt722_sdca_probe(struct snd_soc_component *component)
 
 static const struct snd_soc_component_driver soc_sdca_dev_rt722 = {
 	.probe = rt722_sdca_probe,
+	.remove = rt722_sdca_component_remove,
 	.controls = rt722_sdca_controls,
 	.num_controls = ARRAY_SIZE(rt722_sdca_controls),
 	.dapm_widgets = rt722_sdca_dapm_widgets,
@@ -1704,6 +1751,7 @@ int rt722_sdca_init(struct device *dev, struct regmap *regmap, struct sdw_slave
 {
 	const struct dmi_system_id *dmi_id;
 	struct rt722_sdca_priv *rt722;
+	int ret;
 
 	rt722 = devm_kzalloc_obj(dev, *rt722);
 	if (!rt722)
@@ -1715,8 +1763,12 @@ int rt722_sdca_init(struct device *dev, struct regmap *regmap, struct sdw_slave
 
 	regcache_cache_only(rt722->regmap, true);
 
-	mutex_init(&rt722->calibrate_mutex);
-	mutex_init(&rt722->disable_irq_lock);
+	ret = devm_mutex_init(dev, &rt722->calibrate_mutex);
+	if (ret)
+		return ret;
+	ret = devm_mutex_init(dev, &rt722->disable_irq_lock);
+	if (ret)
+		return ret;
 
 	INIT_DELAYED_WORK(&rt722->jack_detect_work, rt722_sdca_jack_detect_handler);
 	INIT_DELAYED_WORK(&rt722->jack_btn_check_work, rt722_sdca_btn_check_handler);
@@ -2019,7 +2071,7 @@ int rt722_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 	rt722_sdca_amp_preset(rt722);
 	rt722_sdca_jack_preset(rt722);
 
-	if (rt722->hs_jack && (!rt722->first_hw_init))
+	if (READ_ONCE(rt722->hs_jack) && !rt722->first_hw_init)
 		rt722_sdca_jack_init(rt722);
 
 	if (rt722->first_hw_init) {
-- 
2.98.0


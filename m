Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610301;
	b=b40PDte95HWXTvyZYOHTgsTDfMbV+HUL30YfOZ7fOjAbRYbZwdzhJqwrlhVticvGVtLu
	 ucTLXJkAeAxrVMhydnshAvkKGxe5cq8+sDmlvD39MuWm2L7EoipC7dZloQOALLw5mvfpX
	 I5VePnkWFD1SCOHlZ+RxRE4iF40MWaYT7gapE4YwePMhadKkXqXnh+Mao1CGtEFpTcyeX
	 RIhW0tlggt4cYaIMdyPgWEmvrb7AqHA1nK2szoowJvbqhgiBvySLosIl2k+6zD/VnwDfv
	 /ymtrGTMuR0jJHNgf3S8KG3cr+tvnc9g12LUuRgP38sK08CaXrNT0ea0o6/hAjzaldg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=poMRA+f+8z+L+gwpHMslvn36KyMnrl0do7kgwTUvzeM=;
	b=vFg1tBfOJp4yY9Ywk8ZhTCFt3vu8161e5+YDZUNHmEA7uT5Cf1+zGTa9p6U3lxSQK1eh
	 dWFiBp5O+IQKK7f3azeKJ4XZYRHgULlPTTqelBKD450bXCcFq2PyGvd6IsYu71mhiQNQy
	 sLfrJL1IQfDk/SPqgzQRjRF5jwlUeKZ3o3QELGv9TV5Y9S6HdnoANdnVOBeed6d1ZsNnF
	 mSW03dtqLeoS9XoTjDPkipumBraYu++UAxNbibe/MvsaOJwAUApvdhpC3LTVF6H2fB7By
	 xAgRzrddGQIb4/GywXGDVhcmypOCmcDo2Jf3PzO1YzYp1QbY+0H410pJ+0OAl2vmIAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l3kud2UM;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291A5606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 05:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 291A5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l3kud2UM
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1aefd1bf74aso6668805c88.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 21:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798610300; x=1799215100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=poMRA+f+8z+L+gwpHMslvn36KyMnrl0do7kgwTUvzeM=;
        b=l3kud2UM99fPWRItFnjSy+2/RGo3DXFH5Zcn1Nqls4v7Vfi5EVeSYOkLKy+GdX7x+y
         IyvWPmFd5rMur4hehOfV3oG7pHfWJLOQkq+hV5rsm8oliSPgMtO0LYMk2bl1yzHRdeah
         44xn93mdCg8wPReRzrwD4gH5u9xU+7NLaV7u19i/09VbR7oAXgG0lY7I5YpKhDsYR0+C
         2hx5K9bBzSlsZeqsFIAsxVhDxZbwF6IRHGVQCSSdJJn/lf85nMNOrjatiFBpzxBIKM1I
         o5ly7sRHy+kK3wwet6B77ILHxAso5BF7xTj2oLstT95+se2V8PB8GcVut/Ej9m60NaMb
         WcKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798610300; x=1799215100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=poMRA+f+8z+L+gwpHMslvn36KyMnrl0do7kgwTUvzeM=;
        b=QNd6bAtPmjTfoRRsfSsIU0DjINWSMc2sf65s3NGJxAHbsqhf19MiZLy/yn6GlTmCZc
         HWoSKlU8x7O0pRwYEGSnLar7j8F8/aEUfI/cLSUUViwbGY8xgVDVC4n1Gj/Z4UHdg75q
         /ovBPrdXARhyPMzDeIiJm7jOjuS1mxORInAEP83abGXEY08XfENZjABZY8bQe1Uamd0o
         yhSLUV/9zbyGQ8H/uAV1bj6OQPMjB6bxsIhi/ym24k0L/ZMq2POr/lWzJ/LA9qrCRBE+
         epd74s+pLc0hCxYRUNvrREeGMnIfHfVbP96RVEoqZrrWpPJ071jZFMEzmot0CYEr9PGf
         sVgw==
X-Forwarded-Encrypted: i=1; AL+hErHiM2H3FLmvy5PC33GmaupXjRKfLp2Ar3e1MiuclPywukhb9hOKYE7npg95fc7l1cbPO23pGwo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFM3BwpTro7NTykUsFzpItc1VNXBHaMoXZmLZH4dENO9dpmg9c
	Wb8MP7bazwXSMJWz4JulB0YFA9U56PzjA71vtEhRE2/qyPCbbki2aD9S
X-Gm-Gg: AZFdTZez7/BsE88FGhp2AizeOKexytzwhkJKjYhoGzT09lGmTkeT2Sm/SeFTc87/ygd
	LXVgkJlNUhPbKtR47Br1BFlkPP5JHyiuumiVGnxfARXXRZ9TcGZ3zMm5TW9fuYlLOp3AurAuZ7a
	q/CnsQ6cgliI4Is03HTyL/LopjMjiJUrGDVy3i0tvJzNY+utjJb4N/iaQjg4PLf3P2SZVgyDtxk
	t3iy9PI5NG13EdLCWODaiPFOycAIu5n4NI9sulHKcHwvitAZd7vp0/LkWHFKpwEbF5qKUGNWywp
	wwuFkJC/Dt1zJn58crJQOwQ7+NqRETVTjAGkMn95M+PSHyXNK1lq1uSDZimR9BLE9YorItv4Wqv
	prFDksBnBXsB74gGD5+pCmLO/SQsLyX52vKBpxPFHRqvzrNbs+eHxPgh+Q/zAko7h9uAbKUMnKY
	ELwNCtzYfq1xE5kOlddIu8RxbrdaFLvj7GwvQjB8sRhG2iB4+12MDd5ch7sNDnZA+QEBwasS7k1
	aoAZyvM9Sp9vk3ggEndYi/7iaGok6M2QXjpselvuQyhz9DynUaLl7ce5rD+8lsx5Mvrut/S8ghS
	yO2bNCOODSgU94h/V57jmjrNFVCRdH99wr7+4MGZ3mX9uzFlqdRSkMi/Ql/2VmIOEyuC7UBt3+d
	wkwxpg4DVXpxAs6G9T1crvG4z2CvKXEA3dME=
X-Received: by 2002:a05:7022:b149:20b0:1c2:a14d:7ea6 with SMTP id a92af1059eb24-1c8b5f01f37mr26952773c88.6.1798610300028;
        Tue, 29 Dec 2026 21:58:20 -0800 (PST)
Received: from Gris-Laptop.cdoffice.cucloud.cn ([112.193.201.195])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm106907158c88.8.2026.12.29.21.58.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:58:19 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Gris Ge <cnfourt@gmail.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/5] ASoC: rt711-sdca: clear jack on card teardown
Date: Wed, 30 Dec 2026 13:57:55 +0800
Message-ID: <20261230055803.9701-3-cnfourt@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230055803.9701-2-cnfourt@gmail.com>
References: <20261230055803.9701-1-cnfourt@gmail.com>
 <20261230055803.9701-2-cnfourt@gmail.com>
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

The machine card owns `ctx->sdw_headset`. rt711-sdca can stay bound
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
from the rt711-sdca `set_jack(NULL)` path, which card teardown invokes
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

Fixes: 7ad4d237e7c4 ("ASoC: rt711-sdca: Add RT711 SDCA vendor-specific driver")
Cc: stable@vger.kernel.org
Signed-off-by: Gris Ge <cnfourt@gmail.com>
---
 sound/soc/codecs/rt711-sdca-sdw.c |  48 +++++----
 sound/soc/codecs/rt711-sdca.c     | 161 +++++++++++++++++++++---------
 sound/soc/codecs/rt711-sdca.h     |   7 ++
 3 files changed, 150 insertions(+), 66 deletions(-)

diff --git a/sound/soc/codecs/rt711-sdca-sdw.c b/sound/soc/codecs/rt711-sdca-sdw.c
index bb8bd42d31c3..0877da6f6937 100644
--- a/sound/soc/codecs/rt711-sdca-sdw.c
+++ b/sound/soc/codecs/rt711-sdca-sdw.c
@@ -147,17 +147,20 @@ static int rt711_sdca_update_status(struct sdw_slave *slave,
 		rt711->hw_init = false;
 
 	if (status == SDW_SLAVE_ATTACHED) {
-		if (rt711->hs_jack) {
-			/*
-			 * Due to the SCP_SDCA_INTMASK will be cleared by any reset, and then
-			 * if the device attached again, we will need to set the setting back.
-			 * It could avoid losing the jack detection interrupt.
-			 * This also could sync with the cache value as the rt711_sdca_jack_init set.
-			 */
-			sdw_write_no_pm(rt711->slave, SDW_SCP_SDCA_INTMASK1,
-				SDW_SCP_SDCA_INTMASK_SDCA_0);
-			sdw_write_no_pm(rt711->slave, SDW_SCP_SDCA_INTMASK2,
-				SDW_SCP_SDCA_INTMASK_SDCA_8);
+		scoped_guard(mutex, &rt711->disable_irq_lock) {
+			if (READ_ONCE(rt711->hs_jack)) {
+				/*
+				 * Due to the SCP_SDCA_INTMASK will be cleared by any
+				 * reset, and then if the device attached again, we will
+				 * need to set the setting back. It could avoid losing the
+				 * jack detection interrupt. This also could sync with the
+				 * cache value as the rt711_sdca_jack_init set.
+				 */
+				sdw_write_no_pm(rt711->slave, SDW_SCP_SDCA_INTMASK1,
+					SDW_SCP_SDCA_INTMASK_SDCA_0);
+				sdw_write_no_pm(rt711->slave, SDW_SCP_SDCA_INTMASK2,
+					SDW_SCP_SDCA_INTMASK_SDCA_8);
+			}
 		}
 	}
 
@@ -327,15 +330,21 @@ static int rt711_sdca_interrupt_callback(struct sdw_slave *slave,
 			"%s scp_sdca_stat1=0x%x, scp_sdca_stat2=0x%x\n", __func__,
 			rt711->scp_sdca_stat1, rt711->scp_sdca_stat2);
 
-	if (status->sdca_cascade && !rt711->disable_irq)
+	if (status->sdca_cascade && READ_ONCE(rt711->hs_jack) &&
+	    !rt711->disable_irq)
 		mod_delayed_work(system_power_efficient_wq,
 			&rt711->jack_detect_work, msecs_to_jiffies(30));
 
+	if (!READ_ONCE(rt711->hs_jack))
+		rt711_sdca_clear_jack_state(rt711);
+
 	mutex_unlock(&rt711->disable_irq_lock);
 
 	return 0;
 
 io_error:
+	if (!READ_ONCE(rt711->hs_jack))
+		rt711_sdca_clear_jack_state(rt711);
 	mutex_unlock(&rt711->disable_irq_lock);
 	pr_err_ratelimited("IO error in %s, ret %d\n", __func__, ret);
 	return ret;
@@ -370,11 +379,6 @@ static void rt711_sdca_sdw_remove(struct sdw_slave *slave)
 
 	cancel_delayed_work_sync(&rt711->jack_detect_work);
 	cancel_delayed_work_sync(&rt711->jack_btn_check_work);
-
-	pm_runtime_disable(&slave->dev);
-
-	mutex_destroy(&rt711->calibrate_mutex);
-	mutex_destroy(&rt711->disable_irq_lock);
 }
 
 static const struct sdw_device_id rt711_sdca_id[] = {
@@ -443,10 +447,12 @@ static int rt711_sdca_dev_resume(struct device *dev)
 	if (!slave->unattach_request) {
 		scoped_guard(mutex, &rt711->disable_irq_lock) {
 			if (rt711->disable_irq) {
-				sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK1,
-						SDW_SCP_SDCA_INTMASK_SDCA_0);
-				sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK2,
-						SDW_SCP_SDCA_INTMASK_SDCA_8);
+				if (READ_ONCE(rt711->hs_jack)) {
+					sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK1,
+							SDW_SCP_SDCA_INTMASK_SDCA_0);
+					sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK2,
+							SDW_SCP_SDCA_INTMASK_SDCA_8);
+				}
 				rt711->disable_irq = false;
 			}
 		}
diff --git a/sound/soc/codecs/rt711-sdca.c b/sound/soc/codecs/rt711-sdca.c
index 54a3fd0a4e8d..2801f00a01e1 100644
--- a/sound/soc/codecs/rt711-sdca.c
+++ b/sound/soc/codecs/rt711-sdca.c
@@ -314,12 +314,17 @@ static void rt711_sdca_jack_detect_handler(struct work_struct *work)
 {
 	struct rt711_sdca_priv *rt711 =
 		container_of(work, struct rt711_sdca_priv, jack_detect_work.work);
+	struct snd_soc_jack *hs_jack;
 	int btn_type = 0, ret;
 
-	if (!rt711->hs_jack)
+	guard(mutex)(&rt711->disable_irq_lock);
+
+	hs_jack = READ_ONCE(rt711->hs_jack);
+	if (!hs_jack)
 		return;
 
-	if (!snd_soc_card_is_instantiated(rt711->component->card))
+	if (!rt711->component->card ||
+	    !snd_soc_card_is_instantiated(rt711->component->card))
 		return;
 
 	/* SDW_SCP_SDCA_INT_SDCA_0 is used for jack detection */
@@ -340,7 +345,7 @@ static void rt711_sdca_jack_detect_handler(struct work_struct *work)
 			mask |= SND_JACK_BTN_0 | SND_JACK_BTN_1 |
 				SND_JACK_BTN_2 | SND_JACK_BTN_3;
 
-		snd_soc_jack_report(rt711->hs_jack, rt711->jack_type, mask);
+		snd_soc_jack_report(hs_jack, rt711->jack_type, mask);
 		return;
 	}
 
@@ -355,20 +360,22 @@ static void rt711_sdca_jack_detect_handler(struct work_struct *work)
 		"in %s, scp_sdca_stat1=0x%x, scp_sdca_stat2=0x%x\n", __func__,
 		rt711->scp_sdca_stat1, rt711->scp_sdca_stat2);
 
-	snd_soc_jack_report(rt711->hs_jack, rt711->jack_type | btn_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
+	snd_soc_jack_report(hs_jack, rt711->jack_type | btn_type,
+			    SND_JACK_HEADSET |
+			    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+			    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 	if (btn_type) {
 		/* button released */
-		snd_soc_jack_report(rt711->hs_jack, rt711->jack_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
-
-		mod_delayed_work(system_power_efficient_wq,
-			&rt711->jack_btn_check_work, msecs_to_jiffies(200));
+		snd_soc_jack_report(hs_jack, rt711->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
+
+		if (READ_ONCE(rt711->hs_jack) &&
+		    snd_soc_card_is_instantiated(rt711->component->card))
+			mod_delayed_work(system_power_efficient_wq,
+				&rt711->jack_btn_check_work, msecs_to_jiffies(200));
 	}
 }
 
@@ -376,10 +383,21 @@ static void rt711_sdca_btn_check_handler(struct work_struct *work)
 {
 	struct rt711_sdca_priv *rt711 =
 		container_of(work, struct rt711_sdca_priv, jack_btn_check_work.work);
+	struct snd_soc_jack *hs_jack;
 	int btn_type = 0, ret, idx;
 	unsigned int det_mode, offset, val;
 	unsigned char buf[3];
 
+	guard(mutex)(&rt711->disable_irq_lock);
+
+	hs_jack = READ_ONCE(rt711->hs_jack);
+	if (!hs_jack)
+		return;
+
+	if (!rt711->component->card ||
+	    !snd_soc_card_is_instantiated(rt711->component->card))
+		return;
+
 	ret = regmap_read(rt711->regmap,
 		SDW_SDCA_CTL(FUNC_NUM_JACK_CODEC, RT711_SDCA_ENT_GE49, RT711_SDCA_CTL_DETECTED_MODE, 0),
 		&det_mode);
@@ -441,20 +459,22 @@ static void rt711_sdca_btn_check_handler(struct work_struct *work)
 		rt711->jack_type = 0;
 
 	dev_dbg(&rt711->slave->dev, "%s, btn_type=0x%x\n",	__func__, btn_type);
-	snd_soc_jack_report(rt711->hs_jack, rt711->jack_type | btn_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
+	snd_soc_jack_report(hs_jack, rt711->jack_type | btn_type,
+			    SND_JACK_HEADSET |
+			    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+			    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 	if (btn_type) {
 		/* button released */
-		snd_soc_jack_report(rt711->hs_jack, rt711->jack_type,
-			SND_JACK_HEADSET |
-			SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3);
-
-		mod_delayed_work(system_power_efficient_wq,
-			&rt711->jack_btn_check_work, msecs_to_jiffies(200));
+		snd_soc_jack_report(hs_jack, rt711->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
+
+		if (READ_ONCE(rt711->hs_jack) &&
+		    snd_soc_card_is_instantiated(rt711->component->card))
+			mod_delayed_work(system_power_efficient_wq,
+				&rt711->jack_btn_check_work, msecs_to_jiffies(200));
 	}
 
 	return;
@@ -466,8 +486,12 @@ static void rt711_sdca_btn_check_handler(struct work_struct *work)
 static void rt711_sdca_jack_init(struct rt711_sdca_priv *rt711)
 {
 	guard(mutex)(&rt711->calibrate_mutex);
+	guard(mutex)(&rt711->disable_irq_lock);
+
+	if (READ_ONCE(rt711->hs_jack)) {
+		/* Return any stale HIDTX ownership left while no card was bound. */
+		rt711_sdca_button_detect(rt711);
 
-	if (rt711->hs_jack) {
 		/* Enable HID1 event & set button RTC mode */
 		rt711_sdca_index_update_bits(rt711, RT711_VENDOR_HDA_CTL,
 			RT711_PUSH_BTN_INT_CTL6, 0x80f0, 0x8000);
@@ -528,6 +552,17 @@ static void rt711_sdca_jack_init(struct rt711_sdca_priv *rt711)
 		rt711_sdca_index_update_bits(rt711, RT711_VENDOR_HDA_CTL,
 			RT711_GE_MODE_RELATED_CTL, 0x0c00, 0x0000);
 
+		/* disable SDCA jack and button interrupts */
+		sdw_update_no_pm(rt711->slave, SDW_SCP_SDCA_INTMASK1,
+			SDW_SCP_SDCA_INTMASK_SDCA_0, 0);
+		sdw_update_no_pm(rt711->slave, SDW_SCP_SDCA_INTMASK2,
+			SDW_SCP_SDCA_INTMASK_SDCA_8, 0);
+
+		rt711_sdca_clear_jack_state(rt711);
+
+		/* Return any pending HIDTX ownership to the device. */
+		rt711_sdca_button_detect(rt711);
+
 		dev_dbg(&rt711->slave->dev, "in %s disable\n", __func__);
 	}
 }
@@ -538,11 +573,22 @@ static int rt711_sdca_set_jack_detect(struct snd_soc_component *component,
 	struct rt711_sdca_priv *rt711 = snd_soc_component_get_drvdata(component);
 	int ret;
 
-	rt711->hs_jack = hs_jack;
+	scoped_guard(mutex, &rt711->disable_irq_lock) {
+		WRITE_ONCE(rt711->hs_jack, hs_jack);
+		if (!hs_jack)
+			rt711_sdca_clear_jack_state(rt711);
+	}
+	if (!hs_jack) {
+		cancel_delayed_work_sync(&rt711->jack_detect_work);
+		cancel_delayed_work_sync(&rt711->jack_btn_check_work);
+		scoped_guard(mutex, &rt711->disable_irq_lock)
+			rt711_sdca_clear_jack_state(rt711);
+	}
 
 	/* we can only resume if the device was initialized at least once */
-	if (!rt711->first_hw_init)
-		return 0;
+	scoped_guard(mutex, &rt711->disable_irq_lock)
+		if (!rt711->first_hw_init)
+			return 0;
 
 	ret = pm_runtime_resume_and_get(component->dev);
 	if (ret < 0) {
@@ -563,6 +609,17 @@ static int rt711_sdca_set_jack_detect(struct snd_soc_component *component,
 	return 0;
 }
 
+/*
+ * The jack belongs to the card but this component can outlive it: the card is
+ * torn down when any of its component drivers is unbound. Drop the card-owned
+ * jack pointer and drain the delayed jack work before the card, its DAPM
+ * context and the snd_jack it owns are freed.
+ */
+static void rt711_sdca_component_remove(struct snd_soc_component *component)
+{
+	rt711_sdca_set_jack_detect(component, NULL, NULL);
+}
+
 /* For SDCA control DAC/ADC Gain */
 static int rt711_sdca_set_gain_put(struct snd_kcontrol *kcontrol,
 		struct snd_ctl_elem_value *ucontrol)
@@ -1312,6 +1369,7 @@ static int rt711_sdca_probe(struct snd_soc_component *component)
 
 static const struct snd_soc_component_driver soc_sdca_dev_rt711 = {
 	.probe = rt711_sdca_probe,
+	.remove = rt711_sdca_component_remove,
 	.controls = rt711_sdca_snd_controls,
 	.num_controls = ARRAY_SIZE(rt711_sdca_snd_controls),
 	.dapm_widgets = rt711_sdca_dapm_widgets,
@@ -1320,6 +1378,7 @@ static const struct snd_soc_component_driver soc_sdca_dev_rt711 = {
 	.num_dapm_routes = ARRAY_SIZE(rt711_sdca_audio_map),
 	.set_jack = rt711_sdca_set_jack_detect,
 	.endianness = 1,
+	.jack_cleanup_on_unbind = 1,
 };
 
 static int rt711_sdca_set_sdw_stream(struct snd_soc_dai *dai, void *sdw_stream,
@@ -1497,8 +1556,12 @@ int rt711_sdca_init(struct device *dev, struct regmap *regmap,
 	regcache_cache_only(rt711->regmap, true);
 	regcache_cache_only(rt711->mbq_regmap, true);
 
-	mutex_init(&rt711->calibrate_mutex);
-	mutex_init(&rt711->disable_irq_lock);
+	ret = devm_mutex_init(dev, &rt711->calibrate_mutex);
+	if (ret)
+		return ret;
+	ret = devm_mutex_init(dev, &rt711->disable_irq_lock);
+	if (ret)
+		return ret;
 
 	INIT_DELAYED_WORK(&rt711->jack_detect_work, rt711_sdca_jack_detect_handler);
 	INIT_DELAYED_WORK(&rt711->jack_btn_check_work, rt711_sdca_btn_check_handler);
@@ -1517,14 +1580,6 @@ int rt711_sdca_init(struct device *dev, struct regmap *regmap,
 	/* JD source uses JD2 in default */
 	rt711->jd_src = RT711_JD2;
 
-	ret =  devm_snd_soc_register_component(dev,
-			&soc_sdca_dev_rt711,
-			rt711_sdca_dai,
-			ARRAY_SIZE(rt711_sdca_dai));
-
-	if (ret < 0)
-		return ret;
-
 	/* set autosuspend parameters */
 	pm_runtime_set_autosuspend_delay(dev, 3000);
 	pm_runtime_use_autosuspend(dev);
@@ -1532,7 +1587,17 @@ int rt711_sdca_init(struct device *dev, struct regmap *regmap,
 	/* make sure the device does not suspend immediately */
 	pm_runtime_mark_last_busy(dev);
 
-	pm_runtime_enable(dev);
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		return ret;
+
+	ret = devm_snd_soc_register_component(dev,
+			&soc_sdca_dev_rt711,
+			rt711_sdca_dai,
+			ARRAY_SIZE(rt711_sdca_dai));
+
+	if (ret < 0)
+		return ret;
 
 	/* important note: the device is NOT tagged as 'active' and will remain
 	 * 'suspended' until the hardware is enumerated/initialized. This is required
@@ -1601,6 +1666,8 @@ static void rt711_sdca_vd1_io_init(struct rt711_sdca_priv *rt711)
 int rt711_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 {
 	struct rt711_sdca_priv *rt711 = dev_get_drvdata(dev);
+	bool first_hw_init = rt711->first_hw_init;
+	bool init_jack;
 	int ret = 0;
 	unsigned int val;
 
@@ -1612,7 +1679,7 @@ int rt711_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 	regcache_cache_only(rt711->regmap, false);
 	regcache_cache_only(rt711->mbq_regmap, false);
 
-	if (rt711->first_hw_init) {
+	if (first_hw_init) {
 		regcache_cache_bypass(rt711->regmap, true);
 		regcache_cache_bypass(rt711->mbq_regmap, true);
 	} else {
@@ -1653,20 +1720,24 @@ int rt711_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 	regmap_write(rt711->regmap,
 		SDW_SDCA_CTL(FUNC_NUM_JACK_CODEC, RT711_SDCA_ENT_OT1, RT711_SDCA_CTL_VENDOR_DEF, 0), 0x4);
 
+	scoped_guard(mutex, &rt711->disable_irq_lock) {
+		rt711->first_hw_init = true;
+		init_jack = READ_ONCE(rt711->hs_jack);
+	}
+
 	/*
 	 * if set_jack callback occurred early than io_init,
 	 * we set up the jack detection function now
 	 */
-	if (rt711->hs_jack)
+	if (init_jack)
 		rt711_sdca_jack_init(rt711);
 
-	if (rt711->first_hw_init) {
+	if (first_hw_init) {
 		regcache_cache_bypass(rt711->regmap, false);
 		regcache_mark_dirty(rt711->regmap);
 		regcache_cache_bypass(rt711->mbq_regmap, false);
 		regcache_mark_dirty(rt711->mbq_regmap);
-	} else
-		rt711->first_hw_init = true;
+	}
 
 	/* Mark Slave initialization complete */
 	rt711->hw_init = true;
diff --git a/sound/soc/codecs/rt711-sdca.h b/sound/soc/codecs/rt711-sdca.h
index 710da3bef8bf..e7350afad8c6 100644
--- a/sound/soc/codecs/rt711-sdca.h
+++ b/sound/soc/codecs/rt711-sdca.h
@@ -36,6 +36,13 @@ struct  rt711_sdca_priv {
 	unsigned int ge_mode_override;
 };
 
+static inline void rt711_sdca_clear_jack_state(struct rt711_sdca_priv *rt711)
+{
+	rt711->jack_type = 0;
+	rt711->scp_sdca_stat1 = 0;
+	rt711->scp_sdca_stat2 = 0;
+}
+
 /* NID */
 #define RT711_AUDIO_FUNCTION_GROUP			0x01
 #define RT711_DAC_OUT2					0x03
-- 
2.98.0


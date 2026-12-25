Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163445;
	b=cAzizIBAQ/OvUwGH/OHPxj4nqv5IbF0RwkW9U9xhIaxbFtxl8NbmEYx7Y9GX8nsbidGE
	 GLsVWTlsiqkzvwTVdg7rdrWWjYn8He8VLIqnZdIEGuRUW4YWkKbUm6HZF4xI+6qqNatgv
	 uu1iicU/6bAqUKpZwmaRqthMI9QBop22Nj2VPypJwqLMgEI0FakSPUGmZQWvH4HwOT9L7
	 F72Wqnwlk2sz3SZCgMK7I0ED8hYGDCwj/5x6Qe2LT4ohh89/wjp3nep+PcrT7a8yOEwwi
	 LsZI8GPxHgSGaNmbcdvfaxFu6L1uDB4nxRuCAIZ3Yww0WxfZn7NcJLwSD9yueePO+xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CyhY0vXdxMiPd+0FTd4m4U2o50Kk3ETFig7HHJVQ4Yg=;
	b=IEt8IDa33WKUa3Qc7ZPnUnp4T+hln7lDyr3OQQTXKcfeddjs3gZwdf3Wjk1MrAUE44bK
	 j7V1uJNtig9sJ85tzs/QcX2S+LvIlpywu5Z13QYNRiIGOOsYj12YVYS8t8BetXfN2aQtD
	 hp8hqkT+NAr+1CJ/xuFEs/IH26qdH9dvsj0OmGF/PM8rCNBSV8TkFPPYZMHWwngd3VLD2
	 sCGvCVHv2KEqD96Bic6/PU9wUUONeAJJbt/XiP2yj8iUlNDKqT7OnAyXrmmP4+g70r/Hf
	 tsh9HfPMrVeKD1t/kqdEvx4k/cR3YLy4UVHFVqbzvbWuv4fp28sh5hgLslgHSatt/QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P51qt45n;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE5F606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 01:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BE5F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P51qt45n
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a3a7cb097so6356732eec.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 17:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798163444; x=1798768244; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CyhY0vXdxMiPd+0FTd4m4U2o50Kk3ETFig7HHJVQ4Yg=;
        b=P51qt45nImBdM4m36ja2QkSk8H6L+m+PC+nH7M12FXEMOkAEOArWHyJtCJPiQSPbfp
         bH3ub299/TlsOW6G4NpJDxWLHCJxD+oiVHgOLWjXvUpAeGF+YNcps06snmmReD9FC7LJ
         g+1bNUfmWnz0ueF6KW6JiA8LFhk3zBdMr19raaqE9Sx6IS6cXtO/TCRLsPxIJppHUmZU
         UZ1GrkzqSP8bmgxHPN/tEVnCLdjfQ0dTkcWYZJthDHa+9go5C/h+adPfYH6Jql6KX1Zs
         93cs4gawMy0jH1N+yexf0BO6TbjTwECaqVIIQ7ju6PuZKNqg8NgxP/2TpI6cVKRT2KeD
         kFRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798163444; x=1798768244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CyhY0vXdxMiPd+0FTd4m4U2o50Kk3ETFig7HHJVQ4Yg=;
        b=IOQUrmFDFSrhYEj14eMCOoVYxFh7BUgA82KKjqNsgVXSAThYgtBaqD4i2ksjJidArJ
         DdhmWvHIU7szUH2hj+qi7HykZYUNToF9ByU309NxvQYjZLvrb8ZdxNTxZHWlUBIoibGq
         0wASJdyCA/SSDAOef3mGv6MBx/+5jgyecrBtNwpIdnc65AZ7ohB/kLmrfmh67qpgKzCl
         E8qOCShcP/kZKFEuHwDaHTxANfcasfUMrtNd4Xw9k7NCPppvSKlwAif/35YmsSwz1kHQ
         vvnOkn10F+BGWe4dnjBkymYA7E3m9B+HDqn8yIUJevKw+AQMfmiLGKJsd1yOHwIW8312
         cRig==
X-Forwarded-Encrypted: i=1; AL+hErF64mYmjCw0wFrwQYm3QiLXR/bkcVBKXc/ZVYTRxokNjAY61Ig/7CwTAfvbbMLR60OxYBcI2p0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFP1WVGvUcf90oC/6uEAdxCsqTY5cKRmW1VqjSW02J5GeHH3Iol
	0d9dZaoqR/sA4EtA8zpYa8p970mtl4lQ3tBnK1OaALwPehdZOAMGQiN+
X-Gm-Gg: AZFdTZc07bQuAHjRNfnM2G48U90wXc7qsEowdi9RxROvNDrcBxDTzO3gSd1A64UZHpW
	YBqcN+Z2Cuam8/qtM0gMlaqBca8/TTovxS+2lUflXY3z5v/63ftl9WXiabPuTb9Mymw8+wiv+HB
	+04+tUIpIFVS/c2Aik0LoPxLqlqV6iF/Ar/kK+NMAKgNqI7u5iR16GxTkExZQu/OLUguCPfKmjy
	DJaD1bW8tW2nlEH9MygzMqomef1bGaGWfFsS3URQOz2jROOvbq50MQG9MYfqkTS23tWWrjxVcrp
	Ti4R4BZfDhv68L6lCQP2Cc4CXeAMA86a5A3PffCBgBmbnCh9S4ptMKAWj++E6kqk75KR4bEpR84
	z16VDy9Q5dX5095ftk/ojWzvNkH/TNcEDbLcXj3oZhh00rD4aRgcHVR4mT+hvvWvr8qXufcGcyA
	T8a8RFmmifW3yhZNcVPGpXyO6LEkpdd3J2r5U4jPqelB/pBGHWIIOVS/qkIBa7fa5fGbLfKfaqB
	OR+joUjV5th8evM6VylrtN8kl7L0Kfs67W6w8rmzj/WJIaBsAdXrB55ReZMM3Z4D4dNeR1zV1tO
	Yw/IKCxlm6Ki/elC+ZEPvJQP5+bUeTzFZ4ldzqz2XKhyTy/Snc09/7ousw/iGvcH5tctqL6MSP6
	9c7brhj83/L27XTZ7J9K/67DPAhk11a4lQV4=
X-Received: by 2002:a05:7300:dc05:b0:38a:c38a:aa84 with SMTP id 5a478bee46e88-38b278e3df9mr12535238eec.24.1798163444296;
        Thu, 24 Dec 2026 17:50:44 -0800 (PST)
Received: from Gris-Laptop.cdoffice.cucloud.cn ([112.193.201.195])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm32100390eec.15.2026.12.24.17.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:50:43 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Gris Ge <cnfourt@gmail.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 4/4] ASoC: rt722-sdca: clear jack on card teardown
Date: Fri, 25 Dec 2026 09:49:20 +0800
Message-ID: <20261225014939.58599-5-cnfourt@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225014939.58599-1-cnfourt@gmail.com>
References: <20261225014939.58599-1-cnfourt@gmail.com>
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

Clear the jack and cancel both delayed jack work items from the
rt722-sdca component `.remove` callback, which runs for every card
teardown before the DAPM context and the `snd_card` are freed. Cancel
the work from `set_jack(NULL)` as well, serialize the `hs_jack` update
against the interrupt callback, and do not re-arm the jack work once the
jack is gone.

Use `devm_mutex_init()` for the codec mutexes so they remain valid
until after the component `.remove` callback runs; the SoundWire
driver's `.remove` callback executes before the devm component release.

Fixes: 7f5d6036ca00 ("ASoC: rt722-sdca: Add RT722 SDCA driver")
Cc: stable@vger.kernel.org
Signed-off-by: Gris Ge <cnfourt@gmail.com>
---
 sound/soc/codecs/rt722-sdca-sdw.c |  7 +--
 sound/soc/codecs/rt722-sdca.c     | 78 ++++++++++++++++++++++---------
 2 files changed, 57 insertions(+), 28 deletions(-)

diff --git a/sound/soc/codecs/rt722-sdca-sdw.c b/sound/soc/codecs/rt722-sdca-sdw.c
index 5218025fb6ea..7e958a2f9c73 100644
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
@@ -438,7 +438,7 @@ static int rt722_sdca_interrupt_callback(struct sdw_slave *slave,
 			"%s scp_sdca_stat1=0x%x, scp_sdca_stat2=0x%x\n", __func__,
 			rt722->scp_sdca_stat1, rt722->scp_sdca_stat2);
 
-	if (status->sdca_cascade && !rt722->disable_irq)
+	if (status->sdca_cascade && rt722->hs_jack && !rt722->disable_irq)
 		mod_delayed_work(system_power_efficient_wq,
 			&rt722->jack_detect_work, msecs_to_jiffies(280));
 
@@ -482,9 +482,6 @@ static void rt722_sdca_sdw_remove(struct sdw_slave *slave)
 
 	if (rt722->first_hw_init)
 		pm_runtime_disable(&slave->dev);
-
-	mutex_destroy(&rt722->calibrate_mutex);
-	mutex_destroy(&rt722->disable_irq_lock);
 }
 
 static const struct sdw_device_id rt722_sdca_id[] = {
diff --git a/sound/soc/codecs/rt722-sdca.c b/sound/soc/codecs/rt722-sdca.c
index 40942779aadc..8d9cff277575 100644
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
 
@@ -296,17 +297,17 @@ static void rt722_sdca_jack_detect_handler(struct work_struct *work)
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
+		snd_soc_jack_report(hs_jack, rt722->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 		mod_delayed_work(system_power_efficient_wq,
 			&rt722->jack_btn_check_work, msecs_to_jiffies(200));
@@ -317,10 +318,14 @@ static void rt722_sdca_btn_check_handler(struct work_struct *work)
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
 	ret = regmap_read(rt722->regmap,
 		SDW_SDCA_CTL(FUNC_NUM_JACK_CODEC, RT722_SDCA_ENT_GE49,
 			RT722_SDCA_CTL_DETECTED_MODE, 0), &det_mode);
@@ -350,17 +355,17 @@ static void rt722_sdca_btn_check_handler(struct work_struct *work)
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
+		snd_soc_jack_report(hs_jack, rt722->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 		mod_delayed_work(system_power_efficient_wq,
 			&rt722->jack_btn_check_work, msecs_to_jiffies(200));
@@ -375,7 +380,7 @@ static void rt722_sdca_btn_check_handler(struct work_struct *work)
 static void rt722_sdca_jack_init(struct rt722_sdca_priv *rt722)
 {
 	guard(mutex)(&rt722->calibrate_mutex);
-	if (rt722->hs_jack) {
+	if (READ_ONCE(rt722->hs_jack)) {
 		/* set SCP_SDCA_IntMask1[0]=1 */
 		sdw_write_no_pm(rt722->slave, SDW_SCP_SDCA_INTMASK1,
 			SDW_SCP_SDCA_INTMASK_SDCA_0);
@@ -405,7 +410,12 @@ static int rt722_sdca_set_jack_detect(struct snd_soc_component *component,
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
@@ -425,6 +435,22 @@ static int rt722_sdca_set_jack_detect(struct snd_soc_component *component,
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
+	struct rt722_sdca_priv *rt722 = snd_soc_component_get_drvdata(component);
+
+	scoped_guard(mutex, &rt722->disable_irq_lock)
+		WRITE_ONCE(rt722->hs_jack, NULL);
+	cancel_delayed_work_sync(&rt722->jack_detect_work);
+	cancel_delayed_work_sync(&rt722->jack_btn_check_work);
+}
+
 static int rt722_cae_load(struct rt722_sdca_priv *rt722)
 {
 	struct device *dev = &rt722->slave->dev;
@@ -1500,6 +1526,7 @@ static int rt722_sdca_probe(struct snd_soc_component *component)
 
 static const struct snd_soc_component_driver soc_sdca_dev_rt722 = {
 	.probe = rt722_sdca_probe,
+	.remove = rt722_sdca_component_remove,
 	.controls = rt722_sdca_controls,
 	.num_controls = ARRAY_SIZE(rt722_sdca_controls),
 	.dapm_widgets = rt722_sdca_dapm_widgets,
@@ -1704,6 +1731,7 @@ int rt722_sdca_init(struct device *dev, struct regmap *regmap, struct sdw_slave
 {
 	const struct dmi_system_id *dmi_id;
 	struct rt722_sdca_priv *rt722;
+	int ret;
 
 	rt722 = devm_kzalloc_obj(dev, *rt722);
 	if (!rt722)
@@ -1715,8 +1743,12 @@ int rt722_sdca_init(struct device *dev, struct regmap *regmap, struct sdw_slave
 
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
@@ -2019,7 +2051,7 @@ int rt722_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 	rt722_sdca_amp_preset(rt722);
 	rt722_sdca_jack_preset(rt722);
 
-	if (rt722->hs_jack && (!rt722->first_hw_init))
+	if (READ_ONCE(rt722->hs_jack) && !rt722->first_hw_init)
 		rt722_sdca_jack_init(rt722);
 
 	if (rt722->first_hw_init) {
-- 
2.98.0


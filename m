Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163442;
	b=Rn08f+HCCAKD/OgFIztPFIRoeu1jsJRSbhCiKOJm52v4OSyiD9P9wqBny4PUUoumvjvV
	 IgCcotaVLpMserVPnadDQhL3pJ4WvPwglT/2qoZEXqmMHYc6wiWnb8mMZdRNiCFuGpdJs
	 nZlWH7FoOLu6qjSuIoEP6+Oq8j7E8iHO/EOHwpe0DoX0P4a/JRpqFpScVFL/YbMAm1agD
	 DOT4AF9OmeTVslfN9+P4dYV2SosxEIC2P51KMt2iDIfoNzuj8h8PP2TCoW5qINiN12Gsr
	 An+BVdRsnywa2SHbI8IEwb4SaYDTjwMPeWWKcEvnz2ll/myoPsoE2deYDXt+NKUWgvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FfL0lwGnC2g4I02KVtsFEH7zu2WKc7S/5fbIAIilUbk=;
	b=HWeSYjcGv2fzkM5DaHAy7C1rCv6wN0QU7N/IXZxFZYCl0hrHHtBYboqOUQBOAl+rqIoB
	 ZCUGDbwSIWHNc/ygpb6pe9C1sqmG7Sp86KztFVzDacBvS9dXrnP9GoK0dCNmkjiQu7mRS
	 Y4Q+QcNkxaXkK62zUKpo4LbsGQjBQC1T2QU+omx8SuQqdtHoE4vux6iI/aCcAGlbu4FIj
	 rBHYJO17uWW3vOhpNphhRs7MTPD5sbNyc9PKnm2RjWBZv7xHJp672Rf3klYvuYv7N9pgQ
	 7LzDAVZ/k4Bt6seMT9b3slTNY3n7bmAjlvsDiIJVYVKkJyHsMne4PwlkQSq2Q1xVnuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nc+wNWqO;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07166606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 01:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07166606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nc+wNWqO
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38ab8092b33so5175989eec.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 17:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798163441; x=1798768241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FfL0lwGnC2g4I02KVtsFEH7zu2WKc7S/5fbIAIilUbk=;
        b=Nc+wNWqOPnOIK80qQRULzJVrkT1PSkkNKtrSmACyi/2IdL4+zA+xUIuXOBQ7WRo7HO
         4QYuJGqjngoNvu9etGRdt8GT75aCZhiCNyrvmPFHGLvUb2jpiB4y2XbQbfJALmxgQXxz
         O3V4Tlp+GxAZ8RpUMgjTYsKkKTqRvHtyyHSz9JVcbOb/KIVkd6DLTukN3D4y6fGBm0bV
         cv0q8Vxf38SpmfDXFz46LrLrLBiAWJSm1piA+3saVxXXa8dKeu+ibJqG1wcxSHVmpcgV
         g6YeBYF6VMYmQq03tC1rmTQsJJsD5aDAm8PliNxHwfIWAAEf+Ey1E4OVZ8NjrFCVDF2o
         s6CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798163441; x=1798768241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FfL0lwGnC2g4I02KVtsFEH7zu2WKc7S/5fbIAIilUbk=;
        b=QfDjl9Qmvx3NsUqynBFePJ/0zNEwyVvn9Zw7T888n0kbeoAbr46/g975XMQj8XZ0P6
         G+3aMohOa4QjpM+tQvheYmEV+w8HjxL8ZOJ+7D0plITum4cfILhZo6bGRlPHHluVi9lT
         duTTCCE8kSajjaIanejDUR7n2lLSrKPxtHo+psmIAlZRAE/SV+eazK+3QIWdsToxqVZT
         hUH4YQxGxLrTJZTYGioNkYsfz0DdX/SajZKwG7WvM3RmcV1q57NiK6KUpTDqpT2wkKYN
         bZnpDhJL78RExyC/I+z54X93mcP1L5HUMseq8nB4/ThVFx3YWOOn79d/KqaxaOTDVWf+
         ol9w==
X-Forwarded-Encrypted: i=1; AL+hErHUYVVfFPgVvUZKt6btkKn2nx8QM1Ch6HTCS3kmgfhojdIdf5pTNZ89wm3SLFelBqIyAhSX4kk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHayL3cEoL63Tf4Y4u8MY0v39hNpsaKU1rt3xZMIyLPMfCaf3E2
	HeCmrMBTS+qJtJ66DIjBroyFpO6KuvuekLCnVss4NbqqpRM61lRR+Z7d
X-Gm-Gg: AZFdTZfJQAowCeOUhEN9jxYVKjxQXeKSVrHpyGD+IHD+UvJ0B8GDVbWeDkeu4b1PCIC
	XUph1VAOkUCgSlhX3g9oGy48olcvGzXApiI7Daujxo07xqPMGctSSfy1/oJdx8kd7tHuB0kNA3k
	HvV1A99lf+PQzLT9jQ/rDQ2dm6Dv1QzBVPoecBDbDdT/pCNetPS3R6+rWb5ZEEoDXXaZ7Y8rS4x
	nfTxULSzDl9dyMZ7cL9lHpVbZMuMLhLnl042yytr7QNGENwfHMEqhbd5p9cnpV7qqsZr0zcJSRY
	2lsYV4SCmpG2tFB+odV2S7MtM439zd8yk08t7Y1wMAjogQXf3Qm62nnWtzcSpjhV2oFQ9FnTpma
	+2Q3sol6fDPum5TjNc6NyhkErQaOe+c4wy72sQI3KOg99erq7ng0zIzi+oJBsnj4N6/hbgAgynb
	vFYVsSQSFxZ3W7PhyPJeENwjHRW4xw4jSJpqL9HRJnImaj2+7WgT2yN4czLafbHghPTN+LYRrNb
	qrbZ3hyrnDEy6bizbfXSljkUSzdXKcUgoS6JFtIeWq/FSR44dwEmVXag+V6cFmWTh7jb8plXe10
	ePYyzcIA5EfKl7O3CP2slcfxIhdHNwA6fOafV69e796w/yUM62ADDbXOafOHodnJ2O46VBK6SCq
	NGUnZ2tMbUSz9FeUYaZk3McVxMImNJayguw3P9u2rcVo1GGXLC6QE9raz
X-Received: by 2002:a05:7300:c8a:b0:38a:b1c1:9bb2 with SMTP id 5a478bee46e88-38b278f580cmr15171103eec.25.1798163440765;
        Thu, 24 Dec 2026 17:50:40 -0800 (PST)
Received: from Gris-Laptop.cdoffice.cucloud.cn ([112.193.201.195])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm32100390eec.15.2026.12.24.17.50.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:50:40 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Gris Ge <cnfourt@gmail.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/4] ASoC: rt721-sdca: clear jack on card teardown
Date: Fri, 25 Dec 2026 09:49:19 +0800
Message-ID: <20261225014939.58599-4-cnfourt@gmail.com>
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

Clear the jack and cancel both delayed jack work items from the
rt721-sdca component `.remove` callback, which runs for every card
teardown before the DAPM context and the `snd_card` are freed. Cancel
the work from `set_jack(NULL)` as well, serialize the `hs_jack` update
against the interrupt callback, and do not re-arm the jack work once the
jack is gone.

Use `devm_mutex_init()` for the codec mutexes so they remain valid
until after the component `.remove` callback runs; the SoundWire
driver's `.remove` callback executes before the devm component release.

Fixes: 86ce355c1f9a ("ASoC: rt721-sdca: Add RT721 SDCA driver")
Cc: stable@vger.kernel.org
Signed-off-by: Gris Ge <cnfourt@gmail.com>
---
 sound/soc/codecs/rt721-sdca-sdw.c |  7 +--
 sound/soc/codecs/rt721-sdca.c     | 86 +++++++++++++++++++++----------
 2 files changed, 61 insertions(+), 32 deletions(-)

diff --git a/sound/soc/codecs/rt721-sdca-sdw.c b/sound/soc/codecs/rt721-sdca-sdw.c
index ee29f57272e3..9c9c5036359c 100644
--- a/sound/soc/codecs/rt721-sdca-sdw.c
+++ b/sound/soc/codecs/rt721-sdca-sdw.c
@@ -245,7 +245,7 @@ static int rt721_sdca_update_status(struct sdw_slave *slave,
 		rt721->hw_init = false;
 
 	if (status == SDW_SLAVE_ATTACHED) {
-		if (rt721->hs_jack) {
+		if (READ_ONCE(rt721->hs_jack)) {
 		/*
 		 * Due to the SCP_SDCA_INTMASK will be cleared by any reset, and then
 		 * if the device attached again, we will need to set the setting back.
@@ -431,7 +431,7 @@ static int rt721_sdca_interrupt_callback(struct sdw_slave *slave,
 	ret = sdw_read_no_pm(rt721->slave, SDW_SCP_SDCA_INT1);
 	ret = sdw_read_no_pm(rt721->slave, SDW_SCP_SDCA_INT2);
 
-	if (status->sdca_cascade && !rt721->disable_irq) {
+	if (status->sdca_cascade && rt721->hs_jack && !rt721->disable_irq) {
 		unsigned int delay_ms = 280;
 
 		if (rt721->imp_sensing_ongoing && rt721->wf_id == RT721_S)
@@ -483,9 +483,6 @@ static void rt721_sdca_sdw_remove(struct sdw_slave *slave)
 
 	if (rt721->first_hw_init)
 		pm_runtime_disable(&slave->dev);
-
-	mutex_destroy(&rt721->calibrate_mutex);
-	mutex_destroy(&rt721->disable_irq_lock);
 }
 
 static void rt721_sdca_sdw_shutdown(struct sdw_slave *slave)
diff --git a/sound/soc/codecs/rt721-sdca.c b/sound/soc/codecs/rt721-sdca.c
index 8bca6b553977..6388bec70238 100644
--- a/sound/soc/codecs/rt721-sdca.c
+++ b/sound/soc/codecs/rt721-sdca.c
@@ -106,12 +106,13 @@ static void rt721_sdca_jack_detect_handler(struct work_struct *work)
 {
 	struct rt721_sdca_priv *rt721 =
 		container_of(work, struct rt721_sdca_priv, jack_detect_work.work);
+	struct snd_soc_jack *hs_jack = READ_ONCE(rt721->hs_jack);
 	unsigned int sta_mode = 0;
 	int btn_type = 0;
 	int retry, retry_loop = 40;
 	int real_JD;
 
-	if (!rt721->hs_jack)
+	if (!hs_jack)
 		return;
 
 	if (!rt721->component->card || !rt721->component->card->instantiated)
@@ -170,10 +171,10 @@ static void rt721_sdca_jack_detect_handler(struct work_struct *work)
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
 
@@ -258,7 +259,7 @@ static void rt721_sdca_jack_detect_handler(struct work_struct *work)
 			mask |= SND_JACK_BTN_0 | SND_JACK_BTN_1 |
 				SND_JACK_BTN_2 | SND_JACK_BTN_3;
 
-		snd_soc_jack_report(rt721->hs_jack, rt721->jack_type, mask);
+		snd_soc_jack_report(hs_jack, rt721->jack_type, mask);
 		return;
 	}
 
@@ -273,17 +274,17 @@ static void rt721_sdca_jack_detect_handler(struct work_struct *work)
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
+		snd_soc_jack_report(hs_jack, rt721->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 		mod_delayed_work(system_power_efficient_wq,
 			&rt721->jack_btn_check_work, msecs_to_jiffies(200));
@@ -294,10 +295,14 @@ static void rt721_sdca_btn_check_handler(struct work_struct *work)
 {
 	struct rt721_sdca_priv *rt721 =
 		container_of(work, struct rt721_sdca_priv, jack_btn_check_work.work);
+	struct snd_soc_jack *hs_jack = READ_ONCE(rt721->hs_jack);
 	int btn_type = 0, ret, idx;
 	unsigned int det_mode, offset, val;
 	unsigned char buf[3];
 
+	if (!hs_jack)
+		return;
+
 	ret = regmap_read(rt721->regmap,
 		SDW_SDCA_CTL(FUNC_NUM_JACK_CODEC, RT721_SDCA_ENT_GE49,
 			RT721_SDCA_CTL_DETECTED_MODE, 0), &det_mode);
@@ -331,17 +336,17 @@ static void rt721_sdca_btn_check_handler(struct work_struct *work)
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
+		snd_soc_jack_report(hs_jack, rt721->jack_type,
+				    SND_JACK_HEADSET |
+				    SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 
 		mod_delayed_work(system_power_efficient_wq,
 			&rt721->jack_btn_check_work, msecs_to_jiffies(200));
@@ -750,7 +755,7 @@ static void rt721u_sdca_jack_preset(struct rt721_sdca_priv *rt721)
 static void rt721_sdca_jack_init(struct rt721_sdca_priv *rt721)
 {
 	guard(mutex)(&rt721->calibrate_mutex);
-	if (rt721->hs_jack) {
+	if (READ_ONCE(rt721->hs_jack)) {
 		sdw_write_no_pm(rt721->slave, SDW_SCP_SDCA_INTMASK1,
 			SDW_SCP_SDCA_INTMASK_SDCA_0);
 		sdw_write_no_pm(rt721->slave, SDW_SCP_SDCA_INTMASK2,
@@ -777,7 +782,12 @@ static int rt721_sdca_set_jack_detect(struct snd_soc_component *component,
 	struct rt721_sdca_priv *rt721 = snd_soc_component_get_drvdata(component);
 	int ret;
 
-	rt721->hs_jack = hs_jack;
+	scoped_guard(mutex, &rt721->disable_irq_lock)
+		WRITE_ONCE(rt721->hs_jack, hs_jack);
+	if (!hs_jack) {
+		cancel_delayed_work_sync(&rt721->jack_detect_work);
+		cancel_delayed_work_sync(&rt721->jack_btn_check_work);
+	}
 
 	ret = pm_runtime_resume_and_get(component->dev);
 	if (ret < 0) {
@@ -797,6 +807,22 @@ static int rt721_sdca_set_jack_detect(struct snd_soc_component *component,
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
+	struct rt721_sdca_priv *rt721 = snd_soc_component_get_drvdata(component);
+
+	scoped_guard(mutex, &rt721->disable_irq_lock)
+		WRITE_ONCE(rt721->hs_jack, NULL);
+	cancel_delayed_work_sync(&rt721->jack_detect_work);
+	cancel_delayed_work_sync(&rt721->jack_btn_check_work);
+}
+
 /* For SDCA control DAC/ADC Gain */
 static int rt721_sdca_set_gain_put(struct snd_kcontrol *kcontrol,
 		struct snd_ctl_elem_value *ucontrol)
@@ -1758,6 +1784,7 @@ static int rt721_sdca_probe(struct snd_soc_component *component)
 
 static const struct snd_soc_component_driver soc_sdca_dev_rt721 = {
 	.probe = rt721_sdca_probe,
+	.remove = rt721_sdca_component_remove,
 	.controls = rt721_sdca_controls,
 	.num_controls = ARRAY_SIZE(rt721_sdca_controls),
 	.dapm_widgets = rt721_sdca_dapm_widgets,
@@ -1980,6 +2007,7 @@ int rt721_sdca_init(struct device *dev, struct regmap *regmap,
 			struct regmap *mbq_regmap, struct sdw_slave *slave)
 {
 	struct rt721_sdca_priv *rt721;
+	int ret;
 
 	rt721 = devm_kzalloc_obj(dev, *rt721);
 	if (!rt721)
@@ -1993,8 +2021,12 @@ int rt721_sdca_init(struct device *dev, struct regmap *regmap,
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
@@ -2080,7 +2112,7 @@ int rt721_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 	else
 		rt721u_sdca_jack_preset(rt721);
 
-	if (rt721->hs_jack && (!rt721->first_hw_init))
+	if (READ_ONCE(rt721->hs_jack) && !rt721->first_hw_init)
 		rt721_sdca_jack_init(rt721);
 
 	if (rt721->first_hw_init) {
-- 
2.98.0


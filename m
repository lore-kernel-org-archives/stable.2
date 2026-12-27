Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336896;
	b=x3dbI5K7cfCspP2Nrgw1snuuN1noLwu2xKuHUsi7VBTuyin/y2/Ab/ytRdi4SGpC7mbd
	 dBK8lPUCswa3IOv2P+2O3MFz0bi0RihwvsZR6b9zPbVbvyNW6rVROyW9UVkDSsq2r8lCD
	 jjC0rqPbQJOS2YXS45SRINrYVYIDWmpt9GCgLXcLL4BPEf3gH7s2m98MFUsWa5XDm6XNZ
	 ZOVm0KLfSSY+V13XV6X+cSTe81Eo+htad81xq4WdKDpf8UBW9+WuZIWH0b27PGpgCmKxO
	 N+nW8JUntD/j+J6/z95lM4t5WaHdVmaOkMYQNPgYBM9E8NpJhYLlDBzmNJ8BPoIJFbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p0R1v83znPN497gOIa7TxvhdtuAxFLGpldbOXyO6If0=;
	b=afOyS78uCcjtvJGEcVWHLKXns4xphXI9Pk0oJ98pjvd3la4xUuJgna3Xvp8/Xd+r47B2
	 eONvorr3AQIhsO0K1Fbh3zduLdEZHBq2osIq1PCMYlTzm3CXhF2AxiSrB1kWJehLhF4H4
	 0UdHswTMQoxp7KpYQZDV0HvV2fyCW+KFsMbtM1dYRGC+fS2HXqLxp0UelHgoDvgu+qhui
	 kP/oxPoKDmKjgybpBLdKH7C9p798YV36KdXonsMml2eg55keLAG9nHCRgZ0eGPZKMI3VM
	 z91OKOvwNhmpdQOPthrdaKb1iT5GtFvYEwl3BrEf3EHN55geSSqzJdbuCdGSshhm8LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTi130q2;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD17606A31F
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 02:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD17606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTi130q2
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6131713c88.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 18:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798336895; x=1798941695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0R1v83znPN497gOIa7TxvhdtuAxFLGpldbOXyO6If0=;
        b=HTi130q2jshC18ZvPrkD+7ijR90cyYJCKMvqb+UwHYpkVj+WmL/KlsX4K5/ATlFXjZ
         LNiCDQ9Xj9shVLNTz09ui4F3Me6FRQu+d1O/soJtZ7gCMScjG0ylMrI3TzKHVfI+mHk9
         kQwbTfkTW4GMLoZ3jprGyxx08HII6iSh7RcuYoLnWU2qohetASFoKIAWc2OsCnntVBPp
         lxa/+3H5qXr3rOo8qVQSklnVSEjjVTsYbgDEl1rzNKR7NwrQTJpw/3XmyMbqyrKkfuki
         Kz33i7V5J/YR3Oy8AP0PxEVt8HNNhNf5XTMl/iwj4gFiv8rlsgR3HyjrX9ZbrkdlUNpF
         mRTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798336895; x=1798941695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p0R1v83znPN497gOIa7TxvhdtuAxFLGpldbOXyO6If0=;
        b=M29FkUd1hh+oGxfhwP9rb47ULh8ekrcke38OkG27rkYXSu6VuDcbqSZ74zaLQEudv/
         6RGA5UxwVC/NA4VqqeCpn7OcwcMHn+LjJfaFiKlufwp26FU+yC42DH12NMXowRFGV0Gs
         iaKDB+iLPUrOSvnRO1U/nQucSezA2lDm90opFrIvMXNZu9FKrJeiCmoY7OXk1xJCC22i
         AUcyu4tgt1urRHFJ6R7hHH4uWMw+B/+BciRlxnCgBwidZumlIyFfXsL8VhCgRsX2LNPt
         zXhSBAZriDZbPjqwqdS1sEA6jVdk2eH/1n7kGey1hMngzJmbQ/dnUuzZ0vJMQxCy4oKs
         BAXw==
X-Forwarded-Encrypted: i=1; AL+hErGHBbFvITFzg4B6OY3MQn6BJbyLYIa4O22DsM+44ofLXeTnDXoyQR7PsELUG3n4Kl4Ymj+kjQM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiEcLk82kMoaDb2WGFY0nKWbxFyA37DY91jw1X8HCi5EVZWTsf
	nddQEpxSpC83MBK0B13MaM5htvZ8xNLQcUPdAq/JtazoBQRyFHBfk66z
X-Gm-Gg: AZFdTZceRfRnyYVgGssW2OhhGdPvlZHDyhdCfbt3S4WSenV5nStHo1z1Z1D8UbyDSpG
	M/+Fs1h2DAgDs2Fbbbm8zw/Q8oIAvIk+mEypsd2P3Yr/IquUqDtkKl1DrLPoeiCSwHDGfAU60i2
	dKQah7R1UfrEmTRI4GZxM0JRpkUQcJdx/JGKxgdjDWCaMcWHvBTcQviSLdCguZZeUiqS3fWM5Lf
	Oiq6yLqiJpQTs5tI2xv+59tp9lZIKLnK0eQye1Ovaj2U9dY2wGGH7bzTRXJZDi0AAD6UkLcDqYW
	6xeB0QbAefBbhDCYxeL+lpnr2N4RsUQ/vDJ5KyCRoh1vi3mobq0J1RUyHmUUuGE5mYYLv4QUQkq
	MMJDxWG9iAXFczXzf9YuUZbj8RRuehiF1bis/O0yLGoF1e2eDQaXmgIQEyP5aDO+tiHPu49nlyv
	mTP2iQhoDeeasBZPLHSKxE+Nx74YDPDvWorDPwVm5L6UJSfOuoUQxxkXix3CpqOFw+Q+S6M3yQw
	wFuj+4WIi5waFRhoPYSMh+8LR1q5oy8HTILlU+FhgNqfob1zrwynUPNyYKlYTU98TMa+HnGAg8Q
	j70mw6cm/aDZrLDF29Sm0ttEp88/+bmpXguItFDUEZKzWmccPuSYJy+iiAZhjcHOGLXWhTQw0kO
	vpXAuQjYoMMMBfBKM
X-Received: by 2002:a05:7300:8c2a:b0:38a:7bc2:f802 with SMTP id 5a478bee46e88-38b182e1c50mr21625377eec.21.1798336894816;
        Sat, 26 Dec 2026 18:01:34 -0800 (PST)
Received: from Gris-Laptop (gia.grisge.info. [67.230.185.89])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm90969340eec.24.2026.12.26.18.01.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:01:34 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Gris Ge <cnfourt@gmail.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 4/5] ASoC: rt721-sdca: clear jack on card teardown
Date: Sun, 27 Dec 2026 10:01:03 +0800
Message-ID: <20261227020107.258375-5-cnfourt@gmail.com>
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
the interrupt callback, check card instantiation in the button polling
work, and do not re-arm jack work once the jack is gone. Release any
stale HIDTX ownership on rebind as well.

Use `devm_mutex_init()` for the codec mutexes so they remain valid
until after the component `.remove` callback runs; the SoundWire
driver's `.remove` callback executes before the devm component release.

Fixes: 86ce355c1f9a ("ASoC: rt721-sdca: Add RT721 SDCA driver")
Cc: stable@vger.kernel.org
Signed-off-by: Gris Ge <cnfourt@gmail.com>
---
 sound/soc/codecs/rt721-sdca-sdw.c |  14 ++--
 sound/soc/codecs/rt721-sdca.c     | 126 ++++++++++++++++++++++--------
 2 files changed, 102 insertions(+), 38 deletions(-)

diff --git a/sound/soc/codecs/rt721-sdca-sdw.c b/sound/soc/codecs/rt721-sdca-sdw.c
index ee29f57272e3..c8c465d1cce5 100644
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
@@ -431,7 +431,8 @@ static int rt721_sdca_interrupt_callback(struct sdw_slave *slave,
 	ret = sdw_read_no_pm(rt721->slave, SDW_SCP_SDCA_INT1);
 	ret = sdw_read_no_pm(rt721->slave, SDW_SCP_SDCA_INT2);
 
-	if (status->sdca_cascade && !rt721->disable_irq) {
+	if (status->sdca_cascade && READ_ONCE(rt721->hs_jack) &&
+	    !rt721->disable_irq) {
 		unsigned int delay_ms = 280;
 
 		if (rt721->imp_sensing_ongoing && rt721->wf_id == RT721_S)
@@ -441,6 +442,12 @@ static int rt721_sdca_interrupt_callback(struct sdw_slave *slave,
 			&rt721->jack_detect_work, msecs_to_jiffies(delay_ms));
 	}
 
+	if (!READ_ONCE(rt721->hs_jack)) {
+		rt721->jack_type = 0;
+		rt721->scp_sdca_stat1 = 0;
+		rt721->scp_sdca_stat2 = 0;
+	}
+
 	mutex_unlock(&rt721->disable_irq_lock);
 
 	return 0;
@@ -483,9 +490,6 @@ static void rt721_sdca_sdw_remove(struct sdw_slave *slave)
 
 	if (rt721->first_hw_init)
 		pm_runtime_disable(&slave->dev);
-
-	mutex_destroy(&rt721->calibrate_mutex);
-	mutex_destroy(&rt721->disable_irq_lock);
 }
 
 static void rt721_sdca_sdw_shutdown(struct sdw_slave *slave)
diff --git a/sound/soc/codecs/rt721-sdca.c b/sound/soc/codecs/rt721-sdca.c
index 8bca6b553977..b0cefe92cd12 100644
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
 
@@ -273,20 +274,22 @@ static void rt721_sdca_jack_detect_handler(struct work_struct *work)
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
 
@@ -294,10 +297,17 @@ static void rt721_sdca_btn_check_handler(struct work_struct *work)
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
+	if (!rt721->component->card || !rt721->component->card->instantiated)
+		return;
+
 	ret = regmap_read(rt721->regmap,
 		SDW_SDCA_CTL(FUNC_NUM_JACK_CODEC, RT721_SDCA_ENT_GE49,
 			RT721_SDCA_CTL_DETECTED_MODE, 0), &det_mode);
@@ -331,20 +341,22 @@ static void rt721_sdca_btn_check_handler(struct work_struct *work)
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
@@ -750,7 +762,11 @@ static void rt721u_sdca_jack_preset(struct rt721_sdca_priv *rt721)
 static void rt721_sdca_jack_init(struct rt721_sdca_priv *rt721)
 {
 	guard(mutex)(&rt721->calibrate_mutex);
-	if (rt721->hs_jack) {
+	if (READ_ONCE(rt721->hs_jack)) {
+		/* Return any stale HIDTX ownership left while no card was bound. */
+		rt_sdca_button_detect(rt721->regmap, RT721_SDCA_ENT_HID01,
+			RT721_BUF_ADDR_HID1, RT721_SDCA_HID_ID);
+
 		sdw_write_no_pm(rt721->slave, SDW_SCP_SDCA_INTMASK1,
 			SDW_SCP_SDCA_INTMASK_SDCA_0);
 		sdw_write_no_pm(rt721->slave, SDW_SCP_SDCA_INTMASK2,
@@ -768,6 +784,28 @@ static void rt721_sdca_jack_init(struct rt721_sdca_priv *rt721)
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
+		rt721->jack_type = 0;
+		rt721->scp_sdca_stat1 = 0;
+		rt721->scp_sdca_stat2 = 0;
+		rt721->int_cnt = 0;
+		rt721->imp_sensing_ongoing = false;
+		rt721->imp_sensing_done = false;
+
+		/* Return any pending HIDTX ownership to the device. */
+		rt_sdca_button_detect(rt721->regmap, RT721_SDCA_ENT_HID01,
+			RT721_BUF_ADDR_HID1, RT721_SDCA_HID_ID);
+
+		dev_dbg(&rt721->slave->dev, "in %s disable\n", __func__);
 	}
 }
 
@@ -777,7 +815,12 @@ static int rt721_sdca_set_jack_detect(struct snd_soc_component *component,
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
@@ -797,6 +840,17 @@ static int rt721_sdca_set_jack_detect(struct snd_soc_component *component,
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
@@ -1758,6 +1812,7 @@ static int rt721_sdca_probe(struct snd_soc_component *component)
 
 static const struct snd_soc_component_driver soc_sdca_dev_rt721 = {
 	.probe = rt721_sdca_probe,
+	.remove = rt721_sdca_component_remove,
 	.controls = rt721_sdca_controls,
 	.num_controls = ARRAY_SIZE(rt721_sdca_controls),
 	.dapm_widgets = rt721_sdca_dapm_widgets,
@@ -1980,6 +2035,7 @@ int rt721_sdca_init(struct device *dev, struct regmap *regmap,
 			struct regmap *mbq_regmap, struct sdw_slave *slave)
 {
 	struct rt721_sdca_priv *rt721;
+	int ret;
 
 	rt721 = devm_kzalloc_obj(dev, *rt721);
 	if (!rt721)
@@ -1993,8 +2049,12 @@ int rt721_sdca_init(struct device *dev, struct regmap *regmap,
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
@@ -2080,7 +2140,7 @@ int rt721_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 	else
 		rt721u_sdca_jack_preset(rt721);
 
-	if (rt721->hs_jack && (!rt721->first_hw_init))
+	if (READ_ONCE(rt721->hs_jack) && !rt721->first_hw_init)
 		rt721_sdca_jack_init(rt721);
 
 	if (rt721->first_hw_init) {
-- 
2.98.0


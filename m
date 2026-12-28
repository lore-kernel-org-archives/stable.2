Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462267;
	b=s4DVCYS7rf81Od/RgEJpPnnxEw+xDjswqkTJU9UAEZElHfGjJ1gRCqbZ+4jDI6oJGr5/
	 vRMzirZ9yIggMq1HFd6OoGFDzeXGaeVo0BqErQccpFGPkXVDpWnu3eQx8f9jtOz9bpz1c
	 reh/qtY0j8Wk/e6Q0bnz0QY8X8l6jKBpLRz+6xL6ooQZ30Dyqo6lYzmWnI/LjKXuQigrT
	 HJC4YQYL7oPa4s4VCHxg99jmQb1GKlijBX6R1GZzMuK9sIl2QrieinLev/kt1tB4FLG2a
	 PtJlFDKhS63pMCXYHjdaYMmcggmky+/EIjibaPk32FwOTYlxT5vMWlMvIKANjt06e1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462267;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=yKwOrfAG4//9v+BjYnZixKhR8OFpqoWmLoIQq9KLpv0=;
	b=sUDsgpcKkO3m6LsbrLCsgN00fdXC0Fgj7g36CLtHg/toP5UslkL1GlJYW/abegyVGUg5
	 pNbdol9a0Bi7TGfC+G+qnCoQ5HYHoL8eMtR4ZE3kLfbjZzmej/8Ziv1q1wKOI2ehq7VL9
	 g0GVQPRAyqNXloya31pZiRUJNvyvdyf7CqMAv17RSIX6+xzpa9v9XKPBVFx5lGKXwCj/Z
	 UYX5BugB4kodrFMb2d2eXNKjPjpuQg3i3rJDaepPMxbw6ui7xjocnrp6DI/QcRC2eaxkC
	 +5mEb4vbWoGYzxOGErwE4AxpHLpr9SlwCtmPyQF5iLawuNpkKoRx3E87YsOKD+W46RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="B+0/3imz";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70BF606A68A;
	Mon, 28 Dec 2026 12:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B70BF606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=B+0/3imz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=yK
	wOrfAG4//9v+BjYnZixKhR8OFpqoWmLoIQq9KLpv0=; b=B+0/3imzf/2tSy1lC0
	lj736/vsGQw/JqYdRYUmbGH/pdcRKysYiuP4aw1eYt89jRLQKue9pyRNZvSO3mKC
	tKv1TcbCk082X+QsnEjfXprSmhk6d1PFosC6k0WeGGg7AQKVFHUf2J46GJd2fjVP
	5kBT90vcgvSOaFQ2RY8i413YQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3n6nqWjJrFu86SQ--.4807S2;
	Mon, 28 Dec 2026 20:49:47 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	srini@kernel.org,
	david.rhodes@cirrus.com,
	rf@opensource.cirrus.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	i@seaslug.moe,
	j@metarealtyinc.ca,
	gregkh@linuxfoundation.org,
	arpith99@gmail.com,
	hverkuil+cisco@kernel.org,
	sakari.ailus@linux.intel.com,
	linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/4] ASoC: cs35l45: fix boot remap, SYNC and hibernate handling
Date: Mon, 28 Dec 2026 20:49:42 +0800
Message-ID: <20261228124942.3927-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-03-audio-cover-20261228@163.com>
References: <river-03-audio-cover-20261228@163.com>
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
X-CM-TRANSID:_____wD3n6nqWjJrFu86SQ--.4807S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3ArWDJFy5XFWDtF15tw1xGrg_yoWxAr1rpF
	sxZayUKFs3Xa4akr1rtr4Uu3WF9ryIvr43Gr1jvwn7JrnrtryUXF1jyF10gF4fWrW0kFy3
	Ar47K3y3Jr1UtrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j3J5rUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6ws4PGsyWuuswgAA3i

- flush the wm_adsp download work before the core reset and follow the
  vendor sequence (core soft reset, then CCM with PM_REMAP set) so the
  core starts the firmware instead of the ROM
- add the SYNC Enable switch used by the stock HAL (amp-to-amp SYNC)
- add the optional "cirrus,firmware-uid" property so the two Y700
  amplifiers (spk1/spk2) pick their own firmware
- skip the wm_adsp hibernate path unless the board allows it
---
 sound/soc/codecs/cs35l45-tables.c |  2 ++
 sound/soc/codecs/cs35l45.c        | 45 +++++++++++++++++++++++++++++--
 sound/soc/codecs/cs35l45.h        |  3 +++
 3 files changed, 48 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/cs35l45-tables.c b/sound/soc/codecs/cs35l45-tables.c
index 764dbaa35..9215bb862 100644
--- a/sound/soc/codecs/cs35l45-tables.c
+++ b/sound/soc/codecs/cs35l45-tables.c
@@ -196,6 +196,7 @@ static bool cs35l45_readable_reg(struct device *dev, unsigned int reg)
 	case CS35L45_DSP1_SCRATCH2:
 	case CS35L45_DSP1_SCRATCH3:
 	case CS35L45_DSP1_SCRATCH4:
+	case CS35L45_DSP1_CORE_SOFT_RESET:
 	case CS35L45_DSP1_CCM_CORE_CONTROL:
 	case CS35L45_DSP1_XMEM_PACK_0 ... CS35L45_DSP1_XMEM_PACK_4607:
 	case CS35L45_DSP1_XMEM_UNPACK32_0 ... CS35L45_DSP1_XMEM_UNPACK32_3071:
@@ -233,6 +234,7 @@ static bool cs35l45_volatile_reg(struct device *dev, unsigned int reg)
 	case CS35L45_DSP1_SCRATCH2:
 	case CS35L45_DSP1_SCRATCH3:
 	case CS35L45_DSP1_SCRATCH4:
+	case CS35L45_DSP1_CORE_SOFT_RESET:
 	case CS35L45_DSP1_CCM_CORE_CONTROL:
 	case CS35L45_DSP1_XMEM_PACK_0 ... CS35L45_DSP1_XMEM_PACK_4607:
 	case CS35L45_DSP1_XMEM_UNPACK32_0 ... CS35L45_DSP1_XMEM_UNPACK32_3071:
diff --git a/sound/soc/codecs/cs35l45.c b/sound/soc/codecs/cs35l45.c
index 167fabf05..f0e560f41 100644
--- a/sound/soc/codecs/cs35l45.c
+++ b/sound/soc/codecs/cs35l45.c
@@ -129,9 +129,25 @@ static int cs35l45_dsp_preload_ev(struct snd_soc_dapm_widget *w,
 		if (cs35l45->dsp.cs_dsp.running)
 			return 0;
 
+		/*
+		 * PRE_PMU only queued the download (wm_adsp boot_work); the core
+		 * reset below needs the firmware in place.
+		 */
+		flush_work(&cs35l45->dsp.boot_work);
+
 		regmap_set_bits(cs35l45->regmap, CS35L45_PWRMGT_CTL,
 				   CS35L45_MEM_RDY_MASK);
 
+		/*
+		 * As the vendor driver: core soft reset (also clears CCM), then
+		 * the core stopped with PM_REMAP set before cs_dsp starts it.
+		 * Without PM_REMAP the core can run the ROM and never initialise
+		 * the firmware (mailbox commands then fail).
+		 */
+		regmap_write(cs35l45->regmap, CS35L45_DSP1_CORE_SOFT_RESET, 1);
+		regmap_write(cs35l45->regmap, CS35L45_DSP1_CCM_CORE_CONTROL,
+			     CS35L45_CCM_PM_REMAP_MASK);
+
 		return wm_adsp_event(w, kcontrol, event);
 	case SND_SOC_DAPM_PRE_PMD:
 		if (cs35l45->dsp.preloaded)
@@ -605,6 +621,9 @@ static const struct snd_kcontrol_new cs35l45_controls[] = {
 			 -409, 48,
 			 (CS35L45_AMP_VOL_PCM_WIDTH - 1) - 1,
 			 0, cs35l45_dig_pcm_vol_tlv),
+	/* stock HAL turns this on: amp-to-amp SYNC data used by CSPL */
+	SOC_SINGLE("SYNC Enable Switch", CS35L45_BLOCK_ENABLES2,
+		   CS35L45_SYNC_EN_SHIFT, 1, 0),
 	WM_ADSP2_PRELOAD_SWITCH("DSP1", 1),
 	WM_ADSP_FW_CONTROL("DSP1", 0),
 };
@@ -982,7 +1001,8 @@ static int cs35l45_runtime_suspend(struct device *dev)
 {
 	struct cs35l45_private *cs35l45 = dev_get_drvdata(dev);
 
-	if (!cs35l45->dsp.preloaded || !cs35l45->dsp.cs_dsp.running)
+	if (!cs35l45->allow_hibernate ||
+	    !cs35l45->dsp.preloaded || !cs35l45->dsp.cs_dsp.running)
 		return 0;
 
 	wm_adsp_hibernate(&cs35l45->dsp, true);
@@ -1001,7 +1021,8 @@ static int cs35l45_runtime_resume(struct device *dev)
 	struct cs35l45_private *cs35l45 = dev_get_drvdata(dev);
 	int ret;
 
-	if (!cs35l45->dsp.preloaded || !cs35l45->dsp.cs_dsp.running)
+	if (!cs35l45->allow_hibernate ||
+	    !cs35l45->dsp.preloaded || !cs35l45->dsp.cs_dsp.running)
 		return 0;
 
 	dev_dbg(cs35l45->dev, "Runtime resume\n");
@@ -1350,8 +1371,19 @@ static const struct cs_dsp_region cs35l45_dsp1_regions[] = {
 static int cs35l45_dsp_init(struct cs35l45_private *cs35l45)
 {
 	struct wm_adsp *dsp = &cs35l45->dsp;
+	const char *firmware_uid;
 	int ret;
 
+	/*
+	 * Optional per-board firmware identity.  The Y700 has two CS35L45
+	 * amplifiers with separate speaker tuning: spk1 and spk2.  wm_adsp
+	 * only uses system_name (and its per-component suffix) when it is set;
+	 * without it both amplifiers request the same un-suffixed firmware.
+	 */
+	if (!device_property_read_string(cs35l45->dev, "cirrus,firmware-uid",
+					 &firmware_uid))
+		dsp->system_name = firmware_uid;
+
 	dsp->part = "cs35l45";
 	dsp->fw = 9; /* 9 is WM_ADSP_FW_SPK_PROT in wm_adsp.c */
 	dsp->toggle_preload = true;
@@ -1380,6 +1412,15 @@ int cs35l45_probe(struct cs35l45_private *cs35l45)
 	unsigned long irq_pol = IRQF_ONESHOT | IRQF_SHARED;
 	int ret, i, irq;
 
+	/*
+	 * Do not let runtime autosuspend hibernate the protection DSP on the
+	 * Y700.  Stock does not use this optional property; resuming the
+	 * hibernated DSP makes the CS35L45 mailbox reject RESUME (cmd 2), so
+	 * the first playback after boot is silent.  Keep this opt-in so other
+	 * boards keep the upstream behaviour.
+	 */
+	cs35l45->allow_hibernate = device_property_read_bool(dev, "cirrus,allow-hibernate");
+
 	cs35l45->vdd_batt = devm_regulator_get(dev, "vdd-batt");
 	if (IS_ERR(cs35l45->vdd_batt))
 		return dev_err_probe(dev, PTR_ERR(cs35l45->vdd_batt),
diff --git a/sound/soc/codecs/cs35l45.h b/sound/soc/codecs/cs35l45.h
index 7a790d2ac..8944e43ec 100644
--- a/sound/soc/codecs/cs35l45.h
+++ b/sound/soc/codecs/cs35l45.h
@@ -144,6 +144,7 @@
 #define CS35L45_DSP1_SCRATCH2			0x02B805C8
 #define CS35L45_DSP1_SCRATCH3			0x02B805D0
 #define CS35L45_DSP1_SCRATCH4			0x02B805D8
+#define CS35L45_DSP1_CORE_SOFT_RESET		0x02B80010
 #define CS35L45_DSP1_CCM_CORE_CONTROL		0x02BC1000
 #define CS35L45_DSP1_YMEM_PACK_0		0x02C00000
 #define CS35L45_DSP1_YMEM_PACK_1532		0x02C017F0
@@ -181,6 +182,7 @@
 
 /* BLOCK_ENABLES2 */
 #define CS35L45_ASP_EN_SHIFT			27
+#define CS35L45_SYNC_EN_SHIFT			8
 #define CS35L45_AMP_DRE_EN_SHIFT		20
 #define CS35L45_AMP_DRE_EN_MASK		BIT(20)
 #define CS35L45_MEM_RDY_SHIFT			1
@@ -501,6 +503,7 @@ struct cs35l45_private {
 	unsigned int i2c_addr;
 	enum control_bus_type bus_type;
 	struct regmap_irq_chip_data *irq_data;
+	bool allow_hibernate;
 };
 
 extern const struct dev_pm_ops cs35l45_pm_ops;
-- 
2.43.0


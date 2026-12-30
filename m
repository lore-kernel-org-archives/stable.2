Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621161;
	b=mbL9ZFZtneeJ5FVqBowsdwV1vcYhbg4vy3l33AH8KtfksWTFdW/Dcynb4ZaFoDTXKy/s
	 t+HtA6hvKJC0ZcFByWgrWBEBDD8kWSnSXOaHpxaBJUmHvnqdpiO/rUGYqY85ovND3NJAZ
	 i3eLrxGrpzX/ZElnU9ha2EdPuBovg8en0TpWdO/wMCnhShrj3wxnxvIdtFpIRzrIRaCyt
	 CsIv/5pnOUkKtBqR/6zi0ACWi1I67GLkVmNinH8yfyK3yqbEAyYxTW57q5kqISaDb04gF
	 C5O7iyTHEhRGfPeQ6JUmDb4UMWCyRpYXZ2lB+gVSwrQ+6g1Cdl0ykDmReOIwEmTAu/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621161;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=aEfCP8eTuEcoL5WCEjMVdDqiYCzkeDAS7Oyro9Ynxmo=;
	b=IGo0vJ3bg0EtGe9hF0xX5J6zq3pImRQAXKZP6Urz/xJIJdFwS6PCAQd5utGbYhloXK52
	 r1aPLUjFgHNJWBhpRSgn7Xthu7vAascOACAHADlOtjPq5vm63QE6Sfxbt7Eh03MPzfylh
	 TEneyhvI1CPr3CyiPNNoT0k0FhF995ztWCjgCDP/rKN9sBeA/raz5Qix/8gvYRx0o0XGM
	 5mT3vCNBxs3uBiYU5sl0loNjPW2H7MMGkDV23UT5GLJSq4RVqfHTqXx4xCapYykeH6NCw
	 Aff/hsMBIsYCnsyt/9G6HtyuQurqeptVhtJm46lOL+NwUf67O9r9lhIwxVu5BvuAFBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p2KROtyX;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB93606A335;
	Wed, 30 Dec 2026 08:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB93606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p2KROtyX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=aEfCP8eTuEcoL5WCEjMVdDqiYCzkeDAS7Oyro9Ynxmo=;
	b=p2KROtyXAXUPxtQxRbEjy7WbrNsWuSRcZ0GUeg0zsPwWYV+U/eKnOCUf5fUJeV
	pfQ1pnUF7cId9/IAi1m6EPp5Zl3es28LIHTne5p6jXC+iBOiIYl+ALPe9mKxC6f6
	YwezI9YeZgvgWCOo3V0xAqKwaIlx23kENXCyf0IQYGchQ=
Received: from NUCI9.lan (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgB3Nz6ixzRrK1TvOw--.58813S3;
	Wed, 30 Dec 2026 16:58:13 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: broonie@kernel.org
Cc: david.rhodes@cirrus.com, rf@opensource.cirrus.com, lgirdwood@gmail.com,
 perex@perex.cz, tiwai@suse.com, patches@opensource.cirrus.com,
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, rriveram@opensource.cirrus.com,
 yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
 srini@kernel.org, i@seaslug.moe, j@metarealtyinc.ca,
 gregkh@linuxfoundation.org, arpith99@gmail.com, hverkuil+cisco@kernel.org,
 sakari.ailus@linux.intel.com
Subject:
 [PATCH v3 1/1] ASoC: cs35l45: fix DSP boot sequence after firmware download
Date: Wed, 30 Dec 2026 16:58:12 +0800
Message-ID: <179862109227.17600.1832915570683272130@163.com>
In-Reply-To: <179862109125.17600.13250338500916123870@163.com>
References: <179862109125.17600.13250338500916123870@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:PigvCgB3Nz6ixzRrK1TvOw--.58813S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxGrykGr45Gr47JF4fWr4Uurg_yoWrWF4fpF
	sxZay8tFsaqwnxAF1rtr4ku3WFvFyI9r4rGr1jvwn5Jrn8tr18J3W0yF18GF4xWry0kFya
	9FWxW3yfJry8trJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jkCztUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wUDB2s0x6XQlQAA3S

The protection DSP firmware is downloaded asynchronously by wm_adsp.
PRE_PMU only queues the download work, and POST_PMU can run before the
download has completed. It also starts the core without resetting it and
without setting PM_REMAP. On the Lenovo Legion Y700 (SM8250), with two
CS35L45 amplifiers, this leaves the DSP running from ROM: the first
playback after boot fails with "Failed to set mailbox cmd 2 (status 1)"
and the POST_PMU event fails with -42 (both amplifiers).

Flush the wm_adsp download work before the core reset, then follow the
vendor sequence: assert CORE_SOFT_RESET and set PM_REMAP in
CCM_CORE_CONTROL before wm_adsp_event() starts the core. The vendor
driver uses this sequence for the same firmware.

Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
7.3.11 and the corresponding board support: both CS35L45 amplifiers load
their protection firmware and playback works. Only the Y700 was tested;
other CS35L45 boards were not available for regression testing.

Signed-off-by: River Zhou <riverzhou2000@163.com>
---
 sound/soc/codecs/cs35l45-tables.c |  2 ++
 sound/soc/codecs/cs35l45.c        | 16 ++++++++++++++++
 sound/soc/codecs/cs35l45.h        |  1 +
 3 files changed, 19 insertions(+)

diff --git a/sound/soc/codecs/cs35l45-tables.c b/sound/soc/codecs/cs35l45-tab=
les.c
index 6a42b52..e8a2473 100644
--- a/sound/soc/codecs/cs35l45-tables.c
+++ b/sound/soc/codecs/cs35l45-tables.c
@@ -248,6 +248,7 @@ static bool cs35l45_readable_reg(struct device *dev, unsi=
gned int reg)
 	case CS35L45_DSP1_SCRATCH2:
 	case CS35L45_DSP1_SCRATCH3:
 	case CS35L45_DSP1_SCRATCH4:
+	case CS35L45_DSP1_CORE_SOFT_RESET:
 	case CS35L45_DSP1_CCM_CORE_CONTROL:
 	case CS35L45_DSP1_XMEM_PACK_0 ... CS35L45_DSP1_XMEM_PACK_4607:
 	case CS35L45_DSP1_XMEM_UNPACK32_0 ... CS35L45_DSP1_XMEM_UNPACK32_3071:
@@ -285,6 +286,7 @@ static bool cs35l45_volatile_reg(struct device *dev, unsi=
gned int reg)
 	case CS35L45_DSP1_SCRATCH2:
 	case CS35L45_DSP1_SCRATCH3:
 	case CS35L45_DSP1_SCRATCH4:
+	case CS35L45_DSP1_CORE_SOFT_RESET:
 	case CS35L45_DSP1_CCM_CORE_CONTROL:
 	case CS35L45_DSP1_XMEM_PACK_0 ... CS35L45_DSP1_XMEM_PACK_4607:
 	case CS35L45_DSP1_XMEM_UNPACK32_0 ... CS35L45_DSP1_XMEM_UNPACK32_3071:
diff --git a/sound/soc/codecs/cs35l45.c b/sound/soc/codecs/cs35l45.c
index 95763e1..7a6255b 100644
--- a/sound/soc/codecs/cs35l45.c
+++ b/sound/soc/codecs/cs35l45.c
@@ -130,9 +130,25 @@ static int cs35l45_dsp_preload_ev(struct snd_soc_dapm_wi=
dget *w,
 		if (cs35l45->dsp.cs_dsp.running)
 			return 0;
=20
+		/*
+		 * PRE_PMU only queued the firmware download through wm_adsp;
+		 * make sure it has completed before resetting the DSP core.
+		 */
+		flush_work(&cs35l45->dsp.boot_work);
+
 		regmap_set_bits(cs35l45->regmap, CS35L45_PWRMGT_CTL,
 				   CS35L45_MEM_RDY_MASK);
=20
+		/*
+		 * Match the vendor boot sequence: reset the DSP core, then keep
+		 * it stopped with PM_REMAP set before wm_adsp_event() starts it.
+		 * Without PM_REMAP the core can run the ROM instead of the loaded
+		 * protection firmware, so the first mailbox command fails.
+		 */
+		regmap_write(cs35l45->regmap, CS35L45_DSP1_CORE_SOFT_RESET, 1);
+		regmap_write(cs35l45->regmap, CS35L45_DSP1_CCM_CORE_CONTROL,
+			     CS35L45_CCM_PM_REMAP_MASK);
+
 		return wm_adsp_event(w, kcontrol, event);
 	case SND_SOC_DAPM_PRE_PMD:
 		if (cs35l45->dsp.preloaded)
diff --git a/sound/soc/codecs/cs35l45.h b/sound/soc/codecs/cs35l45.h
index 52e87ad..2d3c1b5 100644
--- a/sound/soc/codecs/cs35l45.h
+++ b/sound/soc/codecs/cs35l45.h
@@ -169,6 +169,7 @@
 #define CS35L45_DSP1_SCRATCH2			0x02B805C8
 #define CS35L45_DSP1_SCRATCH3			0x02B805D0
 #define CS35L45_DSP1_SCRATCH4			0x02B805D8
+#define CS35L45_DSP1_CORE_SOFT_RESET		0x02B80010
 #define CS35L45_DSP1_CCM_CORE_CONTROL		0x02BC1000
 #define CS35L45_DSP1_YMEM_PACK_0		0x02C00000
 #define CS35L45_DSP1_YMEM_PACK_1532		0x02C017F0
--=20
2.56.0.windows.1


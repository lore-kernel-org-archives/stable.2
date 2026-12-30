Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621964;
	b=FEJsVVWq6zPvt4fCi2ebeA1rsTYZR+9ZWwAOkqseJaKVDPWPt2sZeynpah6nQ3Ay7a/y
	 NLRntREBSQvzUX7zRw7EpfsyFqyqXUb5JSd4ejGgAYuOH+VrlxngOt75G1d10anpQOUU7
	 kUjbwyQTDrqAuLtM/oqoHEnWT1RF1r5s+X640Sxjb+Mkkev5mF2T26FXy8DNVENixiGQR
	 XnN8s04MEDFR7jZiA3+z8rkPztY/haRyZzkpbeuK+S64mooU/huVkxt67S5Qp8mDSrgPq
	 WTlXQ0pIE6FvzcCJKwIgeO3fszabVIrdUj+KGhtCg/on1u1PnEk3Fcsyf1g4JNdY1UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621964;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=LebSF/MjJmm0KJilqvs8QsvFIJfPuLd6n7NmafdGtP8=;
	b=kv6jextjlnBFC6aVOmW4OfoyLWfmwlWOrETnwviK384eyzHQdxrWk1CR0qTPSW4PsH1p
	 GghwddV/hoC4XoQwqTvO3WXje/OsoDAQ9SbbETBPhqZkC2GVWR1CXu+lpQJpKrrEPXTCX
	 xMRg+N0iBnW6tmpB/TrszsvOs6duEZ1zZ6fLlQnpqK+HjcWCRKcCdTTl/IXK4b/P0o/4H
	 hPh9T8FJbme4ctyahjGdy5B9CP+kFgqn6aZuDQhnpku4B8ottTIheVExf8TPsonWJOvld
	 fHErfHnvDZ7SBnZEO35dJYq3zG5u9xBtsslZe3L3VIU088ZY3Inzqa0350fXTAgWt5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AeSzCaCc;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C0F2606A686;
	Wed, 30 Dec 2026 09:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C0F2606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AeSzCaCc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=LebSF/MjJmm0KJilqvs8QsvFIJfPuLd6n7NmafdGtP8=;
	b=AeSzCaCcZQHnz3KAOrbJwfkX1MsmzlpJHtP8FHxeR3haO/O9aaQF4CEFrVq/Vv
	OWbJarnbTsd5X02Tp5oBkvdZQQ0D1gA7UulrIm5fOxfM/ZICYtf1Mvod/I8Zy3ym
	A9Zb3xV6yXEdIFDhra/fEEqO87XcIY7j3CbX49BAfsXKs=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3fx27yjRrNiuFSg--.50623S3;
	Wed, 30 Dec 2026 17:11:25 +0800 (CST)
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
 [PATCH v4 1/1] ASoC: cs35l45: fix DSP boot sequence after firmware download
Date: Wed, 30 Dec 2026 17:11:24 +0800
Message-ID: <179862188434.18100.6672584968352823226@163.com>
In-Reply-To: <179862188331.18100.14129856246413087224@163.com>
References: <179862188331.18100.14129856246413087224@163.com>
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
X-CM-TRANSID:_____wD3fx27yjRrNiuFSg--.50623S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxGrykGr45GrWrZw13tF1UWrg_yoWrtFWfpF
	sxZayDKrn3Xw13AF1rtr4kW3WSvryIvF4rGr12yw1kJrnrtr18JF10yF1UKFn7WrW0kFya
	9F47W3yfGryYqrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jS6wZUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7B3JzWs0yr2ByQAA3V

The protection DSP firmware is downloaded asynchronously by wm_adsp.
PRE_PMU only queues the download work, and POST_PMU can run before the
download has completed. It also starts the core without resetting it and
without setting PM_REMAP. On the Lenovo Legion Y700 (SM8250), with two
CS35L45 amplifiers, this leaves the DSP running from ROM: the first
playback after boot fails with "Failed to set mailbox cmd 2 (status 1)"
and the POST_PMU event fails with -42 (both amplifiers).

Move the boot sequence into a wm_adsp pre_run callback. wm_adsp_run()
already flushes the download work, and cs_dsp_run() only calls pre_run
when cs_dsp.booted is set, under pwr_lock. The callback sets MEM_RDY,
asserts CORE_SOFT_RESET and sets PM_REMAP in CCM_CORE_CONTROL, returning
any regmap error before cs_dsp starts the core. The vendor driver uses
this sequence for the same firmware.

Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
7.3.11 and the corresponding board support: both CS35L45 amplifiers load
their protection firmware and playback works. Only the Y700 was tested;
other CS35L45 boards were not available for regression testing.

Fixes: 74b14e2850a3 ("ASoC: cs35l45: DSP Support")
Signed-off-by: River Zhou <riverzhou2000@163.com>
---
 sound/soc/codecs/cs35l45-tables.c |  2 ++
 sound/soc/codecs/cs35l45.c        | 23 ++++++++++++++++++++---
 sound/soc/codecs/cs35l45.h        |  1 +
 3 files changed, 23 insertions(+), 3 deletions(-)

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
index 95763e1..3bec69a 100644
--- a/sound/soc/codecs/cs35l45.c
+++ b/sound/soc/codecs/cs35l45.c
@@ -113,6 +113,25 @@ static int cs35l45_global_en_ev(struct snd_soc_dapm_widg=
et *w,
 	return 0;
 }
=20
+static int cs35l45_dsp_pre_run(struct wm_adsp *dsp)
+{
+	struct cs35l45_private *cs35l45 =3D
+		container_of(dsp, struct cs35l45_private, dsp);
+	int ret;
+
+	ret =3D regmap_set_bits(cs35l45->regmap, CS35L45_PWRMGT_CTL,
+			      CS35L45_MEM_RDY_MASK);
+	if (ret)
+		return ret;
+
+	ret =3D regmap_write(cs35l45->regmap, CS35L45_DSP1_CORE_SOFT_RESET, 1);
+	if (ret)
+		return ret;
+
+	return regmap_write(cs35l45->regmap, CS35L45_DSP1_CCM_CORE_CONTROL,
+			    CS35L45_CCM_PM_REMAP_MASK);
+}
+
 static int cs35l45_dsp_preload_ev(struct snd_soc_dapm_widget *w,
 				  struct snd_kcontrol *kcontrol, int event)
 {
@@ -130,9 +149,6 @@ static int cs35l45_dsp_preload_ev(struct snd_soc_dapm_wid=
get *w,
 		if (cs35l45->dsp.cs_dsp.running)
 			return 0;
=20
-		regmap_set_bits(cs35l45->regmap, CS35L45_PWRMGT_CTL,
-				   CS35L45_MEM_RDY_MASK);
-
 		return wm_adsp_event(w, kcontrol, event);
 	case SND_SOC_DAPM_PRE_PMD:
 		if (cs35l45->dsp.preloaded)
@@ -2237,6 +2253,7 @@ static int cs35l45_dsp_init(struct cs35l45_private *cs3=
5l45)
 	dsp->cs_dsp.mem =3D cs35l45_dsp1_regions;
 	dsp->cs_dsp.num_mems =3D ARRAY_SIZE(cs35l45_dsp1_regions);
 	dsp->cs_dsp.lock_regions =3D 0xFFFFFFFF;
+	dsp->pre_run =3D cs35l45_dsp_pre_run;
=20
 	ret =3D wm_halo_init(dsp);
=20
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
2.43.0


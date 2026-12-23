Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038401;
	b=VmZXTP4tQ5Ufsth2N7TPk9SbbTwIJhUFkceIjsgg42N6SwA2PW0q/lT1BkLAT5x/8usx
	 3sjcOSCDPJjFX8FQZ7jB5vvXYDGL4x/JMUJnwYVXssn2Q9TXarJ/QGqX5KjoXd9+JXNEn
	 wCRlNMxK9ECM8oVoU9XoX6AsqMNEz1WPMSPsrhPZy2gcYF5ejXF11Bdu2afVclwAE87OF
	 aaM5v+bVMUrtaSWxpX2ckHYwq+VyZhC1klsTwcwGlqLfhm6/NY84nsykeONdj4LHdxV9g
	 7UR+jEiEOjG2G6muv1ERzOR1qw3j2+QLblUNs1y+TxCjrGWDHhbDrXthRQGsvlGnHng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=egk8M0NeD+r3GVwB/mQkFbo4Q2XKtjW761b77kxgGPM=;
	b=sbda1p3WorG7QpHSZwrP2QaFHmgBIzFAW0kBjqd24OORjNX1oldUCwXjAKIDpV+M8rAd
	 vkRO9Il62430rD4f0xUCu1zxkZvV0mERhtGV9uyM6M12hyzPm3kkgAeh2gMnowiZJeEMc
	 Hd1O0MX7A9mtSi0sez4Zr5lCx4MCPjHRW5UTVxUKiyZBca0qa2haSq3Z+NIeUMIe/sO6l
	 rWN1j3QqJrA4Iq/XgDZAfrD6i/5lwiMeqYpx6bhEoyrvQuICzwLR2CP/Yq7HaEaiN1rgo
	 /rxwCBQhC984v5W7HkfcPKt5LM+INU/76Qq2XWy6XDDlLQrAB0SoYS9QZ4nDP1EDhjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7oxzBu+;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5954606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 15:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5954606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7oxzBu+
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f14c448f17so160496f8f.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 07:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798038399; x=1798643199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=egk8M0NeD+r3GVwB/mQkFbo4Q2XKtjW761b77kxgGPM=;
        b=r7oxzBu+AcMJm62F+AGf/UiHZJDNxSUirmORUE/SQ1vnUlhYEoyQsTMQlBfX6Ap1mC
         nE/E7R4MRcQ2nevvBFPPZrB0XnX31aBFIvPBJ3+WnLL+hoz/L6jsCzATKY+LcX5x1x3I
         7iU7+gxlSxb0avCzY1w8Pc6gx+lciOyZLicmSccVMgLK29JVL6a+oQYfRzayW3yu/zsE
         eJftMj/RXNebIgmdyIR8I2ml8xkHxuc8rNeI++PghldWBD+cyJ52WkYwvzBl1h/e3yuE
         BG9q9/dT7HrV5C/SIvPQz8DLkdJuQ5atEaxThfoSJ4/9iT/2fXS1NdaSYCs3q5l+OTnw
         /TCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798038399; x=1798643199;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=egk8M0NeD+r3GVwB/mQkFbo4Q2XKtjW761b77kxgGPM=;
        b=FXzqikhl//tKV/vazjSEzH2ElwlRaq9npgxkjR/vLckBCERD0uiHYQkGqP3laJye/v
         zWpAQcRotsoUIPDvHDl4yX/mOO1EUOY1mgcS1RYHT29uyifsrAwOd5F8zMpWcLJKDwnS
         7JkfBaW70i8iG6llcLuJlhYF/u0qO5ngJ16SZSWyg2xOB9m48E0h5pkTPfLpnwJWpmi6
         QmpGdqMLSgPRVB9pIEqtv15wBsCwS0GvsQ+k3CwjD4btaj2zsWZm6nfq+DiaZiTDBtnu
         OsqaMrLzqw2MbCmtpi7vVx3vewYB1MEl1Q6fEb8KToHpwXZgTXBepoOdHe2m2DAc57nj
         9qqA==
X-Forwarded-Encrypted: i=1; AL+hErHsACWYbTErB9+PDMfvEwq5aVl1rMQSnZ/ElhI7n81p5R7sdjOIsI1NIPHrEoSrZSPiUNyqns8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXVtB6AdARb8mA+CNS1Q3EEZ5hIknoWi0ZjwAxdKIkad5wJxmq
	juT/pDRTjG9geYrsIcWkSgO0viR2tWG//wFw3N/IIPPeNSrBVwW70RTrZHj74TIn
X-Gm-Gg: AZFdTZcylF9YcKBx1wFdE5NuD8ALwz3sbV/4503EUX0SZ9VujfQd6jbkfmxJicIMPbx
	mW8QU+53RmeyDFvMpx/y6gqJvBCdaiwYUY6UMv4a/hpGxC8A3VU/ejiy4aII1ctt73W3nlnobPO
	+6alb7QP5yPSmgLXa6N2CVNGYj7A2+zW1abZtIPjZ8ERL/59v5zFqNojQP8+rHSb/pKVQg7+NXp
	wuNpdjk9sWkxJaUBiE6U7MTcuoqjW/3YRYg9TXMuvzEJyGa5UbDhyoiC6XE+Evhx70ywXq/u5JF
	nEuNHP4SqUWQV5tU/GsR04nx5R4rj3whHrShizHMQxT3qLoSq2QJ7UBR6mME3RqLdlxIKbs/O3R
	3w69Dv8P2MuhzAklEp6GhQhNuvHvNEWReTNUK1tHRNagonU8eXFHdDuOPixLyhaSFnX3Vjw0er0
	XSFsTYUOAguSgPhG6XMPAQQoI3fWwAukETSRxA7Hx+ij1m4pCjBhh8El90z3y+2bfWS2MKYOjbC
	LJPp8t4wCw9A14gpYKCHzFzv2lwRNhkFtqjfCj4QfUM5Un1Y2SkxF4VPwTqBVP/LgaiaeAteqL0
	IunDqaByCFSW/pugjadKebmkhidQvqAtSUxsXODk/8Q+8TnSz2QC
X-Received: by 2002:a05:6000:2c0c:b0:4f1:4d3e:7df2 with SMTP id ffacd0b85a97d-4f14d3e8714mr1073182f8f.4.1798038398904;
        Wed, 23 Dec 2026 07:06:38 -0800 (PST)
Received: from alex-laptop ([2a00:6020:4693:df00:2947:613d:525e:d7cb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm9857677f8f.55.2026.12.23.07.06.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:06:38 -0800 (PST)
From: Alexander Mergel <alexion4@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	broonie@kernel.org,
	arc@empyreal.works,
	Alexander Mergel <alexion4@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ALSA: hda/realtek: Fix headphone detection on HP Laptop 15s-eq3xxx
Date: Wed, 23 Dec 2026 16:05:07 +0100
Message-ID: <20261223150507.19443-1-alexion4@gmail.com>
X-Mailer: git-send-email 2.53.0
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

On the HP Laptop 15s-eq3xxx (board 89FC, ALC236, PCI SSID 103c:89fc),
writing 0x5757 to COEF 0x36 in alc256_init() makes later parameter,
amp and pin sense reads return 0xfe05. As a result, plugging in
headphones is not detected during playback.

Any write to this COEF reproduces the problem after an AFG function
reset, independent of the value. This was checked with 0x7151 (the
value found after boot), 0x5757, 0x3717 and every single-bit flip of
0x7151. Another function reset recovers the codec. The root cause is
unknown.

The machine already has a quirk using
ALC236_FIXUP_HP_MUTE_LED_COEFBIT2, which does not avoid the problem.
Add a fixup that skips the write and chain it to the existing one.
Also move the entry so that the table stays sorted.

alc_fill_eapd_coef() also writes COEF 0x36, via alc_pre_init(). Skip
that write too, and call alc_pre_init() after the PRE_PROBE fixups so
that the flag is already set during probe.

With the writes skipped, COEF 0x36 reads 0x7151, both before and after
suspend. This keeps the 1Ah loopback to the speaker enabled, unlike
0x5757. I noticed no audible side effects.

With both writes skipped, the mute LED driven by the existing fixup
works as well. It stayed dark when only the write in alc256_init() was
skipped.

Tested on BIOS F.24 with the same change in patched 7.0.0-48 Ubuntu
kernel modules: cold boot, headphone detection during playback and
after suspend, and the mute LED. A trace of a driver reload shows no
access to COEF 0x36. On for-next it has only been compile tested.

An AI assistant (Claude) was used to analyse an HDA verb trace and to
suggest the bisection steps that identified the COEF write. It also
wrote the code of this patch and drafted this changelog. I ran all
tests on the affected machine.

Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-sonnet-5-6
Signed-off-by: Alexander Mergel <alexion4@gmail.com>
---
v2: also skip the write in alc_fill_eapd_coef() (reported by Sashiko)

 sound/hda/codecs/realtek/alc269.c  | 25 +++++++++++++++++++++----
 sound/hda/codecs/realtek/realtek.c |  4 +++-
 sound/hda/codecs/realtek/realtek.h |  1 +
 3 files changed, 25 insertions(+), 5 deletions(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4914343ea..3cd7ebe3c 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -499,7 +499,17 @@ static void alc256_init(struct hda_codec *codec)
 	 * Documentation/sound/hd-audio/realtek-pc-beep.rst for details of
 	 * this register.
 	 */
-	alc_write_coef_idx(codec, 0x36, 0x5757);
+	if (!spec->skip_coef36)
+		alc_write_coef_idx(codec, 0x36, 0x5757);
+}
+
+static void alc236_fixup_hp_skip_coef36(struct hda_codec *codec,
+					const struct hda_fixup *fix, int action)
+{
+	struct alc_spec *spec = codec->spec;
+
+	if (action == HDA_FIXUP_ACT_PRE_PROBE)
+		spec->skip_coef36 = true;
 }
 
 static void alc256_shutup(struct hda_codec *codec)
@@ -4791,6 +4801,7 @@ enum {
 	ALC287_FIXUP_TAS2781_I2C_DAC,
 	ALC245_FIXUP_ONEXPLAYER_AMP,
 	ALC294_FIXUP_ASUS_GZ302_MIC,
+	ALC236_FIXUP_HP_SKIP_COEF36,
 };
 
 /* A special fixup for Lenovo C940 and Yoga Duet 7;
@@ -4888,6 +4899,12 @@ static void alc287_fixup_legion_s7_amp(struct hda_codec *codec,
 }
 
 static const struct hda_fixup alc269_fixups[] = {
+	[ALC236_FIXUP_HP_SKIP_COEF36] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc236_fixup_hp_skip_coef36,
+		.chained = true,
+		.chain_id = ALC236_FIXUP_HP_MUTE_LED_COEFBIT2,
+	},
 	[ALC298_FIXUP_RAZER_BLADE16_2025_PINS] = {
 		.type = HDA_FIXUP_PINS,
 		.v.pins = (const struct hda_pintbl[]) {
@@ -8116,7 +8133,6 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8870, "HP ZBook Fury 15.6 Inch G8 Mobile Workstation PC", ALC285_FIXUP_HP_GPIO_AMP_INIT),
 	SND_PCI_QUIRK(0x103c, 0x8873, "HP ZBook Studio 15.6 Inch G8 Mobile Workstation PC", ALC285_FIXUP_HP_GPIO_AMP_INIT),
 	SND_PCI_QUIRK(0x103c, 0x887a, "HP Laptop 15s-eq2xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
-	SND_PCI_QUIRK(0x103c, 0x89fc, "HP Laptop 15s-eq3xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x887c, "HP Laptop 14s-fq1xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x888a, "HP ENVY x360 Convertible 15-eu0xxx", ALC245_FIXUP_HP_X360_MUTE_LEDS),
 	SND_PCI_QUIRK(0x103c, 0x888d, "HP ZBook Power 15.6 inch G8 Mobile Workstation PC", ALC236_FIXUP_HP_GPIO_LED),
@@ -8170,6 +8186,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x89e7, "HP Elite x2 G9", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x89f6, "HP Pavilion 15-eg2xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x89fa, "HP Pavilion Aero Laptop 13-be1xxx", ALC287_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x89fc, "HP Laptop 15s-eq3xxx", ALC236_FIXUP_HP_SKIP_COEF36),
 	SND_PCI_QUIRK(0x103c, 0x8a05, "HP Dragonfly Folio G3 2-in-1", ALC245_FIXUP_CS35L41_SPI_4_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8a06, "HP Dragonfly Folio G3 2-in-1", ALC245_FIXUP_CS35L41_SPI_4_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8a0e, "HP Pavilion Laptop 15-eh2xxx", ALC287_FIXUP_HP_GPIO_LED),
@@ -10011,8 +10028,6 @@ static int alc269_probe(struct hda_codec *codec, const struct hda_device_id *id)
 		spec->init_hook = alc5505_dsp_init;
 	}
 
-	alc_pre_init(codec);
-
 	snd_hda_pick_fixup(codec, alc269_fixup_models,
 		       alc269_fixup_tbl, alc269_fixups);
 	/* FIXME: both TX300 and ROG Strix G17 have the same SSID, and
@@ -10038,6 +10053,8 @@ static int alc269_probe(struct hda_codec *codec, const struct hda_device_id *id)
 
 	snd_hda_apply_fixup(codec, HDA_FIXUP_ACT_PRE_PROBE);
 
+	alc_pre_init(codec);
+
 	alc_auto_parse_customize_define(codec);
 
 	if (has_cdefine_beep(codec))
diff --git a/sound/hda/codecs/realtek/realtek.c b/sound/hda/codecs/realtek/realtek.c
index bc5226fad..fff177ea7 100644
--- a/sound/hda/codecs/realtek/realtek.c
+++ b/sound/hda/codecs/realtek/realtek.c
@@ -223,6 +223,7 @@ EXPORT_SYMBOL_NS_GPL(alc_update_knob_master, "SND_HDA_CODEC_REALTEK");
 /* Change EAPD to verb control */
 void alc_fill_eapd_coef(struct hda_codec *codec)
 {
+	struct alc_spec *spec = codec->spec;
 	int coef;
 
 	coef = alc_get_coef0(codec);
@@ -261,7 +262,8 @@ void alc_fill_eapd_coef(struct hda_codec *codec)
 	case 0x10ec0257:
 	case 0x10ec0285:
 	case 0x10ec0289:
-		alc_update_coef_idx(codec, 0x36, 1<<13, 0);
+		if (!spec->skip_coef36)
+			alc_update_coef_idx(codec, 0x36, 1<<13, 0);
 		fallthrough;
 	case 0x10ec0230:
 	case 0x10ec0233:
diff --git a/sound/hda/codecs/realtek/realtek.h b/sound/hda/codecs/realtek/realtek.h
index de95642bb..37edb1cfd 100644
--- a/sound/hda/codecs/realtek/realtek.h
+++ b/sound/hda/codecs/realtek/realtek.h
@@ -86,6 +86,7 @@ struct alc_spec {
 	unsigned int gpio_dir;
 	unsigned int gpio_data;
 	bool gpio_write_delay;	/* add a delay before writing gpio_data */
+	bool skip_coef36;	/* writing COEF 0x36 breaks verb reads */
 
 	/* mute LED for HP laptops, see vref_mute_led_set() */
 	int mute_led_polarity;
-- 
2.53.0


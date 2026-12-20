Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797788353;
	b=doene32CcQv/lxUq6CbajYCSOQFbNIi34yxXGeL4TLqCjoVkqJQTTesrps/S3vwsnBjZ
	 DhuPHBZP9dmiVc6sWRNyMtkBG1PLYn1Rl2j8I9ltLoeWMfW6vI8i+0wcN1Z9f2sqJavCS
	 F6NNs0T801Cb1l9KRGwwD3JsBvf3VWmA7/Mcl3FL4g0mqZZ5TWon5ilM41kwSnaGMq63w
	 z3Z+h6Yp6evPvpETmzku623AHLIfzgtGMTYzHqzR+dNcNOI19adLT3gMzRhIRBNAxWwIn
	 9wzgTne0/FVnLHISOoqZ3D7eiCp8J31ABKwfL235Ozs9fRVh/A+KpZmrt5L9n0whp7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797788353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=08JwybvQWsj3b3VEkWFc6L0O+coltLqRPhmibMNqzJA=;
	b=LsMfiegjk5wzo4xpiaYWf3UeZVhdiM7jv1tl05OCayGhKqJV/7ysi9p9tl3/KvFAI5rT
	 SRV5S8tv2Z3cPSKTLaGSTzrjYAwmtAVJJj5eTGPEiltzVDs7D4i2fH1HGGebiE6WiiWJq
	 xZqpfI8ZXGp+rmgccvPFStBCLPomwuwOSMPsLtG3qnkalBaZMzKV7fKsdzK6TvKfBT6yf
	 PRM1meTLZltbprY7XfFuKpbb1rRVe3x68zJcKy6zSxTvNkvzRJ95ql1CNIdR0pnCX70RV
	 UgMSz7t2p6+RytxZiFnhy0PBXim7M5YFD3pg8jvTHZG3i9I2FVUrlp+1YUhzogRp/Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zwj26pJI;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6D7606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C6D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zwj26pJI
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so24829505e9.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 09:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797788351; x=1798393151; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=08JwybvQWsj3b3VEkWFc6L0O+coltLqRPhmibMNqzJA=;
        b=Zwj26pJIsrwlQoBlNUA3MqgQSKA5d9gu1y2x/j2c8kal/6dynGs0LcyH1/uCfQdwsa
         ug6cUh1RpGsh3wNVc5wRSlHdhF+YBYCmrwvsziT2EDQ579FMV7+QnW7tfifjMd0QD6Sd
         n/2W3jb4aEEDiEasHcuSm2FPvYUfujL2obvFwHbBieUwzNxb+r9OsYQ13LzzsqHRHbzu
         YYSVygV7dJCME6C6St6H6iOh0kEj3P4PXaSR2nVZ3kUHZa6G3Am2aBQAlx5VIVrUmfC+
         8H3RGPy29k37yEZhUD9S0BIXRlcy8x1fmeNR1Q2JNRoe7y5EsHUtibVCJCD5/5n29gU5
         1v/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797788351; x=1798393151;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=08JwybvQWsj3b3VEkWFc6L0O+coltLqRPhmibMNqzJA=;
        b=vbbKfbkgbI/PA9mZTxXGXaFUVJrRFll1vS2IXkTyNtYnM5WV9sCwkqDJwZnxP+qB4T
         j5JKCI7VIKg4O9dZ/aO10bTnvm5pTtyVgbfqYW5IYaXp/ovxN9c+Xn2E26Q0IYNJCdo/
         c6mO3IFCqhAHMbEKOIb1PpdiTgnDbLXAZT+0PkK/Mt7DgVciAkkKhpwelsHed6ek7jLZ
         7qgRIbuOmub6gRAdjkwGcdb2l0e9EQnHBj+bScs00002TIfPFTSk85pwM3a2Tj7CixOp
         NHhuJsUhsAHn4LXaYmQrIZz2XpQ8w54tei8e8p/G0Howp9YWKYwbxPOSpGQfYZOysXzm
         NvfQ==
X-Gm-Message-State: AB4q+uEsPDF5+3UNr7FdippcgOA/eFCfYSph0sb/LdFctjyvFwxDRcMi
	NEYeXfq7w4b/7N/vi1CYfXUiqXxMcizLU/4/t48Z5jVii9RtOWBBAL+qLDp5qA==
X-Gm-Gg: AZFdTZcMPL70i6IxPVnA2BaW6XWSS2xJCDMs0PYqNeeSqjChG82dUYy/j8VN9xAsWkR
	N+La415+BJMOUWA/jE5u0wfKqQlD2lgtsViyvQnTkPdk7n9IYslz/FX2N8o0WK07+OjlZY73mo3
	4QqO1/GSM55GaNvzN8mSnp9YQCNmKMS7cwfjLEY7tnGjATwNZdV1c6wv1gokUGkL1ia7UP9Pq1z
	pyXDLo/LIMGcIlOpj2l5/pRE5rFNDw1I/XnjfuTO5wgKp5cxyrFd6ZtzViWpp/KNhLQb8leCIPm
	zq/7JZaPhlnqvSv3UJXtVk/PgZ7VmQIGW9cc76wjKwseKl4RmyRSq+TXmnxEP3b3S8k/htnSkrA
	DXkw5VOppZl8SFUrN5soW39ejW+XcNVDT+i7fq+wPI3nzob3yLnoH+TdIpiEF0roK/+awIOYVr1
	Nuid1/rNMuUchHNSISgQ9YGXCpusaRXNrvhztYy1MOdkGC5PBh/iQT1xHvbc7bfHsGdD4adPLgu
	aTCrcZlHogHRCAOrquuz8GXlgIQtqwta3to3Uj4SkUV9pyumwse05ZTJ3dB5JzNjfrcHiG0WsDO
	ICtRlSbwYkgoHEWMLecYHjGoWVEgnaBljFZcD9nlZtWYuhouDC3qnGXBKVCXj9EoAGqYMeVBNfG
	+U0/V9uAalt8IQ9KTnGQb49Mja+xYeKVap4eKtVR4c6y1jWmNgp8Aw9nSmLkh
X-Received: by 2002:a05:600c:3e10:b0:4bd:848b:553c with SMTP id 5b1f17b1804b1-4bdb2890e09mr75192495e9.8.1797788351454;
        Sun, 20 Dec 2026 09:39:11 -0800 (PST)
Received: from al.lan ([2a00:23c8:73de:301:df50:26c8:317a:30e3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm81108855e9.8.2026.12.20.09.39.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:39:11 -0800 (PST)
From: Aaron Lloyd <aaron.ilift@gmail.com>
To: aaron@iterationlab.io
Cc: stable@vger.kernel.org
Subject: [PATCH] ALSA: hda/realtek: Enable mute LED on Acer Predator PT314-51s
Date: Sun, 20 Dec 2026 17:39:01 +0000
Message-ID: <20261220173901.38248-1-aaron.ilift@gmail.com>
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

From: Aaron Lloyd <aaron@iterationlab.io>

The mute LED on the Acer Predator Triton 300 SE PT314-51s (SSID
1025:1525, ALC295) stays lit whether or not the output is muted, as
no quirk entry registers it.

Probing with hda-verb shows the LED on GPIO2, lit when the pin is
high. Add a fixup that sets it up as the mute LED and use it for this
model.

Tested on the PT314-51s: hda::mute is registered and the LED follows
the mute key.

Cc: stable@vger.kernel.org
Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---
 sound/hda/codecs/realtek/alc269.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 2cc76b251dea..c0508c2b8eff 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -3607,6 +3607,12 @@ static void alc287_fixup_acer_micmute_led(struct hda_codec *codec,
 	}
 }
 
+static void alc295_fixup_acer_mute_led(struct hda_codec *codec,
+				       const struct hda_fixup *fix, int action)
+{
+	alc_fixup_hp_gpio_led(codec, action, 0x04, 0);
+}
+
 /* for alc295_fixup_hp_top_speakers */
 #include "../helpers/hp_x360.c"
 
@@ -4577,6 +4583,7 @@ enum {
 	ALC256_FIXUP_ASUS_SPEAKER_COEFS,
 	ALC245_FIXUP_MINISFORUM_V3_MIC_NO_PRESENCE,
 	ALC287_FIXUP_TAS2781_I2C_DAC,
+	ALC295_FIXUP_ACER_MUTE_LED,
 };
 
 /* A special fixup for Lenovo C940 and Yoga Duet 7;
@@ -7518,6 +7525,10 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chained = true,
 		.chain_id = ALC245_FIXUP_BASS_HP_DAC
 	},
+	[ALC295_FIXUP_ACER_MUTE_LED] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc295_fixup_acer_mute_led,
+	},
 };
 
 static const struct hda_quirk alc269_fixup_tbl[] = {
@@ -7566,6 +7577,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1025, 0x1430, "Acer TravelMate B311R-31", ALC256_FIXUP_ACER_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1025, 0x1466, "Acer Aspire A515-56", ALC255_FIXUP_ACER_HEADPHONE_AND_MIC),
 	SND_PCI_QUIRK(0x1025, 0x151e, "Acer Nitro AN515-45", ALC2XX_FIXUP_HEADSET_MIC),
+	SND_PCI_QUIRK(0x1025, 0x1525, "Acer Predator PT314-51s", ALC295_FIXUP_ACER_MUTE_LED),
 	SND_PCI_QUIRK(0x1025, 0x1534, "Acer Predator PH315-54", ALC255_FIXUP_ACER_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1025, 0x1539, "Acer Nitro 5 AN515-57", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x159c, "Acer Nitro 5 AN515-58", ALC287_FIXUP_ACER_MICMUTE_LED),

base-commit: 48f4c2276a92de7f89ecd1dd1c6609bd20658ed3
-- 
2.53.0


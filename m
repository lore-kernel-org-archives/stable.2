Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797726287;
	b=v4qxgQcXRoj1S25+EfVXqUtMSQqgKf29TuhEWM36p1p1OOtq6R9mbvDtrzP/9AaEIWj/
	 3HGrttkTJ/nBLRUlicYOXUKrF6z/gM1rDo5YqL2vou5qhwfO9G/CXqvPBm5FLa6MR0cEW
	 1Q/Kdl85yn/4ILWcJk2LOie3fcF3ISs3cU3SZX0XpNKlGGtEDFwzc/X4LTtcvDhdlaFpI
	 gDnQ+AWEZ8RW7bTFScG/CU8abxLKIXjej6z7/U8KNKQulmHCGShkMmKhb26/iaH3tLC2B
	 gwrGhgdbxf2zse06xf+h18CrZLVc4OAebAk9D4/Wgxv8zfSzSrUkDI0AOfojs10ckOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797726287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EAz4SC5jcu23ezMickGBq9PgG06+fthaoYimxTYAX0k=;
	b=Krz1/nm7HTmprSuzucULQ6RSgWj0feto7tR2WwrRW2q7Uzu3ym9z3kxtBD+u9sMWDtbs
	 LFget0cxJHqf0c+pDOeCGpip5pffE3fj/TedMIaT5YOQE5DuymRWhppx8zApsWF7LwA1+
	 XELeDLd7xZfh0Uk5/a07Z6/kdNgPjyQJDuAlNGbHW/vgvxQQEXfcjQ35LMqU2CWkuhYNj
	 JMDWvLgM9DKeBIdl5+hrPuia8Twz/OjjGe4qu2+1IJNmuX6uUhl9WFRGmz59IpeyIWE5h
	 IYxiOT+0+2j7oShnHn8VOHJG1uCETvjji7czNr3CYuIquvbvxvqAmOzasdxjsH7/2MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jCCQ34Tc;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F8D6606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 00:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F8D6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jCCQ34Tc
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c567956a12fso571966766b.2
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 16:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797726285; x=1798331085; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EAz4SC5jcu23ezMickGBq9PgG06+fthaoYimxTYAX0k=;
        b=jCCQ34Tcn7IuxOAKk+OKr4i7pqhYOHEnh08LMKTmc5snZbePuiUQ30JHyEBEGE3C9m
         913Vrf4n6twXW9sddl3MjP6sHnFO0Nu4FyDh6kvC4BYj6BXIqkPbd9L7UtY2YDjc1aRr
         mMRolKopNg43Uzwv2HZpSR4FNzaXy4voxXCKBl59wzTcM1aTDYPEECPPp59yNUslVcCt
         tZLsKR7qSLIPDgdUpKx/RfLzveQsMgM5ub1Vu9O+9EneWBnx6CeCvwbSDCqTuv35fzDu
         3cRDGRS943lFbi8h0f5bhUL5QWT7yXuug/X6LezKerA9Kkrb6dRSz40ESJhrdajeyozT
         MgWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797726285; x=1798331085;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EAz4SC5jcu23ezMickGBq9PgG06+fthaoYimxTYAX0k=;
        b=qq4DfWqJgOoe00Ni822c5UX+LuKoSdhZ2MuyUMO8I/26FT+pIplD+S9EAM2kt3+yY3
         xZB/FQIziqfMzBt/rpRiRnifsuFLIxIYrPC1shuGKF9JFpfoEjb+dUu9SeV+7rFumPpV
         HeoAKBr7E1FLU/XQ23Wz5TJ4z5QkPNW+Roe2cI+bf9v57ryOyOPTNgJ8fV4P7SAKf2aJ
         y0WAvIc7xwnsUQRV7Mwk/coVVjzncwAUJ8tHmCLUDZapRtdBoaJ9Oxzjn0yTw7xLla6B
         nHAIeK+7AXyQfGJAVxpjZfIsComOaGSCHYS9lQGsJoBZU4/EKOfoNReT9Ji+aES/RPtX
         C1TQ==
X-Forwarded-Encrypted: i=1; AL+hErFyw5VAaBq/ilef3pLNqpi58EdgVQjHVY0ZPF9B2pJaXXyYxGmeulnYLC1QTTkYc3D8IwxjGuU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoFoMxdixFNwExvEHbO1fyGm1OEhzGl7Z5mSr8FzM60oBGg9Z6
	Gpy6ilNuGbu1cr7efYMhVykbZkNbQq9vOCCW4ry7UKcqMOPiDiRebwY=
X-Gm-Gg: AZFdTZfcbLqQS/DSLQVdNCRJje8R0Gjo3J1srBDTvzj7hB62nnWosXJrIMhmOHC3ed3
	hHEIjR+PkO+4u5hfrti2UpzWmMPL+5+WWdu5mX7nEVcLryX8rypTZtrvAzFIYCwfSqQYvHje6Kd
	kC7JMwfS3S/DfqZsKutlLc0kRQLne/yVuhaxOVVnM5bnhHV2Sn2X/nMa70EDik3nax0np6NVb3s
	cYN/PuMzEsKgCLWOhBFqEtW1fHnEooh/5G9UGBWZn2aLJUUq9XqerhJqlx4iGlViSXnJkHgOCI+
	yMwvS8NNYu0U3bHHnEabV6ukAzWvfXHnok/Oyyj3R5so/jfU++3urEjN7vV0spPC78ZXkuKhYBs
	R/n26ItpEC/RjMnHdAzpDWxaPuWTGOoymgNBoeXjpst+JrmxR7xlteLyN48m6m69cwqtStXfedT
	mE6OpPomPrHXfHfsgAyCaLS/rtHvWpvRxf7m1QLiyjCzQS3JArDzArmQNQ5p1xvC6Z6FZbrE3JS
	1AuGvU0XPCrB2CYqWTndR3oJz7GdiAJHBVM1ImOOvQpIpnI9iBtSLTLHV5w4/k8u/zcFjtvZY+Z
	uyhB6cpTdNZLThifqf3LKqmwMaSO6QRfqib8mM3XrAf54aercK5De4Do8PX0wgF4
X-Received: by 2002:a17:907:1c90:b0:c1c:4a80:30c4 with SMTP id a640c23a62f3a-c599c65c574mr139752166b.11.1797726284950;
        Sat, 19 Dec 2026 16:24:44 -0800 (PST)
Received: from lilred.bigeye-becrux.ts.net ([79.142.232.18])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm70249366b.51.2026.12.19.16.24.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:24:43 -0800 (PST)
From: Frederik Popp Bak-Hansen <frepbh@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	Frederik Popp Bak-Hansen <frepbh@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: hda/realtek: Enable mute LED on Acer Nitro 5 AN515-56
Date: Sun, 20 Dec 2026 01:24:35 +0100
Message-ID: <20261220002435.17032-1-frepbh@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The speaker mute LED on the Acer Nitro 5 AN515-56 (ALC295, PCI SSID
1025:152f) never lights up. It is wired to codec GPIO 2 (mask 0x04),
active high, which was found by toggling each GPIO with hda-verb.

ALC285_FIXUP_HP_GPIO_LED uses the same GPIO for the mute LED, but it
also registers a mic-mute LED on GPIO 0, which is not known to be wired
to an LED on this machine. Add a fixup that only sets up the mute LED.

Tested on the machine with this change applied to 7.3.9: the LED
follows the mute state, also after suspend and resume, and the speakers
and microphone still work. Headphone output was not tested with this
change.

This patch was prepared with the help of an AI assistant (Claude Opus
5.5) and tested on the hardware by the submitter.

Cc: stable@vger.kernel.org
Signed-off-by: Frederik Popp Bak-Hansen <frepbh@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 2cc76b251..7b53bd1d2 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -1431,6 +1431,12 @@ static void alc285_fixup_hp_gpio_led(struct hda_codec *codec,
 	alc_fixup_hp_gpio_led(codec, action, 0x04, 0x01);
 }
 
+static void alc295_fixup_acer_gpio_mute_led(struct hda_codec *codec,
+				const struct hda_fixup *fix, int action)
+{
+	alc_fixup_hp_gpio_led(codec, action, 0x04, 0);
+}
+
 static void alc286_fixup_hp_gpio_led(struct hda_codec *codec,
 				const struct hda_fixup *fix, int action)
 {
@@ -4566,6 +4572,7 @@ enum {
 	ALC256_FIXUP_HONOR_DRA_XX_HEADSET_MODE,
 	ALC245_FIXUP_HP_ENVY_X360_15_FH0XXX,
 	ALC287_FIXUP_ACER_MICMUTE_LED,
+	ALC295_FIXUP_ACER_GPIO_MUTE_LED,
 	ALC274_FIXUP_HP_89E9_GPIO,
 	ALC274_FIXUP_HP_VERBS,
 	ALC287_FIXUP_AW88399_I2C_2,
@@ -7446,6 +7453,10 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chained = true,
 		.chain_id = ALC2XX_FIXUP_HEADSET_MIC,
 	},
+	[ALC295_FIXUP_ACER_GPIO_MUTE_LED] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc295_fixup_acer_gpio_mute_led,
+	},
 	[ALC274_FIXUP_HP_89E9_GPIO] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc274_fixup_hp_89e9_amp,
@@ -7566,6 +7577,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1025, 0x1430, "Acer TravelMate B311R-31", ALC256_FIXUP_ACER_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1025, 0x1466, "Acer Aspire A515-56", ALC255_FIXUP_ACER_HEADPHONE_AND_MIC),
 	SND_PCI_QUIRK(0x1025, 0x151e, "Acer Nitro AN515-45", ALC2XX_FIXUP_HEADSET_MIC),
+	SND_PCI_QUIRK(0x1025, 0x152f, "Acer Nitro 5 AN515-56", ALC295_FIXUP_ACER_GPIO_MUTE_LED),
 	SND_PCI_QUIRK(0x1025, 0x1534, "Acer Predator PH315-54", ALC255_FIXUP_ACER_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1025, 0x1539, "Acer Nitro 5 AN515-57", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x159c, "Acer Nitro 5 AN515-58", ALC287_FIXUP_ACER_MICMUTE_LED),
-- 
2.56.1


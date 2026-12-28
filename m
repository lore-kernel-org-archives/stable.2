Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498829;
	b=D4AyP8Xo0wu61oLFYL6LP4eCYyGDSwV104dNiW0oVcnI46F2wQwBIUboe0AGY9ngBQ3E
	 ap8MCEQxkJkUZgVIBZFJNbsKQY/QL0CXHuJRWawFVQSmGsvwuIio0ce3i5YQv8WAuxYAy
	 cAJE4cyDHPXqtFsLRMbDbxdvWRUqgOUNrzdgpV3Zxcqa2d7A0IkEUkQeOwciAVzJwVlu1
	 7qthnZOSLzTCO2GTNk2q5WATEywPx6OCdtTbc5W/UEZsHfpV2qlIRy3/NTqiiM+F+vB/R
	 TKN5+KLJ7HaADx81i3HHZLXgZVee5rJ8uig4nOP3b6x6NnNeex8w5j4PLaoxmG6+OsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xF9J86pQN6NfYYZJJv9k3QfjQgvkyTjgkAjoI9FCR1k=;
	b=msTcm9qWrWIdKuYCZsAcJkL/0EjgOwP4il7hUozWPyeW5UUURatTbG6IBrvhIq/bxEW6
	 OA0+srstpYdQs24NrCrhpL6CdCiRdYB49KvfitRu03EFObkbLHKpZkHQGNRWGZ5AzLS57
	 3Ue22a+fLUk7CNRLgFt2wShql7GaAqluuwNVYPmd5g4UVfvE5y3ZhDYLTU15elxTfocNu
	 2VskZmbHM9Zxp6dLwr3IET6uxROvwIeBZJvk9aNhmpJx0DzZDkZrTMIeKW1tpT013701i
	 vhkRWAZlSrODnLxDnNgZBdQzcrvvs3JTHHkvSIwWS8Kqcxpwm9+HUJcRvIUlpelD9Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fP18xGXo;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21306606A335
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 23:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21306606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fP18xGXo
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c5c2755cafso3898832e87.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 15:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498827; x=1799103627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xF9J86pQN6NfYYZJJv9k3QfjQgvkyTjgkAjoI9FCR1k=;
        b=fP18xGXowAAMxxtrtS0uH300V5OTpqKMF8QlL4MYeemoMn68IcsKBENypwcWN9xyg+
         9Qa7qbCWHoN7jGdeuSeoY0ntJFhDiO3rShTBXz42Df9QG74kFMtlHL+sDPHfwskA8Zo4
         deO86LEHiTlmHZY0ZBhdjjrrbpUufr3h31D8FboYCRRrqXn350Jd0MUhkp5rRT+QIT3h
         censYDtIIuQNJwgbPjok1iLE3HbJRHxMXcuKZcp9gwRI6wheJKBrDUbFA3kRTWKnvHuI
         xzFWO8SgzgWP2o1PAxII8HxtbzNLYT9e9BoBrR3Ixt9EJhTOvwdDloOhjv+1nDO2+y5T
         sJ1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498827; x=1799103627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xF9J86pQN6NfYYZJJv9k3QfjQgvkyTjgkAjoI9FCR1k=;
        b=2gchfyMyuxZxTdlrQjm23D00Lx88YCB+gNTdlN7MqFojY7Bbqh9SXzMjF03CZGdqjB
         cUUB5n/iAeSthA12rResK5L15rlinw6HNpr2CAR+lYBsUZRtImKaxb6jd9SbyDmbT9CP
         O6XJ5PMVwalgGvGXwNePXypELfwnGBnZ39m3h6FlLfnk+FOBCbmHSrS1rQyONDjFzi8J
         qTa9kE4blyw19WMcWyWPhAisHpeEp9v9ckgTFjFWMqUbcbr1ZAEmqu6QeLZ1aMxggm+q
         ooS+cUfTmSQWWlAPm5yBxYXHWU32zzyFE1syPBrSEj5VD6VsNdRD3vsaDhBdoXK6zJR6
         betA==
X-Forwarded-Encrypted: i=1; AL+hErEvYvUYXikeCffGnBtzZ2FKiIOHo51zv/M3WD2aRzNLB0JnkS+yfeiytnrA5T05MX7unzADD2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPJxLwVkCFkSKOxFmJl3V9olAJAQsvyLT0/mtMcQuiaV8Rl/Wg
	Q5aTOc6oyppq7gahiXA5U8JoFjYvlAtlIRQe0Bp1vr643iuxBGLDax1n
X-Gm-Gg: AZFdTZfXFY+RTYTpQI1g1xmLZSM9PAe9R4OppyeU/Hlc3StGjsWbx1BcufKnc5hwK2y
	Vii+GWp5CqUaLhRk2AldGWECJ0SmO0jIqKXWUSWpRxI0q0kPwixPXwU+gnvsby/MNBXNAJnUl3v
	3CAVZJ0xD2M/ghPUOeG/wdwBCwxf/Qp3zQeeO1CqJiaJavjeqdMswDG07fPhtquSPY0ts4zKMWp
	HdZyi5M6tulvlFdm3xgFIZ8PYOSVVr1EvqDYtmoPzXQf+TrtylZwNkjGEnYI72hrq6E7W27D+PP
	TsTuuTB4N1Oy9suenCMXGzmuF8xGqKoRbMmBqfzR9dVx5EURskP0H95FGJMIzzW+6MUwsxagqDx
	xX+IUxt77hVNvgaBctpYKoV2DDPUkDmAFwUWIPiWDMvS01MofkVJ5luX6xL++BBf3vYp0iTEAgr
	GJDrrdJPU9dRzMyU0GRQmi54BumwK7spe7Zja/pfpChmI21OUPXKdmYhnIg+9fZuOsq6sk2sEn4
	9kSjexKMspx+RwOqJl4O7OX6rwvFMuHweO8tO2PN9CHEce3P/vZvQxl9y72MpzOzLoqxwhoTdzP
	N4qbYztgiFHSBifhAWP+wie32NZm/8EmCauzr1REcMndOltTemILemR3EfjMDtXPdHLi2VluzxQ
	cPdGgifUDZR853itawQZTUQml9jFkyCfuFOUPnKgijTJWwm/yX1xVTkUoMEAdrSLwCwlBD4tI
X-Received: by 2002:a05:6512:1292:b0:5c4:fd2c:2388 with SMTP id 2adb3069b0e04-5c59ec376f4mr4049435e87.27.1798498827059;
        Mon, 28 Dec 2026 15:00:27 -0800 (PST)
Received: from nitro-v15.taild78ab1.ts.net (28-74-201-46.pool.ukrtel.net. [46.201.74.28])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a040sm5551209e87.68.2026.12.28.15.00.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:00:26 -0800 (PST)
From: Oleg Kucheryavenko <oleg.kucheryavenko2018@gmail.com>
To: tiwai@suse.com
Cc: perex@perex.cz,
	kailang@realtek.com,
	nguyenthanhnhat397@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Oleg Kucheryavenko <oleg.kucheryavenko2018@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] ALSA: hda/realtek: Wait for headset mic detection at probe
Date: Tue, 29 Dec 2026 00:59:27 +0200
Message-ID: <20261228225928.17700-2-oleg.kucheryavenko2018@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228225928.17700-1-oleg.kucheryavenko2018@gmail.com>
References: <20261228225928.17700-1-oleg.kucheryavenko2018@gmail.com>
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

On Acer Nitro ANV15-41 (ALC245, 1025:1758), a headset that is already
plugged in at boot is reported without its microphone: "Headset Mic Jack"
stays off until the codec goes through a runtime suspend/resume cycle or
the headset is replugged.

alc2xx_fixup_headset_mic() restarts the HP jack detection at
HDA_FIXUP_ACT_INIT. After that, pin 0x19 reads as unplugged for about
700ms, and the codec notifies the end of the detection with an
unsolicited event. At probe, the jack state is read right after the
restart, and unsolicited events are ignored until the codec is
registered, so the event is lost when it comes before the registration.

When something is plugged into the headphone jack at probe, wait for the
microphone to be detected, for up to about one second. The headphones
without a microphone always take the full timeout, but only at probe,
which runs asynchronously.

Tested on Acer Nitro ANV15-41 with 7.3.11 plus this change and the
following one: the microphone is detected right after booting with the
headset plugged in.

An AI coding assistant (Claude) was used to analyze the problem, to write
the code and to draft this changelog.

Fixes: 097bfe692361 ("ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Oleg Kucheryavenko <oleg.kucheryavenko2018@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4c0da98cfe42..c1ea5093462a 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -4035,6 +4035,29 @@ static void alc287_fixup_bind_dacs(struct hda_codec *codec,
 	}
 }
 
+/*
+ * The headset mic pin reads as unplugged for a while (ca. 700ms on ALC245)
+ * after HP JD restart.  The unsol event notifying the end of the detection is
+ * dropped when it comes before the codec registration, so wait for the result
+ * at probe.  Later on, the unsol event takes care of it.
+ */
+static void alc_wait_headset_mic_detect(struct hda_codec *codec, hda_nid_t nid)
+{
+	hda_nid_t hp_pin = alc_get_hp_pin(codec->spec);
+	int i;
+
+	if (codec->core.registered || !hp_pin ||
+	    !snd_hda_jack_detect(codec, hp_pin))
+		return;
+
+	for (i = 0; i < 50; i++) {
+		if (snd_hda_codec_read(codec, nid, 0, AC_VERB_GET_PIN_SENSE, 0) &
+		    AC_PINSENSE_PRESENCE)
+			return;
+		msleep(20);
+	}
+}
+
 /* Fix none verb table of Headset Mic pin */
 static void alc2xx_fixup_headset_mic(struct hda_codec *codec,
 				     const struct hda_fixup *fix, int action)
@@ -4054,6 +4077,7 @@ static void alc2xx_fixup_headset_mic(struct hda_codec *codec,
 	case HDA_FIXUP_ACT_INIT:
 		alc_update_coef_idx(codec, 0x45, 0xf<<12 | 1<<10, 5<<12);
 		alc_combo_jack_hp_jd_restart(codec);
+		alc_wait_headset_mic_detect(codec, 0x19);
 		break;
 	}
 }

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.98.0


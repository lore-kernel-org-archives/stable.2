Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944466;
	b=fNiV6ujmreO9RlP9ba+o3TqgizQcxsNzKi+y+07NcoBvvakqY2gajI59J1dzQqfe/onS
	 cciYS94hT4Fp8U5q69BaO9KSlLky8D0Hb0XSygcEqObE95R32kKyKr1Nz+BfwXRRea+9/
	 SSIYJJ1HoJcioIL3DYCdM8IlyjPIJaWwAC26lcRbaIeaLA+9jP50bB0lUGD7yVmsrDiAU
	 FYH4NylXEUg7JGKm9dID8ie5qwdGeyHN2iRQrZ8/06T42CcUW7N3MRaCVF9R1WWeoiDoI
	 J6DOryT9ELrLtiRvZHQNOxaeKxS4fs0veB6gBxGCvw7X1p1zQJIPseQNFJuwHoD0iHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jcGAbYqxVKVU2uffAoVlku04iekMLDVjjypa8uM/j2I=;
	b=AOEuIhmjStE96VreJFEFuekKdksUspIR0SIMfOwJw8vzZH42J+jYOPAHTdxykVgfXiGW
	 UZdLDPC5lPCPBPWjATvWlbmtNlRrmQlW8Aat3/zgEfOGD4mNSG532f/u0t9aQAPH9CD+l
	 SuPR6gLzi5P16exTg9Ag9a5CLkmArCqWTFAM6mU/8GDisimDxvCEky8GYJnRYnjHkGfWV
	 p/USlvuGs33aBhwyrNmkIk8RzMVRCQYvon7e1KnVEUqt+56rrlxgT6dKjRPfFX0cdtN50
	 yN4dWt2JxFRUomoxgNASFOv7eOGUkUMzAyGXnJ8vNRXQCDA2o+PtyaOb38/m0oc3pEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhEnExLM;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E6E4606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E6E4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhEnExLM
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so1870835eec.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 05:01:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797944465; x=1798549265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jcGAbYqxVKVU2uffAoVlku04iekMLDVjjypa8uM/j2I=;
        b=dhEnExLMmV1S+dQNweapLBUtjJlU87aSWNWDGkBltaWS8ePegW13IyCe+WM/7U7KN1
         hILd3ZyYvZVY0pZozZClTIZt8pYPgzaUIybvrZSO1RY7SG3d6NzO50cCgSvD6naYCi5Q
         +GOCmsm/PGLqvInZ/VD/NxgPGQeE3hslNbZZhso9Ipb29SdRdiKruz/f1XC8n+NYKxDj
         OOf8CuohfQKY0zeYZBfxNADtP6bp/gAQAeFYDQlhEZ7W7DTSe5PjvQGAulG4IA2dKL13
         OxuKRdV7JlGZ9WansXujjH0q9SBeQsHMW9B5pw/NXwjvCpsyiX4cOvBenZC8jTeS8yNj
         HYzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944465; x=1798549265;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jcGAbYqxVKVU2uffAoVlku04iekMLDVjjypa8uM/j2I=;
        b=vzkea1RlkxQXoxuT57Uq7fqTe7/658WiWPQjjnKIJnM96b08hSRX+zdn1Y5b1MuVdy
         OumNDiAHWDbx+RqrOML6K1QfubvvF3CfBIjPV+eYybwJZWfjEBx7NcArYYsv3S6pBZea
         PQqXBE5hOV9QB9vgP/373doJ3z1XhnzD1KY2nfGMQzejnbIFuvo+YXkM8ONxRwSNUsrY
         ngpC5DRNrN3Zh2W8DeFAVlCn2n36bXkILf/q36sQSW1G2VoF8IjtBKyuSQ6d1tRYtA37
         Ye8ghEjL557CLXjN6rvOTq8negBQeUX8wbE7wAwxGkqHONC/HQudPd5WKtV7xtl/2qqX
         SG3Q==
X-Forwarded-Encrypted: i=1; AL+hErFPyBu3eJksyRbSatEyQCH06w7EXFXzrhOM+jnfyfqTSelUFZfFStwlY/RewA+WK/aSSKjZAUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbDf6fTAMVe9HIzvsLyuE9MLvxDXzPmoVgL32Z+FFboEsZ99Y3
	T+I7o7bDPB3pBa1U0wrvKDhY+0d5Q1GZGuQGhH14CuGF4/FsCmHL6nY=
X-Gm-Gg: AZFdTZcO/lXyBoTLfFTRp32UD7QD+mq5dA64s2n9tU5NCO6jqrUm//Es003fR7xilHE
	eJkIH8uwuEyZrN5RVlmDrFJIWxrK33VKjEX38TRiKXXeN98aLrssYViWaBjsleIOaScbGlulIBK
	vJpexKty5z0/JBywRtjhfAQNDvejgip/QdO3Jga5Mz4vwzAUVGDi0v6gck/net+CgIQOe79a1s2
	qO1tA27ilDrcqh0CjJ6/f4cNVMuL7nqksw3aPeMlhGD2UbP8CZFOysHf08+1byfGoyy8mzUZvPa
	iRLQEGZIydU+QOg5k+kvoAP73B5KsglgtDJRPA8otDkevhgIruovy2QEgyeGICenoL6ur+csYP3
	CqPBafHb06Hg/W/rq23TfII2EVusZq/sQkoR4k8V90FBo40qVWejhVToNwhdmROLTe9ybds3wi8
	i5lxjHV6RnDnySdxxqmFB1ItZYHxH6+gkavhu/EnSG9xnwMdsykqVHCCEAQClwNEB95FnciAmwZ
	Z/srN2bee8XyVeU7JFEnB53WxtP+/SDb06N4X9C2YrFVyfZlt5mYrazusISipp+na//5wowYdVU
	gYI5nOEg8c+kB0LYnSPDx1vxLdyPA8Gr2nQm6KuSnmUwHpwzk/E/fDU7oy9BOdWBmrDSHKFMi9m
	d7GhrJhPaDEbMEQ==
X-Received: by 2002:a05:7300:f691:b0:36a:1709:458 with SMTP id 5a478bee46e88-38b27aa842cmr2802279eec.27.1797944464941;
        Tue, 22 Dec 2026 05:01:04 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:2dc7:b03b:1671:e534])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394418sm33193012eec.27.2026.12.22.05.01.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:01:04 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: rt5670: Clear the jack GPIO descriptor after freeing it
Date: Tue, 22 Dec 2026 21:00:59 +0800
Message-ID: <rc-900-20261201-vc-375-a6da6f765537@gmail.com>
X-Mailer: git-send-email 2.50.1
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

rt5670_remove() frees the headset GPIO with snd_soc_jack_free_gpios()
but leaves rt5670->hp_gpio.desc set, and the private data lives as long
as the codec's I2C device. After a card unbind/bind,
snd_soc_jack_add_gpios() therefore takes the stale pointer as a
caller-supplied descriptor and does not request the GPIO, while every
later card unbind puts it again. When the card is unregistered through
devres (unbinding the cht-bsw-rt5672 device or unloading its module),
the jack's devres entry, which snd_soc_jack_free_gpios() cannot remove
at that point, also runs after rt5670_remove() and puts the same
descriptor once more. Each extra put drops a gpio_device and provider
module reference that this driver does not hold.

Clear hp_gpio.desc after freeing it, so that the next card bind requests
the GPIO again and the later devres pass has nothing to put, as
simple_util_remove_jack() does for the generic cards.

Fixes: e616d2eba6d1 ("ASoC: jack - add_gpiods accepts filled descriptors")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_SND_SOC_ALL_CODECS=m CONFIG_SND_SOC_RT5670=m (object only, no new warnings).
Not runtime-tested.
Trigger: root unbinding the cht-bsw-rt5672 device (a single unbind already puts the GPIO twice), or unbinding/rebinding the card twice through a component while snd-soc-rt5670 stays bound; Cherry Trail/Braswell/Bay Trail CR devices with an RT5672 codec; only root controls it.
Found by our LLM-integrated static analysis tool under development.

 sound/soc/codecs/rt5670.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/codecs/rt5670.c b/sound/soc/codecs/rt5670.c
index c34e7c590c85..17484b4f0fdf 100644
--- a/sound/soc/codecs/rt5670.c
+++ b/sound/soc/codecs/rt5670.c
@@ -2761,6 +2761,7 @@ static void rt5670_remove(struct snd_soc_component *component)
 
 	regmap_write(rt5670->regmap, RT5670_RESET, 0);
 	snd_soc_jack_free_gpios(rt5670->jack, 1, &rt5670->hp_gpio);
+	rt5670->hp_gpio.desc = NULL;
 }
 
 #ifdef CONFIG_PM

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8

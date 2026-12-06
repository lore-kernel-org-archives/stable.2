Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573826;
	b=xi1d34QksmXyYAMlHOWPHkUvb7O/VDWnV8mgcJNX7TlATUlXYwxuyuaCXx76l9q2UcDq
	 bE7NP1xKEdpuN/lgkbEPP632H/qImuObrmtqxviba1avbE9OFOXWCQwVV1Xm9HM/oWA+S
	 A3Mj+7VGHBtP0sKtVZZRL5DwHwdkTnyPKHEYUKMRvYdMxXKlyFmWioDnWoXDLcI7HGLGC
	 2Fa9yYkK9sL7bzRryA6i0wvrfooisr5m+ibq6oFBf4Ruesj/1OzkKcDLAtvGNQYRC7igT
	 bZxpYtUdgAjrX+l88umC7N2IC0FuKUTBbbma5EM1LlR6aINLUYb2sqVEuw3Fr5XcnpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=eKJh86RWX5+1ooiCm8RCFxI6RT9/C2NnpQa1F5tjWFk=;
	b=S5gjtT6xYq3zdVBA2NXGfbS4ii3FHsPuR4bYFtJL/9tML1N3rWbNbV7J7bHmGF3vMxku
	 sOWUZK2IqSt+vdrVvgSLuAxRdbQV4c0VYKHh4hzC1a0HgPn58C0W9C4zzUMV6QXeNOZih
	 FhBnPf0UKn6SMSbb5Efxtaek8ds5eoLYbq1DgS8oYgNmhVV8jLQRSQGA91xHvn34NnOKM
	 RjmjrzwJ/xDKQPVM3Q//G/5LqN368URaGP8fBb+p4RLR16GECtDAHwo7RWucVjlO5qa52
	 4reXVXUCs+rl4hcQ1uS/+j3MbEP0HFvwWWuqmHsEAceL+zencXfKS9n3PeTr0vzm76A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fDchtDKT;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9685F606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 16:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9685F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fDchtDKT
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-170135e43c7so6542759c88.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 08:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573825; x=1797178625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eKJh86RWX5+1ooiCm8RCFxI6RT9/C2NnpQa1F5tjWFk=;
        b=fDchtDKTcBCXAWF3fvqyjlRyAgK1pRN34N/K/XcDd8cbMlJK+1+AAXqcXxqpB+VRo5
         Rh5DX59sPurWg3Y+5NCQSkMGUclBEXRxYPSqy98L4qI/2PX7/x4+ScQwS0BmtZotCXtF
         xsPKmiNybmqmJemKH5/dyGpgGWBADKCASvbdJIfltoUQZPtIAFH8hsJHk/07jksW5991
         Q3G1zRrQZiJHXW20u+AcyxMBiuzq4L9A5E2OGhw2Z2PVH5MgYKA2SLfUxoWK6JGtUA0F
         T+CvJ6GOup3BUxKwQPPFynG2qWdh09iz3HJWGueLgt96bE5NedQeluwGJhqYvXw3RWZv
         PJmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573825; x=1797178625;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eKJh86RWX5+1ooiCm8RCFxI6RT9/C2NnpQa1F5tjWFk=;
        b=l+6Ilc0Ir4Q5BrdRKMYCwkvcnR4iR9mZDr/x0Tu74glLI3zJzLAoCJVO6DCkUOUpLF
         QJyy8hbw/7xXxu9K5cJ/4ZNxCkMveQmcmRWuVk90pkVx+KsifUmtJzSnKttlyriopSKc
         jYOcFDVb5k8tsK6OLD1mmVpd1BnPqqC5eVqtFCYX7W5VokZ27asX2GGXuLd/XC/D/d0L
         oQl3ACq1/Pmkk3Bg33/l16Oq/u1NJ/1zR1JFFqoJ0gftnv80GAjuOtFVtUjSgylXOef+
         R9ZRzLowvL1/B3xEQBH85oGun2dZ6r6AaYqdxK3EH8UjTa9k40m1FaUYUZxRHBXVaMZ5
         5XBg==
X-Gm-Message-State: APuU4Z9yhRYM+uSl7+Q9ggP35tNwNuLtSJ+FB6LBpm66LiMAYFnJBP9L
	OlqdXhoZDOokpcZLzvBqn4yltBEjpFU/dKJWHQya4cuim3xidRskxrCL
X-Gm-Gg: AZFdTZe5r8bnkr1M+QDcQd6POzEQ0LPM1JJnYBAdEC1xVrPuU9d/kplahBN0Bu4+tge
	6Ew0dBwR2mCOjsfJfLpTM5oa450+ocSGUEMZeaLI/1WZFzWtc1tbiVGlO1e2M0EMG6IooGQ73my
	6uapbutupR3VPnNXfWVxJqySDPIIbdbZXMEk+oJOE4ccA7acQFupAe5ck1wfdKpdjl+LLCr5J56
	nRwpZRPY4s/NHGbmUvqlKTbyTbH/QasXPOQ3IwRx4fchJJdJaJRlacIWRjhmB2wjSq5OxuYANHL
	7ltQm7Wj0aeOYnYw3I1rJ9Z3sxniOJ8zKckRDx5fc+1FOZWHK7a8lTT9MPfjFgUVu96znYzPvCB
	77t9NJ58pxkHuiP4RQ3iP/fvCZtSo5IKDneUrdeeubUWKjZ+rQi1YzegtC5bexjGyyzrv0dfbUB
	ssRJyApXeXfJ4Ydl5bwuym4BSQtO22GEP159wpmqKxeKMls8QHQvSDLRxNgFEsEbad3DC0S09v/
	BRikhhAq/541tpVWfv2lcXtFK2W5724bgnapyaLn8okjs/KZbWBWDqKuI3d70khmmTexccM8tEE
	ucO06s3XM+Lz4rPAiRzJK2WBagRC+thH
X-Received: by 2002:a05:701a:c9db:20b0:1b5:c305:2f6d with SMTP id a92af1059eb24-1b5d70cc875mr7897253c88.7.1796573824429;
        Sun, 06 Dec 2026 08:17:04 -0800 (PST)
Received: from fedora ([103.169.241.122])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646217esm24261603c88.11.2026.12.06.08.16.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:17:04 -0800 (PST)
From: Bharat Dev Burman <bharat.singh7924@gmail.com>
To: Takashi Iwai <tiwai@suse.de>,
	Zhang Heng <zhangheng@kylinos.cn>,
	Damien Dagorn <damien.dagorn29@gmail.com>,
	Kailang Yang <kailang@realtek.com>,
	Eric Naim <dnaim@cachyos.org>,
	Matej Sochan <matej.sochan@gmail.com>,
	Denis Yakovlev <mfthesun@vivaldi.net>,
	Bharat Dev Burman <bharat.singh7924@gmail.com>
Cc: stable@vger.kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>,
	linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: hda/realtek: Fix mute LED quirk for HP Victus 16-e0xxx (103c:88eb)
Date: Sun,  6 Dec 2026 21:46:01 +0530
Message-ID: <20261206161613.84727-1-bharat.singh7924@gmail.com>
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

Commit 72919c57a055 ("ALSA: hda/realtek: add HP Victus 16-e0xxx mute LED
quirk") introduced ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT (masking only bit 3
of COEF 0x0b) for HP Victus 16-e0xxx (103c:88eb). However, on this
hardware, leaving bit 2 untouched yields 0x777c instead of the required
0x7778 when the speaker mute LED is enabled, causing improper LED drive
behavior.

Testing via hda-verb confirms that 103c:88eb requires COEF 0x0b to be
set to 0x7778 (LED on) and 0x7774 (LED off), which corresponds to
ALC245_FIXUP_HP_MUTE_LED_COEFBIT (mask = (1 << 3) | (1 << 2)).

Switch 103c:88eb to ALC245_FIXUP_HP_MUTE_LED_COEFBIT while keeping
ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT intact for other models that rely on
it.

Fixes: 72919c57a055 ("ALSA: hda/realtek: add HP Victus 16-e0xxx mute LED quirk")
Cc: stable@vger.kernel.org
Signed-off-by: Bharat Dev Burman <bharat.singh7924@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index f874eb782295..823a99ff209a 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7954,7 +7954,8 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x88d0, "HP Pavilion 15-eh1xxx (mainboard 88D0)", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x88d1, "HP Pavilion 15-eh1xxx (mainboard 88D1)", ALC245_FIXUP_HP_MUTE_LED_V1_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88dd, "HP Pavilion 15z-ec200", ALC285_FIXUP_HP_MUTE_LED),
-	SND_PCI_QUIRK(0x103c, 0x88eb, "HP Victus 16-e0xxx", ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT),
+	SND_PCI_QUIRK(0x103c, 0x88eb, "HP Victus 16-e0xxx (MB 88EB)",
+		      ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88ed, "HP Victus 16-e0xxx (MB 88ED)",
 		      ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88ee, "HP Victus 16-e0xxx (MB 88EE)", ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
-- 
2.56.1


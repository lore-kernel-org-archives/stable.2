Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772493;
	b=pLNAEKF1CHNm/nhAK7v5T8zDPiGWND/8nXhwM1zWL5EaR+iSGO2BccXevky9+0guWJak
	 0gWPywIrpXEbhRiVXRRojQ636bZ9ie2YYvHTtGz/D0vGXKG+jt1/FmPdaGiUQ8L90pNP1
	 G6h0vvmSCQxlLO4b1R9ayVEFZTU+5NQ7q6y9H6rUfNxKPSrBZdpg7htzcGGjQ54s82GYp
	 SqiikDEUjZLhB+Twcd+M4yv6vQ7k17+awN9adqul7W6Hmul/QFZsZGOTX+uASQHKZre/w
	 L64pcyw/Fl4+ndEvq94Mibn+pyXLi7xOJmzMojiPi0kJysYC8fiH+J+ZJ/WZEBvCDUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OEmrUzc1oSltZk5Cl9/VF09ziOyCQX9WpIH6pCcRA+w=;
	b=e34I8s6/bKmKugvZbYJOhc2tETR5whJqeKcSSveRk3xD4ZYuKeY+mn+VWdrEz4oinYOx
	 nCb5/LjcYozONzNbZCvHxkPzULtl5yr2fM4gQIIEuwKkl/AnWJdKUJ7bavPogPoJ1ezuw
	 V65x1KUKiSAsYPTsvXt/HI1TQuvfIEQX9+PB1FVCYxDPw/fhTpG1vU5VYfzxQqHU0kyvJ
	 UaYgY8XkRkd93mkn47ZxgDkkkrOLOA/kFhHOY1OGhDUYsdblIPAMPRphX81QeqByl1RJG
	 /Q7LpOkvqmNykXmg6vQuTKVhOAn8GBV7qmDiYvZB6woVuoD6T6X0OQs0FqOxqaCtPzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RbEOpoGv;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B95AD606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 23:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B95AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RbEOpoGv
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-15ea896ddc8so453776c88.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 15:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772492; x=1797377292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OEmrUzc1oSltZk5Cl9/VF09ziOyCQX9WpIH6pCcRA+w=;
        b=RbEOpoGv2SCHKOFJsZ/T95thFxEc3AfnZlGySRwRZV4DeQ154DrI7z97rzw+O5oFsc
         3cy7vIwSBOuNykalREom/HjuFXLtEuntJbjMrw+t+OGAcuk3r9HZq5ckdY9As3Yvvd3Y
         kHfOROU69Xgn8DeeEtrMUt8TJ1U/2bUsnlGONSMAjWe2+hwkwpi+ncCVeMX+KkzZK8Md
         /bcSTqwcCSZZvGbAe0qJp3D5eSM65ilKpjZ8mPNem9buBpzCPbayUijeFDESAdoZpZPD
         x11w+gYOYv8bZlp8g/9SeeJOR/HdbW4tpQBsdF9UWls+od9Er76VbPSnAJ963wHQULJK
         pDLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772492; x=1797377292;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OEmrUzc1oSltZk5Cl9/VF09ziOyCQX9WpIH6pCcRA+w=;
        b=sUBksSILte3Hh6LrDWuv2IHpuCczDJa+wGRPq99iUTui6ElnBpIV3okL5i31OJX0gX
         UMDJdYo+LXOSyPR/xAQKPNfg+Jg4QYddNeNvq9XUzOTnF9SpwvqzBiOTogSb4tJVneDL
         w+Bl0VWWKoXZC+29HBro/aH8a1VgwvDUL1+d/O1UFK4fC2z1tY34lu3UsXC3045obZS4
         j85EjgqKkAAygl6XZrkSCzmkVB545PhRZyn1m7gMYfL7gO3/L67lgcDexUQEfGPn42Pl
         Tqw7Ede9Oq6C/XdSZGVX953VjGM3wizTHRAMpvKZdXyRUjDNfqRbclkt+AAyCx5pL7EN
         vIZg==
X-Gm-Message-State: APuU4Z9vq46lh9SThu72+pOwjBL3fH8dtIBcrT0UIDW5EianCWRfvJHZ
	R+P7cHwxWFyttSo2o74RcmDsw4EztS3PQ9BIUXHzw/gVgisCXRUhSk/l
X-Gm-Gg: AZFdTZeTA+1TlWbnXUGZqydv0r5C6jHUoFVFfHpgGHYCRMGOUp/h0S0Zw9ciO/FX8pt
	bCXiJFwV0jZKT5+EupJOfPr3q51Ef8DZrYR4osixkQv6VfcTIeG6fOSWJDKcnHNl5IQiXFAaPjD
	lBaOUpA3IYP6Bozk3ePoKDbhOhJ8+Q1nrAaXQqnWXrLgxIlPCcwrXhMeHHneGllzNAHRKwIEsDj
	tTzC+/Ad7OoAYOpAMXf20iVq2965fcjmC95932tjjA46aYqJdFgJFW8lqvn5MzBeJOtL5DCLZJw
	WvrDLFdVYfzSE8W5E8nv2BPB9oKAWEHQlcOHRz3l4uHhx4Hq1KbkFJUPGodw3m4uQRlbvlTkhbg
	CTkfz659F5KAWaxR05yGEyhtnfPgg56FAgT7BqdqduhyXN2S2Yvk+biRpPBv/oLcTRMNn+kQwZo
	po/zX2ZkmJr7GD+/auHO8yfzysIlTzSg30vwUwloBol28sK+Wa2SEKHJuT38D9T0RjNbW5WqKRZ
	mlQ2Ic6gB+CWoggPRF7/MTPjjTAfpWz5s9dRq+UoOz8B1ZzF9MoWxCvdjQ+bDLvrBkP9u1mZm5I
	f5++m4RCZEZM0aaWG/7bYPhc7FmeebSU++wEa1OOYqXuoruy121Efg==
X-Received: by 2002:a05:701b:2403:b0:1b5:49da:b969 with SMTP id a92af1059eb24-1b5fe8a0a41mr604032c88.36.1796772491553;
        Tue, 08 Dec 2026 15:28:11 -0800 (PST)
Received: from fedora ([103.169.241.122])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6581e9sm1785156c88.4.2026.12.08.15.28.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:28:11 -0800 (PST)
From: Bharat Dev Burman <bharat.singh7924@gmail.com>
To: Takashi Iwai <tiwai@suse.de>,
	Zhang Heng <zhangheng@kylinos.cn>,
	Damien Dagorn <damien.dagorn29@gmail.com>,
	Kailang Yang <kailang@realtek.com>,
	Eric Naim <dnaim@cachyos.org>,
	Matej Sochan <matej.sochan@gmail.com>,
	Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>
Cc: stable@vger.kernel.org,
	Bharat Dev Burman <bharat.singh7924@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Denis Yakovlev <mfthesun@vivaldi.net>,
	linux-sound@vger.kernel.org
Subject: [PATCH v2] ALSA: hda/realtek: Enable mute LED on HP Pavilion Gaming 15 dk-2xxx
Date: Wed,  9 Dec 2026 04:56:41 +0530
Message-ID: <20261208232657.19592-2-bharat.singh7924@gmail.com>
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

The mute LED on the HP Pavilion Gaming 15 dk-2xxx (PCI SSID 103c:88e5)
does not work out of the box.

Add a quirk entry to map this device to ALC245_FIXUP_HP_MUTE_LED_COEFBIT,
which was verified to control the mute LED properly by a laptop owner
via hda-verb testing.

Signed-off-by: Bharat Dev Burman <bharat.singh7924@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 768dc5b4bff5..a8b718c969b5 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8082,6 +8082,8 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x88d0, "HP Pavilion 15-eh1xxx (mainboard 88D0)", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x88d1, "HP Pavilion 15-eh1xxx (mainboard 88D1)", ALC245_FIXUP_HP_MUTE_LED_V1_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88dd, "HP Pavilion 15z-ec200", ALC285_FIXUP_HP_MUTE_LED),
+	SND_PCI_QUIRK(0x103c, 0x88e5, "HP Pavilion Gaming 15 dk-2xxx",
+		      ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88eb, "HP Victus 16-e0xxx", ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88ed, "HP Victus 16-e0xxx (MB 88ED)",
 		      ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT),
-- 
2.56.1


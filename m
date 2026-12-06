Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575004;
	b=FI0KFDZGOCeqknghS81lNS+LnbWZjjXPTZAyxyoHvKXH2o7hZRPGQpqMq2qEO81C5950
	 rLUsnjtCd7oLAvogyO8Sxw3l0pFtEW81nNl6rmjoqV9aA1tecYdBvVpy6DoR2JMFaDZNp
	 3KF9A0jL67dlOn44CH7yBXHfHbMEhZS71NEOzQzDfn+E5iGb5nG9qusCZcqY/iTFd4mM3
	 RAni6l0XU/qrNWg1WHspWrROLJORWq9tX4lXY5AqcOLJcBdeA/CtzTP+tyzWnrpxyEph5
	 5AIp1aZBt7QV1pOrW2TvgXBWZsz5DPo/2L47mHUzU+7SzkqOb50rAxo0uz+Li9gPveQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Gjhy9FW3XStjtvTZrBimKDYPiuWrOtKJzNHm4I8DCbQ=;
	b=Mo2TEh9CJnsriREZeI5iT8vyyWBZHd+52m22pQDl+pm0ePBXI66xDlIgpES7QuLoYfCu
	 LPv9uSFgfEWOve8LiWc0kwARX03mIGBG1VgwoRCrfDD7cNdStRRY8aakUgRFsU8IiR78h
	 L3TCNQusetD5kvdotHwMGr/NB7n/hH16grZ10SlH7hSgg/A4HoKcLKTSIbEO32iBOwZOk
	 a/ZRnCuiDXft/SxX2t0gl138bh6VKYBPT3GBF43D/mIKckLtFBZVopuXBGagUwZcg+h2g
	 U3iYqIv7y2Frx/tRDXvGB3N5M+aDl1GH9hShOb9fApEoDgkax+DwensfjzWJmamS96g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TicLu5iI;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 207F7606A321
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 16:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 207F7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TicLu5iI
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38190551625so3134948eec.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 08:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575003; x=1797179803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gjhy9FW3XStjtvTZrBimKDYPiuWrOtKJzNHm4I8DCbQ=;
        b=TicLu5iIeUSnBVkXv9MqkOdQ0AdkQrxDgU96aCMCVnWE2i/tjwxY3KqIQ2xozsxBq0
         brQjRNmTRZc1MXQa8yPt/5qQN2k3+lfn0dQs/WJbaYW7Ntf+N6F9ME1dC2JQo8jK3XOn
         LExz+vJXR8j40RDA7Q8nAFyfXgrymHIaPbgZexr1JBG91CN488J0ymPXrv7/7aQ8A/sg
         /Yoy0i/RZ+9Q0GMQ+GJhAR0+OJYEKPVG6Kmdwuo8rh6opf0Uyo6GrFbgHq9kspziOXbF
         xVIftGxeziDIVbWozMxV1zFmox6hTcpAXwDWQ28+4hF2SEKvYiWmVleDQoJXY8sNpUE7
         I4Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575003; x=1797179803;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gjhy9FW3XStjtvTZrBimKDYPiuWrOtKJzNHm4I8DCbQ=;
        b=o93GHTbryKQW/zS46cdCJw94TaSPwhBA0/2gpZqkCEE1iuc63ZjylacpElt+NcxBDf
         mkdjla9Br38DMWlbeQ0oGlV17eo2083oWZYs8ORxznibsnXul5sYNkdYZuRW8OSQLO4A
         ftirkU9MFR2FSGFq4ZSQTxDhlZ7eo9OOf9DmBq/3gkq4Jl5ZP4v99hyi16XO3bXevuar
         yP0w48IiYn0cHrD6T7z0+JI6d72NuApLKkb7pltqd6lxyIKTmIETzTqsEAUC5lbftAQR
         g1KPlYkLc63SuvMpHFMOBXopgxI1UdZCxG16ld6H83ixQ4ssuPf1DQtYfhJe+LLq3g6y
         M85w==
X-Gm-Message-State: AB4q+uEYzMCXWbbfl4RkzTbM0LcHcHd6ov4YyjCORJw2fupg2JukbEzx
	wwJCg4vF/XLzPx7Rk+/+afzwLRB6aLXKcQQu39poPiWbUDfwpDH/HBKK
X-Gm-Gg: AZFdTZdzYjlv7tK13xcjVJlIIkVo3NiIynScRJ5ETf4a0XAse3IobSzUdbukKFU9Ki8
	YLlgkBkhn1y0+lMS1PqXkZ7F++JBFGitTBUB8dHAQgNkrWVtkmLjI7suhT5ddZM58yoQdQzBKP4
	zpDtJGnQmvOkcR7b4ZOG3VTbTvtsFUsgNbaNkCFDk9TpJCX30nZhZtE61+kKpXTerLEFgn5XQBX
	pAQq5vTiPkf6euLl8mYgPzia3ZR4rpsI+k9bWbCWIt4S0t71zMW9FoiTEAl/Hq84yh/QUffnsce
	aT39/3aqSL+CSc9g55mCR0Ss0x5OAUlOcJWc+hkBlwZmJ8jLpvPn8L92SuY+4fyAYaM35SFsSMN
	y5U0OAgUfrmJCQJcJxHrXnm4m8U4ovrScWbUy81nAzk2S50LgzZuhgW8GbTSsbmxpjPsrdivMVM
	4WtwIYTWOUtEJj8i3n/Ix+hGioltatAayaGQgf6d/65IePD61lTHa88x436HAHhedWkUd97ZdgE
	24QwDxpgW0AiTJR9TWdoeAiWwk3FIulUWQt2lELeH9j1qwhSMNcpbe9MdsRsjtlxkhhWpj7M2g5
	eDM8w5dtFS2wNkXsteUGplhjfuXgNngeQw==
X-Received: by 2002:a05:7300:802:b0:386:b745:ac60 with SMTP id 5a478bee46e88-3875218d975mr9280434eec.18.1796575003027;
        Sun, 06 Dec 2026 08:36:43 -0800 (PST)
Received: from fedora ([103.169.241.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm33310278eec.8.2026.12.06.08.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:36:42 -0800 (PST)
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
Subject: [PATCH] ALSA: hda/realtek: Enable mute LED on HP Pavilion Gaming 15 dk-2xxx
Date: Sun,  6 Dec 2026 22:06:16 +0530
Message-ID: <20261206163627.87681-1-bharat.singh7924@gmail.com>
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
index a0fbcae31971..40442c19ccaf 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7977,6 +7977,8 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x88d0, "HP Pavilion 15-eh1xxx (mainboard 88D0)", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x88d1, "HP Pavilion 15-eh1xxx (mainboard 88D1)", ALC245_FIXUP_HP_MUTE_LED_V1_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88dd, "HP Pavilion 15z-ec200", ALC285_FIXUP_HP_MUTE_LED),
+	SND_PCI_QUIRK(0x103c, 0x88e5, "HP Pavilion Gaming 15 dk-2xxx",
+		      ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88eb, "HP Victus 16-e0xxx (MB 88EB)",
 		      ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88ed, "HP Victus 16-e0xxx (MB 88ED)",
-- 
2.56.1


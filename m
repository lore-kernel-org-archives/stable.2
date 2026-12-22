Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956255;
	b=2gUmcaWU8IYBtkYtI0popTpxFUXm0BIB6XTdmWgNSF+HPoAVic5l6tFsMGHLhysp2yk3
	 BYwjR4+LHfVuL7AQSo7KKE2G0Yy3mB7M4RE45u1pBp/kmtjusdU7HO3fiMx+sXe/rwS+K
	 euU1LTR32Ite5YOVVhOaAO7+hgNar8R8yHgN2D2yCQMIOV42LyIr+6xUNSa5agmayasaz
	 sjk6oFRpz6wLkpiQ8Gt4LgVTglTa4hMufYxxP4sYLAHBXt+Ge0rD2sKFPFWLlXDouQUSJ
	 0UxpsFCqiq/jy6igHx/PA2vZVeNqxA6YuSuQGyukCN+aJcoiIjtvDblLjvm3oloNCEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SA2rQ83gOoY0oKlNbL40paxHswwsl4ZOywQmtlQZwAc=;
	b=l+44wX7gU1KmM8dq6X7o6WHn8XZ5KBKdsIBq6/ymKUFofQxjIsrs5iy6bAwA+v3CbcE/
	 7pn7PrM4svrfGpbTLpj8jREWKNkkPidKaYLB8rmlUbzfUG5xyHQgAe7nX8KBXnG8mdk0y
	 xdWQJL1PosZxbB6HP+XZM+t8pOh/6gRTRv47NaX3Uu5cVMBMoWHsuTcyxSnSdrB40sRo7
	 NCj+uje1dXAFDHuWT9dysA/vUtxdiy2YGKmhgUAiyAH3nOKmVTlor7ZsYk0vYJFcuTf/H
	 wOjA2eFM5ed/y+eyWi0Og7OEGSyFa/YPYJOFzug/mpKK0N345NU3Vzec0WNesHob9zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQFDjXkS;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D06606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 16:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D06606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQFDjXkS
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38adbe81e8dso1110693eec.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 08:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956254; x=1798561054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SA2rQ83gOoY0oKlNbL40paxHswwsl4ZOywQmtlQZwAc=;
        b=XQFDjXkSXYtQMdGGN5o6PtND0vaSJBrPMBarAcNLtL6ZsAytsNTIH3bXH8LMVbzi6f
         MdWrXdARFkEPcKu0v8bfbMzFmneFG9WbWMGQnLfCveEP6tljTSkLaM7DXTtBypw4hE8G
         IWGnqj4mCOegJGVkZBS1nR2r5w1feKtyetNLKpyAFe7uhN1eXlQ7L/ngmN7kFVccyuoZ
         o27RYB1uXdWOI9pPrzq7Sxx/BGkIQ8MG/gfN9Mah4cCDhUnrGNcxod6efMpFZeS5X7XQ
         pWn/HN5jwSukUt9adqOSMWEq8Ygfur4Zp4jDjyLBVNvwq1l8r91iHeFFhZQIuY0WPPjX
         0VlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956254; x=1798561054;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SA2rQ83gOoY0oKlNbL40paxHswwsl4ZOywQmtlQZwAc=;
        b=upqkMlRgzph2CTDLGXRf61HlqsoSYJZS+6Xhv7FveQPlrR8ycbYMma9ZuA8nLn11zz
         EZ9n+I5LkSv0cD4e/HYJy8lhn1Yp7E9Uly2ZfUj/43UWIDbuj/wtFjlKCE7mgBgRvfbk
         rjwdzKPIG9W+qc/mrRsFKXSW9w91XRFgsWWi9xdncLrPsQssax4MjNXqSvkn9MZcYRQ0
         bcuXw8aciyScYGTuumyuJSAVvZX3XWPtup/CJZ9XZBsMovMTUO2MJe0gXFdD/MlXWqJK
         GLhCjy1RMQK6G5E+g3xG9o+Knim2oJS3Cah190P4A391GL28tHu2UvHcQpadBRJr1Bhr
         P3JQ==
X-Forwarded-Encrypted: i=1; AL+hErEvkH2sTkZHqqlldWaLnWexUOf1dvR9mHuHBNV15tsg4UMgUzU/q5548EXdOTbUo6j3q9tbXUY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYWzpIUQ1twOcqQnXlfet7u7iBVceWA//Iyd7GdamwowViGfI3
	2+rqRaT2QnzhoYylQAvYSHhreCDjS/XBZiePZIqtnwkgjhG0SCdj7YtN
X-Gm-Gg: AZFdTZdQZIWMUw6AuR777J2zE5fENIArLrI0Loke0RcLvRb/+GD56UtDEo35L6hqQmo
	+GQYAE3NnA4GUv5wWvjzd18cNq0pLJvrJqkefKq+y+u1KI3rET9uwtEvnHMUiprPNEwAysA2Myl
	4v+lKkYg/cVfzE71LcDfEo+IBctom6JwoqA1d82Twd+oGo2zNkgrbgiQJJF5s6q0SCHFly0YG/2
	Y6LTKkTU2mNPThPeeKJZ8X3ip8QNZfa7ld7TLVm4TJOJReq+Wu91CgyJ8qe1EnYzEXhKh4VpEPl
	hZyK0lihHkF6vOjVb0Ycg1cYoJGFHFeLLEdQvfNzr8xmqGsaxrPvwZkYXvvJwfRJyBT9g/8MC3H
	u8/DKx5vnE6xYhwXKBYNRhDwwxUnl9neaMPUxUjgtJ30R0UkCTIbEQ6mEX8vRX92YS/a2k1XUm7
	IieMO1no2Pqk/YrhqkDg49rI21ltmdnxC2rVj13xvzXk9/AZkXUUE692WC9d6igmy2y99negvrp
	qhj4oIC3Ltxu601u4jv0V/RmUcCzwG2L0SX8jIxmevD2LReUMzYCYasYy0YF93RMo3w68gZZUzZ
	SRgyuaDhwy09LViKgl2mCjfH1pPvhiBtE+NW4Z5PMNnGZ5flIuHgL+a8vUaTqU6ENIJfssGrrbd
	T5Q==
X-Received: by 2002:a05:7300:d0e:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38b27839b8cmr3412163eec.24.1797956253435;
        Tue, 22 Dec 2026 08:17:33 -0800 (PST)
Received: from omen ([2402:a00:152:504f:dc53:4bc6:c949:55f9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm43342454eec.24.2026.12.22.08.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:17:33 -0800 (PST)
From: Megh Rana <meghrana2007@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	Megh Rana <meghrana2007@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: hda/realtek: Fix speaker mute LED on HP OMEN 16-am0xxx
Date: Tue, 22 Dec 2026 21:47:14 +0530
Message-ID: <20261222161714.4158-1-meghrana2007@gmail.com>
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

The F5 speaker mute LED on the HP OMEN Gaming Laptop 16-am0xxx (DMI
board 8D2F, BIOS F.13, Realtek ALC245, PCI and codec SSID 103c:8d2f,
using sof-audio-pci-intel-mtl) does not light up because no entry in
alc269_fixup_tbl[] matches 103c:8d2f. Fixup lookup falls through to
SND_PCI_QUIRK_VENDOR(0x103c, "HP", ALC269_FIXUP_HP_MUTE_LED), and the
firmware exposes no HP_Mute_LED DMI OEM string, so no mute LED class
device is registered.

Probing vendor node 0x20 COEF 0x0b via hda-verb shows:
- 0x7774 (boot default, bits 3:2 = 01): LED off
- 0x7770 (bits 3:2 = 00): LED off
- 0x7778 (bits 3:2 = 10): LED on

This matches ALC245_FIXUP_HP_MUTE_LED_COEFBIT (idx 0x0b, mask 3 << 2,
on 2 << 2, off 1 << 2, polarity 0), the same quirk used by 103c:8d07
and 103c:8dcd. Add the SSID entry in sorted order.

Tested on an HP OMEN Gaming Laptop 16-am0xxx (board 8D2F, BIOS F.13,
EC 75.54) running 7.4-rc2 (plus the GCC 16 rtd->num_components = 0 fix
from tiwai/sound.git for-linus in sound/soc/soc-core.c): ALC245 picks
the fixup for PCI SSID 103c:8d2f, registers hda::mute with trigger
[audio-mute], attaches Master Playback Switch (numid=10) to
ctl-led/speaker/card1, and the F5 speaker mute LED toggles properly
with mute/unmute.

AI tooling assisted with debugging and drafting the changelog; I
reviewed the change and verified it on the hardware.

Cc: stable@vger.kernel.org
Signed-off-by: Megh Rana <meghrana2007@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index a756e0076..414878a37 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8032,6 +8032,8 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8d01, "HP ZBook Power 14 G12", ALC285_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8d07, "HP Victus 15-fb2xxx (MB 8D07)", ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x8d18, "HP EliteStudio 8 AIO", ALC274_FIXUP_HP_AIO_BIND_DACS),
+	SND_PCI_QUIRK(0x103c, 0x8d2f, "HP OMEN Gaming Laptop 16-am0xxx",
+		      ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x8d84, "HP EliteBook X G1i", ALC285_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8d85, "HP EliteBook 14 G12", ALC285_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8d86, "HP Elite X360 14 G12", ALC285_FIXUP_HP_GPIO_LED),
-- 
2.56.1

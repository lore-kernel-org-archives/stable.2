Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832510;
	b=P2s6HM4YPwWqUi+RWHSoiOMqetVzf/kJ88fRJd5qaKn49uDm8OgLfEeLy6fJW+6WFsHQ
	 MiFhG37punRTuwIMWWVCF1Xk6G2x1JangpY43khOYCb53e/hgbr4BGrRfNPfp1UQJOWQh
	 4RmBoFnPijFv2BF27yRjuSObJ3CKiQFHo+tmIVKmH9m9SgtTzmbHipHozVcDyG94gMzjK
	 K29bY3LaXQr38RmOHXGieNuDFlAoigmpUNZJjDImIi7cgyJIfzsO3OOXmgUBApQhzY5tY
	 63eRrNEyYwwTyn55e11A0OlYruG4IWeHy7WMbx4hC0GAf4xtpXwJPZHpC/9xl2ydERg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832510;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=DsjaN3NBf3ROF4TPCofq3nbDKNOIoSi43zwCg384r7o=;
	b=Lx8JPlIr9giXTAjMWjdOlxYBYcTmplMq0/h+iaG2XiG0CweggdVjX+sPLjLcFQuS0txa
	 BBONfjxECj4zHeBvf8gl8KXzhEtkQhv//JdTq03oVEB5XB99PM65jVFqV5663nDq8d1G3
	 H+pPOOmSXMLpOEQvQ9llglIwh5Rd8BEI7OnGJgRdlB4CGLaSKUWL88V82H8Ds4Y7fpFHP
	 RpFFNvrzkHKwb58fijyFCAnm7sMPdiJhqGtf/KsArKJ2IXekyEy4rnOhN49IGk8EoB3cj
	 QmVR4DTDKRfDbjgGJVVpkpuX/81yTz/oVFbe6dT2xsTaLDfYWkxCncFQVvhe5sJDC9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ismailbahloul.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4416606A330
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 16:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4416606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ismailbahloul.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso10446875e9.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 08:08:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832508; x=1797437308;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DsjaN3NBf3ROF4TPCofq3nbDKNOIoSi43zwCg384r7o=;
        b=PzXt+KxZoeQLd7YZxIlpGBQfcZ9gJhZYHOahArCbzJhUrS+yesRVg3vkf3+JbkqVI5
         6XLZy2wfAXCMUhzgLh5QimaFBc3WrU+WiVBthdSZG2a9bj7vORuw5untj1fgb5xZCyb7
         plhuxheunVVWuxwRrpk18oXQXdHG3WFO/wk2iLTsdZ4tMLIBemfCLPJv75NZAtZH+JZy
         nX7JiPS/ssA4oax3OM6f0Veb4OeVZ48P/fg10122RYpjTsGGFNnn69RjwfeIbAruTVmY
         WPqzCzo6wDtWcQRkaxZpr1R1AR50NJ1K4lTTHUkFcLiuitDGFUd681RVqluzw3h+IVEL
         dLUg==
X-Forwarded-Encrypted: i=1; AL+hErFtiFOmBOA7LPcmQb9ZitgXEn9yIPaNCLug2UUUARPr0Hp0BhRXxAHA2ispr8mouXVPswzJEhM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nteyyWlCx1X57hDi3rdIcFj80vIUKGvPx1G4pjGVraYwFft6l
	f7rk0I0f54FBe6aQud6H+DwSrJj4mFddoPouLoXGO31+7zq/8dHGLP2Z
X-Gm-Gg: AZFdTZcdxnb8NK59XthUGRviIz7JZR0RShjBNYxl6ernnee2Jh0tvFe+LFydjbsxxqx
	Mqd4MDnrOGEmI5qjcaa0eMslZB1P9ZF9ZR/J9nrQm43YCjCF1FrQCFlpkjqwb0YwuaJdBgLeJl0
	K+rH9iLEqve3wtw9FXE9edkGZdEBn3v+R1ETEBGF2stdwQzqjjMzDpKw60R9FOo7PsOVfZz63rW
	nLjWMN2yIJDxpj5hQdkokLlczZ/0uDsG0TKpyfgyq644487yCAzHxKzEkHJ+hP9TLKBkvRsNxWh
	v4dyzjBn+kFZiyjERSJBNVHOPlEjEUUm8hu+GIdWGscrpCEjF5V5GtAcbLuIw7gwz66nlaC7CkT
	ZoZDMlhmhD88Bmd0s6JNVCxyCyPRzWjzpW4E/0x59dVjjIWVhvTCM3RfF2+lnc6tYvq6i602NWy
	RG631Fdh6UR5njhStQmMkT8ksx0Mep6vP/kUfz3KgDM006V+6EN53aMhXJitB4MtrSLDXumsIRk
	fNeUCepCnV0Zv8LMY73laQ0UOLCYU7NmDWLN9tQRXJU0RdtVfW/yPQhMZLNO/24FTRgYi+sClcM
	1bLdy+CMYsv0uEtrOSyRGBhSjXxSYxHtX8i/PdBsTGaSIj6GI70CJMkwVFKBaNob/QAuSkQQfgQ
	/KMww2hJtvxqdMjDriFfR5ZRJkenF8C3C/mUgVfeU90yiBkt0QeFZ
X-Received: by 2002:a05:600c:4e01:b0:4bc:866:305 with SMTP id 5b1f17b1804b1-4bc0ed2ef3dmr63123265e9.25.1796832507774;
        Wed, 09 Dec 2026 08:08:27 -0800 (PST)
Received: from cachyos (2a01cb0c82caf900a186612f304bfea5.ipv6.abo.wanadoo.fr. [2a01:cb0c:82ca:f900:a186:612f:304b:fea5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm7195354f8f.52.2026.12.09.08.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:08:27 -0800 (PST)
From: =?UTF-8?q?Isma=C3=AFl=20Bahloul?= <ismail@ismailbahloul.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Isma=C3=AFl=20Bahloul?= <ismail@ismailbahloul.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ALSA: usb-audio: Babyface Pro: keep the mixer value out of the index bits
Date: Wed,  9 Dec 2026 17:08:13 +0100
Message-ID: <20261209160813.28623-1-ismail@ismailbahloul.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <87o6b51pc4.wl-tiwai@suse.de>
References: <87o6b51pc4.wl-tiwai@suse.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Babyface Pro mixer controls keep their register index and their
value in private_value as idx | (val << SND_BBFPRO_MIXER_VAL_SHIFT).
Commit e9606148a671 added the main outs at index 992 and widened
SND_BBFPRO_MIXER_IDX_MASK from 0x1ff to 0x3ff, but left the value
shifted by 9, so bit 0 of the value now lands on bit 9 of the index.

Writing an odd value to a crosspoint (index below 512) therefore sets
bit 9 of its index: every later write to that control goes to register
idx + 512 instead, and the control reads back as value | 1, until the
module is reloaded. alsactl restore of a saved odd value does this at
every boot. The main outs already have bit 9 set, so they always read
back odd (an unwritten one reads 1) but keep their register.

Shift the value by 10 bits. The 18-bit value still fits.

Seen on a Babyface Pro FS in class-compliant mode, on 7.3.6, writing 1
then 32768 to "PCM-AN1-ADAT3 Playback Volume" (index 168). Without
this patch the second write goes out with wIndex 0x02a8 (index 680)
and reads back 32769. With it, every write goes to index 168 and
reads back exactly.

Note for users: a state saved by alsactl on an affected kernel holds
1 for any main out that was never written. The old kernel skipped
restoring it, since the control already read 1. With this fix the
write goes through and sets that main out to 1/65536 (about -96 dB),
so those outputs come up nearly silent until the level is set again.

Fixes: e9606148a671 ("ALSA: usb-audio: Add input gain and master output mixer elements for RME Babyface Pro")
Cc: stable@vger.kernel.org
Signed-off-by: Ismaïl Bahloul <ismail@ismailbahloul.com>
---
v2 (Takashi's review of v1):
 - sent with git send-email as plain text: v1 went through a relay
   that added an HTML part, so the lists rejected it and the tabs and
   spaces came out broken
 - no stray text before the commit message
 - Fixes: on a single line
 - address in the Signed-off-by
v1 reached only Takashi and Jaroslav: the lists rejected it.

 sound/usb/mixer_quirks.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
index 60ac92a1c..7614b73eb 100644
--- a/sound/usb/mixer_quirks.c
+++ b/sound/usb/mixer_quirks.c
@@ -2920,7 +2920,7 @@ enum {
 #define SND_BBFPRO_MIXER_MAIN_OUT_CH_OFFSET 992
 #define SND_BBFPRO_MIXER_IDX_MASK 0x3ff
 #define SND_BBFPRO_MIXER_VAL_MASK 0x3ffff
-#define SND_BBFPRO_MIXER_VAL_SHIFT 9
+#define SND_BBFPRO_MIXER_VAL_SHIFT 10
 #define SND_BBFPRO_MIXER_VAL_MIN 0 // -inf
 #define SND_BBFPRO_MIXER_VAL_MAX 65536 // +6dB
 
-- 
2.56.1


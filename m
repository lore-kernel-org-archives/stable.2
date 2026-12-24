Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798150811;
	b=ghERg2AAVxkPGf52+gvu3X9pZSMDLijkxacOuFbcJ/1sTfthj0fplBKR+ctMbrVFFdkz
	 j0GeWco1HCtPBoBqdFvQ7r6ogmkAdp7frPQNw3hTOD6vb2EMVBYPUH2OK5mridVizfGqH
	 yiAYsn/KXi+uDcEVlhp30aIP/jEQo137Snx8zHFsnGhUmm1M/rr1Wh6g74trKPor5E3cC
	 9oDrEsYWbyyywYIGKQ2TeKPNUOzwicnUrTBJDRpmO1xSYq+aynGlM7CB5IGyQw5h5Wqhk
	 rCOo3su97yU6lTIGVmMmFuwr7DxGsslPQeA6Jl2rsaBa+FzWB0YJTRaYDJHwva2iyQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798150811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Cc:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=HXpwWtXO3dgTynIMvHX62dkLfw/+DZY5rjVLH52qHVo=;
	b=ApbZUx1Jxgdp777xCUAQqfF4I7X7WLtOvr/Kmf5PUZJjs93JOo4LUzYDUaKv714r9ZLk
	 ZMMyJKO/MgJr7Yw4Q96mugQYwflbXxrX9/+APmKYD4Oxi6OYSFk+4Z8h87Zht4GI7jjZX
	 jwCWa8qLyw4vYkODHjn0/ttUm4jZVMbM/2LmvzOVvml1QCmgbMn/nV9AOZdeG4qj7ql/m
	 gpJxBe17fKU3aPTbUuf2CPM38m57ctdrB88ZwdPyGjH8SrtvYY3iy8Khv9U6QPr6TyCrm
	 kFSRF/WuXSSxwd7slmJKKMtxJTSFko7FnlSomfYSQ3QbS5JSoBXDLGBCYwO9ug78KsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LVV71ONg;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FBE3606A320
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 22:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FBE3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LVV71ONg
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3bed8664bbcso26073511fa.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 14:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798150809; x=1798755609; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:cc:subject:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HXpwWtXO3dgTynIMvHX62dkLfw/+DZY5rjVLH52qHVo=;
        b=LVV71ONg93KY1W8QT+XfT9feRro7cQzw37EaBnXg0VPs8Okpk4rcPE7YB9q66PkuEh
         8bNALAbVmievRrt4201WTBBDNBOwwQt8wNAZ8F6rMyqzrQrtP0E1U14Hm0vi7EsiPp4J
         uzwZQTssXAnRou5LLhV0Mb/dTDtP5soGfY4KvD1BiXtHUgoP6x9GJPAD+2U9/jDDzaYg
         3xxvPTffVpc5CgMl7MXXXJWKeg9wqcJebajqm//Acv8rQ0/HZ/6lUI4yRl/bK9aQfedM
         Z2lKPcQg0wYvrvtTkqWCrjiolcFBayMT06XktYPim4D/aVQiqfJ2Qv1FqYIBfe++Epbm
         2t9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798150809; x=1798755609;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:cc:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXpwWtXO3dgTynIMvHX62dkLfw/+DZY5rjVLH52qHVo=;
        b=nxPmPir0b4GgFBcR0e6QqDsF/9ITWO6jVWihniVhLAVvjLx1oajSvelRqiSRs7Fs6n
         ScAqmtoap9KyqeT2KHYWssrIg04sYCwE1v0Rm7wdTttRYQ0W82cMXOA07MIwJjFy04ZT
         yE7/rr0vqF3p9zhrrLwAqWP6lyCwnvM2ZgJsnQOHW8heVPrg8ydmh3YgTjJsSy43YDsj
         mnNCpsCr4O75O5Y0GISVyWuEN4fRIIOHiTtWRsQpqGLLH9BokzFFsJB6CINaQRpOmNIu
         dzObYbZJILs4Q5jxZyVgu5Xy1Qbnw0yttba/76ao85FGbH7mJvKxkLCeyrlmztK/pLO5
         XOuA==
X-Forwarded-Encrypted: i=1; AL+hErEH7w3zKeyyXXpYmwUArapZdRGKPjj0GIlpotVp52R1gnlDu9cp8WhrnuJ0gu/Z5T86fGQJnew=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHR/jaqDGsz0QgXEb8yY5Dh3lWoLSpORe0hFXTYJiOpYTVbrDq
	mDx/C9DaDYUZ6H8/9/Y3G3S+qhp1iJjwM5Lwa+VaVu5Eve9MygyNpxgy
X-Gm-Gg: AZFdTZeSrOwpjCw8j97lOPQFSsvfaf8myhs2WlLH8X6jSm04G0brYV50C0TxsnYYHZJ
	21bT+wJlUUnQy8tfneipJ9xeru+EPG9N8Xut8qb1/NJM7nIbuBEV09n7Hy3UgQrbAXJenQjEMb9
	52nvl5h9sQIIy6/Cje0He2kWEkGHTGoTIbFUt2GHugzTM3VE9OcRgz+mP2pYGapelGxEs7Nwxc0
	vEF6C7DOu1B//pFhYAStyBG/z7eaXKYFoNr77s2O3Ex+k8XAZXtd/JnJc3uy0uLqkFgvrQZ1J9N
	Q/Q7PEJD14cw+6vytBGNg4J/Si3Zpm507x6P+/7sGMMCFbEumc3d69ZDsxF8DDk90WZ5EB7ij/J
	TOJsFwtI9qPvM5kkM9IJdCd8T/ZAQXHGWp9ABuvIHTof5P0QJpieohqsLnqUAV7ZMJtHhLzp8hw
	E0oy/DmfjoBHV/gWBth3BAlrelvaPNMZpPIzYMHoOjSv8rzGe28OeXesJTiA5lRVLyKktlpTeE0
	UdkzoVpBWpZnM/+3winwZ/Qc6ZaI2+ih+ag+knJuWUThNKIGEBwCQ49uz5goAd2a+FgZC6FOwWg
	pZPZprcCfgr3O/9YGVXfGu1VztT5WQHfHsieRJIJpVzxZaVsvDL5prDMgpHnfnlK/3VP72nTpMr
	SyJM0RA==
X-Received: by 2002:a05:651c:984:b0:3b0:4980:a116 with SMTP id 38308e7fff4ca-3c254b1f03dmr23382911fa.22.1798150808866;
        Thu, 24 Dec 2026 14:20:08 -0800 (PST)
Received: from [127.0.1.1] (177-35-53-37.pool.ukrtel.net. [37.53.35.177])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bf722cbe44sm37457311fa.1.2026.12.24.14.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 14:20:08 -0800 (PST)
From: Oleksii Voronov <alex0plays007@gmail.com>
To: Takashi Iwai <tiwai@suse.de>
Subject: [PATCH] ALSA: hda/realtek: Restore mute LED on HP 250 G6
Cc: Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, Zhang Heng <zhangheng@kylinos.cn>, Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
Date: Fri, 25 Dec 2026 00:19:43 +0200
Message-ID: <179815078385.17714.12568326150446907586@gmail.com>
In-Reply-To: <2026-12-24-1-daily-reply-0007@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-200-sashal@kernel.org> <CADv=UDdSxi0YCUSkA0dnF_xQeE3K21GQ_HKPM39t+HygqS6SEg@mail.gmail.com> <2026-12-24-1-daily-reply-0007@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Commit c7096486dc64 ("ALSA: hda/realtek: Fix quiet speakers on HP 250
G6") added a PCI SSID quirk for 103c:832e. Before that, this machine
got ALC269_FIXUP_HP_MUTE_LED_MIC1 from the pin quirk table. The SSID
match now takes precedence, so the mute LED fixup is no longer applied
and the hda::mute LED device is not created.

Chain the speaker fixup to ALC269_FIXUP_HP_MUTE_LED_MIC1.

Tested on the HP 250 G6 (103c:832e): with this change the speaker
coefficients are still applied and the mute LED follows Master mute
again.

The regression was spotted by the LLM-assisted AUTOSEL review of the
stable backport. This patch was prepared with the help of an AI
assistant (Claude Code); the testing was done by hand.

Fixes: c7096486dc64 ("ALSA: hda/realtek: Fix quiet speakers on HP 250 G6")
Reported-by: Sasha Levin <sashal@kernel.org>
Link: https://lore.kernel.org/r/20261221171316.1184659-200-sashal@kernel.org
Cc: stable@vger.kernel.org
Signed-off-by: Oleksii Voronov <alex0plays007@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 2cc76b251..7ee8fa4fb 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -5226,6 +5226,8 @@ static const struct hda_fixup alc269_fixups[] = {
 	[ALC282_FIXUP_HP_250G6_EQ] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc282_fixup_hp_250g6,
+		.chained = true,
+		.chain_id = ALC269_FIXUP_HP_MUTE_LED_MIC1,
 	},
 	[ALC282_FIXUP_ASUS_TX300] = {
 		.type = HDA_FIXUP_FUNC,
-- 
2.98.0


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798056934;
	b=Ws3e85qKLBfin1J54Ued9FSE5seeR2NnzJmFmFPAEEYyfuLKONwllM4IpFA/XtwrGYRT
	 ckvxG+LnM141q88e7RYh4fcIkpMxgtP9WA2s+UCdsV2e3cbZAOwDbJynEf+jyPotWFcj0
	 yuGHCZo9U/Vl++SFDn6/R7s2lETGX7DQ0XZpD4iMDIZ6R5V8OSoZ5gRiTq7G7C/ot5/Iq
	 p2bZQ3n07x0l5TC5siZYc95wryodhf43JABbYVoQ+xSw9UMcOarHHtnvUnXJRW2YHZEB4
	 MDmskOTp5StIs0ilH5+gix1VJaqaHMUDm4kRV2jzRNumqDCQhX/rPBRK9/zRrJWy83w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jefIdVH5yplfiU8jWacBR4E5ZQVwEUJzjnDcLERNkOU=;
	b=aiUeX3UJZ405FphEJyvVVAoqjLbR1paJdFRIxkME7B3uexjKCxVp8t5ukHDdErgpYIUZ
	 y4t1k7P1y455mMtJHWPGycSEP1fz5y7AcnEstdW7iJjqxBqr0c6L66fmMJ+bhw77ez954
	 eHvC9JGc7+NqYHfIi55kf31mq33z5yplWw9/63qSUPMSgM9makYtJXNMP1F597qZkBnKI
	 a4oR4LbmZH+tdbqnTXpm9C4r8kiu+SotXm0BNrpHrNMKls5676guqLuRtiHlm4ed89sLR
	 dLiJDcTovgCi+iXTimkf1K30FhLO1sYJM/rxLUIPXwLo46PTUjpv5ITgk/vY565PhvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NFMTg/RB";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A2D606A334
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 20:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08A2D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NFMTg/RB
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so2210641a12.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 12:15:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798056932; cv=none;
        d=google.com; s=arc-20260327;
        b=Z7Ck8o9yjK3/Dw4lXW+aLqJjFggzdeXwsA8aye3VoLfLwfEbJkvN7v99s+EfTCLhPS
         Ey9FVq2NPelXmcAhKr/iquMFOgCmaf5sXCGIgnepciuvOLFnUthw/T4KJx/d6tNqAOAd
         ku2rSV7zJ20G4XgPyftonGHhVvWG23kcSkJ8cVpaffSEgbsC7rkb2RxzbglKaFCnOp+/
         yE5MxwOyKQlGzIp/YQl1LVOElZJ4/hGx82aXrzXtMlsW1EFSj4VwUzwa9Ipi393zinYk
         hQ7ezAc9abNPkk1050C4RtL3lKz45QoXPZ7ttn6A+2hyqtSXBJLGC1Uf5wki8jI6XaPb
         gUqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jefIdVH5yplfiU8jWacBR4E5ZQVwEUJzjnDcLERNkOU=;
        fh=KwBG54m0gXER2GC1MsM1yCbv7lJ8gol8BKqFN8AyNgg=;
        b=B4QyMPJsovQ1yturCZgOjKWOuPnaQ5NrnkE9cVULDDGpJByGwfP1E31a/28bWImuf3
         KvVOEI7p1zyihMnbexSRjWX6imrxUNz/DXtZ0JhtomXlvYjdDMqYK9EV576Bpu9Xk8kg
         m3geJNw+7kHaNFXY6jjYxAL/oWAwHL6dOUwaWRwtz87Qm5DLy+Kerpe/W9SdaNU0Wlw3
         bd5XhUdZoT82Q6XjJDBYGdGQ6zF6Y2NjMYSwWwjdm4swEIdr62azMNF2E2eMPyloencZ
         gMDD1BjR1kqsGCvPcBRbcgmJrrb0pBoIGJAvByenyqYvPFfnk6hrMBMBebq1airzD1vU
         BKBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798056932; x=1798661732; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jefIdVH5yplfiU8jWacBR4E5ZQVwEUJzjnDcLERNkOU=;
        b=NFMTg/RBEcbpL0qJDaBdxPsiIfJjMnm8ZVRQxSJrNH9PVwB+rxAhhdTE4gjYFVovmA
         1AOgKd3YGdQce8MF2JDbkqfImMr4wM5NhxKwcsfjnSesLnUhXVILlRB9JkvJa/sNsscX
         qNT067u/DMzTObp82U+NPw1wp0SphJZBQlZXZjyJYGCYlOdisT6HjtnpclODGQcNrWhu
         JaPqldhkNNtN9ORHNdW6jRdnH/pOaKy2+lZTOAPWMFMW44cPvXveRDasqarQNeBurrF5
         QsoOcdORhWF7l5KoYVJ7ZsW29PsAQ6r1u+1J5v2dN4HlA8ljjp0WzGNH2jrzwUP+01R4
         xx7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056932; x=1798661732;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jefIdVH5yplfiU8jWacBR4E5ZQVwEUJzjnDcLERNkOU=;
        b=rMeHhBC8ESfb1SjmJrjhUgqLZLJ1rb+52Dm5ducIuHSO0m6R9jIn2QN93ov5cROeDv
         OHkjYMU/j76K7r1220rhfqhT3Q77AXRtrfF4nzYHI2HUzVNSLPdDid0g8KdAyn9VMumk
         rnsH/DSGiWIt2AWdcI8VwblEdWPE20yRUc36fJrIKfiQ0l/yHl17q4l1BqAauMvsO0Jy
         r8aU7QN6SZOoIeG3ctBeI+WdYttZ8mgVPCQOcL1iVGHX9kAv6mITR+7wfFO87z60SLM1
         EAF8qCoaIr7Aapj0lEVT4O9fEMrExGjABQGcUWjl4UetLLiCToLqxuegxBG4SV4DviFn
         g+xQ==
X-Forwarded-Encrypted: i=1; AL+hErEihLLv8dD+vaky62pm+GvamlzjpMW82vjNOwQuBACj1cZqhyg6x12IauNi+EWdL+eq6ggo5O0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM6lUkPkfzcTIRwdqnJ4Utu0Lc55EU6T49zIE6PlSSWiW7er2c
	T2WHRnCJPbL/jF9kUqjvkT0qQTxy5TzJo7d6iexpjLh5iKoCOTeBEnVx2L1mHdH/w1zoU/EfjiG
	A5NLbN/Tgk+/fYZcAypPTvwfFEJoc76I=
X-Gm-Gg: AZFdTZc1UZf7t56YU2v+y7EvMGEEK2lKgy+W7K6ROSynu1HHfNUBrRKpLMP6BewyeMh
	Wmc3leb1P7z10n0OLwr5Bw9eMG3DPjmVTsfjQEW9ZDMWcGiBR2VTdi7rzSxRvk2+2CfT2zRwAR5
	7MF3P9uv4v9Xg3fSaRNkCP4zgcc9DfbuiN3OdujuDTuqQgvi4wpWe4V+bm79goYx+s0De/34uVM
	EY0EPOlOPI3Dchn/Xz7yin1w2mNudDwZdN4tOc5LUO7Z4y7tlQ6GhvQeyD1dRqRtesmG9MgnVLG
	lpBoXseekDZmj6e0MSEcRyJz+XXdovWnU+QogHSK1FlttE7VvHxXWxvbVW9/FbchpQb4iyKAYmG
	TWaE2s8RdtJNJPf8p+j91kmuOhdTEpO9oqeHJG+Pmqj7Q2Epdogjemv0H
X-Received: by 2002:a05:6402:3717:b0:6bd:37e2:d068 with SMTP id
 4fb4d7f45d1cf-6d2ff300e76mr3992155a12.8.1798056932171; Wed, 23 Dec 2026
 12:15:32 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-200-sashal@kernel.org>
In-Reply-To: <20261221171316.1184659-200-sashal@kernel.org>
From: =?UTF-8?B?0JDQu9C10LrRgdC10Lkg0JLQvtGA0L7QvdC+0LI=?= <alex0plays007@gmail.com>
Date: Wed, 23 Dec 2026 22:15:20 +0200
X-Gm-Features: Aa3M54qvPKWQeFpYwbsH7qeVah7GN-0-sLXuUiLVbYnDsLlOKLH4G50mmwj7HCo
Message-ID: <CADv=UDdSxi0YCUSkA0dnF_xQeE3K21GQ_HKPM39t+HygqS6SEg@mail.gmail.com>
Subject: Re: [PATCH AUTOSEL 7.3-6.1] ALSA: hda/realtek: Fix quiet speakers on
 HP 250 G6
To: Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, stable@vger.kernel.org, 
	Zhang Heng <zhangheng@kylinos.cn>, Takashi Iwai <tiwai@suse.de>, perex@perex.cz, tiwai@suse.com, 
	alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 21, 2026 at 11:51:55AM -0500, Sasha Levin wrote:
> Hardware testing of the chained form and the physical LED outcome
> remain unverified.

I tested both forms on the affected HP 250 G6 (103c:832e), 7.4-rc5:

1) Upstream commit as is (no chain):
   - speakers: fixed, coefficients applied as expected;
   - mute LED: broken. The fixup is now picked by PCI SSID, so
     ALC269_FIXUP_HP_MUTE_LED_MIC1 is not applied and the hda::mute
     LED device is not created.

2) With .chained = true, .chain_id = ALC269_FIXUP_HP_MUTE_LED_MIC1:
   - speakers: fixed, same coefficients;
   - mute LED: works again, follows Master mute and zero volume.

For reference, on 7.3.7 without the patch the LED works via the pin
match (ALC269_FIXUP_HP_MUTE_LED_MIC1).

So please take the chained version for stable:

Tested-by: Shredrum <alex0plays007@gmail.com>

Mainline (7.4) has the unchained version and needs the same chain as
a follow-up fix.

Zhang Heng, Takashi: should I send the follow-up patch for mainline,
or would you prefer to take care of it?

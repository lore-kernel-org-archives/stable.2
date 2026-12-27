Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395191;
	b=177fRQ1556FnbDO1qzHRYqBARGpP3DnR3P5FF6I5KvsqfmGhL12ezC86scnDONt2iiqr
	 wsfCVCsBIuStwbekoz6otL2croeLkiHr893VePklp/Vcmar8KDOWs20rB2ChUaLwSZf1O
	 S5CuDpdfA0McwIn5G3+PcFP0ctQey9puc0BGbvgVYbA9zN2coSeOUSsjeuQl/Q+ZMyLit
	 aRChF+hPlzvqUr3GIhyKFlxJZnU0MKgfMHozqLI3l8+doN2w6Bovhyx+Yi9vtiTah43vD
	 G7eZdva3O5deN7cpwKshPk9kT2wEicKulXLz3OTNEuzrCfuZ8ejRrMua51IGGsa1IkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vjoLoSIRXWImBculdR4IfpiPQ0odNdYtr3aVzsQHmxE=;
	b=Nf7h6iBTKOUjCPltKsUaups0UCiLb2CzTgMuypV6Me2VoXnTA+FiFpYgGp7H6hI1kY9H
	 BHBs00fduKGNGS2viWvXxJaqlICGm/8EuvW40O9Dv5UYhysF9ePuPGpGI/G2tC3vqCvUn
	 UevOrRK36J9zfSq0E4kRJ20rGaHjqE3yfTSZCzLVps+XR3kaMvkcB9zxJhiq1bhZz5huy
	 9yCccFg6QA6EXUAzLHQF5/saEn0RrpW47RnOcPhxJ4yLw3tGT5Yw+wH+lqMWmWjVm3+xM
	 1r3Sk8YoxA/6gNZlb2DZbjg0khyIi6ByJaVShWB91r0b1HgooK+xVtMXObxie5yGp1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOuTAzRL;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968B3606A31F
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 18:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 968B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOuTAzRL
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f7656669f6so26589905ad.3
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 10:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798395190; x=1798999990; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vjoLoSIRXWImBculdR4IfpiPQ0odNdYtr3aVzsQHmxE=;
        b=aOuTAzRLVLpnAkBytBGoeY8SQOcMTfyvvbuTfWOuQ5RKsj5MLCImXcvxlh7EFcovlp
         AjlDWQBKcAoCwpC1z9LqFNZKSkSofispUEBw5l1xDtNb42AuPXejxMhTVIPc91nRZSdX
         FA3W0eA0JbW0WJTiIzZmr+hdF+vlCDyStvdcXvSLLojMpI+TS4qIJ7s93c0OEAHWNLhl
         UVYSQIMS9ygnAXouwLiXeX4eX82oJ7G9Qzgy6ZoVIJEdgelIdt9CL/bIw501LpTaHv07
         IKUwrsIKNTtysmd5btn/x4hQuL96mXNNowko2S3fPDbVKkCGGmjaGUkl1FoiQWKWU3+T
         tbBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798395190; x=1798999990;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vjoLoSIRXWImBculdR4IfpiPQ0odNdYtr3aVzsQHmxE=;
        b=aZlzweChkMNnJzpZ2Vn3534SS3eewvYjyPmj7XT5WYTwr+6TZpNjzPno3NbvVePvhb
         cZex1bmMml5Y5jLXYP4u8DXlIv5IN3jOkp7c89im82Fjt9bV9Zub5GVemXwiGCeAFKDo
         xw8kp1Vh6LvA42JSYwBpF2JdOmMKSiOIhUW4BfgyftJt+EAhw93MRmN4lRIlp6POh6Ug
         gSHGPpx8BvJKip6TzNtDjtFfmACWFmVPNVIOG+XY1j/J5TCvHZ8URth4gNL9RrSl0Uuc
         vwVXG4JpGjezSaUmdYPEP9bZ8Jan9bydy+gQzqqeKrfPLFfBNXjzl7M1fmhzyLvs6GIQ
         GZSw==
X-Forwarded-Encrypted: i=1; AL+hErHFbybFNmMwDRt/SOoXLMoSz1JFJ4SOIhMq2SJVXLPHuFM6YxpdI992FsG4wYsYtXFoE5HRCYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDm7mcsB4mWVlEZGADavYWLG9vATDdCd+gogMhQGaHDLhYmySA
	rYmGLvwirlV9fkS/Jv54q6jPSW8gPfJpIQuteIu9sZNqodf7KfIx8P/0
X-Gm-Gg: AZFdTZcOsPDjPzpLXOaVV9O2skRezmFts3Kxwj2IixjQT0VOHtCedyn1pGaQ5w3Dhyf
	BPZu0Dzv8tDcMTIqCRzmWniaSyiCO+CBIbiwcOar6eVo+c0CdxZtAyaiXPtRj2UTSneBEX75lzJ
	zOSWgEXNdfBfpcJz3PpliR4GiYWaYeA7aJ1nm8rQnfDIsTWWCJFBjuK0lBFiBmO18aJinN+1AJ7
	zHjPmfaa4fVgySO2Dhxf5X2fq2gKSqwvI2XvOXEU9rHkFzHDjt2HxHA4J+rcT5vgiLNzQWGknlL
	roviHtNeUVtnS2BG9RjmKNtIyTZJ8oJOaCOIz3mkobBPZboiUEvRD/sQhcMhYILXk/BTBzqS8cA
	SAG52/1NmEJUgc68f1LF6fT+KetvF8QLMARFtolYMAai3NLmPxV3U5az3WRS5n813bfVYCPjux8
	j50EABj+/elZ7bnGp4KoYMsV8pmMQloKj1NG30EvtSyaOasL0RWhnJ2pn87L2D9bj2l5+r7ZtEe
	+59zKQ0sNk7wyk3bi3VjZUFKZc4shG0munbkerT+JJVSiMbf9CcKfu2PGkH49lA58HotcbfuLNH
	OOMVoMbKSScokU3ADSaHKIBfGtxHlsbmlMtO9yLbMFIvOwWne7S7zgPJUto1Ff2ZsFnOzu+GiGo
	o+J5xG1wwCGTTAQdQgz9RwiZiKlDyMeymM0LViLfnwahtG5KIRp4iOCud
X-Received: by 2002:a17:903:9cc:b0:2f5:323b:cb50 with SMTP id d9443c01a7336-2f7723a4f45mr172355795ad.42.1798395189893;
        Sun, 27 Dec 2026 10:13:09 -0800 (PST)
Received: from [198.18.0.1] (ec2-18-178-30-16.ap-northeast-1.compute.amazonaws.com. [18.178.30.16])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a511353sm166018365ad.54.2026.12.27.10.13.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 10:13:09 -0800 (PST)
Message-ID: <2327107a-14cd-451d-a697-b9327405b698@gmail.com>
Date: Mon, 28 Dec 2026 02:13:06 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] Input: xpad - detect protocol for GameSir 3537:1004
To: Christos Komis <ckkomis@gmail.com>, dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org, johncarlo.b.austria@gmail.com,
 doublej472@gmail.com, stable@vger.kernel.org
References: <20261226234013.11002-1-ckkomis@gmail.com>
Content-Language: en-US
From: Edward <1971701189a@gmail.com>
In-Reply-To: <20261226234013.11002-1-ckkomis@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

|Hi Dmitry, I tested Alexander's patch on both the G7 Pro dongle and T4 
Kaleid. Both work correctly, including the G7 Pro Share button. I also 
tested Christos's v2 patch on the G7 Pro dongle and can confirm that the 
Share button does not work due to the missing MAP_SHARE_BUTTON flag. ||I've sent my Tested-by to Alexander's original patch thread.|


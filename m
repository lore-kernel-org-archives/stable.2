Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397115;
	b=Gn4HdgEChAy49/aCrN5wxpMpyca8Fvrs2mDEhh5h1viurZXye7kybZhFcvfQ2NBmLpUy
	 pGIcFWdl0YFeCUJfoUXHgFqy05uidhyLV1HR5wk2tpMPFb/cQScEpDDxklOER9515XnH3
	 h7Ux5omGl6q2BdvtaDHEJApJOX16Ub+nqKXDiuw4cb6HWXSNd3BFiUlKJKryxafJrOvxd
	 WvuRF/OosS5Rhuq4vbJPOg+gR8ehCyd0O1Exf49GMFT72MLDQzvJkyuotzfDQXkKbKs4q
	 Smm30YwaplHirOzFPwiq40L/9TudrkusSbF+fUSUFudMvM02Zf0pMhAOSuQ1p++IqBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4Ls0D+/Uovwy8q9zk3C+/pQ5WwDqBji/LtRoBO2+Gow=;
	b=IZ8pTgmmn6F+CzVysm2ew1yhs7K5lnyPiWIjzgSffjbrq7Msr8Y8A1FPviETHZAgMZLl
	 zbmBUwsIT+ttCwM1fVJ5IwH0C7cEbHFxsy6j91we6aKNQqv+Cf54Ao4ELpO13buAa6NeF
	 Avao/hoTf/zndFyslf8+Flgo6q5i7M3KERF2eJ668gGnxfUYrjVs6pkkz0N+RollFZErr
	 wkg0Q+7fIHNe4eBG4yVIgTDBF6ekBNt2RAiS2KVUk6EvlfyOISEP/FjYUfo91DXDotnvL
	 pfdnJ0Mhbj9i81vSRiJcDNl1bT7Z9vyXtrhakVKSObKylTxNX7MntVtR2QlfCzdv8zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=tKL9mZat;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEED0606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 15:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEED0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=tKL9mZat
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-49412eb1474so499814f8f.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 07:11:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796397113; x=1797001913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Ls0D+/Uovwy8q9zk3C+/pQ5WwDqBji/LtRoBO2+Gow=;
        b=tKL9mZatyh9Kw58t81+MYw9Zjb46msIZ/90QEmGa4L53GLSA4bPc8WETNw9sTxDyAN
         upTcFABNp7N0+9r41ysLAcZOiWEmIeiTJfZjagszyakeKhQu8ILfATcM6XhACh9PUOSO
         A6+Ks7U8KDVa68WgOYxqjwIhLmp4PzN/c1sVo1nedrxuxc8zR7IBj5C6JAsrpwM9gDww
         603jXiGrijGQJw+hLM6VW3b30Vy9avnjwDGNf8MIQFvvwvKeXxEAbpmDz0zTfx42ZTFI
         QFbGx1tc610mtih6CdaouP72vIUwo5EyR+iXiwHAfBJZZG/papWCtpw1a1scjMHPZfCh
         TF3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397113; x=1797001913;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Ls0D+/Uovwy8q9zk3C+/pQ5WwDqBji/LtRoBO2+Gow=;
        b=Gxb9ipCTV6VgnrXC17bvvGUSSBK3urfps6mXUur1MINgxUOFoLOxnNbbuUT2Pb+UyO
         J0KWJy2XlBj+zGC7Pef/Pa47oQAJzJowVoUuVmhXfOfLQVVBflkOdM3pRvvla5K57W7H
         Zea+WDhsLGZbWlfmMG7pW+gmiW1tuBc4EDBUYU+t2kkDmR36f1YucF1o7UC3nATpO/fW
         c2Td/U9LbxpPGtnEEBXAGdK4qHPm03Unrg8TGP3Akl/y4be5iYz+dFG8odAwRAPqlXC/
         hpns+DR9E5CXGlR4fwZcmiUuZojp7Owoyshg878NH+dxwGyzhcTF4bF4yihZvA1X6GLd
         b15A==
X-Forwarded-Encrypted: i=1; AL+hErHGP3Bc41ZrQlvmEPRwo9CQ1LEfPxCLgYG/xVmBlOf9yE4UqL9LSI7+R4+R7yECXI3cMttcFiA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpEtCcMHpIRuiIhOolBQjE4WUDTNImAIzsEno/nDYG8k19bfFq
	Gg7aMzmdd0buaHIz/wlPtKoloJQaa3QrJwzfPFCgL7mof6F0G6jrDHU=
X-Gm-Gg: AZFdTZfEwUkUe56Xw51lTrDNlmkAlkcJ7zpyi456j8NGQavT+Eel9oRz955oGHpVOHq
	NIladLF9CmXvLeZoxqyxjFCrYtL+wfdg96ar2UZEsE4kHBiGiAK2MpuUGG52rHRsClG9zzbvlJO
	eDS2+2iB3GGm8sESkEdCJdAHcDVmMK/yqLfqREB4cBfSwGPOec3myFNGMW6RHoFzPVJcapeicLx
	r7o7dEwPUNQd8QOO+dxNbYoWZYkEH0aYaNF/fNi6nfOMF3oO4T+/KIvrlMxEwmcbCxMh2qJuNU7
	+MCijMkdhSLAB87BU/NwsPbl9kOwDeZ/NwSeHFP+BtPnLCJtDVV1yEmnglcgGErl0Hb8KWUgEzY
	XR18IUatlZQhK4xU/7dUTug3TvzPGRjjW8Hx+gUT1V/0NIXeYA160CEwBUZKxbgNvHQP8IvkhKJ
	/fQ5aSCr7khJOhRJ2TaniHFX7UTywbnfsFja2wTws7ArqFGzWPvQNWd9jwogjZiX4HqjRG7On5+
	wqDJ0szoyLytcaQ7wH/kgMCptvup56GPg+VKywtw/KRdbboqeT3r2QXd6Y/Zrt3d9KK/q+wdfO9
	Vgw7gF+QdbapqwHZtTS4hzRfAIIpCl/pBR8M9j1qXnS0dwd8IgOhAZRKcQW7eOiqn+vWF9COPfk
	FU0w=
X-Received: by 2002:a05:6000:18a4:b0:48f:bcbf:26fc with SMTP id ffacd0b85a97d-4d1ecced498mr4765857f8f.53.1796397113091;
        Fri, 04 Dec 2026 07:11:53 -0800 (PST)
Received: from [192.168.1.3] (p5b0571f3.dip0.t-ipconnect.de. [91.5.113.243])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435daf3sm5781821f8f.49.2026.12.04.07.11.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 07:11:52 -0800 (PST)
Message-ID: <743e1dcf-86ef-4cab-a51e-e266d8a556ee@googlemail.com>
Date: Fri, 4 Dec 2026 16:11:51 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 6.1 0000/1059] 6.1.194-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100643.980430235@linuxfoundation.org>
Content-Language: de-DE
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 04.12.2026 um 10:52 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.1.194 release.
> There are 1059 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com

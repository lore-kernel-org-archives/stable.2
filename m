Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488906;
	b=1bQNQdkL7hIrJh4BzFSzfcYdKjevxpymmMue021d3xQ764x9ZjSa6oiGYCm7Dh1XXWxB
	 gzKWaMcMnSNPWuUlbU4E6nsp7owGn21IzMygQ4lgge11pWLOVLw3cZdjwigpAYaepq0Kb
	 kP95M9B/I86TmSVkJZVFkqWldrd0CUAAUh+gd+c5CcfzolDdAEJYzaETmR2rM58m802X/
	 20p5vXJVfjMEtZqODAsK0GSHjajOViEwBWgI935PlCLycP3+kvJ8qEvWZuYkVQb/MOntk
	 cvi7QAvuIy6B5oD52FfIdVqWH4Oo3G49AOJ031mBBXWiO0tK9ZIdQGsudvdHueBhklg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EkLM2HGZJ/DRiAB8SQy3qvTAxutN2k/TCnhk+v12Mls=;
	b=OV+Db7U5T7JPu2nnNBzUHGxEvvFsfm6bCa+vkaDFi8VjTxp4kT6pJoTbeaj9/VhLcg8e
	 8UZ9xE9y7N+LkBdiPWsBHd9B/9l22u5z+pXQwLpEzKkk7qLWa+ENR3o+s/8vsJrnQfG6G
	 AbSWgzqsHkgpXTj13+gxR4gIRM9gKBfhyshU0T1LDKQcoVaZaZg2dTSZ3YZjS+5pfkJdH
	 /8/vq4eP96UQVVwlPDHAKWBwh1LLh+79b4zFC3mD4wVgS2HjA+rpt7p+xJau5jF3gd/ke
	 EfdURss7pjYczKydQjT8tSaMBENunuvEeq/2S6sJ5BBKXKZ4H9yWiYkDQaBI/wFlTLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=CKNlskqI;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB53606A31F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 16:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB53606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=CKNlskqI
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-6ddef424972so1607007eaf.3
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 08:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796488904; x=1797093704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EkLM2HGZJ/DRiAB8SQy3qvTAxutN2k/TCnhk+v12Mls=;
        b=CKNlskqIbzBllimnCYdLibBbKFECnxT0xbvbgmADmumzlgEmNdNmfpics4/b92hzkc
         noTGFqJHCvVTGOf/5PbVALAqqOKYsGfvLtHyVMzQ1ce1xp9AKsCStN9RwWmHQTeXpUCQ
         YoRBdiWet7ZkldRPba3O8LAtYWDODetinYvQI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796488904; x=1797093704;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EkLM2HGZJ/DRiAB8SQy3qvTAxutN2k/TCnhk+v12Mls=;
        b=SBR0bxUbaiMVaDOc455E+z/8VAM7l0pTvjYMaQwJw8P440MYFf5S1HYVDjh2AS5r/r
         U8BBSxMEl/OAYuLcb+ouRoqlF4W4nX+Tko/lVsa7irlapLPoJP0KkFt/AFEZ8WRTuk4d
         kDKXNpW7CpjHLEmVs7dtrFHqw6hub7LfRbGbFMIDlAf5AiDa5dRhruBuK3SpQQEAJz/4
         xncuxH+ecs6mcspwJmLEsP9VJX3p0AyLz5cZwvzMQJ6rB5+I8ayQgE3iBIAbLjVNtH82
         huWMRcNCTAA5gcLXKMoOOYs5eQ4r69x5e8Wz+/l+gKWRz4e6wN4Ogvo0o8Qv0M+igvUB
         x1bw==
X-Forwarded-Encrypted: i=1; AL+hErGaYYF2lyzOShcDUntzGzZKjNapzUtnH+Tt1ZOLZTT+HF6vkT44nu6SjMV+giuky6QoFNVz2t0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Il8uRV7VwtmgyzItsbtGXYuAE82MN3Xfa6mKvj+KF27r1QBeC
	T20RTruTUBvxEaWmoRRkKVilYucWghjsfkmpDAAzKUKcoXExP7iTPl/M/AdEa3XUzmU=
X-Gm-Gg: AZFdTZeVuk39nAQRk9ISbJDKrmrwW6rCdvfGgde6vahBdXhLbpDfvLBdYZGTilcHK23
	GlwdyjphIHA+TTJPVYC8zMtdcBPnhVotAbZ0C4S29zQgrzEzE5bzI87Pem51vZIaTHkKQaSd0L5
	LWsOZFRi1dJIq5L5/qii3R+6BajHj+v/XC2GEF2YwRJjQglIa5PtF0LY+Cm9W1Y6Iff6SIw+PY2
	pKC7YV7+AwD7BMVKNy4PF9+O3Sw+MqkuS+87C0fksvJGU+taf7XVJloPGMEmzJJJ30Lg6RiLoZm
	LgmzbYWuoLG6Gv844kaoxk0GGi9j+/JnewmoUqgG9SJ0TNN7lOKV0a7kYlJRTIyowsXdakAtUpt
	bikQmXyBavehx6ehLOxFEPgSRFlCDZdeqKOTCMIT5sryzsNwQL5C+rEyosebu9s9/n3GexzdvgA
	u/opjUsoZfhmSAF3+w+uZF1SeBQiXiviluVCcz6gpA1Pjf96n3YGGGJp8cZNQp6zU7Jhjt2w1h5
	FU5S7LFXd25IqL396kovI9nkZp2NZrSpbVU39Kg7u8aUtbEObFdJvVOqVQnDK6jMj0dnOkbnVf7
	y9CeSj4t2pUEFbJHklsKV3aCVMbkSIzrveNbOA==
X-Received: by 2002:a05:6820:859a:20b0:71a:f259:6359 with SMTP id 006d021491bc7-71bf22e325cmr3323327eaf.90.1796488903855;
        Sat, 05 Dec 2026 08:41:43 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c097ada5sm3533847fac.12.2026.12.05.08.41.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 08:41:43 -0800 (PST)
Message-ID: <fdb18935-e5b3-465b-abb2-67a6770e2711@linuxfoundation.org>
Date: Sat, 5 Dec 2026 09:41:39 -0700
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
Subject: Re: [PATCH 6.12 000/555] 6.12.121-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 03:00, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.121 release.
> There are 555 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:57 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.121-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h
> 
Compiled and booted on my test system. No dmesg regressions.

Tested-by: Shuah Khan <skhan@linuxfoundation.org>

thanks,
-- Shuah

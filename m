Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484322;
	b=RHqdjx4o6Puau/axsFY9vL01Y9akd5lFp5TuklMvTBcLi4DnlEK/YXxPo10iOuVwvyul
	 wuY3miloPwLpW6mPJSdBc7fmKSoS25ZyLynf12VWVFpklNhKFtE+oYzKrp2OczwBUq5lk
	 z0UI5M23dM2ccgcMdolHW94BTQNmNl50LEznDEGpLxICWWtZiDnaMI3FJmv7/rwKlyw3p
	 DWKBU2eBVDAW61FGHmiljGYE1nVr8nZGQy0lWsZFVGXsY24cjXV11h2BHFD6kwLQbJz9u
	 RaOnhZq1m7dBFly34hxARgFnhUQjxvnNNsVMhcdnHwhkRRii+jcigo8I9TRaYuG4eDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LLPYxmHPVO0x3940gvewqtDw6ZLTUyg3Aj180pxSeMs=;
	b=nl217zPfhXxDuIeycMn0+CvjWYHLOJRpujblIBhPGblrLSf4/SFajWEMbYzIvoyAiDmy
	 Hez1dJcPhv4o9leEPwJ69zjf/q/f0tK6xA1aO8jeaIhYH9fS8Gwf3Sjc2TDiX8C5RHgxr
	 TG+gexTxB4DZfYQR3vmLyL8BYFp+ZUjxWrfFEagZPHEPrLf2AU8descVwb7+SgikTxbxy
	 A8lGGCqgCZNroK5hxcy5/ZGETJNTafYITJzJBNQCZ15fKdmLQ5Aw60IG5VlUsce0hrIjw
	 r8Py0kSwO+Baoo68aagu7NhFs8ZQi4yJ/CxJcjU7hAAeEp67lr6PeSpqBF3lW1MpLtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Xvy6AxdT;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13313606A321
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 05:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13313606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Xvy6AxdT
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ec72108a00so3874f8f.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797484320; x=1798089120; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LLPYxmHPVO0x3940gvewqtDw6ZLTUyg3Aj180pxSeMs=;
        b=Xvy6AxdT9ibWfBm8BoYxPvkA0L7tBT1V50EE/1v6EaQdrm73KLllnx1FZcskJzDZBg
         9Pl21PhbDuGaZyoWbmTgRZkmsF/k2OvIvgprjII9wriWpz10RWyVNnGzvoWnTftgfDue
         7CtmeG+MPPX8LszcJIFSC9v1h72Ic/r46m3pjrEMi/6MSQHM/l/6eDpTsHBW7UxZcoql
         paK/GCdc57nyZ0HJvqp87R3gm903GaCfx1qIEY8+27ABgYSLJllO+8efRWSe7MPg/S0b
         8EqKPFHFHIYr1iAxFsI/jfg58z7lqwtHLwY04yQ50WFQIBa7vcqYU0B6SUrrNg8Ua3OF
         uNnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484320; x=1798089120;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LLPYxmHPVO0x3940gvewqtDw6ZLTUyg3Aj180pxSeMs=;
        b=XpBW0DzaDAsjpf4Vb8p6dRbPp+KfVO1PC37X/9O7fx0GgFsEq+nct3QZQc1sHpkZGc
         hBeJxZRD2Wxhtm+R7oCjJXoFyefyHPTOnKja0cTiz2eMDQ4oqZlBQ4U4GmxaqarLDJbj
         vgt8a9Pdg39GK4qqXkSWFK81pGJvLAmUIbTKWBHPNGSxpK5RY+D51LA9d8FSsgogi322
         Wh1iPWkDCAiatOTlpNxCHCT8tROJ5QBj7ZV0z4pTlJnKiqT4DH5dz4scWZo0nePgpQ/1
         ZT3ERowcenjvLoIwYeVdF6d5JYfnpq+RVqXbpRLdc+F551Ra1qBUmOu82ReM7T+nOOxj
         B5IA==
X-Forwarded-Encrypted: i=1; AL+hErGgaLCume1EYplCQhMSRLeri+LmoKQYHNMdmU4kCcdONZWQzre3jG8Q5b3uXeaxrbjNqEDAgfQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8+NnOYNVCCo2+FMQQb/7XfY8ynLUIr4Wjs0TCtvzeGv1WSovo
	QooHt6IqbXlOjCH0XoNA4IV0X9ZK+NkXa5lRA9a6v9gcbsQW1a3qDRg=
X-Gm-Gg: AZFdTZcv8+GT5fcfvol93c1a4W2ubNSAcFvUXKhiXRibcoIzjg1kh5r2ktSqcQOpBWd
	MBqfNixEoXdTi6xsEkqTtC/bwSbwEMyVnhdtvc8iK99JWET7Y+Ef27XxAsoK3BLjkCyKRj4TYYP
	nljLnJ2Uxv2NiWqrf6v+3WVRy1p3xeuWAcAM7RYZ+f4IO9agytIcwJ0COYr0gFfMVCB/Jt7TpR6
	ri2eTMwBQFR8iN/yufO70aM9Qy0JSn6sBoMVoNtho/NKWWwv/GquGjQBdx7lx8JpA1cC2BPLKyg
	dg1x86FqrPSkZWddrBLY/mpvUt3a3fN2/Dzm2BObWn+YkHbPITIbr3wS28YakARJpNUoGrEcbfh
	54lxFQ0lw5cNHudLrW+sZyhu6waf9uWrRRYTgIG2PJZh2BZLXow6/m7YZ7zN2+RK0wds33ThJYW
	/UtXlfnITOcd/r39r2xPvBZv0dfNyaQKTOzxR/pATKlRGTRmShKuM1FubmE9OxM/I1g9Y1oHC68
	aOn2ovy1eGO05Snad+caRrCYgbFX56WpjwqocQl9v5N1/lIXK8feXhagFdpE2VwJDgo+iKlfKb3
	UQZi2zRbHKdKLKxgLT4rO7d82wXcfQjbiHo0PC9qFaDCGsRrKqBTGWcxRN2DMwt2/tagxpXy1Gy
	2SOxwnOXwXHaxPxqpt/L9qF0m
X-Received: by 2002:a05:600c:3b9e:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bd9e1268ebmr11683915e9.31.1797484320156;
        Wed, 16 Dec 2026 21:12:00 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4153.dip0.t-ipconnect.de. [91.43.65.83])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm193023025e9.3.2026.12.16.21.11.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 21:11:59 -0800 (PST)
Message-ID: <a05a354c-7fc1-4e72-8817-a914bd0dfed0@googlemail.com>
Date: Thu, 17 Dec 2026 06:11:59 +0100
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
Subject: Re: [PATCH 6.6 000/631] 6.6.166-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145253.832805489@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 16.12.2026 um 15:42 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.6.166 release.
> There are 631 patches in this series, all will be posted as a response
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

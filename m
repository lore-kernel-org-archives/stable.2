Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427319;
	b=JAnaXJAi63BYycJEvdZw5MlkMXXhzd0SDJ5e/TPQXP53EKH6wqUk7WAIKDgQRwl+Uhfp
	 FknLM88OY1ct4avqRuM2T6qHKfEfb4I6i2SKKm6Bat+bXihMi74y3esJxKnBCaF+pHAId
	 I9cy5s6DHaR9sE9AE9qELDM5e6B1fvLIcKZ2bhFtAZ1DycTj1h4MrUiTt6IPKpwTnMDZq
	 XI8ETxTOmSxkFhxGBqCDKrqq+BGy7s+umkKL4hIOiNu84Z7V4XJrD/Lwf036BTffVJLX0
	 VZkkb4NmYJOZfzCO8FHuhRlWQZB8zM8KnovBohUyFYixS6Y2V9p/c9SDoaLt/njENnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pE5HwXCcsvPWTv1J8mqEhn6mrTjHNBmI5xM/VkCOkaY=;
	b=4tCDo2VSDpG1FvilE+U+ekK8XihQ9SU3WQFI+m1tkLGs5ef1X/LhrdCTYGxgLTrKc1PE
	 jN7+rHf4aHSkQi+cDq0LTSCBrkUj7GGLV4F08ngXHnm6mCxTJTZHdfeXr7gmk47UICN4b
	 C5fhxjsRnBOoddD59Ml4brHU7ft0g3oT0J4wGtqQZ+cUuHPXMbTyoA1//EEb3zIHQ0/7G
	 p1SczYGYs5HIxPIiwPsdPs6DRNxhqi+wEFJCBgX6l2psVIgrNYMgE+czHQTFi0ex71XyR
	 kKpsqbiyPrw3fEXN15A3Bmysru5UK+xOOXsQl/JddY1QW/3EPERYtveVZnXoEbFY7Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdMaSSy7;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A17606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 23:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93A17606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdMaSSy7
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55d2f5f1e26so14127001cf.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 15:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796427318; x=1797032118; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pE5HwXCcsvPWTv1J8mqEhn6mrTjHNBmI5xM/VkCOkaY=;
        b=BdMaSSy7cppXxLOd3CnpvkgWhXP2Besi2XCYoJGOSS9H6O1yEM8EgRAUb7ZXswIbtR
         a6EeKA1KrujD3qTKiuYxggTzGKvmtiTz7w84CYfnoLwTttsnkdlSy6scYBmYqated6KA
         bvCd3H/R1d+9LV0wuFH1j9eIvWjwr2Bho24tOd3sfh2HS2srQIvuYhzB3u0y87INCqOH
         e2mKlUe80xwbI9LFpVMULnL77hhev37NW2L+/hn97cALqSmiopQVulvpbP4zyZfIXHEr
         R+3CWcUPwXdHO7sKAlCfZ2YGLXNWIp0AD6BMEdmR3k9g9884H6Auoy1bFItRwmponCki
         BXZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427318; x=1797032118;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pE5HwXCcsvPWTv1J8mqEhn6mrTjHNBmI5xM/VkCOkaY=;
        b=gcZOhEJdbA+mXuPyeClgWd16KepTIpayb1hEVc7Ni38+pHsZXjlGv4t1GLG5HDsG95
         YtIsTMjOWOhgfPrakkfNBghdPBicgSOWVKgd86jmQDItg7gIIKeMK9b11jpmAw9HxmGB
         dvBaOSsZnsilSXdEl8NmDDX6gksaDU8sEX1zpZELIYWbYBbXGH2L5Aq+x5YQRjS1gnkr
         hxsWb+06Rprln1wL2iiuJXDF0MX7JmQB4d2uH+qkCGAI3AanvEmbaPdmMFbYRL9oGnOY
         OgVixOaw5YyM8Myx9olfL4ThED16uoskrjMJ9yQiX5izOFV7BPYV9f1GUFpq1OuMepp4
         2b1Q==
X-Forwarded-Encrypted: i=1; AL+hErEqoiXapCTb9Kvu4bgrwToGFc6MEuK01kls+YL/ETExXWp78S8pxhSFpack2GSiHA9ZX+JBx4s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+FqRvu4TcAb/jNydZmQ2BKp7Fj58rW9pB2k4F0xWoMgaMJEmu
	C33N539Ri72H7Uwbr54uSd9u4Q3A3v2tegBJx9TzhHj7AN/QCSbSe/dt
X-Gm-Gg: AZFdTZc6efPb3ORHNbzznQibVEhOB5tWvz1cuv5/WMHGXo9wEOd+uY8F1slBjPjfGxj
	6xsH3lyAqmmPWpahJQNKAxG51CNJbWwukSu7Zs65JzNLsbfOhSk0yOgvTPQSrhNE307mM5cGFas
	qoL2Dfi8or2TiVGUw0K+KqlVjUKD2OL7P2ya5QCHcArAK7hEbfRFsIYabIf37a3xgPDXgiojLJk
	v0qck0/IFx04mtElRY2WKe+gF9UBnjrCd+6GLPPiGGNMkG1Z6LDP6TOKbA9JtI+S7UzEFfVXDQ+
	hiJWqFGeRykToHCaM4Sx0E4Lw40Kw36xR6y9amJMuaEugTL3PrluMI2snbBf0NAHwXGXT3DuwTb
	6e9+9IQ1/irLQkciilgd3iRIhF1GzDuaPz1PECeqa32UvtFFae+6SyhNUwVZ0yC3AfJdgthVuKY
	YYhHBswXoItCb4ucBWcQXzxEd9UwifkTrEWHbSboME9BNTV1jZvTxJoaJG/Sk533zb8FrqFJz4B
	IAjuqQoXDW5N+szuZwiUZA7w7HlSaYMpmkVoluaRZCXyXQe5YgninBWH1KaVSvMBiuoNWB66zjB
	sPBqK7DIJcBBWMK7fJYZYFTuKiNKFZL73SYbZXs+mpyfqwCfv2s4nc/rFy2ZXkdZDk+jeubPtJb
	4
X-Received: by 2002:a05:622a:1b0e:b0:54f:783a:f8d2 with SMTP id d75a77b69052e-55e38d80486mr56661761cf.62.1796427317495;
        Fri, 04 Dec 2026 15:35:17 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e366238f3sm31462071cf.9.2026.12.04.15.35.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 15:35:16 -0800 (PST)
Message-ID: <f904c4c3-e0d4-4cd5-a829-4203ed27e1d1@gmail.com>
Date: Fri, 4 Dec 2026 15:35:13 -0800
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
Subject: Re: [PATCH 6.1 0000/1059] 6.1.194-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261204100643.980430235@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 01:52, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.194 release.
> There are 1059 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:52 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.194-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels, build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015985;
	b=G38DmiKuuRZbw8REFrQh0TLmRMzgSVHF5Xttna9I4DS/Zf+LjCJVKnU4frnUfKfLXX+u
	 63MvmKluzcx87Aey0+o4UkHvlIQ3OC9lZI7yieXcRF8Xm0BgQkP/NDHe0lZOJPjBfLC0N
	 Y1NYKX0+v+jiuf6q1p7KNzLOEYy7uhRm+Op6vPu+X4bC12BEEEuByHjyvjl4mNCsjdui9
	 TV5V3p8GmtmvweoZE0m2Fikqa7w+uCxIR7bxQA02vbhu2rL4t67Q4Se616D7LzmQJD9Qc
	 JRF8juCebkgCkyTJxwsAJoMK509NVp4jSwYH3ImLXq23QZfKCfkW66ZnqAgkx9H1lnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=x1H+EHCg7N8yQlx7NHRW24hvWMPRtlS1/fvEfBEHeFw=;
	b=Ql5IQB/ZMIHiZEl34JyDCco9o2wK8st00oVoaRegz8PH6x8tMrKbOXNqVo7efspYJNmu
	 IzBkKvosduasCk/9M7PkMA8JuUG853BP+pDZkqcBzj5nMe+3/tY77EerRvj9vwDHKCMiq
	 HQLgnqStNk7qXhNZ4laqFHffgQWvWGcbNRnyd4tHrVrpl3y0xLdKqCDxLtX7oV9CmrJKo
	 OcwfK4GwVroBocZDbldU2fcB3R9Mpm+b0MNiKtK7H0A+mT74vE5zRx7UIcdQqE2U5K8Pt
	 a9PeeH/UzT5TTkIz7T5qOG/2aK9dMbncL4S6WJQA6IFSk1P0z/OEaM5TkcPaq50uNRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=eEXoyjdL;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88B6606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 19:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B88B6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=eEXoyjdL
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so835576f8f.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 11:06:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797015983; x=1797620783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x1H+EHCg7N8yQlx7NHRW24hvWMPRtlS1/fvEfBEHeFw=;
        b=eEXoyjdL7IqbWb3LBDuPTc/t/Fl7E9RYxMUhJfQBn2JiD1hHzASSEWeAUnopt/kErT
         ie519CixXoj+vWlIoQOrQKEEf2fvz8bWTKZP1R27hgMwfJuDouGECslz9YCyg2+m6A1W
         ZEXUwqrY/dKTCTbmPSohn5yQhgvkObWm7JEy9AvvbJxcBZYZsme+CM7GNwj/2nZ0yEey
         Rrnll+fnpFaEQoP/Qf/KMrjF85YT5z694CS+9YdltKU1j1RvWBmYLdWhNE/9RfiC39QQ
         IhAkvb5DmEJTIPtIdWz7Q7CpwQluVL3Srmdkcc2X5atACndk34Eyi4AEeZ6NvCSy3SaJ
         kaCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015983; x=1797620783;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x1H+EHCg7N8yQlx7NHRW24hvWMPRtlS1/fvEfBEHeFw=;
        b=nzG2KtfRAOVU/ZF6GuBquChbuywBY++oqui9czVDrcsWiCtYcWtu80DCGS7U3DwKrC
         dScP+U5A5JbAHtwL4m3FtVMCCNfSjijb8Fo4LVl5hm/xMS0ifQU05WkhmtK9rsSvs66Y
         rXPznoljA0bVXnaaPMhhFY9IbqwI7jQQeDY9FYsUkJUEn+cywY6ilSC3C5otWS5zkJzq
         JftBKGABoRzigBcHEVSS3RoQovnXg96ukFTA9n29lB4PgxCvt0Hx4T3WA+2R3kh+hUIO
         PXhhtMNH9c11Y1dW/JsJUBfciemCdEQqtmcuBM7rrdVx8YlN0cefbyEqBmqUTqWlaJTV
         nA9g==
X-Forwarded-Encrypted: i=1; AL+hErECoTjMiac6Uo0vZVyjJsO5B2nx0V0BKIkBARwRiRHk7Y2ObXHPfK+uqUsMKKkFL/CFnh/OfVk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFMgEgRGnHzmzgbXZh+259NDcu/jBIlAYlO/n9smR6xzSGyhOI
	/PS0YJcfl1BgLtMJq/paLSjRZ0hC1BR9CJGpNMDlf4kq59WqV2SgW3M=
X-Gm-Gg: AZFdTZfeM3rzfVxi/mvnPkAeVRgnmemgxWnC2h0bhVbLhyDjN8KcyaAAMTmyKMk/+q6
	I7Omq6T+GJ+6O6LwOO60tLBPMOtQ9Wmy2amn11DWYJzzauCmro76NX35QuUY9RUzSm5Aua50rhG
	2jI7sONtAGHBoyw/iB46ARZOcihdEYGGrD8lHNIixWvi1jb07+ZXmDkuiYqlOYtm5FEPDgokxoP
	s3RGNpOYfRnyyDdIJTu9K22IToTzM6ZVpfWFbHwjHF5pRUzw5/QXQgZG8PtInU4LmPv4hVjCHEy
	J3deyIcLJ1dOAFeqOexbOKiYu1RokUwtWgMSaqfZ+1PusfFhY3rGFOyE+TJuHZSIF/7Wkk5Oa79
	AbBhNCqz3sLWYvlrlAAi6yEb+wfPTEbct004Jo/6vvhIb5CjuEjtT2yJAq/hs+LVww0yee1i3vA
	h9SFNwYgRzWdJ+iPQjgF7Zp/oePukhfJlTmhcYReYne5V6etod4mxiwKOCu/IjjGJynK1OTkWo9
	0Loz96VJ/JdP6ybhTx7imQFRv72fT0Nj63rRy/iS3uwxSkl3if7KDtTZse5wNo+/1jRk7mNpGUs
	sRGlgu4WJx8XwO+UpQJwW7196t8jXEdtIDRpsO3ETc8L4EZzBPodSlNw7E4W//cYXn/i4xlbPKY
	/BrOj
X-Received: by 2002:a05:6000:45ca:b0:48e:5550:c64c with SMTP id ffacd0b85a97d-4e33ddecfbfmr4925665f8f.14.1797015982909;
        Fri, 11 Dec 2026 11:06:22 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f9596sm7152710f8f.7.2026.12.11.11.06.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:06:22 -0800 (PST)
Message-ID: <6e8c0bb4-4ef5-41c0-9454-6d96a559081d@googlemail.com>
Date: Fri, 11 Dec 2026 20:06:22 +0100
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
Subject: Re: [PATCH 6.6 000/497] 6.6.165-rc2 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105158.476393655@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261211105158.476393655@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 11.12.2026 um 12:05 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.6.165 release.
> There are 497 patches in this series, all will be posted as a response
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

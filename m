Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796471863;
	b=W70Eux3IyXNeQsymi2hEOPnTaA6+ZClRxrHQnC3uWMXT5V/tudulg7ygSjeQ2w76lIG1
	 z8+FWcdXVMZi35c9tF+W0M8vg10k3HliokQTyFS+0DsQLT0PEhX7m1TtvV9FwPtD+c9Z5
	 sHf9putKRo325aRD63nEK6esBrVcoaIgCME7SulH2BHHK1+/KVikacL2ij560+ZXiJqk/
	 XMTQzI228A+GtnNdV/MI7J7R9KAtQUl7lmAFDJHW6RJIYr+mpEKJhnhgb80PoFJCiW0U7
	 Nm7SVBACEd/CFZFLVvf6oE9Pb0M4pfFcjC58pvFw7rrI5mFd6j7Bpu7zfX0rLHxCb1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796471863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iB7YXryeQkq4ikSqzpZwmSMlUrrtmP/bdfAg+U605nk=;
	b=Yv1GTJ8FWrK6pqikT0FHfwwjeucYOCwkiLBf2P1dGzfcQwoZRuslSBLS+nKujc8hO9eC
	 2hZh39nybiplazYxvv6p5pjcYPhokxZoEcTM+kY8p92WMyLqWEflaPY0pL8NmqEEglGJ+
	 7Dy+mCMqBgIEx00jXgrYcvcmPDRgJSOSXimg6JTsiFLED/8HFwBw3qxDissMZGD8ZL0pc
	 mK9pB3jZk67UNTJZzq9Rwe9xV8KoFR/C3kPB5X2L72E+BJqAik9JYf3LTMz8IM4Bfnwxj
	 6x9BRfn2ZqfjZkzcC3nHO17vmyan4oZ6x9XwbOvDa4jh5gw1nmbe+c8WhOxeKVR/UUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UCUfl2sB;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDEB606A330
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 11:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CDEB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UCUfl2sB
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f03f3631b2so12501895ad.2
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 03:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796471862; x=1797076662; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iB7YXryeQkq4ikSqzpZwmSMlUrrtmP/bdfAg+U605nk=;
        b=UCUfl2sB/pe4LuqULyWly01tLmN1J28Ee1a1XRjbqAvcoab/Y52nbiN9+kZV1zEsug
         I9IyqCkIfuSXQF//f9rjFaI3LLCSLOyEA/qVwxT96RvLRSFC9xddhBziElibsq9J8S6h
         pBxbPdl39NdFoOtvT7tMgv9CNtvK/MaKu4SXouAPQWFZWoWLzovUhb44rrvK0m8oknBX
         M2VfI2BK8TSupmGbf4/kdN932pcIA5qPeMMHVzhl5XX0B5nLKjikN6rfywxlqsivDtnU
         SftjzJjeW6otm70Gm5tc0NOtaJGD/JGbIAELCbziXgz2wzkNuponaJvJx4xyKiQBzo1v
         T1mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796471862; x=1797076662;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iB7YXryeQkq4ikSqzpZwmSMlUrrtmP/bdfAg+U605nk=;
        b=YA6S/WxqjcBW1e/pY0I1J46CWJbFQT1NXxHHFv1m4nIGNGWCXfRbVD34Bzre1W9zkx
         e8r067VWHtG+KZip86TdYM9jh+txE6C4srfGzglbqmb5dWiHrkVEUFOJwHSP2yu+jfaJ
         TWoL/anoRifr+y8MK4q2YyMgbR4GXvQ5nP7R4Xp4OhmnZbdi+7NiSZiwAM0wxLjboWaG
         gEBehg4uRBfeICxF39u0ke0q9uovn/mEAbm/lPHCLGtxFPH/f3d+e2Y4yES5xgd0xXFR
         Jn3yA05RqHqdXERBAtuOW2if27iMMmE8ULa/o3MdstzQY/LGqzEuj/elA8oBR+iOzcfs
         buEQ==
X-Forwarded-Encrypted: i=1; AL+hErF4k8yWvo9WltIqD8uFY1FNuRLhhNmg2tIvUJPNrS9CR6pgiA61UrfY/zpN26ZHtgYjn2vydGw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBnpsJYe1HBOJ3lCK3Uesi7dko6bN4zLYPrcFW+ZhkvyxNE8ho
	1ev1+WTCssOE3zRwvoXsf6pWrGvCLQV6V4AHPnhHHOhpExvUvbvlt2ic
X-Gm-Gg: AZFdTZdXEgWGySGkLhIshTGHh68jEFvldetzYNdzrJmFlMQVbAJLjci/MNW6o1lXgTM
	1zs7ugQaYGEyTTz4FcGTUMM5Uv4KMlaMAOzYv9yaYRfCHInt9fDC62cDS6fJPKN3VBk0fZfgbno
	rz3o/9KpUYNO5VgBVbz4ZaTzMyS/c9ZugO9yu9rwA3WLUdk3tYLmYVyPeikA1P3hWpZvGAHACPe
	hzcWUA+mXdO/sEkPiD1S4bxXNTDjocxDlnY73SQC4z7D8M5g65wbhcAbCn8p3qYUIi4d6RLgraA
	IkNn8zrRGMflxowdujBcvx7V2GEkEl8CGWW/7WzAG8mQ8ZsTR5Z1Yq1BuVqCJsx382Xl2WUyMqv
	oy09FJ7AL+R2O1wPj6aMLREcMihu8fY9kI/gEgnPrvpGKJmpK8dbLPQPI/HgnDmRUkf+VCY0XlN
	SwXttPuul7fNGw/E6XyTGFmAeSdpqPWt5g7fEUPD+KqueWmM3160XSgHmG31o28zd9ubqaG5liQ
	5w/ASO9skAzCwJ8DbzrIkg76JhWFtrvRMtwLWRJqj47yTytrieMX6cEaHIfg9/KTrwUinutmOim
	o1q6LrJFqRKGasbiqWPx3Ha49KIXW6Td
X-Received: by 2002:a17:903:19f0:b0:2f0:4dea:d2b9 with SMTP id d9443c01a7336-2f1ba100270mr43382185ad.28.1796471862472;
        Sat, 05 Dec 2026 03:57:42 -0800 (PST)
Received: from [192.168.100.6] ([121.144.254.242])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm26281565ad.46.2026.12.05.03.57.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 03:57:42 -0800 (PST)
Message-ID: <c6a76b91-1a92-42b5-995b-67c56fab0e06@gmail.com>
Date: Sat, 5 Dec 2026 20:57:37 +0900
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
Subject: Re: [PATCH 6.18 000/703] 6.18.67-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100627.522266145@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 6:58 PM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.67 release.
> There are 703 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:59 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.67-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h
> 
> -------------

Hi, Greg:

6.18.67-rc1 successfully built and booted in my system without any
notable regressions.

[    0.000000] Linux version 6.18.67-rc1-myllvm-g9f3b1c30cd02
(user1@gentoo-zenbook) (clang version 23.1.7, LLD 23.1.7) #1 SMP
PREEMPT_DYNAMIC Sat Dec  5 20:34:32 KST 2026

Distribution: Gentoo Linux
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

Tested-by: Joungmin Lee <leejm516@gmail.com>

Best,
Joungmin

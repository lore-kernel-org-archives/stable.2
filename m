Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957568;
	b=j5rX+8Im3rcV/1TRx2Ol1fCEIyuQK7KtrYB7zz2SSH7xOGrNiwA8j2Ihq9vgbHm4U6zQ
	 XpJQoaFlKFCv1YELUq/g/NR/rinCUZqs3Jyb4FmxiRXUBTH7zerisfyjNAt881zsIOsXd
	 wZdaGIjdJ1LKGGGb151c8zrhoCPmg3SgfruGC+6TlckRhAP/qivwSKuhDGFKg4N77axZi
	 i7J4H4H5XiWYaDDezs4SUw7uL6vHjBoQpHXDo9CAc37OiIwpx7wJFPXiPq8KXhnTJG3Jb
	 DWqQ1+9SR4Jd4RzAboji5mE0uoIUxlBebPO2nu7WWh0bIFa8pPxBPGMQ+9TPXCxPGug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CXsM9zpBjwuF591ECmclrGEU5XGobMlVVfZUMI0cu4w=;
	b=mnYyHO1mGxPAyfiy4ugMBKzWpuqy9DIcB27dFas2Lv0jx0VUgxXJ73Yyf2o7QDnszgJd
	 deotipfKQRrvX+sWM1JVHGqHOPD7qKi/wKzIFdy4cSJvlSOYvRYf6yAkAFKDwbyr8JuSt
	 LyhryvvjD58kz8Sk0QTdkCtHS4VxHWD6cb38ieClBNJO8af8ulMxcDNUyjaywO9HI/eGD
	 V15TDwo8pLD9Y7N4XszPWeoZ4Hgx0VopsQb8UeyW9mn0s5SSLlPwxfnbOK8DHVVw8H971
	 a7sfgKDpGfRLOKQYRl+DLB/PUpy9JEofR6J5CGVSUiJupm2GED7FiGbKA1ACrCNEPcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FbiAb+Di;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1DC4606A33C
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 02:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1DC4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FbiAb+Di
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so88451b3a.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957567; x=1797562367; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CXsM9zpBjwuF591ECmclrGEU5XGobMlVVfZUMI0cu4w=;
        b=FbiAb+Dig4nh2SEfc8RtJeDp0FrUNpAH557qqCekOc4J5GgWBXZuy6d0ug3SJecVDi
         G9gP5GB+GeyXT8SkC0UQFSrTjXfd2yDM3IZMEoukt0dGgK+5LE6mDf22WOoXwm7HwykQ
         fWmqYhI0z1pq7f+J6xQslesqAP9MF+J5hAl86whKnDcTmFwfhlcdDph00dVmz5gdn4xb
         kfFXYIncrM2YD6IcqUyXHvbrlMGf1ynbwmW04k0w8NXmt0Q358mt9xJzATjDeQU7xEPn
         6JU6alV4N25cIAIph10IxJc4hILLSTZxNpPIz5hIgMszk1L2GscaNGf3U7bMa1MnH+7m
         MvLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957567; x=1797562367;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CXsM9zpBjwuF591ECmclrGEU5XGobMlVVfZUMI0cu4w=;
        b=0TOz1kgVUWsUaTXQ5LxGcXNO0DdXpUcmFNBOTKkSNI7enqcezjwEEkNK0b186dnINX
         B6azVoT4q+90SfT6+LerwfzfbFuZLesXvjumTwlopsFL1eIsGCG8gfeA+FlV0GmKbBxz
         ZoC5O/JPdU80OdbiSWSPhl3MmDLllLFDEAfv1juSLLyFgCLYCOcH5HdLKCG0ELYkgpx0
         QXotsiaP8Zd1SCWeEXC7uqVdKxVXI6EiIEgOtkdKGOB+Lth1dN79NZ7IcHpNUg5upizX
         ZPnavpdh0IV5veIShWKBFSl97+UPet9g71cNOEgx9Y+uqN/oylhe6CNo2hhqDahO2D0y
         gmSQ==
X-Forwarded-Encrypted: i=1; AL+hErFwaxBOZmXtEky/y8bTvckkdjufZANnPuauvEsNkhDg3EZL8bqBZKFGfM6GlLunqCfZoMtXr3M=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4SnagFU9l5ctpPbRp3uD/iqRYQnRso+cEc90Q7W3g9p2J9CIg
	g6ZkS++/9wHGChWsa38JMKprcvGonuhelJK/gvDYsbzEN7QQHzjUPmBf
X-Gm-Gg: AZFdTZfA2ugBl6ULCzCzb5swfDcaqplg2mQ8IKh5uGq+GAzbcg2TKgO/kAyuTR2+Xdd
	5ACVB0SdyNLK9PB87ftHuDcs4oOAv9vIN7DCQfXrkeZbebpLaric0jYH8l17vu4DQ45yAzdVr0n
	KoX0/akBAFlbq81yIy+EUsetNUW6xMSv6rMxfWSeAK+5kXL47r4kY24E2ziBc8A7+ZM0N/Nevii
	nSbsti15gOUjho4MCgRvb9ANL/4bpKLl8c1LR6YvaW3q06KjrkrAIO6Bmt2XwIFuJ0Sc8N79B2n
	hIZy+jYszeHxkxGMhzCVJ65bS+sB/XC3wlLP574iwXhqJE7QEu2OeV2g2xMo1+FqQ37rm5yzqSr
	TsQ0LGsaOYxCO6+nqPksvu38ytRSgVVIumsjRA+BQ5Nn12U1zvQZCWMmSq3x8aAC5Mz5BLq0DIF
	8XjzV3AeppO1KJbmQZznaSxfbu0ns6x5vaRG3x0lmS6MAb6ULHu+EZz7QBe8SYJqd7CsjWo6M9E
	VHyMu7Qd0cqAGSVAjSX6e5BLME+ukNUud6FuA3B/idXilBs5olWkUk06XX2+aoIqNwZFGD1S3lv
	n1MejHlnMfRbox75vrl/8vekjDv0tg==
X-Received: by 2002:a05:6a00:138a:b0:89e:9560:fc7a with SMTP id d2e1a72fcca58-8e7c79c3cdcmr1307843b3a.29.1796957567063;
        Thu, 10 Dec 2026 18:52:47 -0800 (PST)
Received: from [10.222.0.150] ([59.20.222.201])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a2308sm535798b3a.17.2026.12.10.18.52.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 18:52:46 -0800 (PST)
Message-ID: <c12e02ad-8642-49e2-974b-13d4605ac02d@gmail.com>
Date: Fri, 11 Dec 2026 11:52:42 +0900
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
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261210134023.226654407@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 22:32, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:21 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.9-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

Hi, Greg:

7.3.9-rc1 was built and booted successfully on my system 
without any notable regressions.

Distribution: OpenMandriva LX (Cooker)
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

[    0.000000] Linux version 7.3.9-rc1-900-myllvm+ (user1@omv-zenbook) (OpenMandriva 23.1.7-1 clang version 23.1.7 (/builddir/build/BUILD/llvm-23.1.7-build/llvm-project-llvmorg-23.1.7/clang 38624ca5ce5105706a6c3f4a4ed39f29638117d8), OpenMandriva 23.1.7-1 LLD 23.1.7 (/builddir/build/BUILD/llvm-23.1.7-build/llvm-project-llvmorg-23.1.7/llvm 38624ca5ce5105706a6c3f4a4ed39f29638117d8)) #1 SMP PREEMPT_DYNAMIC Fri Dec 11 11:36:03 KST 2026

Tested-by: Joungmin Lee <leejm516@gmail.com>

Best,
Joungmin

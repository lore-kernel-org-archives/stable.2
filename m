Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033851;
	b=R/YgA914RIHNdVUzUwZLjDx8lS51uZOzEP7OgGPNaSrCL6b9zYblwmwuWjWesyjLy1bH
	 a35gVhFqHP947QfOlRK7949Xv1va30brufBK2KcMQKh8zPoEFy+nAE7MscwHcd5v/3LS8
	 0agzhlafpXDH3WLO2647A98IADoLaDFyZX6kyiYWchQLqLa4pvSwRliew7Hs8kT7KaxbK
	 LdJav/RO0uGVftfo7WGatDwJFvBb8W7qhBw9ezQ1u6bI7kZcn+rgmxeICwkJt5HgVOJtm
	 yidPiXuysTIqHDeXE33gnb3X7I2HIF9vquW4RQ0fqEbApqCrCWFcUCO86ytyqqop68g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=gP0wIB3tPwo9B/LwD0MaU3TpCmo85J5ISqx38hgwlPE=;
	b=BohxQrwpSPkn+dEvbC0PFaCnDfvPXWBltEy0yNrBtzdh3ywEAx1jcjlML5AgHu2fcF4m
	 5YeNke2kRZPqyjx17zMm7FgMDpweoiAQII78p6XaW9b8d7xa4toJCyqxv1IRRR6wsgvm+
	 IKrZ7o/B3PVRtrhx22h/1v98oDhYRKiyz0KOesbeWSzY025757lKVKYwVojdvcxtwviYT
	 HIxbA+s+BhHhv+ulz/dBN5zDGbZtF8PHN8ZpPGMoxuVRDbVA9Cns6yuWP1p+07Mcto3fn
	 DeAOBY0FU1chWrf1+5Ul7ZmuyAtF/SIL9S2AnsuErIJH4YCY09q3FOCSf8P7eGFgIGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgQ7Sn+S;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D1C606A325
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 00:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D1C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgQ7Sn+S
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so912933b3a.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797033850; x=1797638650; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gP0wIB3tPwo9B/LwD0MaU3TpCmo85J5ISqx38hgwlPE=;
        b=XgQ7Sn+SQ9cPKrjd7sbo4b149vCtzMROYYKI9YGObwbqXpGCYdpxInpdjtollnm+FN
         aFoIMCQkUYwFuSoWhHzX8lMoWEplKU7pLzuPCVDwtKf6WmVmLcFNruy0o7+RCTpINKoZ
         7wqQvyceCUSfY4fCarF93otA9yGXB0CgUJkFZzvYaUzoMbTx0NjFWs3gSpb1KJuprGDC
         9cHvCvOpAxN0Xh9JJQ813pQ3wSIM7rXdpb9yVC1G+n3Grq7Y2UFmWm6I4JhmwtUP1WhV
         bvTnkFQ1rtd52u9wqV9dQcYXYgcGtqFai8NejcV/D/z0/XMxn3ZEY3i/9M1S38wJI49k
         mcmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797033850; x=1797638650;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gP0wIB3tPwo9B/LwD0MaU3TpCmo85J5ISqx38hgwlPE=;
        b=r+0q6m6E5dve62seH/4zUkHG/8CN/IOgf505esgSJ/pZpaTR2jDoahMmNRTzmiEo7D
         DaqQXwcjkafIaZ2EzwERO/AjIz5WimMaY7BLOR2UBfTLmjP1QM2iVnoXx+wombCQr6Bo
         HjEOBJJ9BAwJkmQPm7bh5GhKBmuK/j2Y6ZJuqAb0hNEBocrgfMPvZGuOOJqRzesnw/S4
         yucSn2tMq3AJt1EiDZRcFb2pwph3qYL7BDbKDfZmH31rTIMAxB5dwtTtcVI52iKrnKlz
         f9ql80eGynB440hZ6EipLXufrvZ5RNj1AS3+2I+Zf5VLxpBuUW62ZUyA4TlvZvkvcy83
         UjLQ==
X-Forwarded-Encrypted: i=1; AL+hErEhOMnNEp+A6QusAgWX7q5muCwZHfIwGIvD7ONVbyf55dsYmjo1UUnuXpHjwbeFPlKWP07WM0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpM7TKW67hKV53EWNQV+gfSpJX5w5zqkzFknrv3z3mf+YGXwpH
	Y+NV430sBx5xHizJUsm91PfEq0uEH/YkXZn3pc72qRCuVyeu7a5zHioy
X-Gm-Gg: AZFdTZdk6wwboUOFV5dZJqMvO0Vsbh2H2HbxIUdr7yJptFunQ1Nc2aBSBygOj6Cdchr
	uZKh+ftbntH1Omjt20/u2HgzpQi/QBSDupTiMdl4kX5llhPV3NqHTguqcE53Ouesc4rtOUbpvcl
	mjjMbOr+pCVZfncsg1VZMT2KwdfJzTsPz7AZhAEyMeIwK+QNo2ZHtie3KP5w0ph4LkrVlkJ5C4Y
	wo+cOVcNKJ0mgGe+mf3yyosEsOWcLxcfKcmsgjBtWT8+/F0EjfRdgsWwIbfNt9GnzFdHDQ441JO
	8uGIgQXGQFnGwCbavatV9bpHf/HZPaG8QaWqmIgEtnxPwP7qxkH7xQLJEuYruu9Q48mcNRbW7jH
	4/XGPMMwZebWJ5mKN2p/ROGVYQwW4nGQGj8BQKE/ryCUZCM6apPn6jkk3rdIQhP1BEhZggOePmq
	AUuTlCM8yPnJkWO3i9fIUSticBbcs4A/uuUi3sElOtqESQlMqIY/0O8gHIw1r4o2yqYWYGvKXsi
	CQsLfTyvi+Ounzeb5uIq0sOM/cdDQhrwle+MEQVCuBcr7lcWxy28e1kIIybUrELLVfwdWC/WgMc
	WnBtzM0sIRrKDN9nFbjRh0qUaftJnTC4bQ==
X-Received: by 2002:a05:6a00:1896:b0:89e:9c7e:fd56 with SMTP id d2e1a72fcca58-8e7c4e72409mr4393680b3a.33.1797033849717;
        Fri, 11 Dec 2026 16:04:09 -0800 (PST)
Received: from [192.168.100.6] ([121.144.254.242])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2a35b3esm2686825b3a.55.2026.12.11.16.04.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 16:04:09 -0800 (PST)
Message-ID: <51c02ee9-e5b4-4379-8318-ba2f07a273ed@gmail.com>
Date: Sat, 12 Dec 2026 09:04:05 +0900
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
Subject: Re: [PATCH 6.18 000/583] 6.18.68-rc2 review
From: Joungmin Lee <leejm516@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105211.123655142@linuxfoundation.org>
 <2ff44638-5d32-45d9-b981-cf9d2fac6197@gmail.com>
Content-Language: en-US
In-Reply-To: <2ff44638-5d32-45d9-b981-cf9d2fac6197@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/26 08:56, Joungmin Lee wrote:
> On 12/11/26 20:06, Greg Kroah-Hartman wrote:
>> This is the start of the stable review cycle for the 6.18.68 release.
>> There are 583 patches in this series, all will be posted as a response
>> to this one.  If anyone has any issues with these being applied, please
>> let me know.
>>
>> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
>> Anything received after that time might be too late.
>>
>> The whole patch series can be found in one patch at:
>> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.68-rc2.gz
>> or in the git tree and branch at:
>> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
>> and the diffstat can be found below.
>>
>> thanks,
>>
>> greg k-h
> 
> 
> Hi, Greg:
> 
> 6.18.68-rc2 successfully built and booted in my system without
> notable dmesg regressions. However, an unexpected EFI stub warning 
> appears from GRUB, which is not observed in 7.3.9-rc1.
> 
> EFI stub: WARNING: Failed to measure data for event 1: 0x000000000000000b
> 
> [    0.000000] Linux version 6.18.68-rc2-myllvm+ (user1@omv-zenbook) (OpenMandriva 23.1.7-1 clang version 23.1.7 (/builddir/build/BUILD/llvm-23.1.7-build/llvm-project-llvmorg-23.1.7/clang 38624ca5ce5105706a6c3f4a4ed39f29638117d8), OpenMandriva 23.1.7-1 LLD 23.1.7 (/builddir/build/BUILD/llvm-23.1.7-build/llvm-project-llvmorg-23.1.7/llvm 38624ca5ce5105706a6c3f4a4ed39f29638117d8)) #1 SMP PREEMPT_DYNAMIC Sat Dec 12 01:46:13 KST 2026
> [    0.000000] Command line: BOOT_IMAGE=/vmlinuz-6.18.68-rc2-myllvm+ root=UUID=52b2b584-3bd2-46a3-8459-cb0cec71ef2c ro quiet splash logo.nologo audit=0 rd.timeout=120 dm_mod.use_blk_mq=1 rd.systemd.show_status=0 systemd.show_status=0
> 
> Distribution: OpenMandriva Lx (Cooker)
> Architecture: x86_64 (ASUS Zenbook UM3504DA)
> CPU: AMD Ryzen 7 7735U
> iGPU: AMD Radeon 680M
> 
> Tested-by: Joungmin Lee <leejm516@gmail.com>
> 
> Best,
> Joungmin


Ah, this warning is found to be due to the excess number 
of kernel images on my system, not due to the kernel itself.

Please disregard my message, thanks!

Best,
Joungmin

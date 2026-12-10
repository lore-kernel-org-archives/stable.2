Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943429;
	b=WhdmP0Cw1E18QZGxxbnmArnEjD6AztKtAKKPUgeZNAQviO9Kjc8Qsj0yN4q7p04wHkrr
	 BL2ZxYPRlk/WfxIYXF0dTLT2mfBeCeItIBvg0QFk/LmO7gmH67hPl6zpwmvveVp7dCso2
	 CtFTvLdBdqLih+5Xw3n2iozXPpLm45dKJBumNgxxiwSWUtya+9oyCFLCnr7QvKviaknGn
	 DQBh9iVwkwkc2KAekHwN+RxuVSwc5Yg0LMkKjsP5XVD3tXdOXbwkPM463kSycgWbuzfU7
	 z0InRQclB+2gq+9sd87FME2roe5lmhtJjqZnn/bECfgDNSflbqlvEbLABhOU+pI+VMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Xx+8/L4ZEKFEJjwC+47o0XTDEESxWvEjT/SZ0eCgnHo=;
	b=YsAlCz1iZzcBQewFFFSVg1+a0YQxF5uiwQul/Tr/4S+w7iVIfTfG9PI6oaPzg18ap0jj
	 sMT3NrN3CL95F7xvnEJhxDlVfQu3Mj2/umVQ203MKeW8stRormhUj6NHJyQyGgKZgXaUH
	 UuXgKRh5yro3sgY8D95DA+LwZHiYKVu/NlrL1wCpLvYeHwLdGbakxufSKbuKrEMMlhjQT
	 9ZOk0S9VsmquIuxUZOcUhIE8Uh/pAgGyYiG69j0WfNUWDAlDraXV0X+achA1CcPJLRguT
	 dX/kUkz8MuGtXsJ0PmKZp6GFmguOPN5cgCzhdzhQiNh40SnlOrjMjMYfYtr6Flf+KGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=PFu7OHtf;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6B3606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 22:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E6B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=PFu7OHtf
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-57ed36fe639so174767b6e.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 14:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796943427; x=1797548227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xx+8/L4ZEKFEJjwC+47o0XTDEESxWvEjT/SZ0eCgnHo=;
        b=PFu7OHtfrkDBh0amjTtOZ1tCJWmi/LzuUVkbKwjk5GPMZ7W6T/Hb9nZTY7AVfwbqG+
         0YCXJOHGrR4vtDkA3zqc0LkP3Cs84tstNC+XU9RMBuGoSQnEvIoRZYWO98SC3I6kW0gA
         rFn2d/L5Ks9JZTijhLz9TFZjHxuvxRLImfXhM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943427; x=1797548227;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xx+8/L4ZEKFEJjwC+47o0XTDEESxWvEjT/SZ0eCgnHo=;
        b=wh+vWlnIqdbgZMmGwvUBoeqqUw7+V/STcyilO5S5yWlpIWZSSuuCiFAlokESete+zw
         omZaGw+E7tonzwg8/NUawH20x+Pz4qLeEN24G8ny7XrIaxN3TikK8kPPzaCYxwQbNc89
         QSI9tyogT93t4Nw7pEdZSRToBC7fogE/eMKt2RUc5deYZkgzA3RHjv/NQ+WFsC9nwU/K
         CjVMgoTSmuSyHmm+RaNewU5XeNAsPVH6SyQVYD2H1XQBsdTvMWyQibUCrOjdlsXgJtOm
         xcX+6q0mmYmebLkKQ77bm4tbp4jCP4HUKjrH4H5KnAlRm6EalY98Na4hyHGz4horhU4I
         u9kw==
X-Forwarded-Encrypted: i=1; AL+hErFgkjrnkGurTUI1E5qD/SgdJ5y/ps4csm1usDrIll+rGWuM4vCKqP5tPJeQejpqikM8/YlKTv8=@vger.kernel.org
X-Gm-Message-State: APuU4Z98n3iesfYrbO0lUAuk1/xgUyZKEdwzf479dAT0+IVUdFrvirYw
	X5mTdMXPieTAMyCYiKhXXDM09+aZgXvlBT7ocCnPqvKT99DhR7tGFA2WK8QKQYn9iQo=
X-Gm-Gg: AZFdTZew7FcnIhZA4SeaSvjQ8adxtrkqlCNfJd78rrEQWqmf8kXKf0jPgvyja1SwX5D
	/0oqa+RJrSLnTm2voopU4jF9M8Z5GNUZGec6G265fvedZdcb6FvrJ+EmZs8E72vf9f+m0ngInO9
	IsyRZ8sUlU4LntBRFpSfiepC4NSeSv9QWOQFof6Gxqr35iAgNLSVeVJRNxhyNbLqoJPjw7Il7vC
	ibah7wv4wQUcoUjdQV8PHwsuGBGRTInRuJjfHg47seAxFpXQ5Yg+I3jAWMsyQ2Z9aC86uNl2yfM
	aYLjRGVoZHwIGUQGQua/umQ7S/wbWoZWCdDghGlDPVaKda8fk+gAstIbn82Khmu8cOD2OlXbCnf
	S75OP1rz6/DB4zbSZRj6M4QMwTUt2ej0r466MaiyzyDhZ8QXJZX8N8qYxg+110iZQMrNfNvEIrr
	3AzQBHkCI3YzYDS1iIhswSdXg21P4qdUOMshZztcw8YUeGZdJCOjQzktatjzrXkvtzdlyjw8vgA
	DHXlVjbiTTpo0xAomnkQ48oS9tesBLJ0G1DLSbZ86vR87L1SqYWXILcLymk1qz64SCn2WL8O1K9
	NaKSm0jdGlDePrckjb72P1e6VyBB7eY4Nj6P4w==
X-Received: by 2002:a05:6808:5398:b0:571:3ee4:9a63 with SMTP id 5614622812f47-57fc637f406mr961745b6e.52.1796943427060;
        Thu, 10 Dec 2026 14:57:07 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fc91bcdd5sm257006b6e.2.2026.12.10.14.57.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:57:06 -0800 (PST)
Message-ID: <da024aed-fdb0-4d2b-9d39-21803854a832@linuxfoundation.org>
Date: Thu, 10 Dec 2026 15:57:05 -0700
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
Subject: Re: [PATCH 6.12 000/592] 6.12.122-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 06:31, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.122 release.
> There are 592 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:25 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.122-rc1.gz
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




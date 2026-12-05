Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488845;
	b=SWSOsJpCj1mw0cY6TZ1kxp6kyoD7P3Yc7uNGGkFfFOQiMsUft2P9kwK/K8Fvhfj0QNkU
	 8oPB4PQcF+xJ2UN1KIOxWBfh7Wxxr5pKRMNrYg38ZEoK7cCuw78CeVWNmpMHvzWLZDTwE
	 R0/ccMHcYGT6LMAN1/wJiIIck+L6y4EoAEwg638XLt+b6PfexEOcmbeTwNiLMIc1kOUBV
	 EvEZJdCr1LGVgcBE2XREDFSY0sqgV7wDIqxijGPAVBCaevltIA0hVcx7B57M9tQkCZLAK
	 mxPBudK5psRKdZDCTwlXcvmvHfqCeQGJ1Z/3D27B2EqjNjnZ5m1BuchYk5odb5jSk9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IRt/ni8rbgj+ZmR3KlOhym5atwVmvPzHELnTZTrW8G0=;
	b=Ap+DpkqTxbViKzWB+SMUk9JSxg1z+SfMlN4hbuSEYOtp6YLpYm/mNR+ne9mb8XqR7nYQ
	 mIOZ1YvIam9puPjTaYBDnJM4AG5L6wpNzNc4OsR0/blBmRtpq0P4Jw+DrMQndA/JEujxR
	 BS51ka/oO8gCFIANm+ZZX+KmqjhVHztwcdcAlCHcdTSLf5TiCG/8+Nyr4VUDRwU7XOKRs
	 aovCyvOazLHs7vY39ImBx5E49GeRXTpxyq2V2k31RzbzXYOWVkF9Hhi35cCqLYbwarFrH
	 QpzPi7N4Zgiw/gPe1w+MNePShZUln292Kswbsf91RW9LUNVOEzWVWA3mx4lg6RYUVkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=fi7yB1qv;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F2F606A32F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 16:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25F2F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=fi7yB1qv
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57e4bd7fb1eso717372b6e.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 08:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796488843; x=1797093643; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IRt/ni8rbgj+ZmR3KlOhym5atwVmvPzHELnTZTrW8G0=;
        b=fi7yB1qvA89wtgpjaVSWig++xB0kI29iAM+xtRphvSODVw4g1A0W9E7Bi0891kjmv8
         11Psq3MqA7Wd7oqPaeThyhTprCfQSzHOxZZGXJesvoOYAJ97Vp2giSjqWJ/IaQCgelF8
         zeytRrrqID0HlHZqHJYkTD7KxVqZ4mreTgS2s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796488843; x=1797093643;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IRt/ni8rbgj+ZmR3KlOhym5atwVmvPzHELnTZTrW8G0=;
        b=QkS0g60eUq71LyD0tT7iVNU1amFNHwfDRZtqXVGqQCElrXNXvftDim8AfG91DTgNUu
         VTIsGubKgRAO2GBnrvWkMLiHafCBkbLEL/qFkaiiLk/dVj6yUepAq6Im1/c0IJhi9M1j
         JWh1cKeyCK5naW4o+Sh3Wtqc+wvSMKwtB1j4cfUSpCxtj+sj8Z0tiKzPzYUS4mZj3xxG
         RAOL5fc1gv/f7FVJ80ZFds4xNvrs703P9Cmx8wWGpNkwjMA4UzIWr0o6pgQbXkNVBe1I
         DVT/VvAotz9vrKSuxL8fDc7kA3PGGw8cxIvDUHjQ+k9f0NWKpy9LdzvRzEdrs+mbC5/+
         d4vA==
X-Forwarded-Encrypted: i=1; AL+hErFcWUGHc2FSiQZTuXpI8oiAsbTUuXI9JoIqrJjg0bguK6c/Jse60lPnc/G6M0XQPdYiU6tYCHU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LvihfPX3ZkXzOt1XyyD9/0/7J7eColOQ1ZKTjWwy8137gp91x
	1RmfCtEDNlUtSuifiOHk2aG6blf5vUTJ9W26t/4Il1RtGBtWeKkEQ+aTu90W1hlS5/A=
X-Gm-Gg: AZFdTZew/zZSR33lNsnDzdDM2g6v814tLQRS6RLYGSpwMDkUh5bZaiHNBaR4GiEVQs7
	DmCDwn5dh/ouU4HTohxq846fqOT+V7v2il5wdMidLZf08RY8swTVbNWPdrGQMAM7/7WW8NJ5rWi
	QWq2mf/B5Hqhz84dUqIk/5RF0tZLwS1Tw0A4fDpv5k/hvzHjQxb4gwEuZeUYJ1xEByKWvWE97yD
	vSOfbsZFTDu6t9mDqjO0QuKadBYDn1YUArehBuNvYBMnt1N++9KmBYItfqRK7FugERhfRTWALkf
	g5LntOxrnJAHvIEkUhRL4Ftm10XRHTbY+dtCYULuFRvKgSL2IB6ae4/I07aRwIRuJLaTXMfEsRA
	bbV01jVNvx7gMJhCW4YqwFW2wQBBtCpdYM9StkeV1yPygzI0PXt9RLKHDSrLkiYjETpdYjkzcgO
	XSOJai/2wIPEFSn1xoyyULEg6biMVqVk5z6raJyDO3VfkYQ70JT+iN3Xq7mU6CF0Fztkw7Y+VRr
	z8m8Vm/zegBlxEvjHgwm/yQhDrzWHLELUhy1GuUhygPmeb4bO/GmchbauygrMQNYaE9S1YzSSdY
	WqJYjRCFexSxb/4CuXyfJcIGvWeKldK32cGi9w==
X-Received: by 2002:a05:6808:309a:b0:4c3:d087:4446 with SMTP id 5614622812f47-57f207bbfe5mr5421295b6e.42.1796488843117;
        Sat, 05 Dec 2026 08:40:43 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6ae158sm3705832b6e.10.2026.12.05.08.40.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 08:40:42 -0800 (PST)
Message-ID: <5368723e-ea4b-4e5d-b288-e985ff2d61d5@linuxfoundation.org>
Date: Sat, 5 Dec 2026 09:40:38 -0700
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
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 02:58, Greg Kroah-Hartman wrote:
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
Compiled and booted on my test system. No dmesg regressions.

Tested-by: Shuah Khan <skhan@linuxfoundation.org>

thanks,
-- Shuah

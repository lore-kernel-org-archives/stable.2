Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469220;
	b=mvlSSHUI5lWHArbsJYnVtHGsVwplT4b5ECC6tBjZfa9qba9OWALrvYDwX4Qpd09Jcc9q
	 HlCVvHbQOKTGjo06uHvBh95xq75PIC+QZpE19n2eUTVKptl+4pPkx2klUUZXMJPwrDWQA
	 3mMztsxp/YDEbjzwatHR0pi4SMjLv48/nZYly/GNuwQABjAoswSF4S4m5XvuA9cWIVHSU
	 +DC8e35CQjEOFqTYmwiOJuP9eSQ3vFGrZ3dpSrEmdpMBJSQ+d/q5fsdphqoRIZrgDAOUY
	 d8ki/BVNpkr/97IBAk0YLBVJgmiCrYVVsgLgO6AmnofZkEzv5ugEW2J8blRb3HyJ/iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UALle6isivNfQ9G/L36XlTnpI6w5RtAMmwWibWA7RHM=;
	b=AJIcBkAtmTYrY+6t6dokNM96/3GOKu2iiFI3pp4s6xqpYUwMHjmvv1VKUcQ/K76qqpOT
	 aRLKA8mqs9E+HLrt3Td67tJR4R4zSbQDC6mq+NXvUqZAgWlhc9O7Dldm6PyJ4uTNJCPE3
	 9Ph81QzO0QFlR5Ucd2Qt30fy305qorysE71MQtSmkv5nfsM9JwMptsQp2Z/Vlo84Ah0d0
	 E46hd1GkmJMV/+OETBUr8no3go4BBu1fmXziyp/M6rlGo6/Zc52XUUhd5mOchDa+LQQ7H
	 YtvpVFGDD+Jlf8RFfDlS1ijSO8f+f6lXU6gcLChrTwvNlktYK0n98kHkqXv7jd5W4HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2NGuDDm;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB1F606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB1F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2NGuDDm
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386bd881d39so328503eec.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797469219; x=1798074019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UALle6isivNfQ9G/L36XlTnpI6w5RtAMmwWibWA7RHM=;
        b=Z2NGuDDmdo492b/CyY4fciAAxadrPXIIMzKDGuXNbjNhr+cuRFA597ntSx3xSvYiCI
         bTK0qrb1PmPIep1gK/3w2a7ZPt4YCTjnKEiryDcqfh/GEmHwaSmnGyQdeQzGDuNAxguQ
         W/Q0YV/Ecj07+2P5CdeHk1PnRPozOJcWNqevcfiaOwY8J5auzI4hu5VE4SV68dPsbilO
         ZYWuwNCzi300rU2kp2lmFxcQHOGWanPdoRFSrpCNK/P/+dYgUclZOas+qpd9tSk/xLp/
         72cfe9Ii/TE8B9F7IgQme1RDxB0vk+tlRc+2k4x61VfGpOLmootEC04xzfYy0lxoopia
         Yukg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797469219; x=1798074019;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UALle6isivNfQ9G/L36XlTnpI6w5RtAMmwWibWA7RHM=;
        b=0WUWom8mCqhvkJsUBnMkRPHkOBhcnEqKBQnJoFfIbSEA1TzvIjy4x5aNQwdeNcu+qQ
         Q3b88ZFNTCUIABxjhREWCG51XE5bEDjMjYUlAajOMNNJmtz2e0LyNrS6HOZJtCVICnX4
         6gQfq/ZMwtaZWSu9N8aTSJzQvsuvxB9TbkiGQ9tAGVwK9DNcB0HbqE2MFy4GFCrTSXlC
         s9XSYfyoQphoktmnrR/Ix8IB3w/D5QOML0gJEfG3y0fo8747Wx0nJirvo2ctFkbkpUcH
         qruMLUWJAtbpzUUAtzH1I7luJc2J3BkaVRxBhvkbY1T2jLLHAmD2orLy82WefnX2nqVW
         Edkw==
X-Forwarded-Encrypted: i=1; AL+hErGfn4BKZyJ/G3R6d8T6vq7msrndmwafeDQeTzWFNddScguFIYOQS1nXmF5J7a1gYzsTMTLV03c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpcBHlV30gTeiRsheiKLDQF90Ucyluz+zj+ll75vWtaSzT4ADF
	QRsQHN5PLwNjpp60cuVq1zBzgYndoPcnNeCptsb0dKhlGVgQVwUHfcdu
X-Gm-Gg: AZFdTZe07/U1nFEz8ybI1rNFDbg37Ykqi+IQZ6GL0rMHaYPiFDQLCl3aumnCsEVokcC
	hfOf2/loLPz0JekTvMtLFc1JOQeIDoa/tk0tGre57rA9LskEvPtn4lU0GAg+MMPFCRRt2V96GIK
	3egrLqWOX9TqTqTtHpkoICqkvAbv1ktHM8EriIJQ/vRKPqlM7LVUWfIbn8KtDyQLvyqQMy5mZwr
	DsGDlmHBUAj8MmdoeYvW/xQbRD80A1rin4MznB7ecNXNQCNWlkVagUzXNlSZdHgW6VzsTYF61XG
	U4P4FAJtkxAgClgHIYzkCqlpxIlAv3D15k1qY2usrraawD2+reZfKBHjBcfRwDzHK4FXRPI2Xli
	yu+v5k65sNctOzRsl8c5w9GBpYUGcXFTt9FHM3ST1pXWzME8pF5cA8itaovUO828iorkkau/UmO
	cANtwIY42MbChE22iiaxSMYw3mMYwdxffLkr6RoiersKnx2PcWO0x/9qyhIdsQ1/Kwoh7a/ZG31
	hBFI+aWsQrMuZQZF5umxdZquyaiPLGUeNgzlZKz/p2qTpHhYqO+pL9/06yIFcnjgFZnEaMyUOvO
	dKRk7ZHX4343smmGXRbnWlTd5FCYP2k4VU1kqmEShXKYW3wBlPp2HyFqmpIh0VzYqr7b/F8RNuu
	offpbL88=
X-Received: by 2002:a05:7301:4593:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38a721ec931mr155278eec.3.1797469218363;
        Wed, 16 Dec 2026 17:00:18 -0800 (PST)
Received: from [10.222.2.168] ([59.20.222.203])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm14202743c88.8.2026.12.16.17.00.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:00:17 -0800 (PST)
Message-ID: <21c9efa9-2e55-441a-a6c9-246effe96c74@gmail.com>
Date: Thu, 17 Dec 2026 10:00:13 +0900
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
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145342.712504757@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 23:35, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:41 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.10-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h
> 
> -------------

Hi, Greg:

7.3.10-rc1 was built and booted successfully on my system 
without any notable regressions.

Distribution: Arch Linux
Architecture: x86_64 (ASUS Zenbook UM3504DA)
CPU: AMD Ryzen 7 7735U
iGPU: AMD Radeon 680M

[    0.000000] Linux version 7.3.10-rc1-myllvm-g8542642e70b9 (user1@arch-zenbook) (clang version 23.1.7, LLD 23.1.7) #1 SMP PREEMPT_DYNAMIC Thu Dec 17 08:22:57 KST 2026

Best,
Joungmin

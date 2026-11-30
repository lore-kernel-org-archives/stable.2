Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077129;
	b=qHL8kSMVDdBJ+LKSX6wXI2SpgCzzslrAbujXXIMxzjvVwl6sEciGxAkDJ3XRy8i/+CIy
	 xhx0WnQ50CMpSVHwrJI6c/RJ6azUokA7WB1FB05Br8+uD+JnaEKiurkXRHAGsMkUU/AYP
	 mHZaJLrSdPBrVM4c6tNwWAp8SoT9lpsmf0bp/UcT2yPIo+DbMrufG/zTiwgpYtTK28jHw
	 tlkR08YYpEv599kvn8X7Kjh851pNo3bF0PaBvSJYXKXx0kH/Wk/mTmzYbY1BNY4Ea1Uty
	 CnYKura/7HXKJ3+rriD5K2rcGeEnu0cQsZLGkHhxr7L4Nnc1AbFhWS2ngFeqf8GhGeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ow4k6sa5D9RT1E6s9H/0NrHc6JRvdIYdYbrr11CsiZs=;
	b=NW1Z2PLD4sipDYobeXzgMlgoM1Bzq7XMme8erUVFpBpUTJbIxhFzhGXF0PMXQ1CUxLOx
	 ZjZe4STLJ6DY8IejR63b8sI4Vz7kwae5ulDOv+iHzGVJF9ZYLhM/AZaILQ0eoi398ClQO
	 1CPwYRPkH50uirfzc2/2a2kW8zaaoHqPOP8YhQOhMeXF6yVHAp6tBZSYIaSEhbf4Pi2m9
	 LCnKdpPYvkfs1SZiVQtLrjpoeKPBuq5yxB3hWTX3AkQLLw9VKFfg1MtVwOdjU/amnGA0X
	 /AkA+TNCPrseYOixnUidv9PWwAudR4oJAJdDd+OYIN3LjwTiuJzN1LfoZeo8bLcs78w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K1rdV6u4;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2557606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 22:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2557606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K1rdV6u4
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5adf7eacdso2948056c88.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 14:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796077128; x=1796681928; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ow4k6sa5D9RT1E6s9H/0NrHc6JRvdIYdYbrr11CsiZs=;
        b=K1rdV6u4DYC30DcwughckNbfKR3WM2ugY/s5/BkW8s6+ViocqIYOIU7+kq7uyAaDZI
         3kZyv96yT5kIUV2MLTUGqjbOUQB1wz3VMHoUmuTkqPq1BjGzpt1DWYAps+bLcI7SuLdd
         Rj/OfP6LcG5NVeCJoUGvawgzrOKf/kE5qYsGV9uw4hHmWmRB3UbAlql0R8DP8xixs7Fn
         tSsMBEMUFNwIEw3iaUaj5Iwj+0JVucmKan1w9TCwqM0ialVENu170xyuNegR/q3gnxHb
         R0po8zLYt7B0WJ3yqEV5nazUN0SJxEVQ6HhDQ6MoxNXxEJnAPIL2FKoSkE8+V8PZ2cCY
         L+3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077128; x=1796681928;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ow4k6sa5D9RT1E6s9H/0NrHc6JRvdIYdYbrr11CsiZs=;
        b=TeTpYYR1uwSBpu5u0gFp4YbWu72QgyfAwrtNi6rW3KAbxNLejUGJhqMzJ87RHoLy7u
         6BpdO6u2PI1CPavScBF645pbfWxvLWl1ziz2Zw+Gdxw7oaHMaPWMKE/anoZEoV3aDVv+
         NUr1KjOkxN7xWjOigY6f0plkv+7jgmgZKoFC+T3ztsh4QZy0cvZ0z903WNH5EnGFWbsA
         Em0kqM9IFOM3VmLToyo4jmXPQtSn3Vwn+HDEa/nD+cTLzAJ++E/c3tAxVcbpATuHvgWk
         qdXR1wDj44owm0hOz6AVFF9Z0i8ToZ1XBGoRG1tzS4zmAxNceYI7tu+m4QjDfLOOk6A+
         3bDw==
X-Forwarded-Encrypted: i=1; AL+hErG63fN4loegNtyxp0UNKxp7DevAa7G8i8J30m0gjiP04Aqyc44Ji/AYyN5ityjIB21VHM8lCdk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ESEOET+8tVvwbxvILyemGHg3VKBB5cxcksvjAGaUzCM6lWKII
	ASVDbXKlI+6Jjey3VQkglKzdC/8LqDmPFArACmaoIRAGvdmY8pmvHm4F+VHsZw==
X-Gm-Gg: AZFdTZegwuUSQ+m+L1Kqyj/DJO2oiM8RszBeAwpgzW3RZPlfZrsatcvRMHv4gH2zssG
	ttOvSD9geCNnkif80ExJwvIERLvXHM8cKhFyOGnFuSha5OcoWGA6YHDIC8uRhGyS4GitugZ2GXv
	Mt1Jca1bxTcbPi29WXS1KxTnKx4UlFDjBZjXN5/I83Nzbj6P64HdLtRtPDXD03B4XQcrz59rl7M
	lVzoK0+aAILBuYcoqmsOWpKOL8/255cCVsmJE1Xhm8Br6m/LVOdfSgfgUyrC+C7cmch5JjNQfb9
	ebow7MEd3maVIqUOVPYCwUOofjZsgIq9s19w1PzOdfNexahaUTiVzfE04D4AJyMkV5XItnCmIlp
	ws5SsxD3u9XgjIkkx6wopQ8NNTBi8LIyiRsBNdyCMltNUIiIer4VmfYvW1bjbqIRGbCeSx9lIJL
	9QfRQp+4uICli5uzJYBb9Se9X7DqlGyrounAx9ZFy+pICKdFVV3/HwF7c+xlJdlfuqd6iPLOt1N
	JmnOeq6SREaHyHARbeQi3PEIKHSiiDqzgCLbQF17F3Msc/SlwAfuq/cPOmG5ygf1bKtC9vJpgFE
	12wfFzP01Fcge3BEk2qASwYt5c5H7PlKYtImGO3gFUMCr1ivbvlqoAfj
X-Received: by 2002:a05:701b:260e:b0:1a9:c52f:655c with SMTP id a92af1059eb24-1b556900476mr38828233c88.36.1796077127132;
        Mon, 30 Nov 2026 14:18:47 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm77948737c88.15.2026.11.30.14.18.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:18:46 -0800 (PST)
Message-ID: <c3054aad-7410-4439-8475-a5280a23a693@gmail.com>
Date: Mon, 30 Nov 2026 14:18:45 -0800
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
Subject: Re: [PATCH 5.15 000/318] 5.15.227-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261127052515.841545444@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261127052515.841545444@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 21:25, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 5.15.227 release.
> There are 318 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 29 Nov 2026 05:24:50 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v5.x/stable-review/patch-5.15.227-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-5.15.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

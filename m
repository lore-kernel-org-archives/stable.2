Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489048;
	b=KOPLr+D63H+3KRMgyshDLqLjbbxbwInfgyQ37uUwX9lMCiPn2pNSSVnW1SU0xuVOpsIj
	 SG7CcivWXhCNGuNrVmyyIyQBTInYjnMnXTDt4q5GOUvHHr01Az4idfXxtRiuQPkUObpky
	 x4rZkRYrdGLcHILTyDf/Ac1nKlrHkXZ+MgoW0yOAR/8ralIddw4cA2paJ9RAx+c0wxvEY
	 cteruyTnKoUz8bU1bEXav8Ke1K3w/nRJxiO9hN3YkS1hSNfok0zaIOaaTT5CmkjwxqQ5r
	 rA0jr+TGrrxPI5gB0f/2eIC3IRs6Mn6OD1SpLMFe3n2Deay2UBDxufFeKLNK/hzrB6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=r7PcTm/dWdSBBwz65JWelXHowm//xd12EK+KaYLTEHM=;
	b=YqkyEsrtOER82GGdO6DtqdbAbQoIfWAx+Y0+JLwcUTAQy4DdLm6J6KARVTJTcKo6vZb5
	 w60lOm49CzmCMdJxvHP/9TOYC2FYQxRZXMQ7haOyC4pDYyEoJJNCrCS1mGznVwQiQtEHb
	 qUiSbXqRl7YnWmzqlPVF8jVvqRW3RtQMvXX4wRpjtzeH07sU30ttBvsze7SYa2y2z8vcl
	 L0vUPDy8GabK+humcxdzqMUW8v5/VtteBrOVdcbuzUZTVVXEn25pmQFGIOurWrjVvjVNo
	 tZELwIKm32moOGX/F2BgTlyplDzlzTlq/vFRNNc7Rvtx0UBjH++YceBjoEtg5TjlmXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=atxIOuQP;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C75606A31F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 16:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31C75606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=atxIOuQP
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-53dda625f63so1299441b6e.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 08:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796489046; x=1797093846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r7PcTm/dWdSBBwz65JWelXHowm//xd12EK+KaYLTEHM=;
        b=atxIOuQPi6s0KTiVtQaPZ8eMrwzffme6yTlNi6EpwBTFSFVEtSlPNuzpgVllJEGgc3
         w0RGOYdMK3lXJzl3N3pNq3LCWD9KyxnK8oFfon5iFkPdKdT9+oy7agiZOMf+18LMIVLe
         jtz8MlZaDS1D1ut8VnEv+tzczmgEGDF94fhx0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489046; x=1797093846;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r7PcTm/dWdSBBwz65JWelXHowm//xd12EK+KaYLTEHM=;
        b=lZzFdvIwCbgX/N4yFkT2vUz8KpAUqd+pCBu7S9c+X0bPqVtB119eDxjtvHtsEOvZOA
         fNRO9/esp/pt0g+EwTbZYyjnD4+RcXvyC2I4c6ImG8ehzwGKejkY3Pevhq2gmsaqfm2/
         fJ3d3CI8wN/ONWSQSC5y+jpyB0CUr4NrAYjuw8/VxHrAfKwKuCfeZRL70c3wMQ2z0AVC
         YmYi2XSu0diG2nKgBTiuhsUdNeXERhnzzXiVow9yq15whL/kV82IWQEkogAOtAc3rf7N
         SgJh2CQVECsPTSDmTVKTb8uEjdv87t6j9xVq9+RON0eK69LSGZo+6wf/BpJtjFhXcxsh
         HYAA==
X-Forwarded-Encrypted: i=1; AL+hErELxRaOZb2y7x7W8d4+vWUGTMHtFl+G+oKKPP03T+QCVVuzjH6w4X92Ccuesz1Uao2efTwIndY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SkFGvBQ4po7KhrC2qKG8WOAAAK3f0cEoA0M1x+t6ef89yN7X0
	yZdOtJ3ACmGspkbNZ1g9LScltPhuOyLuaeHVR7+XD3MWEXY/AxJNR5e3auZrOFXyaRU=
X-Gm-Gg: AZFdTZdwwPC14Kn9ri9fS+XeDWDcuTUOhR8m01Re95Gt9bDmzwJLE5cfuTxW8YZ97Ex
	f9nRRnJSHYtrL7/sovKzlxvTcMcUCd/Ucf76m0UP/m+UwaydRwbkZHn1BOmIwuRCA5LY0QR2zom
	+BZy9tmnGgmK4mWzTR3m/pBzw6Iw90ny/hHOU2wht9vptL64/vhAGxnrSEe7plvqMafMdV6Sx0U
	JJRY04Ky2TKWkxfwDRJQHq4Mkblg5ypjkLRomjvg/9FSNxF6mGDhEglPwHyikDhUiMY0W20a/V5
	ST1iKg9PKPQ7Cugnfs9T/LyyxGROZH7tMq6OPRe+IFsmYhy99kCxfeEb1AMSD8syZZO72t11BU6
	0VQgrblOZblyuu6TmAkLJHL3uVjHPwWH6SJt3J33vcOGGDdERFFE29rnhXDSv5G+AmWUDvrU06k
	/Kzwk/GxODWApqzK45tSrcJpNN9JUxwOaczO4JHy7AeX2KY1N6QVldZWJNO0SxB37EY15j60n8Y
	TpUmkTOqNvmyZhUHHlEfbWmIaQGWF68XLz8E2xUDwTtYPf8RNXD7EzrVu5HqNX73Wbv8A/KsFMQ
	yNwoANm6B5zBxSF7r5aCvcjZohZmOmetQruev/M=
X-Received: by 2002:a05:6808:4f67:b0:525:184c:7952 with SMTP id 5614622812f47-57f20791140mr5254283b6e.16.1796489046093;
        Sat, 05 Dec 2026 08:44:06 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f758f48sm3855549b6e.17.2026.12.05.08.44.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 08:44:05 -0800 (PST)
Message-ID: <19478e98-caac-4ad3-80a7-f625967224b8@linuxfoundation.org>
Date: Sat, 5 Dec 2026 09:44:01 -0700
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
Subject: Re: [PATCH 6.6 0000/1167] 6.6.164-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 02:50, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.164 release.
> There are 1167 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:56 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.164-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.6.y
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

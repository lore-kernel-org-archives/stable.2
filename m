Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943241;
	b=LN3+8w2cc2qdIkE65GyddoHi53MCRgdUVzMoao7+/RepwsR3wJr19UECDPdJF2xFQQxD
	 Z6oHpgshkpad4LcrcFYkGEcz3Qddz3cEwqqN/uPB2R/wkWVpaIXiwfrRwL3K/slFocATa
	 ew+D4CfCUCKeN98ZUR7jFVmkHr9lBABGOiPTnluUaUBKItG1QaMJkVMpEpzVOc9aZT+1f
	 4S+WgozrFM9TXxSSJH8JAaiP0MBftJFc31Xfis/aLeUPL6w3oKLRglyz6OS2Z5o4rEzUz
	 furWSkbHyK/SEpeVcrdUpkTHxWlAWthaix7EVWvsyFfPfFTqxHvOPyGWE8PcTzLhP3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JftgdfscEX/9yxAnBjgQtN1peJ5eqpDL7fRTDeyBTvc=;
	b=vLKfBHmRQKcPUYuqn3HmiZjDfdXCR777r9nRRE+XrXXLX2kBsH89A3XTt30VK86tadVs
	 F1MyBcinsPijGW9JbLdU4ZzNFAlI6CCsKax/wH2wPYPHcbuAIvPx277KWiVsx83JUviKX
	 SLIeeZNdNKqbmZH1ArA5JQgaLJy/3uoPVwK8oHVEfj/IWi8Sp8fNNSkX2+07SWkbJ2dn0
	 T1teXyrJGIiUidFWAqPfs/gAAG9l6maDD8Ax4VfnI8JULp7WsVCeOGLjRiPfU4uEZsnlO
	 pXuDoLmSSdF9zfOHoBJPJ80bLZAZn0h0jkzYX+ngMpoWYitLRI7HJeOSvB4/sy4mMqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=YHbro6C5;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D67CB606A325
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 22:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D67CB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=YHbro6C5
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4cde21f3efcso115756fac.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 14:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796943239; x=1797548039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JftgdfscEX/9yxAnBjgQtN1peJ5eqpDL7fRTDeyBTvc=;
        b=YHbro6C5zBotyPQr4gHDNRO7PEIQG2V86ik0eXqjGDDHielH0o5vb54IU+kVTx+0Hi
         k9sn4A5N3rd+5D4MSXC6dQipkMsplld843OWUQTR7pMT0MJDcdkjRZhs5pHV4jsKz9bn
         tAcMexDVn2Sn8XdQ4HgltZ9xC3fs30MAW+qJ8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943239; x=1797548039;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JftgdfscEX/9yxAnBjgQtN1peJ5eqpDL7fRTDeyBTvc=;
        b=zaiPP04cKbUXm1FwQt8qXiR0bMNZROPlu8/BdBzH16eCUMR+Ripa3ewsyI007AcOYe
         CmpIA1p+IDdz2oHEB/T7w3g9XZTv3yZ4NGOvKln7xnBexSkG/tZPD/D3S6uQRou3GufB
         t6takSLySXliuxkRk/W2BY6Z19AQ1dnzoqLzxxnWz6f1RtgfdypGViiVKGzaJPMgUD9o
         ttAC2aNOoH3Ats8EYNBG3d4klJtI8RaQWQZsniGk+Rfdoyqa5xmd0HQDwVqFzhx5S7ct
         BcH58brn404UCSOvXqzQTHyewDDzQh19AevJtAdHBeI+39OkqMoPaM3sgutGSVoUaT9L
         kvpw==
X-Forwarded-Encrypted: i=1; AL+hErHW7jBpOX1nsfIQ0Onj9dHGidqPBEaVbKXjPuvSPAOOGpcWnobmBC9il2x1AgasJUXAtYN296M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkJ9R7d0AGCJncV5qfggPhKcyqgyyr4tIq9aCXB4KZNOQRqadS
	CUc2/eBI/iJoTTTN3K+khkPGC4Jevtn3fhnhJG5SjwGCKiXKMC+7EkP9kdmsN6BA7yM=
X-Gm-Gg: AZFdTZes3aFvg7fUinyRmFEYkbH4bMK/vOuLH81x7VKwtYuywUMbCYm4B3p5ZbYwAPP
	5iH3f4JePboR7mI+pSD93rd5wAznwH91a97K7HrAW5FMcTX6rrTrRD2SJUsSzs/RnrTIkzM/zvv
	dv0sxAVPxDyHVj8SakbFkEfj9sllFI7Ze9H6+PmTLHBEwaivpRZwtVKFtBFGEjCYwmjToCT84HH
	cndx0tNeC0vTeeIKqyux2YarteA/sFQpkTTQTQKafIs0CRwQJuvqEfmiCL5Wsq8sCHjerg/Q7cy
	puJlzH1PcneJpGiJr+jppD79FM+R0c5r/6L18Q2E0uRRSSIEB7qEWCF4ufHkPYirwJvJjzJymxF
	+2m7enpjhpcy8MbqEGA8BGszFfRKx2CFkfUOG7kdsxx4HMNKOThI0ewhN/S8bfFYfRaWvRnE2Vo
	6sgClG+K4e3UqWOPkfdSkaN59un/RNW0TH9rnzqzkksMIXJSsO69eQ+j0PWtREFFdx6Dy8zyl9y
	W/QlEDsga73r3vRCgTtdyU/8Exu7Rmke1YACZbkBwF1qB9DsB1UfhA2Q4pI6lUgdrCX3Rpeusai
	zI1lHHmn85EG4enmFao+5EoPtG6EkLyPTqj0smc=
X-Received: by 2002:a05:6870:ac26:b0:4ae:6f8d:6260 with SMTP id 586e51a60fabf-4fac1ed7671mr624785fac.21.1796943239295;
        Thu, 10 Dec 2026 14:53:59 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fadf53dbcbsm376623fac.16.2026.12.10.14.53.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:53:58 -0800 (PST)
Message-ID: <918f5308-0517-449f-aa20-4e8bacfa5760@linuxfoundation.org>
Date: Thu, 10 Dec 2026 15:53:55 -0700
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
Subject: Re: [PATCH 6.18 000/588] 6.18.68-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 06:31, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 588 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:23 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.68-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

Compiled and booted on my test system. No dmesg regressions.

Tested-by: Shuah Khan <skhan@linuxfoundation.org>

thanks,
-- Shuah


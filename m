Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063617;
	b=Fiqt8HsFVmM1nFQe5PlUoZvGJULTT/d8R5cQ34NpEO86DN8LczM/gAeH7IB2NscsI7vs
	 At5741CrsWFR7arCT7lrUkKk8Xfdqlgl6WOBJONQMBnQ5j4bXvATbMz/iP2X6Cg6x3LLn
	 +XJZzLFJTxkgiQtAMp/X/qzEyl8wfSP5+HfhfymioeOn2R1r1dpNzhemLeNVq5dKKUMPE
	 onT6EbISlppfm1BJ9X634T+Qdgdi06Y9ECTajRZjPpsEkMALQ4tQQ2+cnazMWLIz3UXii
	 1Chv2L1fVQ5bpA1AQC7X4QkhZFeusMjf7j060aw+vasoKB2NXnPZRLq8xl0DCFS9u/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cGUTJogktp0hHtJ0nIGm0Jl5/mEJLI6xYE9ee548S0s=;
	b=K3ZgdLjBWHrFelBWY6rAx4xVvnwv0v6ZPrK0Y/TudmMDXBnASl4J5zi16QR3vkLOCKLG
	 EfPqjhKAYSLyRpgf7fomZ1Z0GoB6qhwWEqvjsgx0VuYnDwO8v9bjee/pL1cGWgnbA4k2x
	 13ghtQFU+CkGZaQfLlq/SrZEF0+mLISV/lYRrVq4QxwQNACTR8pv5RLyVJbaySyaYO+jN
	 xMYcq4OO1DJOzYlpQlH+IhYb1jpXluh8VSayb7wYE+Po7HKZ+Udnuwz20o/FJwx+bPRRy
	 8s0imxX+LCGl89uQiymvDoamJ1ImbbjKO5rbTqqqF5yOV6LzsRcyqpaEgFqjswq9UoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjbc9HkG;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9DD606A325
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D9DD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fjbc9HkG
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cddc250d815so4117553a12.2
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063616; x=1796668416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cGUTJogktp0hHtJ0nIGm0Jl5/mEJLI6xYE9ee548S0s=;
        b=fjbc9HkGVEteTnYW1zCsoFfkh6DvW6ii54tVSXt+3gzGBkDScGlMgGKd6a7l0hXFaz
         WKudOxsHqkuWo3WprZmSOtkSnOTG6VOyN5AELXYUXuT33GtwchikYs5noncxZed/Dog6
         uWez4fMtl0mh9js/YaA7X8pRKnb3OAYMjw5hpsP5CVi2RT7U3k9A7EPZ6TMTsx0dyREW
         YgMAcitfR4j2feB0tA3p/oiKmErWFOcrPcbtTUxeCuQYI8Qsbbx2cXX7xT7tIhLfH53T
         SYguJJJ/YZjuODGkZGflQiAdGeJPlNP17jS/15tyDAPo0mPmu7FJlT38QZIicUagxkFD
         S5ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063616; x=1796668416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cGUTJogktp0hHtJ0nIGm0Jl5/mEJLI6xYE9ee548S0s=;
        b=yI5B7XkaCcUNGjeaAEJespOV4mPKHhcHIS6QtD+P/JOcoBcSA9X8davkXyltLprsmU
         eA/JWJv8m6ytHWBp78jd4uvWS+dGq/a82jsqBlsQx0b/QVpot1EIu1JqcAUimDkWDbrd
         k357dG157/voWabzHduxy1BGSYAS4Vif6f+WLpK21RvPjJahA9jDvaHf4zBkibvTssnR
         J6k+rwe8jGh/S/9IXATfNchUMia/3aXhtzxX4ikM5SbMfxj5f2/HvgwqJXTAV+rc3cVb
         39G6f+1fEI6EctfYKb0xLgNreZOs6lKIZDbw1tZyS2bhn56Xh/6hCuVznNbAL9Q/2arH
         KR0Q==
X-Forwarded-Encrypted: i=1; AL+hErEs5fTfqtA3Qnktp7yIP+/fFguY+WhO5l0VOKpuRX8wff6ekGM2DIdt/4V0G56W04IdJ8ZjSpM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8X56AP7FAvClTyOBTh0WswIV7a++VoxehpF5AuJ97rn9iIPzmi
	t4dLaWQSn3T/kvVL22IKvU57iTTfyPYam/XXdFHyw6kmE9X0h2Y3SgNm
X-Gm-Gg: AZFdTZd9lg7/cYKymWzty5goJn2rwQGCamodxGCnQjTL19hSv0oT+QylgE7Z+g8WSCt
	TFC5mkvmYWtpBAexeHpVY6U5eopRZ96cwMqjNJpOLpVWQenQleZikALW5fIvAbTJAWrcM4qi1+C
	bllkl9gNUVpSjUZvZNj6FPi3v6Ols7Xkq5xpUlWG8ObQBLA5bKixgFUDjtoWf21ehS5rPa0G94s
	xHENBckFhYjmRVOtR6ZLECUr/BGkFYcK2m0lj+TKTc7vNgFxUD9G/F5+Z9W8ivOy+2ERpjc01n5
	ZWdZxZG1Xca/b4QQPueVFlmO82j6yVZxzK/l0sIr8q4QpF27jGLYtESXOjr76ABSVQ5DLhNohSY
	nhVZX7qHDvfgRAGMifiYKLRgNbyd6FYZwFfMt3Pq3waNfh8LwA7VAsIsa5qphQqDieBT6noQvTr
	NStZnnyT7RHT0cvqk1G9T0LTc0CH/T9rHBH2pe69T84Xzn1gV3ZyJ88GVWXykvGSAsrMBVNMrsv
	SvCgvvDf6Ex0HQeCP4SsEQc8nE3291rYl/YBmLOzzlnHQzqVzqx+xka7kDmwsNgj45gKYtFNlfw
	q702DTi8WJI/bf9bfJOFW2HXwyn82bmpoeKkW8TNykzHNbSxuuZggqKg
X-Received: by 2002:a17:90b:4a47:b0:3b3:fc1f:a5c4 with SMTP id 98e67ed59e1d1-3b41c8dc821mr34605951a91.20.1796063616473;
        Mon, 30 Nov 2026 10:33:36 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b56bb13205sm10101425a91.14.2026.11.30.10.33.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:33:35 -0800 (PST)
Message-ID: <bbb77db3-37b5-450a-834b-13fd0d10788c@gmail.com>
Date: Mon, 30 Nov 2026 10:33:33 -0800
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
Subject: Re: [PATCH 6.18 000/990] 6.18.66-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261126105725.767748294@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261126105725.767748294@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 02:58, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.66 release.
> There are 990 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 28 Nov 2026 10:55:59 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.66-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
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

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022815;
	b=qZgbanuOvnRCh6ZTToMXA45D3SvE8l7yRe9a+ix8WLunqRgU4GP9bO4XuTF4ZkZ6lM6d
	 kNxilwPDSAhzdbbEDGnUOQTCUI6+WhElJM+aG00xNxbxcU8KSG6noY8ryjM/5cyW55XtS
	 skYbRunp9d8338CNipwEYQD4+4ibgHpzTrZA1I/zwvLqa4OHqd6QedEdQpz60u7TmlKDL
	 gJGcAxu/8HdNg6jvQpGEobrMFpgjjG3HV+YSJgUMextQSlmGDCDMZCu6K3PaNIP3OFHl0
	 rA5IGNTsoEZfPSFxMniMXAdAMQwdrXBB+fisoOo8aniC/7SyDVVqrLz4vVGU3TgB8Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wSLRHgblNr8+i5GjLPkz4xXed54gOLqxTTYQJuBOLM4=;
	b=kybcbt/jMvfQuxrILxsLAHyuiiBmNiNZ2YYEygRm7V0UZ82tpZSDB2hZMrMaPQ6xhFJ5
	 euQ7EfO+OL2yvnsNhWXPTYECMRmZB3MU1oSG17D7EXW2APb4G0fmnoP0VbG2UJSLYw6Ny
	 5jFSU9L5tYTC4iWDXX+GqEqnskeY6MqCylp8RThVjhtfODzyYhMLo4var0TSWtVD+tVOm
	 J7EJ/aE/hQQgdxa730amWbVyqy47+b2escNX+lFJbslkLgHWfLwzEhtunvY1o73Yk9LMn
	 /4ZECjHIjf8dfQWBW6v/Cx2mFuMjz+p4Zc7bcUrl6N0zQkvCx92uieKVOR3u3FoO13g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mr1ZTbZU;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE42606A32E
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 21:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFE42606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mr1ZTbZU
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55e31e33b00so10923011cf.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797022814; x=1797627614; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wSLRHgblNr8+i5GjLPkz4xXed54gOLqxTTYQJuBOLM4=;
        b=mr1ZTbZUzuTyyd8M+C0+t4I71y2TqaRY2yhs+a6HmCEunsOOyry7Sdc0vX2DiXi9Q1
         qJ/w01UDX7JknuTcDakFWpY+3qu5VpC9UbpF1uBgwU3Oy99MoKiHCI+F6HFWxD0JoCdl
         tYv0EHBC7b2c2KWNyr8ue5JZYu7QQehZ/ac2rDGU454IKK9xtsm0OGnPUUgrEMIIc4rE
         PSJgMDNY6dsgJJ2Wn/DxIgiqqpkSJzxeDjCc+D9NbuOMDvOQ0KcBHm6Cq3JI+zwqENUv
         f21mCncqDApKdPFVHN2t12nVSrXlncYaDh4yK6N58LYEXtQUh9j0pc4wsk4aCpsY4R15
         /vuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022814; x=1797627614;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wSLRHgblNr8+i5GjLPkz4xXed54gOLqxTTYQJuBOLM4=;
        b=yC0+dPmKwqCr3H8/jKRlWYHgbX1BCWciLUzsESNo+lHnnl49oP4spe5CGaXiUDdrTT
         40WJt/VTSJD+FrCakLCcXQ7RK4cKEHiZzkp5Aj9g1O4FXqRa8dUapQ6chKjhnBWyfptf
         5ZG/JrZt9mdK31yyTbUowHaHuxeuxsxwpAXKH0uBCs4Ih5lShe4s4EvJL2D/9r7Z/7hP
         RVEodVbeHX4/frsnz7w4UvfPYkT5+L3hB5TBYgu8taj9A2PQV3iDx5DuXScQWBLuVuoz
         dBYaTEwfM5+dYPUzuzFXJYdtUASu+HVsfqeeD/EiVkjUbLCtjYgTN0eTMdzulmTsnLMz
         yCbw==
X-Forwarded-Encrypted: i=1; AL+hErHV5MeGwdovGXEhIwMdPNFPyNRwmsfkR21Yalek16zoSjzh/9TNsLPWqVD7akh6+fAFK+6/Huk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iNVnnNhandZ92Qel1LHN28E8carHD7zldHHku2VulC59UUdL0
	mQCGuO1TYOF/wmU7CXigwWk5TQlO5PBvI33blQJR1zW4WfM7fmu7jN4z
X-Gm-Gg: AZFdTZcKl0V0V9Sg71pJwSY83BSnwxJIbCWhX9Si+Vi8bEhTalMvyTli7KE0Y06HOnQ
	a86ALEVNFD/OgwJ3G6HEOTo5OU3r94dlW6SXtKdwJG1DmFvkrh/YCJvucxYv4Pc4Z76p3imH2Rl
	nZodLc65JmP0KRIsKZQ9GWzPJ0cHrAQ3MhMEalPQniMMOB6uQpTx4E/o4/WFD68eSoCqO8Wdnv7
	wn3gB0Tl4Z4osnHiDBd5frsQCcHZEVhQmITUBrdNZlromBVsnMU0uyHPL+qoPClXQODcq8zzA1P
	alrgkwuWpqEApxyDPSJQAoBQB9pLA3E97jIoQmzTEUt23kWTTvjDGa/pfF82tIBx3Eoy2VhxCHl
	HsqJLv1rc9OLKoN2B94tF84ziDO6dPTyEgX6tU0QX3Hi62AY9upRnzBAyjd90LEbqAFBKFQb0Z/
	ocexcx1KrbdT0z7Zy3eAnnPN+70q77uktLZiVQ+sKDwOuTreRz8QWBfqXiJTLHNBOtTUh6qivqX
	VOvr3k7CPnE15ByLYCIu1F7HbEbCVWoM7oYyx7pbZSISqxSU8A2E6Uf6Ok5snW1S6w2kvCi4HJm
	A6OPNDVK2EWA4xthiJEVXrMp9bKi3rECJkuLNDLoQLOjQJwVQq29CMP7
X-Received: by 2002:a05:622a:507:b0:536:7bde:d29e with SMTP id d75a77b69052e-55e99114d0emr66487941cf.35.1797022813532;
        Fri, 11 Dec 2026 13:00:13 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a776d2esm24639461cf.20.2026.12.11.13.00.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:00:12 -0800 (PST)
Message-ID: <470b11b2-539f-47af-bdd4-6a7b770f55c7@gmail.com>
Date: Fri, 11 Dec 2026 13:00:09 -0800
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
Subject: Re: [PATCH 6.6 000/497] 6.6.165-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261211105158.476393655@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261211105158.476393655@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 03:05, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.165 release.
> There are 497 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.165-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.6.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels, build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488814;
	b=tG5nFhIZ2FtnutXZD8lmgQb1MNo6PnvuUy3QBPusCMbNmvTCm0LoE0RVgduxGuRa2CXz
	 aiYv/epWMlfQ8MOkRydZKcxaR3CfaAZowwbrXhQym9C5n+SuF0AD1kMCIIWtIXm2tDU4B
	 Vc6G2/rbzMfMfg1UYlJTN+Ax5BJWw6tlY13gk1oynvmvOGk8jFz5I1hRRcJF7sPiZGQTA
	 9buI/Grdm6EFdFvfUAMbDV1TWPUZzXNTsoql3CuyoutKieBo2bFs5TPOdxqV2B96ESJXF
	 p+jl5UvHEf3vE0TFOtMkBHaMdE2YN5+ciWq40oKKTILH1DMp7v3NLROn5hdHYfxozzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yVXVWyDOPFjbgy4SHMo5bvc6cQkPl6ihvXW4fNT7s4w=;
	b=TNu7BSS32QgiKJxSzlAzPa0llwLZrSc00p+XaaboyVVkKRcMN1Hs5cKrPjKSz2UTVfGh
	 GmPbcy+Bpyr7UZY3zd/XcHhW2g8/MFwD7DCShIpel3ujJ9uri9z1Eu1zolzjwWqJAWFOj
	 zig2CMcrDjU8CSKWTPmg16/oG+YUznyVLa/tcDjN+e+QAiw0GKF/QZSf9TQdTBDYBf7Ig
	 VBUE+ey7CIHh756TV6ek4DPQM3cr6M4E2WrTXN4ODduN3wsPZphln7UfHZZB+Mq44HcDx
	 XZIbw/LyPeCgEaImswnMoTtuvvvh0KBcJByHqXKUOVwpRT9EXCVA0FDFTVXpUuwh1+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=KOxqm0Af;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30CE9606A31F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 16:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30CE9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=KOxqm0Af
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4d3796f9f13so1187232fac.2
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 08:40:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796488812; x=1797093612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yVXVWyDOPFjbgy4SHMo5bvc6cQkPl6ihvXW4fNT7s4w=;
        b=KOxqm0Afs1e8e3Tz3tj+nlfH8+mo3W/RgAVxKd2AOYNHbosA3psS0zSlwHkzu6KmHg
         lAHC01gJLdqB1KXBsdlytnrXscphQGgf/ooECLNl1jYQ8jrkiTGSpBN6nULyMi9rmtxx
         fI9P7ko4N2dcdIjGEtJOI9HN6eSXEygrVGfD4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796488812; x=1797093612;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yVXVWyDOPFjbgy4SHMo5bvc6cQkPl6ihvXW4fNT7s4w=;
        b=Ek+H3B+rZi0MNa9XXv2SbrGVD+gxoIr6XHVO64x17KuasvFeaohuk3cz3FXjyOSyb4
         FjftMF5cBPGjc0Fg+T73B8WXOBcFLzyKF7d2BhlH0SvCMlF5oWCg9RaWDxdR/iilWE8u
         +3jg+OOfZ67i4zqxYHw4lHoeDdo5KqexggFgN5eIYY5zfZeGa1WUOM/KNJokQrypeD/c
         KJlZUzQ4pJICsgPQJ9BxLvlmP7e4fpPJ6HLDzNgMrG1X7sZ+q9TgtwfSO5jsNQ3O1Y/1
         PeqUhsXfLstPbdRKNgj83cwU/PRn2hI+U4FTAXW2S/7HM4288baYqqttNjf6uzmmkyjm
         S/dQ==
X-Forwarded-Encrypted: i=1; AL+hErEQ0lfrKPmGIesB2F8wIARfcVfAtWnxvDNc7MxndGL70ZdQhDERKMnX3qglg8ooHhPrhvo/Tl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNreI3rjeQYEKbRHYlbvjHVa1dhXnLFgEO6sHtZkPYlvJcXI7N
	f6wsdtOBohclhna3USCHPV2shPNkR5jCZ90FZpTKiVMNH3l/ugJ9rz/7mxmULv23D94=
X-Gm-Gg: AZFdTZfJEp1dciSwfIVP/Qo5K/rJgvE/zMZEJUG1/n4+ndwmMMro5JbRirV+XnZqLqI
	XnrL7646wZHI9V+TlLcYsfpJLnhYX5eV9G3VHHJhIVU0FhmV3qFfECEmW7DL7zKr8cco8C54wM4
	w3qLYTG5f55E3ihLkIapPrHUv+0ihbCywPM5gVgXncqGqdZ8/PvI3m//lVRs4jbOFHI9AxzzqOt
	st9KjoFhYIRxJ/Dqa3je3HcV7XMuU+C2BoyIGVS+OFS2v7uZwGPvLdVurN6t2wkMShnsUWpvDU5
	HAKa25S1/8npSndefSucCvpzDWjRmZddi3zj/v0K1V5aGsqYtnUWiZu4KDqgTwSnmI0mlPheEQZ
	tOcGEEbx3Ep7dPxOPBQzz7Hs8wRvAZTh7kMYuM7Fk9HeKCbLKQiQAqbm9guiuRmESkoN3y9uc0W
	srowG2VqwqM5egPcLyeDK4GY3Jb5YWQaQ5EMbcindEdf177bbK7t0fkdlMjJW9fpg1Zzqj5GtIp
	T+pOGsEo2+G8Qc4g27ohot3xVdSEPY0aPDYBHD0bRVgxYE8Upzl7G4hnVcag+yz1CX5PrjE5awr
	lWaKbSOTF4By0/EzAUIWxmcMFl9OUwmvJOZD
X-Received: by 2002:a05:6870:24b:b0:4d3:7b1a:896f with SMTP id 586e51a60fabf-4e3d5a41038mr4939192fac.19.1796488812127;
        Sat, 05 Dec 2026 08:40:12 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bea3f0edsm4102646fac.5.2026.12.05.08.40.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 08:40:11 -0800 (PST)
Message-ID: <32253da4-e344-4a73-8602-a45ca32e08e0@linuxfoundation.org>
Date: Sat, 5 Dec 2026 09:40:07 -0700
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
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 02:57, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.8 release.
> There are 742 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:05:01 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.8-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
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

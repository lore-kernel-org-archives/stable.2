Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026012;
	b=LFa8DdRYTn764Iws8H0Zsym39HuXe8Ze697thhzaYmu+BtDZcv7MDVUOeJ22qWFiKoG7
	 7zt2UfsLjjC6/nPzmgzXJgIi4HCIhNxn9LbflYKRvz2WJkqVmqEE2yqpFIAdUCfEMnb+i
	 yW9ht/rsxeHfTcdIcP8Knv0F13lmUTSyljSRsmOGZKABNk9fQLTcMPaov9zXdhB9jJNpv
	 lzDSjwN1WlANZNtPr01MszQ3m+RWN76CnTpGtq68qobhJgUiCoW3Hh0F53eemYze6+0IB
	 /V8Vid6VBomn59EEPvUeq8nhAmXQvlJPnHUZQM6lrc+EVdwn2v+h3HGOb2nQ7as4I1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HyZStF/fHKelhqFKHc8fnGRCUHxuy5CLFUKKN4GzdfI=;
	b=fHVRqL/dAK0zgqm9FcxwKmBdtx/l34SRhDlNXl4RvojLWJp0XE1lD3dF7TgshBojxnZy
	 XWUDLIq3isNDtJoV/6ZKMvaIL07WRl+QStSNae1/z1u0YdH8F/8UIA/p1mDN+10ZlsYbb
	 8TlejzBUZRZ0bY65Z4iFpC4inTgbYscEJGQiyNF49HTGybgAxUncaP5WOoTh4GlzuS1M7
	 9MM+ZVzF3PqfZijnN4uX60c0wQgFJRpfouNg+6WekkNPXREodOFz/rFKMVCP2poMOAegi
	 sI7ifoXsTRlubAalY8Rx/DqdnDNJlSX7sfU+aAqQqBplWmkc9ajTpxdsa9cszu8aM2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvSPxE6U;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB25606A330
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 21:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEB25606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvSPxE6U
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2763716c88.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797026011; x=1797630811; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HyZStF/fHKelhqFKHc8fnGRCUHxuy5CLFUKKN4GzdfI=;
        b=rvSPxE6Utn+Ic1vCLHUZmmv0IZOegeQPaxN7G0piGnmEdJMpWb/nOmPI+MSQb0uJjU
         +gH2GTvp5z95JodaW4M7QBAeZ62rVQO4JjxU82FJ0YbYzXYoXe9fwUX4K/2gcVszNZat
         s98d+LaqspL8oL9TDZ4nQYNGpZ+fRXLSyXcHwC2a4QeNa1oUb4pWRfPEo/YZSmL0X/RY
         oqzAR+2FtoW20YMJWJMPMz14mrsYRCCtUA8fsvOcqeEj7XCDB5j6xNgutxWyh0Ozu6x6
         ct5cXjO05jGxLLHRL5x8Vw3CpjGcdXwoZa3Le8tymLFd/ZIAfKZVZrVYVX9XrWVumrew
         5B8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026011; x=1797630811;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HyZStF/fHKelhqFKHc8fnGRCUHxuy5CLFUKKN4GzdfI=;
        b=00AqQ5Fc+XxienhzqlpTMX4ge1mIjQAyYZmjA4E7AWdtjTzTlVa/pd5xKyht8jnDjF
         bf2M8X8mEriUObAdJYtMJ+zpxCK4UfrSAWhDwcsKuqx9IybIusv1JLM8uARISCmi0HOB
         laC2aHkuFpKix0VO6xC/uFX02E6xPoh0wlnjSF7CC5VKNiPLMisr26babYGDH0vzIzR7
         RKd4sVzDrVCyPIHt0IxybfagtssPAPXslNC/ZPCfyvELyx0CUN/p8eB1g/lBoklDO6CC
         6jzIjcBmMMT2sy4frUlcCuzbFpu08PW6yQFQZYJkHRDRuNBfVnuikQpzvX8WqcC/MLZk
         Qhcw==
X-Forwarded-Encrypted: i=1; AL+hErFn2WOgxQnZrfpgd2azk6+hb1ZQhM0V4kFYQhqvBKJq5eAvy7baoqa6flx6r0+hm6SwxiAMEH8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RtN6/v0qXcboVsLBGKZyg5IovLp3S6WdlAqgpV2fjZaXeg5Pr
	pE5Y4fnhZ0dZbzJl9z5MCCq1ncHRzBBjCnI9fX9ZQbVVXoYEC7Do4F44
X-Gm-Gg: AZFdTZcdbJmxC6q/Osh6iz7qwaK0mod61wXfaEcfOxVehyJdX/Ke0IOMnjH/vsWt4gM
	VwH02uerSblPI5h1y4E2Sj8Mq+6q+Un3eB5RAvVubg7FdenMN2oFxw1tuRamHZluIp3vB+hWd8d
	OVDkQzmYxccEhzIcpJfrt+l8QMANRj0SDaCbRUTNRRPs1xTAMFydRN5INJixbcWBH9IvSUNaSRg
	s4seLXaCH46brmsdnfLVM/Af60i0rK3zBCcJVpNHgj3+PnsEbxMNy18igZL1xG5EwV+BcqTIN2w
	Cfr+KjX3Qujr3WLVC+M88dULPVPbqBt+h0Ly+Ld3sjVAZZ9wicDBgHy3Y0+u+ooEQZVG5dy3HJW
	yX+ybgjl+HPrSivqz1ZPGmKq5Q5duk6FEjvsP16EkZSdiBdRiT7Ihg+cYRpGfEJtH6dtTQPSTDJ
	8oEv7xr0k0KHu47C1/G+TXXmZrcubSH5biD+hwQxoYd/khftVOk8n2nUrg0p1beUs+Lh95smtT1
	o70AwhwJC15Pdio997Be68/4Ugq+cdzvyHhPwZQlfgSB+K0dijW9buuDQSTstebzI008z+Ycdf1
	Er0pFekIddP/odskBmNy/rfFh3Se36YxE6FzgVc/4UVd8FE5UBOmN+xR
X-Received: by 2002:a05:701b:5d:10b0:1b5:c3a5:3f1 with SMTP id a92af1059eb24-1b621c0aec8mr10370c88.38.1797026010827;
        Fri, 11 Dec 2026 13:53:30 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6204caaf5sm1191169c88.9.2026.12.11.13.53.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:53:30 -0800 (PST)
Message-ID: <288127e5-1f28-40c1-a867-573557012be9@gmail.com>
Date: Fri, 11 Dec 2026 13:53:28 -0800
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
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261210134023.226654407@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 05:32, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:21 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.9-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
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

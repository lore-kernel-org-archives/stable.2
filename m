Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463271;
	b=EAzmccaBXl5ILjL/+d7NYZWQ6sl9BZaj7Xk6GAWTxehSzX9BdSdQVsUiGKHLskNw3dFN
	 +5OU/Isot5S7pKT4A8drOp13UD8K/P0YsxapPl3As/WuC79CPR9nLNSCeAB/QAVvQxHPH
	 p4fX2iPAXb8v8nj1UX0xfZJY81TvHAIce+yOsMPYAU+DluW7Sw1WDnqo0Rk1tlRyMwI/b
	 aEsRVjFCLV67QvAJXnqJyBOURJs8sz3fC3Bp6gmHF7oPrYjmFl3SpdCELq6RDJqNyIgGV
	 oox4pXWfH2EKr2Q+jCY5zdUNavvfaphOPRCfSHM3S8PFxbR42UbBwBYcRJJyXv8sWWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bnCk0FUglfkPKT/H/DSiqHtJFO9OT1AptUITJPAiQpM=;
	b=iPSHP/6nF4qPJaPPWpmsg2YozzBvWQDRAG3jw5NstjGoCr7hMGc3myB1CpcTMo7YcAEZ
	 9mKv3sh93rpftdDE66rseAv3Ohno+besAXd1xQVPpvi7dZEWRKC1f5R2ThDaTvbrF4gjb
	 NeVO68RGUgVpReSGY6KwqTcZYn/nLSlaUa6idluiEbPAyyiApBajiySXPE6/Z+WC2HfWe
	 BC/6X9uqSfVBaZBTs/YEyXYjRB1DgwJ/g5MIn/Tw/OKPWbmA01Bb50xUKbd5cBl6Xm/Xm
	 DG4uVedEjdpCdgKZbcJiSioSjFt8Pfl0GFL5UTV02iwaD0ENTWff60GP36Yx4S6EILg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGnKzAFU;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626E9606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 626E9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGnKzAFU
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so104889c88.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797463269; x=1798068069; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bnCk0FUglfkPKT/H/DSiqHtJFO9OT1AptUITJPAiQpM=;
        b=DGnKzAFUTCzQ6krjiFd+OmQNQTuHcSZ2aP7PineA7lAco2Ymzywo0jn0hZd2ZVsadA
         KOF0P2Qp/2Flnb7Z7io4aVzuUZDjYA+gvPBcUWLGC/uxi9ba/Q2Q6SC93Ep9WoBaMj4y
         meyIySrpYhnGgF9eRGaZ6NH/6r5nu6fjpTikqP9zteVTVahbzR6z2Zy+5+Z7C/a4X34r
         b92gAR8oiR67Yju0NhmAk6++126I21Jyjvn8sXRXCfS6DdH1Py2bi86J91gvY7SaRSp4
         MgGbG8iGjZvs5pri+wUQxl6dG2Wnwif+3C08PdERS9hL5Fot2Emp9owOmlar4WZ8P/tu
         bB9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463269; x=1798068069;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bnCk0FUglfkPKT/H/DSiqHtJFO9OT1AptUITJPAiQpM=;
        b=InvbZKeADHT5TfGKtLLY2+PRUZaH9lW21pxkXAuArSmZYX2mOUA0KJW2X2oNBzwrfU
         +DvmgO3A31uM8ohBZLjkbWduuQjrV70JKIRtOXpaEzEGi/dD8eglGVB2aHRI7NRahvB1
         sr2Vyk0wYidGE0Ui2d7hw1tXsZftDIhj9Yjdyx+jej1gaNopUs5uv06Y1unIdkdCOx8u
         +5BCd93uCM0gZWU48b8Zk9Vv6wjnvsOI1p8PIR9qHzlTK9U5c8EZgq+HWBcWqpdPYzjt
         7ZeUJAiypq4QBfUGQQ5figWtJjaen2gZLcj1aXBxSKhwmLk+B6IVSEeMIhwcZ2/Fnm4N
         SldA==
X-Forwarded-Encrypted: i=1; AL+hErE51roNh8lJdKRK3E8lVguUho3yxINo1bD4ggz99fuJFKhMlnv8cWEL8TTKf5hDKeBxcDeZxG8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6rciDitEgcxm+aA7El6ieVXyD6IfPMviXYNYXpPSftyv6KMx7
	Rk82Ugapr+I10odDs6z17kenOPGyCHJVjEjU5SJ/XYpkFiAzWzfr5cLhnPSfhg==
X-Gm-Gg: AZFdTZc1/AxvxFmdZ4+sq5LeUZzfWxb5eN/JqkKAX0ozyta2TyYvY/LSuElTnCIH9PF
	WkJ3btjMEGSEOeQc3Qzl1j+TrY6MG8klrzfbOj1lILXrOkb58RcqVNbNz3vp+lGC9yI00Jgx+9A
	Oo3MftVEi6j0hOEJGhHo/xSugL6cTHEQmL9OJirjYnf/WWMZqXPVgZUs2G/NIE8PNB5n0bib4rv
	Ea4wHupbKBBbSRpugWDtobiYGQe+nccV06FIkmbDmfRe1sPnRDitK1lBJkXwJW1gaYHoMmc8yB5
	kd7cIIxK12ttvQJeeNU23vHnFuqlnjocLRL6ool/1MkLhW+QD2RQRK2WHVXptuAPicQCj/UQj2A
	00F2RrzXkfEpfISYUz3hLXFuyY4wPBnNCWB5yX1GaEk7Cpy9ImSjhfJ77fgSi1Gbu+9cgjbC28q
	bpfm5vc8KOhXfns6IB54LfbIogrDuAWkI1LRexx+Md3uZPRpxHQztzOz7znPLTgzeC8cTuHt65X
	GkLd2wCqMjuhg+rQXvQtO6ejoW1MpvgUtk9B/Pq1zG6+KikM4kXQ0G+aVWt8rD45BlPlf40bSAz
	xz3M/G3QNu0vBuuAfksd2JiQ7CvKYjpi8kCBj71kSrXIzZikzSzpt9oas+SrUpzbZakgbcg7fQX
	vGw==
X-Received: by 2002:a05:701b:2095:20b0:1b1:251f:d732 with SMTP id a92af1059eb24-1b8ee7aa91bmr3615913c88.31.1797463269081;
        Wed, 16 Dec 2026 15:21:09 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841f8cb3sm13546702c88.15.2026.12.16.15.21.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:21:08 -0800 (PST)
Message-ID: <d35ba3cf-2f1d-478a-b367-9af30209f4e3@gmail.com>
Date: Wed, 16 Dec 2026 15:21:07 -0800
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
Subject: Re: [PATCH 6.6 000/631] 6.6.166-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261216145253.832805489@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 06:42, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.166 release.
> There are 631 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:47 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.166-rc1.gz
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

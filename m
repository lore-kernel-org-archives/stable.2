Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403776;
	b=aKLv9ShEhPiZZgPgM8Rr7XyZL1YccKlFtqk6KAHOTrRHzVKG6MxX31Wp0+yhtr+RYNlq
	 YD5RRQ2s12aJgBXXBbf04CQWDVDxm/ANGuUD/+E0WxkcQyzo3sIkGurmNQ+7+VytkDvKX
	 CCRRfRPZk+cOZpW9jOzSDo3j/S5gt9wolS+tWkScfnHdr1jNiBJe78DpyzvS0rgLJ2E0O
	 /fYEPZMIJdne0D/VpKPzJEPmzbnStdky2i6LYdZpeOaI6HUo6e5uvNfcS2EACIFg2WcbS
	 FqFVJahu14xVGErr0d6hG6hRuGQdUjYW2iWheMJl517OGlc2oOmRb56bSQZ9B/C+rmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tCsDV97CgNlHDyZN4UX8GfP6TcOqZuaweXSE3if8raE=;
	b=VKsOzsOdR+GaHZRQxcv7ObfmW8GhHwDaojoUYMznqtx8GixAvNEQDJFVRziL/jEc8o3x
	 DWBssuco3OJYWGUR+7qrrVOkQFJ6JOvEsEBs7IISH2WtMPsza87RT1JR1ebz1YYvAWZIT
	 iv1BchHdyBkyaGIfc2asxkQxXzajQEWZIhWkl7PMq8RTUQlGGRTTvjoklntNK2wW3UoZp
	 KfK7O9ZxLXazlUlLR9MfKW/Q1XZwJM7zCH66SeTkMUcwjwyld7hCttgHTSqyVhfip8e8f
	 bGEOaU5A9B+wXEnF1Q8UxpHoDXZtFxbF2zIbrxei311oX+WeaqnOl162m8r92FlYnxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=UKVq1U21;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE9A606A338
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 17:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DE9A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=UKVq1U21
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso8189385e9.2
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 09:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796403775; x=1797008575; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tCsDV97CgNlHDyZN4UX8GfP6TcOqZuaweXSE3if8raE=;
        b=UKVq1U219NMisMT3NFyEVxWJfEkar3ZKRgOIUWfX+O8rL7KQkMh91dYnCKYQYQU2VV
         dIcc/im2Hw3bRqvLMvD3bEzAnuSvm4ZO1brGwbvKJBYYK+giFvlT1Pzf0XhpW5HwChfh
         554rqRB3Xg6N0saT43F25zQM8cPp3Zj1FmpDq24RqrzLocZvrIdsSe6R2nH8r5dnQNye
         Jc/ItxFctZm/kJzLLb6tPn8GgHNJLY95pKCHzedXMDCFMKG+3UxTO8DS2rpJ+g1CvW/L
         X8HWlAoWhgI5K+3seCEc8WchcBx4EMzvzL1+CpIUy41Of2TIDFhRhey/SdRYghrod7EX
         0OkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403775; x=1797008575;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tCsDV97CgNlHDyZN4UX8GfP6TcOqZuaweXSE3if8raE=;
        b=iNt9I8JoXlnM6ZXwvHdWhq8mWIgu7fEMZVMV27vTaKHpdgJdEFRRQSiYx+YnvU0cJr
         DjKsJjKG6hVnFO9VwlreFm41BbXNAJ61RxhPSQpfWZab1+X3+il1LanwXQjSJvO1Nc10
         0J/nskQbW2smLQMerSlXzHQAHV6vJcM4sqnXlYFExWQh/1Ki20mAKMPIXmolKnr2ARc5
         SsnJmOHF2L7a7feoQe1rgYfy0sBngdCblEzY7MTO6SDkG5nrLBoHVkh5QORD06HWQGN3
         5DLxwoBLz3nHKH9s5itmfB/rUqF6B5LVyQAQ6pPeOf4qdP9nH3MYBxRhALH1fjDQ4yTg
         mHJg==
X-Forwarded-Encrypted: i=1; AL+hErFm4wvU9rQYSu1q1EtShIywvgKYBy9cPryNZq2Jprbxtnss3z+tUd9oEJLSO6fGFqIYaU4bhes=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CmNzEe/JacxZwFoAAOHRtBI4m4Pekfok2rgK+tKbHfw+SwLJx
	qc/jlKBclATZseQBAkHskeAtc0wMeMbaFyUG49f8CmfKBetjawX83iY=
X-Gm-Gg: AZFdTZceXRaGjYbbs3rfGrRp13IRGEOhsx5TM+8GuPtsR9wfxM1nhVBghElial87Y/U
	6/Ht1ZVq0tH0fUpNEpnvXPw/Lx6gk2ncrrDEXpqOAUp15QoS374PVUMbSxuLpuukC+x30Y9jViz
	BYlSuEtYXNE2ZnKflLepq5Syf3aQGL6gbBDkj3Z+ZQFIU1JXbSOIGIu8x5Kr1R9HCNOQMr9UgP2
	6HQViy3YlXJ6zGcyY91x/5GqHDKTYne4f3nCvpkEosHjOayWrcW3GwGXpEyfFrzsVhBEE7QFNE+
	2DqRsc33Z9JPFWEQp6CrO6M7sjRB1qNE34Wrg62az7R6uS8nCIDdAITIgSIU5BF5Pgm2Q6rtCsz
	B7wAy3vOSl5ceQw72IksLHMl0s5u2mlvkUQLxn3pjdPjJiosAgc85uxOYGI58LndWLhGa1Rc+Lf
	P6l7LqkOlIFprpLQ1M8NRD/vu8fYp1tmy2lD138Bvly8LtLHATX6LrtP9SG7sRD4xhC8y++fbbj
	XaHWGpI64i7wDkdgu4FyhksNxdkd/UOX6W8UMi7kuxZQlS0puAJ53rHphIZo5XB3V2x9Pi+XQ/A
	CkJqAKVvlwgehFjYVHWEd0e2Ee00WkxifmNk6yQXB79zaHp4KK079tiCR+MbMOhbPz5tPyyFIgJ
	I7wg=
X-Received: by 2002:a05:600c:3acd:b0:4a4:3a2d:15da with SMTP id 5b1f17b1804b1-4bbeb8cafadmr49821115e9.15.1796403774221;
        Fri, 04 Dec 2026 09:02:54 -0800 (PST)
Received: from [192.168.1.3] (p5b0571f3.dip0.t-ipconnect.de. [91.5.113.243])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0b7f47sm45586265e9.0.2026.12.04.09.02.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 09:02:53 -0800 (PST)
Message-ID: <b67094eb-ef2f-43ea-87ca-ff7984ea001c@googlemail.com>
Date: Fri, 4 Dec 2026 18:02:53 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 6.12 000/555] 6.12.121-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100603.988357525@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 04.12.2026 um 11:00 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.12.121 release.
> There are 555 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com

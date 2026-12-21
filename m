Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858402;
	b=SfQdvEeTMqE2H0Bpb3c4zbP2V6W7YAScwuHOUHmZ5e/Xx5GfYHvgb5vW5azkgBSF2E5L
	 zIthVjDbgbAJVuWSJ5VPpcoP/SiI9EdVdzZ5XUY/GGJRbgLhZ2K/7Efy9fhzG4hr0gFzI
	 u7wsuy0d5DvD/FY2EIJObrCF+SUlIjrjoqPdhc++E1E704+2br7iQrtJ7bHVK6JX82Kbc
	 lW4OF7DEPx51ly47ISr9AiTxhwK9zks3AV328zMGVAv1/gv0wsZv8Mq4asKk/UR9oK+eU
	 41A3DHGSLPjWsSkoCzq2TReJVd0yZPoraYfsMYJxFu1d4irgV/0VSl1Cj0wTRVo4aCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+Thu82PIi54+qhnxrYGv8qMJaOxk2Z+rSd9l1sMd9Pw=;
	b=iLdUvunMPLiDetUtOMgbc6vwIBven+H6HUndFKJnK6cjnJTYIKSDKZM+FlaDPxKs7xrM
	 aX6YSxA6uR7liFOYLjGAAfJkN449Q5LfH+tk67IUDJhSsOiAPdMmAnGQgRRIDTqN2G3do
	 eFfKl9plxFZihFCkTxF83Sqwn/2g/ycWYS0uGrdrYYLFDSl8/8GZo4AkBSGqZ2IDlQ8mN
	 xfbSVFkAuANF8kbNoM09jhLT41RKcN/o8E3KQULNnF7kWrYXvzbfwL8wSmn6EDm7FmD9v
	 mWYQN6hCl0nXVG1p+SxcWdrCOUidrcFGbcvBxpq3f/sPmu5UfiovljinoQg3bY5q5kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szbdd2Pf;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDCE606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEDCE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szbdd2Pf
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so39554175e9.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 05:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797858400; x=1798463200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Thu82PIi54+qhnxrYGv8qMJaOxk2Z+rSd9l1sMd9Pw=;
        b=szbdd2PfDUXvKFMGQa2eqEOCRyp7Q36hA5gwgsfMgMn+igPHd51BkiLT1ptYDVdlCW
         3+IhxRaTAzRIS0mfX1j/j+U0SNjSsjUR2zVSK3eF+OHbaldY7ks2BmarBwe++3BQn+EM
         QvbMLbH46DgIlf9VeQ13HBZQuvo+EwPg3tbevbNBuyCFYtsNQ54/QzoFanpzxdOeyPHf
         jGAiaNugvjABjwg66+TlLcVPPpJYF9PCdHUg8u0j0C6uggB1AcvhtPBIPxy63MkJ4KGO
         7Zxk5C2PkX4b0BL8uiQ8TUp8mwaaNFjxYRSd6y4fRrt2MOkuat/gs5kjW7PQOcLKlbxp
         mezg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858400; x=1798463200;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Thu82PIi54+qhnxrYGv8qMJaOxk2Z+rSd9l1sMd9Pw=;
        b=QoebYEX3ao4Q6NW5VZNk0HBbaluZMdM2BeF/7jfNHpdKltsens9aRzT12o35uOJiw3
         owSZzV3V90QCba3NAX+eWkgpnIa21maWzGSJUpp2OcVI5RYnFjC5x7fN5jpoAayLSCx3
         Mw6qByycotfkuV2OElF/XN2wOaG65pTOJ8Kyjy8gb3Iwg964cDyfRgX15yyCC0tHlStq
         kLppiLxmrEl5NsbOFtTEUYP95nK6l0SiEDkDPux+AMIUQoHp8Mj2D0VusvNC8Iyhp3Zc
         f4ednBsQcfSmfGREy3LKgdUU3PRuSVIb9UyKYMNZzluPsiSZ79/IDiJnO2x08evS2rLp
         SsEA==
X-Forwarded-Encrypted: i=1; AL+hErFjJzEG5NpjaJwVGyH9EdW9pX7JqQCmmypixhccW0Enj2EqK+4wph8KU2gct9ptIdt91dUUXsE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQvYkHS0kd2avolCOOvE0G7aZfar+LcwW668iSd5Q9SkrK10KQ
	CxDURwNKUdf1JCLLBoe/VRgFi5j24L5796fZ0BuUMUePCbA99dVZQ2MX
X-Gm-Gg: AZFdTZdZZYBTTc4z4wyAf+1d5KW4HWqVVoCMFmuGT0qRQ+zfkYGvfLDR7vFdw7ktetF
	GbGxCX0EkgTg5c7izaCkDIkk/BkXiCly/n3UpSS787jzRxRGsIQ2LM1qbYI7/cUw5zlxgH827cE
	6aYzWiJfZiwTLpgny/hzPZynfGMH3WMmosZo4kR37eeryIQ0+ltGTE24jevM4ws4ZsAbfeOaBmP
	dGeB5A93j1zYht24vFHsAeTpRzpdMdoQpSLSJr3KcWgDH3pmDKH051ZEl3cdK3tqDjDn6kh7TsM
	psgQK3CH+g3nlgWeNcITAVBnfmlylt0HUCwaAbHJwtpdPqyyoVIgeS9s8SmCO88Te0z8JzomDOw
	y27kHZWxsPErVh4mGEg9mRVnB+SwE5CvuTnML5Nl/TVWO5T9wMa2Qj4DNL+bFp5iH+g787EYLwC
	xMK8j/zQiuAfwlAkTdS176xrWyknD2NwlnB5K5g7oxVvmylXgo1Fp8nAocXx8+iz/kjhmEtMope
	w1rZJ+IdHIhJE26lAGzRWFr7jisXDyjnlVLNtMCtQ2yecUgkSYRWXMbKT+n4gGSO0+7glbhU3mm
	BE+AuFQYDKPMZnCY3ctb2inLVBR8/8JXLldqMxwlpXBuIZ6ngkdVu93NbyiExA==
X-Received: by 2002:a05:600c:3b86:b0:4bd:c422:c8aa with SMTP id 5b1f17b1804b1-4bdc422cadfmr37264425e9.31.1797858400052;
        Mon, 21 Dec 2026 05:06:40 -0800 (PST)
Received: from [192.168.1.10] ([95.43.220.235])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm10278555e9.1.2026.12.21.05.06.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:06:39 -0800 (PST)
Message-ID: <3e758368-87d6-4afa-9f70-48f602ded88f@gmail.com>
Date: Mon, 21 Dec 2026 15:06:37 +0200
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
Subject: Re: [PATCH] mmc: core: Skip power class compare in
 mmc_compare_ext_csds() for EXT_CSD rev < 4
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Alex Deucher <alexander.deucher@amd.com>, Mark Brown <broonie@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mmc@vger.kernel.org,
 stable@vger.kernel.org
References: <20261220100958.58271-1-ivo.g.dimitrov.75@gmail.com>
 <2026122125-aftermath-rummage-9de8@gregkh>
Content-Language: en-GB
From: Ivaylo Dimitrov <ivo.g.dimitrov.75@gmail.com>
In-Reply-To: <2026122125-aftermath-rummage-9de8@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 21.12.26 г. 12:43 ч., Greg Kroah-Hartman wrote:
> On Sun, Dec 20, 2026 at 12:09:58PM +0200, Ivaylo Dimitrov wrote:
>> mmc_decode_ext_csd() saves the raw power class values into card->ext_csd
>> only for EXT_CSD revision >= 4, so on older cards (e.g. the MMC 4.3 /
>> EXT_CSD rev 3 eMMC in the Nokia N900) the raw_pwr_cl_* fields are left
>> zeroed. mmc_compare_ext_csds() nevertheless compares those fields
>> unconditionally against the raw EXT_CSD bytes re-read after a bus width
>> switch. Such cards do report non-zero power classes (the N900 eMMC has
>> PWR_CL_26_360/PWR_CL_52_360 = 0x02 and PWR_CL_26_195/PWR_CL_52_195 =
>> 0x06), so the comparison always fails and mmc_select_bus_width() gives
>> up on 8-bit and 4-bit, leaving the card in 1-bit mode:
>>
>>    mmc1: switch to bus width 8 failed
>>    mmc1: switch to bus width 4 failed
>>
>> Skip the power class comparisons for cards with EXT_CSD revision < 4,
>> as those fields have not been decoded anyway.
>>
>> Tested on Nokia N900 (RX-51): internal eMMC now negotiates bus width 8.
>>
>> Fixes: 60443712195b ("mmc: core: Fix select power class after resume")
>> Cc: stable@vger.kernel.org
>> Link: https://pastebin.com/QZy6eULR
> 
> Please don't link to unknown things that can change at any point in time.

Shall I re-send with Link: dropped?

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946578;
	b=Ub7D63FAmupiyXioyEGygKTFcy0D/8hXuxjrfGkvAlh8vf2oUy9Xf2n0nDd4AYaSxZjD
	 hiAPrf1fswdwQIXCqC3QjdpKndwJD2Lx2l6qCGO46HK3s80XNvXBLXCkaqbi3aqjc5BHr
	 LOZjEKd5FOjLZFkvYNfF9M3jK4AQ7Vkj+9b70P/RLo+JPYY25roOOmCuUqcpnihmmhbhJ
	 PX5bEDZNP7l1MPg7J5bE0QbvAcSlZhxtcFC1cZA0nlkNZWC4gcoSxoaJbcgf87fTL2mY1
	 KTOST48wIMCnXOgGHSXunf1zzoFELDk57lWe9mUM1HETWJZxZvwy7iPkS2dfPPcdcgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fLjwMLLnqZaNcfDNCG+5cC8CBUXPTQejLelMl4yxUrI=;
	b=QJsmOmZUNrICXL6AwknZ1APdcpetY0c7BztGK/5MTjrbFdzzZc4MCKWoh9gSi85NOAje
	 /IHBmm/y4yqLTOmiX38Z080U3DjPWCUA2VL5CKgnPc+LT7G57yBQH4WrVuPzE2pWELqnQ
	 BjUMW9PHWIthItGgSANkZoVc+ttSD1VT39VDqUDM2YZGsCSjXG3EG5o2nfId7HbWoTG8Q
	 ZsogTO8AaoOutAsxZNR0WWlJ12Q3IXFH2e6yzAxJ3BrGltzd+RfReKj4f2PzLVEXIo4yV
	 5EHn77vhsyy2xn6kxhr3V3xwTCNH/DZY/6XVtkvwS+P75u3vIBoC+uojNM4UToSHVyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=PCx6oJGb;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E8E606A339
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E8E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=PCx6oJGb
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86649c36fa0so732583a34.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 05:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1797946577; x=1798551377; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fLjwMLLnqZaNcfDNCG+5cC8CBUXPTQejLelMl4yxUrI=;
        b=PCx6oJGbfGNOzVFpoCF2SHW0tshr439Q4vtMH6MhJskOTUFHABqQRIaM9xybVvogWq
         mjLdBWltGN+I46EqhZDEozf3urCKUkDPpANaypzZXb3DjdZwEbk2x/3ZN6Lkzq8HXSSc
         /VwrJL/sso64Ddt4ZZMRGvMyFbfuQyGMEJ1OM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946577; x=1798551377;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fLjwMLLnqZaNcfDNCG+5cC8CBUXPTQejLelMl4yxUrI=;
        b=aoMI8Lrgj5Uk5bTsOg9R2WapFnUIbryZWk3d747YLkVJkiCt2ZgI3+bBRXTMKGtw/B
         9BwBSQoJ0+v8roRB5uYqx87ZoauH4oDDjPGgFCSOM5viDAtpn/EQEZGcNxCqH+C4r2Q1
         XxQyRuhlgXuDtPTqG69DJlaL4bhHLG5HRocEGHMH4OEG/54JsfYLrAa1oIDARcTiNqHw
         vaDzzDDdCDFUiugD4j8hSjXjizYSMkxHhWNq1FTxvlsC2w4N1LL3Y0VZ5jcJDLJ9ebg/
         xQfTmPzJacAfo3iywm1qxxi3VhCq0WlSKrnHBXsu5/xWGj9MiYo4bkwRBkc/s5ZuiSDE
         ta4w==
X-Forwarded-Encrypted: i=1; AL+hErFBs9gxrTAn/xpkm5tMa1816qjNtuwD9Sq9dSxViUf+L9XNaxI1S37XbXtaFZZsfVUghM7x5ys=@vger.kernel.org
X-Gm-Message-State: AB4q+uEK5sJbXH2jVB9+XaNwNumHZQAGfcQm10iIKeAdamCFZ8pAxbe0
	GtBEZsapdGxtHa5nh4gKLaEAzA4kwJsKYK/5Cc6hAI4MU5U7N9of7YgTcx2OXnMSG6UJhxidLij
	cKAf/lg==
X-Gm-Gg: AZFdTZdcJjaanHyqo6qo3kRhz7DU2Olq+nFrrV/UiYlF8uGEbOm0i0rD7sQXufruyuX
	vpIvuwX6yrtE7IZgAyi2WOvvL6uqfMRzakF84/IhFmbl5Q3Yx73iyG0Ix4AWv2QEWi2QxKww2C3
	fxN/vpN659SE7O8WM2LjkI8M5k+bhhx5CehZYMIyV0VVRxwZbI31gTfwMurjUE+wypWIL67V7aU
	OfMJE4vmF682DecTTIdQCdkg75R4ktvZztlUuIod8ahGidegcJBRTv+Gd9aI47Gioqec4NwmpLq
	HigBwTXkmDaAkmzaXLhXrTovikehqMjW1E7RfvjAPsqwGXqMd1sMKpdQKdmQvY9V6svPKo3t2bi
	PhhlMY7BIvqwKkOehgHjUpTvIUQ7cLlTgSR9AQozlmYToLs7ejh1L2peXdTDN81H4EM0aYhScfe
	x43FHAlvKBsWJoUfWinCUw95udXcSfrk/oVT423mqFLs2kCIHoioCLF1WgiCTl9E4ZXkHLf1YD9
	s4M6de5bDKWsN/9IrVBjTfNn4hAAuUIQ8EHde4hTlje+bP8E/YOEJa5u+jnXRpRK4shxAXrP8E4
	I2JP7lbFUGn+Ok6iNyJTgQkzQi3qgBb9JFjMhpG3X8p3np5iywyy+tiYv+/fVEVrVBv+QA==
X-Received: by 2002:a05:6830:84a2:b0:864:4cf7:f4f2 with SMTP id 46e09a7af769-8667b50c24cmr2136412a34.25.1797946577267;
        Tue, 22 Dec 2026 05:36:17 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.googlemail.com with ESMTPSA id 46e09a7af769-8664d200eb5sm11571529a34.20.2026.12.22.05.36.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 05:36:16 -0800 (PST)
Message-ID: <198ff4d2-48d8-49e6-a25a-19e229668a75@ieee.org>
Date: Tue, 22 Dec 2026 07:36:14 -0600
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
Subject: Re: [PATCH net] net: ipa: Fix programming of QSB_MAX_READS
To: netdev-bot+sinfo@kernel.org, deebumg <d0b34y@gmail.com>
Cc: elder@kernel.org, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, stable@vger.kernel.org
References: <20261222085857.14297-1-d0b34y@gmail.com>
 <179793035098.3287.14667147183056545177@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@ieee.org>
In-Reply-To: <179793035098.3287.14667147183056545177@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/26 3:05 AM, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.

This is not a fully correct report.  The original message says this:

 > The bug was found while reviewing output of a static analysis tool.
 > An AI assistant was used to verify the bug and format the report.

It was not proven at runtime, but reviewing the "Fixes" tag
commit shows (by inspection) that the error was introduced there.

					-Alex

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.


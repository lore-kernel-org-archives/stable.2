Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873680;
	b=fYVZB4fbu51UnAq8z5mxr2/7Nof4jSli6MVkJILP1+4CzN7EJRze9bOqzJkzFDLOfLqu
	 T3spwu1HUeg1t3HCROya6kg/BaC65CL9HkCHSKkoVxS2c1TMbyRJkhKMM+YnnxpAIwrkI
	 xlJ3GmogQ9k0y5qjJb7UCiHD4SRqGi+/igWETijcPy8zNQP8PSXoWjHSZqQHqNIMnGvKi
	 1mLgQuom6n9sBIiEe/hfQiun/VGxcptZZ2W5Aasim+tiwg4kmn9E1+01FKDFD3lC9T2nH
	 w9iiGoipoWYIgw7Ndx2QIlO/sKtFSS85wfP6WpBgk6A0itJz2nwfl6w8Ck3qRa+NjTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=B9Hgpi4Vtkwsf54t5umlw7lNkKtSSPUCLXvvzWca21o=;
	b=u2NfQjyFDAv+pCWOIToqDJrUgcumhW9T3Wnh+oygqodIlOB6K0fOz7HnwZ14+PufdZgY
	 cFV/FY8QefxWzC3JZQA6fpo4cBQdPe/VtZ7kMFM30ORyzhcNlWMvgdL+sruZcnxN4eGO6
	 yyWkslKzoNt5JKL0V3xcu+wFrGG67wZAFrktPZ6vKengUHW7+WY1W5MJ+cIbNFvxI2odf
	 aqLJjYTouYZNJxAynWts26mAv78y9griPXYhWfMbkK5Uj28XoaMKMtkGwJQiZU820ZLQa
	 3uXmaXYnPz2XJghGCgVlXO00OA3YaTSp+siWxRhpnOxhjRWJOJ/lcfA6C/nStGj5vNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oIfuq0RV;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AFFB60A2BCA
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AFFB60A2BCA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oIfuq0RV
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce412136b8dso1624306a12.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797873679; x=1798478479; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B9Hgpi4Vtkwsf54t5umlw7lNkKtSSPUCLXvvzWca21o=;
        b=oIfuq0RVbAkkrmnuKewr93E1RJ+vEdqEWw0e1C+lKBXMmf567hkB0bBzrvBEOlkwnK
         I/AgFqJj1YfO5eWbaskNXrPjwA/r4++/7w9O6iiZUWIXMG4HCYNRjVHXBdj+c4CFam5x
         swCfzj5u55Jq/rWAxrfXYNAunmNJLX2heW/1p16qVqhs+QePIAHuLjFsB83DWaRWFpgI
         /YME4Mu8yUnZK0NL4anO8gy1WJaGkODcSS5FugSPxlpwEhpQVwtCUy+iRjyCwS69eo1+
         SpyBW7uzbe44oW/gubDjPHexmPq5buAx4M8xQTGvZ92bOcKPV2VZ0382KNYMxhTnWvwm
         OycA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873679; x=1798478479;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B9Hgpi4Vtkwsf54t5umlw7lNkKtSSPUCLXvvzWca21o=;
        b=Qi8KsJNaWbBd1MNS+kvGS0QSd7XTcMbDWJgOVyCklY1HO0rwUxAptkHz+Znrs5sB0k
         g9QW90TihAQjCc6aJnDrgzwdGZ+lNHrpj4FfNr171ElHXMLgeMdoNJvBs4KuoYH4eomN
         DDSxt3C3GCGKaxgtFqH7Pq7GO+/VCTNks8hiINTyrpbpKvqfk2+MK0zB7ssduq3dBgbd
         CTvPDSPiEEIWjWI6M2btsH5YmtfhjPXOlSuKCm00jU1UAFGTRTcT/N4JzJyEFLZeoCE5
         2wAlot/FbxBRFYtxWyzVVbTfqjU5o9enFD9mXc9ZhueD6rvu9dFur7+C1pm1uetS6XMm
         6Gkw==
X-Gm-Message-State: AB4q+uGBl5NHaFmxLvlPUZNleq+f4FJ5s3ABM09TfKkQmE7VbrPO5MUA
	SzG4U2nXkhZx4WSjDAv5gUH3BFNj+tEt709ilaZn+EpiNHeqY++dmDRfhiP49uvlgj9thB9MK5F
	H7Hmx4Q==
X-Received: from pgfz19-n2.prod.google.com ([2002:a05:6a02:84d3:20b0:cd8:c321:70])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6300:218f:b0:41e:27a4:8a33
 with SMTP id adf61e73a8af0-42cb797aa93mr7478862637.74.1797873679358; Mon, 21
 Dec 2026 09:21:19 -0800 (PST)
Date: Mon, 21 Dec 2026 09:21:18 -0800
In-Reply-To: <20261221142429.2374796-1-sashal@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <2026122006-bulldog-footsie-b442@gregkh> <20261221142429.2374796-1-sashal@kernel.org>
Message-ID: <aylgDtKsIUsdkQqV@seanjc-mac.roam.internal>
Subject: Re: [PATCH 6.6.y] KVM: x86: Compute the LVTT mask on-demand
From: Sean Christopherson <seanjc@google.com>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>
Content-Type: text/plain; charset="us-ascii"

On Mon, Dec 21, 2026, Sasha Levin wrote:
> From: Sean Christopherson <seanjc@google.com>
> 
> [ Upstream commit 534811e91ece8f5a7b75d59e9a48a96426c45b6a ]
> 
> Compute the mask of legal bits for the LVTT (APIC Timer) on-demand instead
> of generating and caching the mask in response to guest CPUID changes.  If
> userspace sets CPUID multiple times, first with TSC_DEADLINE enabled and
> then without CPUID.0x1 at all, then KVM will incorrectly leave bit 18 set
> in the LVTT mask.
> 
> Note!  Dropping bit 18 when TSC_DEADLINE isn't supported is subtly required
> for architectural correctness on both Intel and AMD, as the timer mode is
> controlled *only* by bit 17 when TSC_DEADLINE isn't supported.  Per the SDM:
> 
>   If CPUID.01H:ECX.TSC_DEADLINE[24] = 0, the mode is determined by bit 17
>   of the register.
> 
> and the APM:
> 
>   The timer can operate in two modes, periodic and one-shot, under the
>   control of bit 17 (Timer Mode) in APIC Timer Local Vector Table Register.
> 
> Fixes: a3e06bbe8445 ("KVM: emulate lapic tsc deadline timer for guest")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sean Christopherson <seanjc@google.com>
> Link: https://patch.msgid.link/20261216154456.93771-3-seanjc@google.com
> Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
> [ sashal: Replaced guest_cpu_cap_has() with guest_cpuid_has() for the TSC deadline timer feature check. ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---

Acked-by: Sean Christopherson <seanjc@google.com>

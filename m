Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366588;
	b=Kr+kSAHF3HfR8zrwB3+Ee2s1g/RUbJCBTV+b+50rGb86BRBPbTPOsTphcrxJb1DGihmV
	 /mQ2Zkoorc6MsDxRzxu/oQCFOgYmqB2uSTj49o+HTEizJJwj+Gxftgnir1ko9Dz++qFfq
	 BBdTfT7I03Rbc8r8BzFYueZrwiob98ddTdx+WeJ2OHelA6MWNQ6eJRT8B8GlYyCAPJn/7
	 AeNEFj6rhlo/nvXvgNcEEpdWe0aWYjBVYwNS8xN6tg1iqKpAEl7JWjxTEt+8QhR35eSR7
	 u/r6h5O8IcJwJvNZUETLWmSxHpVljGVwi2Oq37Pd4luq58jtG3abE50V8PhcfcmlmeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=C6ryLzVlIFmItJGFS6PZm0bTdqpMfDhb1YAQvqyGikE=;
	b=FEELtVyCBxgB4yCHwpQkl7VqPXE3DbylyP6ddKIujkSCrqwoumq43KB3CBXIOu5IVI10
	 zuwbnluzM5a6DRRnOW5ITAYxxy+eW+eOjNLHchesQxeBcNribh9Ee0mXjMOn7nh71wrpJ
	 SArjWjXwDjz/Q4VhLLXD5P+/fG1iPK2swK6XN4aM+wdYX51UtyyewL3OLozXLMToWWI9R
	 +MvWpEYfpFUYuqe1NfBs96TSPES0Ib3V+O43UH4VuqhLdjxoCYFfOzGbERVuXI1PD8jmd
	 W9vcR0WETuvGElN+sNLzPl97VWXAsTUH+0EEoZg5d0GqKPviNADQ2SEBqZCEbHPGFXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f8r3NsTZ;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B3C606A322
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55B3C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f8r3NsTZ
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71df9c43302so1317150eaf.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797366587; x=1797971387; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C6ryLzVlIFmItJGFS6PZm0bTdqpMfDhb1YAQvqyGikE=;
        b=f8r3NsTZz0Y48VJT/nHgUoca2Bu6BMwI497hB6OuS5xnOEReqtuNUCUSjjXlGBHwAu
         pUkKLE2E7PduJPZSDHllhn9DwlzmF3CqXyDcrYT4FtEnd9CV9jw5B3oHXetqau1YaeoY
         PmXXLYs7K6P3ytiHTClIXDSlDgeML2X0BrEJ4Th0Ky/0MbLZmUJ2ynEyMsETgqT0txFk
         a/JzoedN0JZ03b1S8wSxFE1nWBZl/LqFmatkka6jcGgcM+HDC3Y9nAvc4Cr9kPBMKxgb
         Xk8fWac+0yilvhSYd13yoBss9VKNmm9ifvn/laS7eRBQILDsZwacMJf4OIBAFTz5eDHT
         U6pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366587; x=1797971387;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C6ryLzVlIFmItJGFS6PZm0bTdqpMfDhb1YAQvqyGikE=;
        b=nLRJeFjPqPysUb2TDoW6TwoqUMuMbsgWrp4sc5e9tELdZSx0u5v/rlnLnwiQcvLoFQ
         T/bjifzsIqMGGsc769F2pmXZ4KYBBNtXeI1sDWffoZUiGgEemDmtrr40rOWVBcwSO01c
         qDrE7u9AOj43ASFjsrK/2vrnwwMrlmxPACFcn3nfVxayWi2lpsR3Gf7nR9/bPVAy8GD6
         QflmVAayBoK1kHPPpQSsZr/FF7+jjGivDO4rOZu37WbC8cJfrBnhlxQfrmQJfpFF2LIi
         88W3gaXKuzuQQsn/AjhCQm+KtsFZdFQZxbA7zDVSk55KIigmcB55hbKhnjoJceP3wupM
         Lelg==
X-Forwarded-Encrypted: i=1; AL+hErF/K/1lRoovG8izLy2fnmSH4uOp5hYq02gI9oqJpRItfj4Jzer/F0x3FEuy7CF7C81piXntgt8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDSMvvu0IBwCW40bQpIoqf5IQXwSbBXbHG0mBN+wNBQKfhS8FU
	GZ7vVKGVhLQbAeCLh3dROkXJyZqY1pu13UwlarbMgg6WLZLaC5MmKAauRAv6heUdgRqvkgHwfnM
	Uj24Ghi8PYxnFaQdv9CnjcSsr5g==
X-Received: from ioit15-n2.prod.google.com ([2002:a05:6602:89cf:20b0:9eb:369f:34e7])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:2204:b0:6dc:7513:c06d with SMTP id 006d021491bc7-71dbae69803mr2634668eaf.50.1797366587074;
 Tue, 15 Dec 2026 12:29:47 -0800 (PST)
Date: Tue, 15 Dec 2026 20:29:46 +0000
In-Reply-To: <86cxr3ufm8.wl-maz@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214231716.2552730-1-coltonlewis@google.com> <86cxr3ufm8.wl-maz@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215202946.2364608-1-coltonlewis@google.com>
Subject: Re: [PATCH] KVM: arm64: nv: Use FEAT_PAuth2 XOR semantics in kvm_auth_eretax()
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Marc Zyngier <maz@kernel.org> writes:

> The architecture doesn't know what a kernel address is. I can run my
> kernel from TTBR0 if I so decide (and some do).

Fair point. I will reword the commit message to refer to addresses with
VA[55] == 1 instead.

> Please give an example. Please quote the existing pseudocode, and show
> that what is implemented doesn't match what is required.

I will quote the Auth() pseudocode and add a worked example.

> It needs to be. I've seen enough bugs in QEMU to not trust it. And to
> test it we need a selftest that compares an ERETAx at EL1 with one at
> EL2, both passing and failing.

I will test on bare-metal hardware and include a selftest.

> Is that deviation from the pseudocode comment still accurate?

No, I'll drop that comment.

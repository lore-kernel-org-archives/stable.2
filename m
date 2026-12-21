Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873713;
	b=kyLvjK0gv87QRhbN38X6Y8UFu+84aI1nrUD6Ef0JhwCJuJfXQP8HMsp+jzn9Nd9sZk9y
	 vrNToIEh7g3c/b1h4QxyZ+0gS1UZKTYf9DkhVF9dkWAarK1EMq1BSTH4Q5rPh/P+/1D1K
	 5b05FG4vhAMRg91XWsMg1opsTKHAjr8vxQXwGUzfRrvxFs/sKxLYufArHHOCxvn2KCTjf
	 1qDySrUR+FF75RFuH13oNst1Ksd3Hy6FbLqQKWszP28Xxp87H3xwIcHsbOU1ncorg2Fqt
	 HX4JVfdsV7BV62OBmiOe/SArdB+SUGtfCUR8lCYvr3s4FoBA0DdWoCIGNqGRNoxl8SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=3A4X+KS+MtjlXEaR4tO3vp5WuPH2O5BoIGyIpMbNYjU=;
	b=REapI/TtYfGCrEzfANCEOLQe5yvbvoa/frzJ7keyRLHrybYLixngNOUwSHAFCnTtd1TN
	 cSTuo9I6l2LMoawXHCyYyy6nk1dRkNB9JekPCY4PMXKcorHgiVOd1ImU2UsscUu6p7mrv
	 0eVzSMvXu8Xg0CroxRB6KaMFoGy/3hqB3nlkZaMUawJ81IX8ShHH4MbQfS6sYNV8xDUM0
	 Y3xGBidiFBrxcXQHpMNp03uphRSt9cWixZFQvATl0vAkNxN0TE2m0khQi/G/pghYk3Y8h
	 fm3j06XwsgUf1uc6k6IaSKR6R9A2LRaDKgYn2s4KMVPcejk1wdLrEwohQkuKJ0m2Mtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="CXM3P/Ta";
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E44606F648
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6E44606F648
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CXM3P/Ta
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so4326182a12.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:21:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797873712; x=1798478512; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3A4X+KS+MtjlXEaR4tO3vp5WuPH2O5BoIGyIpMbNYjU=;
        b=CXM3P/Tatsws8wjpyNJknMBTs/sp/+LqqmIGung3FALlr7544bDyYTOguOrbYv4Am6
         lHJMm2BfuGyZyrstYjqc4ZNAR90enlhBRwqMcTEQ2HptFzdND/vAOouifFgX/R9ukQnV
         Ntd12KK9tlhQ3RK3KWM82aE3wCdsSd8RYDS0tW8QbYTWVSo17SI1Ye65h71t8P92Eebl
         nXcMQHTszr+6DFpLY5XS0r/mnhHy52RgGH6xdtCM7S5xjJOVuvmtkxQkfcbwD+FgKY1b
         BkpT6VZf2oCTUq6aIY6e6Uc7nbFKcA8RH6cZXALy/P5cYPe7SEJvjvKkyYJdb3iVKbR5
         rVtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873712; x=1798478512;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3A4X+KS+MtjlXEaR4tO3vp5WuPH2O5BoIGyIpMbNYjU=;
        b=NIGfK9xRTNP7iYbK7vkw1HcLcnI1LfgUxcDMoF1nQ71ojNEDN+WVGI7y2YmcVCtu6Q
         cQoPAZz3TRgJyVt4dcugMaSQyLJ8+8pOnlyoe7n1KwcVN04CuJEYtwG7WZ9xO9IGKO/Y
         Senaa9HoAY5XaEPTUnbdnAGsIbpKK0HAdoygHyvfr8ASlKOv/6Y+jOv40PaXXqlWLqrT
         V6Jq6gTwB/deqcNoKeDSreQiM5G8bdZLPd48/RX8k1Ia7oYxfjXs0/bWeuUp1mGjyuOZ
         n10RLtflg6Gzz5Ws3DQWSzRAtAQ40flMXB8FIAqQSRDSjEPQYhPE2I4DWEmQYb4PO7sR
         RBvw==
X-Gm-Message-State: AB4q+uEK6gTHqId6OcHxVYO2y8zQ+2Q+TpUfk+av6dYNnK+mBbEp0VbK
	1S7GtDOQb69ntt1y0oOT1p3RkNlVgO35Obhhw6bJYWvFaIOpSf6eNfwzXKOp7J7L8aGIlGuqyaa
	iybDpJA==
X-Received: from pgbcl6.prod.google.com ([2002:a05:6a02:986:b0:ce1:ab5e:525f])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:c902:b0:3fb:a69:8488
 with SMTP id adf61e73a8af0-42cd2a6c537mr7519251637.64.1797873711905; Mon, 21
 Dec 2026 09:21:51 -0800 (PST)
Date: Mon, 21 Dec 2026 09:21:51 -0800
In-Reply-To: <20261221135716.2095116-1-sashal@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <2026122005-graveness-scabby-76d4@gregkh> <20261221135716.2095116-1-sashal@kernel.org>
Message-ID: <aylgL-cJKGbOAxHA@seanjc-mac.roam.internal>
Subject: Re: [PATCH 6.12.y] KVM: x86: Compute the LVTT mask on-demand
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
> [ sashal: replaced guest_cpu_cap_has() with guest_cpuid_has() for X86_FEATURE_TSC_DEADLINE_TIMER ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---

Acked-by: Sean Christopherson <seanjc@google.com>

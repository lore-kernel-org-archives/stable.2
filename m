Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873666;
	b=Qa0UuA5XTgR/XXyP20leUwHHZ4AC58GjzZddpqH69i0qP+HTK7Il+Gu7UlhCzjvRfoRQ
	 9Xycstr3NCL3VgXWS8WcdQomKQwr6LIlNcHZkklgBjCnYDncCk3xeWB5s0kMLAZMd3OVJ
	 cVs/3OtCSs42jjvKDpk4I+LhWZBotzY79QhxG0d+2Ljsq0bS1ML/XM7VShpqAdVG9QSUY
	 /c4/DkBZKMjLX3bzkSqP/JsccDcKzMAK8trAVg2atnRS9UYXFo2b8E6sulGaD+C1LLQUP
	 Pl7VSzLqVEFMDUL3E6Z6Xqs0fdCNU+EbQYiXwjC2bK3eiFFNyEw5YDeV/WU0ovgPIWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=yYcQNyZNeXlS+DpPTdbwHY1zLXBeKWsv8OnBZHkCwA4=;
	b=kigISrgmQMe8rRtRGODBvTfY0zWbIw4DHKpwsE9Wz3ZA/jLhYMqfLRSIggcKHfq9UYoN
	 Fzyjo7nyOA8uKYaN0G3wU0sUv+rlsXalQAiKSNaho240HbycS0IlmMJCoC+mGOCojTxrK
	 q12RKzjnm2QHAAJBGUOBgSWkj/O+3oR9RJjUulmNgi/wE5FcPcoiBME/Zgd7eel0ypzls
	 0pWSk4C3vJmCJXWyFsq4Etf5VAWR9yIdtVpqfbcLK+MnIRHGkyYz8c5lGBd23f7oUWTyz
	 ODCv9QsDQbsj9zloNaA6MmbW29/K58WlLfXMVCSFyxsxnJ2z0aKC3Sseqqei7WHCLVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FOCJK0yl;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EE7606A68A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8EE7606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FOCJK0yl
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f716ab12f6so310635ad.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797873665; x=1798478465; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yYcQNyZNeXlS+DpPTdbwHY1zLXBeKWsv8OnBZHkCwA4=;
        b=FOCJK0ylUJlwqdqHguEx/2Zpl3rrGLmIFEw3AKCzdSvICnK+eZyT3UxyabUCz+/Xuo
         82r4BR9bVnoVqXznMC3emzrEKXgX5fTqiysSlHrfZsEJRpirP7UuzMn7oG7jwXeR7n+u
         9vIdYwM4Z5Bxcxv3igjufVx58czH552JGbz9bJq55/qmpkJQ96cvnNsx1yKM+Ztc4ERj
         c0eaftq+8yv9SVDRhwMK1ddWguwCDmghR8JnpQa2/KjLB2h4IuNH7QOyZ7d5wSe1b6YG
         yS8+4tHUfTOFR/1SlCsDveXcz+S7B2opsTthbGkWmmSBkIzmBsRS8e4kBmjSDouSziet
         U0iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873665; x=1798478465;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yYcQNyZNeXlS+DpPTdbwHY1zLXBeKWsv8OnBZHkCwA4=;
        b=sGPQHvB7qfjMTQedoCKrIS98sXXojt8duVvq/XDNSG0CUKVjpU8T5HpIp+lE0oe91F
         l25InRi0UGC2+nKkwMPyb4ApKuSkIGh64y+8SW/r1MG9EeeAdJ2ynDjC2i9PKmCSUJ1C
         p1713HhiggCH2bgqSE7ehl0LNn7l0tne1DOvusxZcZx6pDTFTVxpSWUhNXIf4x9vvxVQ
         Bf2f71rqeuEHqg+dopan1qBqmYXTSUnQI7Z81jahm1ARzAnglZICMpFo2pvmX553uJfp
         A2/HmfK8CSCnfFyW3zaet7m4TJabDYlzKvU1GMwj3vmUO+1aLoCmZVJdyifXKuO3a3fw
         HymA==
X-Gm-Message-State: AB4q+uHRq4O4JbhyUyCtDJzbRj/d2yddY5hgvnDG+s8udXBLlDmAjTiE
	rOgG2V34Yi/ZId1+HwpfKCz9CH0h5y70kMSycB5F11YaBrUemFP2sWhdNZk7HH345FKWoXHAnq9
	aWkiPTA==
X-Received: from plgu12.prod.google.com ([2002:a17:902:e80c:b0:2f4:9f31:182c])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:e944:b0:2f7:5f60:d9aa
 with SMTP id d9443c01a7336-2f75f60dbd4mr11156545ad.54.1797873665014; Mon, 21
 Dec 2026 09:21:05 -0800 (PST)
Date: Mon, 21 Dec 2026 09:21:04 -0800
In-Reply-To: <20261221144756.2755129-1-sashal@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <2026122007-spool-sandbar-76e9@gregkh> <20261221144756.2755129-1-sashal@kernel.org>
Message-ID: <aylgAOzf8ubUn4vG@seanjc-mac.roam.internal>
Subject: Re: [PATCH 6.1.y] KVM: x86: Compute the LVTT mask on-demand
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
> [ sashal: Replaced guest_cpu_cap_has() with guest_cpuid_has() for the TSC deadline timer check. ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---

Acked-by: Sean Christopherson <seanjc@google.com>

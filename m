Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796169004;
	b=LyNmdQDl5WjvTsjniZcqITh7EWuQQMRyywR6GVaGa0tyd2l6+hJaDCpIezPyosF+5Ya6
	 Jo1vmNW3iDUjsWPUfErdv5RBUWkrgpQPlo/P7Q1T2qHmtm9XLLaf9rMf60A9athSjuq2/
	 50ewGG6BRpdqIMHq4NN2J3y9JW1gcndIWXz7yWYsuY0HC2Nr6OiNZB+KER7zB/A1w7BZR
	 8boH3c7rt4Q7Dn8wxSv7RzBncWSalAKCDxHaGm12ueB0dzdxGfBPZj7YIeJU7xhiFG6lE
	 XxQlUjlK8bniL3hgDBgwQxCDiCjN8ZZ6Km6nGQyXrTI+lUP6v+rb2NEvP1R/yGR+KFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=KbKWVhOCYdQVFGilIVUoJSbC0eQxgpcCLy3NFmjCWWo=;
	b=GP6i5GyP3vHNOlBnst6nUtyqxACsUR3pPz80J/pIvLv8UOthoPBVY7jBdvsaa7NkPlA8
	 AN/bYPG2A42i9xs3U4BNX0I49oZ+J0dpt/oxx77ZvXYQbGx2oUWn4YsKZFFko/F70yFvy
	 FPKvZJdrhPvx9eXdfhesliFtLRD8ogN0PCbL2dghkk2VwXeSVCo6Xqn9FIp9jPBN5LeRS
	 czShMHfLtnMji2+3EYuq8x3EGE3LTHZZOkS1k3iQtQieYT5MvTUvbGfeBTgjc1Cmh3MD+
	 YgmLjb9hQxuQkN365t0Qe9hBrsuTR+Vfm1fPvttZM4YHnW1SnEk2E2GzN6e4BFeDvgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D80R2O8E;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A364D606A327
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 23:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A364D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D80R2O8E
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f09a37f41dso92842525ad.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 15:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796169003; x=1796773803; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KbKWVhOCYdQVFGilIVUoJSbC0eQxgpcCLy3NFmjCWWo=;
        b=D80R2O8Em/+CiAc0p9r4Mf0hNfzcK8JIK2dHWelFJ3wpeMrqdO3iUH1ooXV1i7/6zP
         ZdPihZn9fqvszg61FlKJcAJ1TTSqwegprUR/MNpWhWITD5jt86NRP2nmWiO78rKEr9XZ
         DAOrLSkQyaaDn2pvKtoacdslKLTDEgvSlIZM5dBYaCS9exya8ljTq8YfZo00EmTgXR9D
         rlvW/Q46H+uTOlxfkfV8+0J7hnhYs/V7nQb/r4p7n+N3WlHRtK24dzX9z89WR/h2vmUH
         mAxw2KwxCCg7Wk0KimdXjIevL8EiPBZfN2Zhz46c/BoP4Dzsf+gjGknGs1tQshBCceri
         UtwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796169003; x=1796773803;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KbKWVhOCYdQVFGilIVUoJSbC0eQxgpcCLy3NFmjCWWo=;
        b=wbblC1zMealXIzgNrkS8eZOYRkxKKXOSFUDxaDW1Uq0hT6xamALkmfav7ZxsQ/ZjLq
         MvgnPWUADTLVZsL2dWLhytouGxWiFXSGDwMu02N17TQzdWzRlLSv6t2jGuRgVbt1lEFk
         wyTcWUDduZv3G3biPxqBCRU1NshKdo2CE8ayzFHj5qvbKatLMSfg9t1/+xbWkM6r+tQy
         80tbc7CJKToRZAh28pzW2h8CMmkWsHAIjFCM1PGZu9Sr5WoJHbkQdIKSLG5qa9w1XFb7
         GfpJ5b62jzuP9zEmIl009cJ3RkWm7ixjHO5Y8hlN617a2Fce3ZSKDd0HRzZo72OuMoYj
         hRzA==
X-Forwarded-Encrypted: i=1; AL+hErG9oEeF84HpfvLuQxUbdxd4byQwx9FWSUpQkFDXF2eqbu4JF4pvoNHAddsH0kWBOZBux5WG6lk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+s56lbEG9gpjmG7qsTVp5BrBt7raYD660UsLN0hd/dtDX+JYY
	biYmZhOKkDEvJLJLxjLUJa2EekiaTOamIk/pwTA35kbSjsFnuITsH62/zuAYaQeDiXk2XwabQm+
	hQSL+MA==
X-Received: from plbaz1.prod.google.com ([2002:a17:902:a581:b0:2ef:d0d7:afa3])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:ea01:b0:2e5:98d7:8202
 with SMTP id d9443c01a7336-2f03f1cf4f1mr411083955ad.13.1796169002632; Tue, 01
 Dec 2026 15:50:02 -0800 (PST)
Date: Tue, 1 Dec 2026 15:50:01 -0800
In-Reply-To: <20261201171413.2289887-3-yosry@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201171413.2289887-1-yosry@kernel.org> <20261201171413.2289887-3-yosry@kernel.org>
Message-ID: <aw9dKX9zu91u2VQ3@seanjc-mac.roam.internal>
Subject: Re: [PATCH 2/2] KVM: x86/pmu: Clear PERF_GLOBAL_CTRL after switching
 to guest LVTPC
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Paolo Bonzini <pbonzini@redhat.com>, x86@kernel.org, 
	Dapeng Mi <dapeng1.mi@linux.intel.com>, Mingwei Zhang <mizhang@google.com>, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Tue, Dec 01, 2026, Yosry Ahmed wrote:
> When loading the guest PMU context, clear PERF_GLOBAL_CTRL after
> switching to guest LVTPC. Otherwise, the host perf NMI handler may set
> bits in PERF_GLOBAL_CTRL after KVM clears it (specifically on Intel,
> through __intel_pmu_enable_all()). 

But disabling PERF_GLOBAL_CTRL should prevent taking any perf NMIs, no?

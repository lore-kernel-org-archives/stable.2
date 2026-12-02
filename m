Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174073;
	b=hIksG+XB8Zv806MORRRivPJeBMt9mMYpN/4a/yCLWZdgPMubvQYETBkboo0CUadF5dnc
	 /AJZdNV5487DYGQfyRdUdWOpr6qJDegVhCWIgrM2JBjg07Sg06L2B6h9J4PeVLRkrPFwD
	 /SUq/pRS4HD7690Xrl85Nn9yoY9ROYpZvuaukmpjbtIQUH+vvr4D7Z8aiELbQ0nddvOri
	 jeKCpjPiNVjMWc9hJ6BlxOk5e702MjMvkw/hdQf3OlgdbQpjcFnc94KXDgXFjEI5OlktP
	 bF2GmQYR3BD1KS1Sb5JstfxgZXRfQQ3SinWtJgebU+mpNfFDlh3M7VZ1iV0jEPDarmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=XMYyFrYu6yMHnR8NiN8qNQlOvaBPnfJLQt9xY2jpfCs=;
	b=o82MEWI2Ry2gS9D1zyGwYUwgPD3B8YWxr5f+qXzYdhYszsQatIX4HVDgVGsebo841Vaw
	 f3GltAOcb26ALvbzdPsPoEV83Cn5HrdCntLJWxo4laQrpr/htVvRpWyhhOwh5PEkXH9M4
	 0wF6GW6spyW6OhCkhSpA7v40ahKW5BVtVkPJ33t6uG+KChGa4VK4D2jzx+4GecizbgT6H
	 yPO8ZrbZKxXhAi3fvlBRAm04dOUCg0G/JKfuIVjQGMVFDug46OTr41QCKSpne8HHeojV+
	 TLcxTcV4Y5MGiXgaIY3U9ahNzHdR1Qy+tIkHKDOarcLoLPoo/vTXZ5nlpXgOxGK1KCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pEXGnl1y;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1017606A323
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 01:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1017606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pEXGnl1y
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b45655b428so12291301a91.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 17:14:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796174072; x=1796778872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XMYyFrYu6yMHnR8NiN8qNQlOvaBPnfJLQt9xY2jpfCs=;
        b=pEXGnl1yH78g5ciqIGThLHR9SSlzCmIKwaJJr8H1hPvrNkLn1zuF5xXXDzYjHdn35P
         WxQg0/hafG/o4X6Ckxs+suqFEf2RdZrqstw8JtpBnuyrxk2/5L9B3dzbIUwQenO+aX1j
         1ztjNkOEL9H7DhSVUzNGU/mFImsKjrSuHPUv+lXYmYtFYGOmM+nfBLj5cALiCI4URJfi
         hxOSBFjl+POy6RA09DdLvPoLyna9/qNkZ5FiQ7rtQQeqeDxP3qPidq5QQUgwak1xuq4L
         FnBcuYVWQXeFs7mA5tcPFqPi/DcuFClPy6wIdS6vpr+FvijQXsCPDoMkEAsfDPm4sJMe
         4fBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174072; x=1796778872;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XMYyFrYu6yMHnR8NiN8qNQlOvaBPnfJLQt9xY2jpfCs=;
        b=vcr0/7gTMpCRnyqRWEGj7Q7lc8hB+V5QNrVw863ww/L+WXxdwbB6BY7bDSXZbrhYlA
         nXs8XGj6jaBx7sWsiJBTjr5Nc7If0lKtLk1NmuNTAHewQvWirFe8izimO/lbqMIs1ipm
         O6EDRYfhAmgXc3e98BCrU2bqbaNTMghMcBleNbuHCNuX5X4v6qZIlFq+CUvS8DQX8ECO
         gHmKPMbSvXRbSBK05XwULNLViE1PCwtdoxwxRFo63ciw/aWwp4tP26HwiURygN2ZyEqF
         ThRrTYNBHDYDfhDbhTGLmhQmCj0uF70Z4QVJKwnPuBwM327kMrI6+R6e8wznkT95IRoY
         RLLg==
X-Forwarded-Encrypted: i=1; AL+hErFNkctGYvz4bD7jcIyCdqsV73+5zOHezaqkQT5EBYG6Yv93h4mjDm7IyG1awJoVIxYStZklRPc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zIGht6gPK+mKIcujTzvm958belQmailFmz4EIxUNXF/qSdDcR
	jNksUpugcCKA5J060C/QahRFu4xwF040Fsqx0091s9w8rMGDmZziogVkgqDaKYBvMjtyUiiqR70
	wUQsiZA==
X-Received: from pgni19-n2.prod.google.com ([2002:a05:6a02:6a53:20b0:cd6:aee6:763e])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4483:b0:3b4:1877:8d30
 with SMTP id 98e67ed59e1d1-3b41cb4fd23mr37734185a91.62.1796174071700; Tue, 01
 Dec 2026 17:14:31 -0800 (PST)
Date: Tue, 1 Dec 2026 17:14:30 -0800
In-Reply-To: <CAO9r8zOQjcGmkFPNMJJUBcjqCXYCcu9wZRzS503_=a7jGLbJbQ@mail.gmail.com>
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
 <aw9dKX9zu91u2VQ3@seanjc-mac.roam.internal> <CAO9r8zOQjcGmkFPNMJJUBcjqCXYCcu9wZRzS503_=a7jGLbJbQ@mail.gmail.com>
Message-ID: <aw9w9k2viyG573Km@seanjc-mac.roam.internal>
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 01, 2026, Yosry Ahmed wrote:
> On Tue, Dec 1, 2026 at 3:50=E2=80=AFPM Sean Christopherson <seanjc@google=
.com> wrote:
> >
> > On Tue, Dec 01, 2026, Yosry Ahmed wrote:
> > > When loading the guest PMU context, clear PERF_GLOBAL_CTRL after
> > > switching to guest LVTPC. Otherwise, the host perf NMI handler may se=
t
> > > bits in PERF_GLOBAL_CTRL after KVM clears it (specifically on Intel,
> > > through __intel_pmu_enable_all()).
> >
> > But disabling PERF_GLOBAL_CTRL should prevent taking any perf NMIs, no?
>=20
> If I am reading the code correctly, perf_event_nmi_handler() ->
> intel_pmu_handle_irq() -> __intel_pmu_enable_all() will be executed on
> an NMI even if it wasn't a perf NMI (__intel_pmu_enable_all() is
> called in the done label even if status is clear), but I might be
> mistaken.

That feels like a perf bug?  I would expect perf_load_guest_context() to pr=
event
trying to enable perf events.

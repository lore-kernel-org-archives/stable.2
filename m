Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172392;
	b=ft8pcJnoZgRg6u7aZi5rToLeTO31Re69D6vbxPpvtnZvAlKUqO+uthxqb7lCdVwtXe8G
	 DlCJME9C3yh25LqGRrMeiytFpY50tUJddqZ1Ga/2ZwmEBwCjGB9bEfWMGGTfhB/HAsDed
	 1pkzAiDOsn5WcCW787efbXhZgmesShaePsYrFxTvZeIzCvTvGbc4GASOwNDRVz01+3tZ+
	 hmyBv3w4e+dqgrKC50y9Nm+iC5Wpz7HIi+PTOPgXPCzBqC5Id0FRVYdi2bUOgOC+Wdy2g
	 SFqguqsKLsTifUEmgkrl6OjZsb9tnpX6kUdoi9k0fBmju71I/QhO5tpKb1wehI06Wqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172392;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gvg1TbZeuX/kGq1TvxnJZhMBePRtQcaACraEWbP354o=;
	b=2nE1K7ONA+fgXJC+ZSNfXPLonSDlHk+NeFnKr7I/DMkthyYU8et7bZsvZloM7uUEP9gN
	 6FuvpwsBOZWiSoWLLev8Hi/9futBTzFEUCU3fE3BzE1eukA6NLyA9frv85KDMzGKQ2mqO
	 Tj0cGbQvx3UH2H9cu4X5z9ei7nCKlfEVeIY9B9nbeA0oVakwzTanNo/nMNIhU/kh3HmI0
	 YkbbzfrfYt67tllAlS5NWqqYtJtU2emPvRCsaNUOQSayRVW5IV9RObeJgQKWvU5OtII16
	 /er+guZCUS0SAOvVMogkqQQ/PxYKSluW3V2LfcfJxDMWD/5kWr2sqoruQmKoRXgZiDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abREJDIa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB37606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 00:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abREJDIa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 961DA1F0089B
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 00:46:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796172392;
	bh=Gvg1TbZeuX/kGq1TvxnJZhMBePRtQcaACraEWbP354o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=abREJDIapi/NNfDOEbMBH7722x7OIXur+Ig6CIOU9WYGdafGayznvhTz9pyjmo4Qh
	 m07g6jIYn5QYxbft3Mwo6RKTj9ZnaMvYmmKmVAhf6/OdMtb2NcZ98q/OaohGyO03/7
	 FKCHsTzgwwHzufnAKcAY1JrFhSPxgXLRAB7JZMvrogO8xgF79hE03P5FetPuY68aFG
	 /C4hwz31RhJCxytzCG/icKjOF4iyoO0aP9YHVkutW5vJ2zVCwBoEIlGm3qV5ubkpb4
	 p77LMthTlOo5BHcRMRWOjMVDDIVop4p+KJ8daN+qZffpIlVQKgXmEqmpF1t6WRZpL7
	 4ku9i5ibk6Xvg==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5127c7abd5so1903042666b.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 16:46:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFc3sMD9TXMWwXyLwBpaJuAMNfeQ0h4VROK2C7hHAz5wCh90vh37neSwUJkelFYo9tFZJrYA3Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4jHqUX/StLKqT9NM8ygEHk74MAO65enlJ4/MxEILPLuRClzN0
	qjU+OdiXlRxtgfDZisvrwPdbN+exHRlaWu8CiFVFbicAiB5dCfy3kGYDVOF+CagQW47zCEkcGP2
	TE93CbM1dUafvxlRO3I+FgWb6yDgrt5w=
X-Received: by 2002:a17:907:60c8:b0:c51:de44:dcdf with SMTP id
 a640c23a62f3a-c51de44dddemr1349524366b.43.1796172391538; Tue, 01 Dec 2026
 16:46:31 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201171413.2289887-1-yosry@kernel.org> <20261201171413.2289887-3-yosry@kernel.org>
 <aw9dKX9zu91u2VQ3@seanjc-mac.roam.internal>
In-Reply-To: <aw9dKX9zu91u2VQ3@seanjc-mac.roam.internal>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 16:46:20 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOQjcGmkFPNMJJUBcjqCXYCcu9wZRzS503_=a7jGLbJbQ@mail.gmail.com>
X-Gm-Features: Aa3M54qGDxrrKdY7oo4L7Fsgx43wgNDqQwTLD3i-FIhrsJdlQO34eJ68yb0f04M
Message-ID: <CAO9r8zOQjcGmkFPNMJJUBcjqCXYCcu9wZRzS503_=a7jGLbJbQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] KVM: x86/pmu: Clear PERF_GLOBAL_CTRL after switching
 to guest LVTPC
To: Sean Christopherson <seanjc@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Paolo Bonzini <pbonzini@redhat.com>, x86@kernel.org, 
	Dapeng Mi <dapeng1.mi@linux.intel.com>, Mingwei Zhang <mizhang@google.com>, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:50=E2=80=AFPM Sean Christopherson <seanjc@google.c=
om> wrote:
>
> On Tue, Dec 01, 2026, Yosry Ahmed wrote:
> > When loading the guest PMU context, clear PERF_GLOBAL_CTRL after
> > switching to guest LVTPC. Otherwise, the host perf NMI handler may set
> > bits in PERF_GLOBAL_CTRL after KVM clears it (specifically on Intel,
> > through __intel_pmu_enable_all()).
>
> But disabling PERF_GLOBAL_CTRL should prevent taking any perf NMIs, no?

If I am reading the code correctly, perf_event_nmi_handler() ->
intel_pmu_handle_irq() -> __intel_pmu_enable_all() will be executed on
an NMI even if it wasn't a perf NMI (__intel_pmu_enable_all() is
called in the done label even if status is clear), but I might be
mistaken.

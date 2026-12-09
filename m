Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819685;
	b=ZZdbT+iBH2jzWyGrB76E/jE37RAhLGG7/PLBM9r17L3NvJVP3Hp1oDuCYn5IuJSmn7oK
	 Ltosp8zOL7/1Fj7EMK47dxmR7mUkf5Gk0/IuWqbHd/dqhboufnhe+cOt3wXIEmAq/HB8z
	 bMeu2MKqXRxv4/3w13znSSWE5uYgUCL4JhP7q17q9Ynl00vo8lLLHQlF4ctzWvZ/zaAuN
	 k0AgLW61q/4L1OxcFCj1sOl+L3UZ/X0SNFq3Z9sy3SeTBp3IRe/Evn1LxHuZ7thsnIcz+
	 lVQPjhiXBLRZ9/xbPp7UOLtpYiJ99NEo74vfCfRaAWvy0LHduEDrOlwqFtNlqIQh2tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0EGtjhP+aaYfDep77pB3Ipnlfd7YP2JU0OfAlCcO91g=;
	b=RhlP+Yh9qMIL2q2RH41v9QfkMbj49ivhWhiY5MHZUk5OkB6N6KlljmWtZOg7BsZF1GLF
	 RLdg2ObQLSPlS9kA/qRux4rQu76zytJMwCF4GJBfWno2tc401DS2tQv25IPKWWd5ckq4h
	 TksEWvI3VOVGJpHej0AWLyYR+E9tu0fL/Q2WrPYADxGDVCfunvCr1NtCOzo39od3KzFpq
	 z5VWnaqGsz2Jr4IOta8FMpwi/mGQioXxAWAdxxdrrOtKR3XNH88fYb2N40WOVL+KgsCId
	 n7Ohi8Map/DU2Gn4Zf+UWAlWZdzuzzP9xoaPyr3DuwzKUzS2PUkG8ywOuPLaotzs4zA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7juwrvA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B224606A330
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 12:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B224606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7juwrvA
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso1138078a12.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 04:34:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796819684; cv=none;
        d=google.com; s=arc-20260327;
        b=UG+yrfYN7Zcn7cr4RlPaDXw6jhwf9ACTOK0wygzowHL1pbgBm/M3eA/I0jVmlUP2zx
         NCvDyjnRL67tskTio5TQFu8Nz3E+wTOEQuOxTcokMeYZXgUR9r7FqvhGXMIhAWs7Qq6F
         jWSjeIm3qty8dyvnLY9FPxhkh3SJv0TE68AEdfbTqPpC92mmSyyC14J5MEbhO7GwEuSL
         5B3bVlSDWWylbmqhJ5Ah79WtjWFhW598LcIzd9Xbw83F5vud/tpX7AAaHZm47eWQzpfJ
         DO6MGvx9AmlkSZHlQ1WVhIF8WI+BVzl+Rzc//tGrdAag2LLmO+PR0tnwLWDiVUev5ugM
         VzMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0EGtjhP+aaYfDep77pB3Ipnlfd7YP2JU0OfAlCcO91g=;
        fh=k0lkLWh6WZzlbt7FTAYzvoRI4OUpDUAH09AMrHYai0I=;
        b=SM6cTWkSVA5+FYNffgpUyj/yqLwuXEgTOmemeYFEtvVQ+k8yx8HyHhNQUmHdSGMBhn
         hKRHX94lsalV9gDzLQGHz9MnbCVGWoZqaMODa1HDU5Kb8ouKQcsDqU9M63kSra6NGOS9
         oh6NjdlRFvuTnpQBxb1KpWarcO6dRO3JXrcxEcw7U7cAzZrGZUCVbDYyYOHxMUPP9U/z
         NXzQsoRbr03Bo9OyXc5TqA7znrlomVhTFsvp/rnNLd52aofM5GTIwa2Bu4t5woGNVe8p
         n4a768xLZMhi5GctIwCY2B7q5YYYpcgerG2hpE34gB+ATWd1Rwpnk/oOW26GT7pIl2u/
         xjAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819684; x=1797424484; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0EGtjhP+aaYfDep77pB3Ipnlfd7YP2JU0OfAlCcO91g=;
        b=Y7juwrvA1Mvg8W7opCxzh/117RVmldTFo5X2jy6YA/Pi+SWK4il/LxBp/eVLYQC78u
         4+mw/SqKMsNBXxUNZYXVk29VqIYqwkJ1W9hrXZZIjM14yWg9GBvxe08ENdEFIGZDTJ04
         cxanhzrXmfMXRy75XDm+IM7FiE3nS6fhvYcjWr3i3IKg1sttlNvPh3QuDcoM55svl9y7
         4J2FxUEHe6Q6KWYRdxQJMxvQfuAzEPFy1HWDn0r1e8uYiBF/tLt2arOXloWqnKifsejx
         YdV8FaQZtpC3QaH1iLH9C3Kddj6PW2dtnFriv5+jRoCyZJJO8IV2z3pbYkByX+t3Zi3a
         pWmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819684; x=1797424484;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0EGtjhP+aaYfDep77pB3Ipnlfd7YP2JU0OfAlCcO91g=;
        b=e7DDi0nrakeizWmsVwYwWrykn9YoypJvTDvJSK7Y5ME0S5HiRswik6XFZjBC6KQ8ex
         h79o0gLAd1naryfXLmXsJZmWg4fr0CEYYz3GkNHmB5aR6joGpKvBnU9+XnYh+7Hazgi3
         CGmemP+Ub+BUq12ukTGAXEBvkHQk4mhlk7HYB6MnApllZqoERF8u8L44AE47q8fufXMt
         sMFh/zB8HraYLDvBMVrP1Vk7UVfjUWy71azKBr4W8yl/WM7e3V8WMIRlDhBNSqJnBq7j
         pMDN6AikKgspm1giTO6uTfKzmkWfvy4L8kRSGP8njyJIBCr+/NnmJvlR4bwTqTXO6E+x
         s9iQ==
X-Forwarded-Encrypted: i=1; AL+hErHw6eaav69PYAUP5wZGccHANlHybHs7fn9u3JWUEtjkjXQxG2Mu3newjH0i7CSA4m/o1396weg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbI9zHO0w2L9g6cz0Ycpz1MgJaIcL45lgHQd3jZGG45WIxIkTw
	+jDtppY1soj3EDwOvl77BCkwfTU7mIXow/p7h83PdYMUvSyWruNEs0zdazRh6FDMZtDDY1hzWFJ
	bKfM4kt9eTgpr7wGN+eFAjl9v2d/WER0=
X-Gm-Gg: AZFdTZegeELfumijYce2r5QIYD3jKsJXhudsin/T91zdeD5OSOndNuVspy8mWn5WrV8
	VuYMN4HV6HVtKgyXvI8jWp7c4rlfYTWF41Kg0ffsbLrFD4yI+QUsjzD5QMvIICn/nR9Tpp18qS+
	22KFBhZD8MJs3kTsgJaNyXjcgTjOKxOqEyq2hjDp7LbVgF6yMPaa9jQj2y+TFyUTPWwqlO5JV58
	ilzSrZ7Icf/7lHBZCqwvClJb/nUKWkTTzr1SwA1g/ZMo9BskScbxFAjzFQyGH+DwR0WLgxJqliq
	s1DL3bc9DzjxpyT9P+RR1F7ZMGFfgnDo6ImhEjmWWGcpKcpMA0RJ0e1nItSAV9bluuJY6W9LVmB
	4w5CceXuSp6OtjZdeajeTP31aWUW3W+7cuJS93LEtLb9y/55XSJJ4q3aqJoutGjNsoD3lGg==
X-Received: by 2002:a05:6402:5189:b0:6b7:b12e:1638 with SMTP id
 4fb4d7f45d1cf-6be6600592dmr1578020a12.37.1796819683376; Wed, 09 Dec 2026
 04:34:43 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208081151.347658-2-bestswngs@gmail.com> <20261208112650.GU2668564@noisy.programming.kicks-ass.net>
 <CANgPUi0Byb90-0=+pX-HZj6QsPh5Q9exf5uJW-R=TB34kW8qaQ@mail.gmail.com>
 <20261209082121.GC2668564@noisy.programming.kicks-ass.net> <20261209101920.GS2669272@noisy.programming.kicks-ass.net>
In-Reply-To: <20261209101920.GS2669272@noisy.programming.kicks-ass.net>
From: Weiming Shi <bestswngs@gmail.com>
Date: Wed, 9 Dec 2026 04:34:06 -0800
X-Gm-Features: Aa3M54rtMJaZCdQPEBsgyisGWzmCibyjw6ISVR_vyR4mPzLaK3qfgRUfX9tubwQ
Message-ID: <CANgPUi0xcOwN5idNnNH6-8NUf_DtcopzV5GEia73RadJVeTskw@mail.gmail.com>
Subject: Re: [PATCH] perf/core: Snapshot cgroup pmu_ctx set across perf_cgroup_switch()
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org, 
	co+6bf73c6ff8ad908c@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:19=E2=80=AFAM Peter Zijlstra <peterz@infradead.org=
> wrote:
>
> On Wed, Dec 09, 2026 at 09:21:21AM +0100, Peter Zijlstra wrote:
> > On Tue, Dec 08, 2026 at 09:05:17AM -0800, Weiming Shi wrote:
> >
> > > This still leaves ctx_sched_in() in perf_cgroup_switch() skipping the
> > > pmu_ctx once nr_cgroups drops to 0.
> > >
> > > ctx_sched_in() also walks for_each_epc() with EVENT_CGROUP, so if
> > > ctx_sched_out() (or the EVENT_PINNED pass) drops nr_cgroups to 0,
> > > ctx_sched_in() skips that pmu_ctx and leaves any non-cgroup per-CPU
> > > events that ctx_sched_out() just scheduled out stuck in INACTIVE. Wit=
h
> > > your diff as-is, a non-cgroup flexible event on CPU 0 stops counting
> > > after the cgroup switch.
> >
> > Ah, reading is hard. Let me wake up and think a bit about this.
>
> I have the feeling this is somewhat over engineered, but at the same
> time, it seems we need more checks :-)
>
> Basically, this ensures we always iterate the same set we disabled and
> ensures the flags are consistent throughout.
>
> WDYT?
>
> ---
> --- a/include/linux/perf_event.h
> +++ b/include/linux/perf_event.h
> @@ -972,6 +972,7 @@ struct perf_event_pmu_context {
>
>         /* Used to identify the per-cpu perf_event_pmu_context */
>         unsigned int                    embedded : 1;
> +       unsigned int                    disabled : 1;
>
>         unsigned int                    nr_events;
>         unsigned int                    nr_cgroups;
> @@ -1016,6 +1017,7 @@ struct perf_event_context {
>          * nr_active, and the list:
>          */
>         raw_spinlock_t                  lock;
> +       int                             disabled;
>         /*
>          * Protect the list of events.  Locking either mutex or lock
>          * is sufficient to ensure the list doesn't change; to change
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -807,20 +807,28 @@ do {                                               =
                       \
>         ___p;                                                           \
>  })
>
> -static bool perf_skip_pmu_ctx(struct perf_event_pmu_context *pmu_ctx,
> -                             enum event_type_t event_type)
> -{
> +static inline bool perf_skip_pmu_ctx(struct perf_event_context *ctx,
> +                                    struct perf_event_pmu_context *pmu_c=
tx,
> +                                    enum event_type_t event_type)
> +{
> +       if (ctx->disabled) {
> +               WARN_ON_ONCE((ctx->disabled & EVENT_FLAGS) !=3D (event_ty=
pe & EVENT_FLAGS));
> +               return !pmu_ctx->disabled;
> +       }
> +
>         if ((event_type & EVENT_CGROUP) && !pmu_ctx->nr_cgroups)
>                 return true;
> +
>         if ((event_type & EVENT_GUEST) &&
>             !(pmu_ctx->pmu->capabilities & PERF_PMU_CAP_MEDIATED_VPMU))
>                 return true;
> +
>         return false;
>  }
>
>  #define for_each_epc(_epc, _ctx, _pmu, _event_type)                    \
>         list_for_each_entry(_epc, &((_ctx)->pmu_ctx_list), pmu_ctx_entry)=
 \
> -               if (perf_skip_pmu_ctx(_epc, _event_type))               \
> +               if (perf_skip_pmu_ctx(_ctx, _epc, _event_type))         \
>                         continue;                                       \
>                 else if (_pmu && _epc->pmu !=3D _pmu)                    =
 \
>                         continue;                                       \
> @@ -831,8 +839,15 @@ static void perf_ctx_disable(struct perf
>  {
>         struct perf_event_pmu_context *pmu_ctx;
>
> -       for_each_epc(pmu_ctx, ctx, NULL, event_type)
> +       WARN_ON_ONCE(ctx->disabled);
> +
> +       for_each_epc(pmu_ctx, ctx, NULL, event_type) {
> +               WARN_ON_ONCE(pmu_ctx->disabled);
> +               pmu_ctx->disabled =3D 1;
>                 perf_pmu_disable(pmu_ctx->pmu);
> +       }
> +
> +       ctx->disabled =3D EVENT_ALL | (event_type & EVENT_FLAGS);
>  }
>
>  static void perf_ctx_enable(struct perf_event_context *ctx,
> @@ -840,8 +855,12 @@ static void perf_ctx_enable(struct perf_
>  {
>         struct perf_event_pmu_context *pmu_ctx;
>
> -       for_each_epc(pmu_ctx, ctx, NULL, event_type)
> +       for_each_epc(pmu_ctx, ctx, NULL, event_type) {
> +               pmu_ctx->disabled =3D 0;
>                 perf_pmu_enable(pmu_ctx->pmu);
> +       }
> +
> +       ctx->disabled =3D 0;
>  }
>
>  static void ctx_sched_out(struct perf_event_context *ctx, struct pmu *pm=
u, enum event_type_t event_type);
> @@ -6473,11 +6492,9 @@ void perf_load_guest_context(void)
>         if (cpuctx->task_ctx) {
>                 perf_ctx_disable(cpuctx->task_ctx, EVENT_GUEST);
>                 task_ctx_sched_out(cpuctx->task_ctx, NULL, EVENT_GUEST);
> +               perf_ctx_enable(cpuctx->task_ctx, EVENT_GUEST);
>         }
> -
>         perf_ctx_enable(&cpuctx->ctx, EVENT_GUEST);
> -       if (cpuctx->task_ctx)
> -               perf_ctx_enable(cpuctx->task_ctx, EVENT_GUEST);
>
>         __this_cpu_write(guest_ctx_loaded, true);
>  }


Looks good to me.

Tested-by: Weiming Shi <bestswngs@gmail.com>

Thanks,
Weiming Shi

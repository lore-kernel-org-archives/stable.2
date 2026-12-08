Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796749557;
	b=OLaS2PDZJ4Xrq4T8YSQ6TV6V8rLXmPigmiRtUU8kGrUNELlMzZ3Gsq0KXdEPoe3ug53M
	 nOyLbNKSbkGz98nlhZEqyuksYV6RFG5QbxKskcNevdYItP7PLWi/2Ar5c5KMTUVzTgZ9D
	 HxHa2QW2hYH4+DIYmNqMTEJp2rVPZRto7mWxYHEsOYBVGkauxZ3EbrU+39LBIzxHLG9Gu
	 J8HHcSd+YiJgEi6qQ3DoteL+L63iR3WZ09kjo/Pnp1SJNERpEc9WHSrdXoE9pf9qI9eFe
	 QeJk8PJ4klb06ag5hTl5upkEyCFMnOLsuYUR1HoODG432+gUGo8o/2br3DtJ6PqK7rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K0vbxWKcOwz3M3nwxNgI3CvnK3uxdohwUO72lih6gKs=;
	b=M40OYOXYbnw45aRsUkLEZ0nNHVUzvgybZYlCh4nzLndHHnkvyrHQ7U084EMFm69nFtpt
	 6t0GsiiGo+ZtTtJM/LWcihyNC+LtVnfBnOFJ7b4XQI+xz1PaA/GzrgQ0XK7es2K2+G1i2
	 f4aldMm40/TCTshS1B/HlBP6EJ76oYkJ8r2cz5H/SJ25h9slDnmfHnoQTIP3paG26rjbt
	 Z6tdE2c0kUkhO2ZIg4IUF02m4aagmK4saSVhWv1dvQC0kJbqKX1wB+T2b0EPVvVXS4lJz
	 0mu8TERqX6FuVnenWg4ds8HoLv5gqvlhQoxYjTIceTmDQgKCQuapyIF7Cuw0CmtNIaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1bUP3k3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16DF0606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16DF0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1bUP3k3
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so5102125a12.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 09:05:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796749555; cv=none;
        d=google.com; s=arc-20260327;
        b=jAsw71PaRTL+Je+7aFGRHGdxN5SrTH3KaKbhDXXjgCryXuzOlmGfSa1YKZ5+HZw14Z
         MRu5S4X4SKHIelhB2D4p+un2VpdqalqnDH1cCEYpRHNBhYF7MjQuI0ev1ido2+y+zCEm
         kTrldMbcE46leI1BuP68NMvH0kpzZ3naYrMdBayuBRScYayY26FZSz5imSjdmEDWMHay
         +w9vEuzWRSRJq2B9/X6fXxkgeA/hwFsvh1nYbfw50E7vI+Yskd8TVzsiIlkpiKf47CX9
         US0ofUPnYUdR3+ceQNwxr4fRjbIOXoNQmpej1uIeXl1YivNa5RcWBuxa5+XkWzSibPl7
         HnJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K0vbxWKcOwz3M3nwxNgI3CvnK3uxdohwUO72lih6gKs=;
        fh=+I41rvAG08bZZmduW5QN0Z1w3PoRLI+qmqIPEKZcgPg=;
        b=chtA/xdc9uxnlT10uupdOWn53JKcu3EXcJl+SWQIwEvz8BEnX4Ct8eIxR5BSCc5zmK
         vU5k2sACIwum7ZhgbEgan/B9XTGA4kG3iUKoPbkakSZ3t9s7ht1ow6D61xOYB9B9fG8i
         QlEvfAANNe5KIQOMfT8Ku9qtnz1ybSF7/13R0CPGDiMTvxzAnPC94RUMEAUfSfmwTnvf
         maQJWH446Td1KYg0EuOQF1YA8HVaBvlyHySjhUGoZ7hESb1/MERsY/6W1oKnqgsRAuY0
         YQwwXEnCkwR7QwuxYIMQEWxtxLDKyZDD4qbmB6PMzBUUGl1e5hZBZLpx6KWH2tJ/WqxD
         h4nQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749555; x=1797354355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K0vbxWKcOwz3M3nwxNgI3CvnK3uxdohwUO72lih6gKs=;
        b=A1bUP3k3cYJCc2x5m0lYJoZN97Hy0iJXUyM0MFwsXHl2CuFwzFJiPKFk1aNVaMUh7r
         61b9Ppiuockny9wobH5ED7zk6ojQPuNRFh1IAF7z3FEdpfqBgD4iXwjDpFiHUA0g9VZK
         zQXfJ2GykSqFdtm4Y4GiKmop+mymXWsolXkpVTo61lDP9dCVfMKV7mKRgRImHiyJenwY
         pDd98hhoNNdoToee4nkzq7pFxHimaKsVPj5rwKE+3ROEuWIx4hUkMWQ4AD5unxhK/oS2
         Flx2ZJVEsnuwOmW0mh/IV89WwOrh5f7NQwno2+rjtQa6vImCI83dK2Rgx1Z74cYkVJux
         QI2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749555; x=1797354355;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K0vbxWKcOwz3M3nwxNgI3CvnK3uxdohwUO72lih6gKs=;
        b=GoHEIu0fcWz7OsRJob50q5nUr8hFe732FAFHrZBMkN61W5XE94Etcqczxmr+1AlBAw
         mcVK8P/sxZRQw+UxDe4QOnTw2l7LGsNfrYsePnRuVts32cxX211a/peGp7W6RYLUHPM5
         RdYjMbSD+QVsdWC4tE9T0PQvvrbX/nKLlPIHM4hon+mEstSTSGjOQi5xsehPESmeds36
         yy6DlKRDOnuhupSdTb2g+4A9+M5YXTRdtJdz5Tn7Wp7XZVcBeudzCLw6OJigI3xqd2yq
         4rXJoPlIcOpdG5DydoIik5w2sq/g/6cmTN75GzVInH16HbmGIQJ26IDB/Q9TdUA1seUy
         e8VQ==
X-Forwarded-Encrypted: i=1; AL+hErG2A7tY30549aZoWw1jwzHvSgu0a5I8bul7YdwT2FMKBrL7PtgmWtaxfEl90nZTq/GSmyxtVck=@vger.kernel.org
X-Gm-Message-State: AB4q+uE99o5qWrC4D1qVvQaNGOt36pIfnJzzvNbnMGFKWb28qAaMQL9v
	tBZy0/keeMIeU3+lHps+ZGHFsjzyXgp+77fOaFw7zNtYVraKL/i5cv0PAR1VcmZ30N7sOmI8FI6
	bP8T9OGs+yiS0V76cufkGxHr630S12luaL3+bMIZsXw==
X-Gm-Gg: AZFdTZde/s0gf09PkaFYFv3/JXwsJ4FbDNMSrt9JH8l5yoRse4VNSl0sqk2MK2ntdUW
	ljN3SIcSXGlfEfvQwlzJ9zdZMjvil38B1tYk6R/KPcmMbyxqo7XqitQPVl0pbLCnKFBaXkXUXLF
	T8264hzYO0I+HNnHUb6srORHl654e+Sn+TcfwR6SVGJ0s+QgngqVoR6UYeuOC9xUtJxiF71Vcj8
	z6FsW4nR4cI8w2jJljPgpRPpsDG4QKE/5PPgPIEL85UMqFWhjPcLLRWP1BtZRxDK8hQXeOsQ0ht
	PaZG23Ngy140o+xNFYX/aXR1fAGq67rsfBoXaxOaXaroKvi/sf/Ukrs0e9vgIq93cgyYyp6WXdn
	9kOYMDes3hrhau8qGEQPBQOBDHZSyGhv/8z0r56hfwD3/R3OSqxA0ydwr9s31u60KjjH6kA==
X-Received: by 2002:a05:6402:4501:b0:6b3:baae:fd29 with SMTP id
 4fb4d7f45d1cf-6bcc1837ac9mr9614289a12.23.1796749555242; Tue, 08 Dec 2026
 09:05:55 -0800 (PST)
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
In-Reply-To: <20261208112650.GU2668564@noisy.programming.kicks-ass.net>
From: Weiming Shi <bestswngs@gmail.com>
Date: Tue, 8 Dec 2026 09:05:17 -0800
X-Gm-Features: Aa3M54rl4QqhrmfjgpvFnHV7pp9na82PwAZRSlpt6Bp8tgu0cMMm09xHz1S95FI
Message-ID: <CANgPUi0Byb90-0=+pX-HZj6QsPh5Q9exf5uJW-R=TB34kW8qaQ@mail.gmail.com>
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

On Tue, Dec 8, 2026 at 3:26=E2=80=AFAM Peter Zijlstra <peterz@infradead.org=
> wrote:
>
> On Tue, Dec 08, 2026 at 12:11:52AM -0800, Weiming Shi wrote:
> > perf_cgroup_switch() brackets ctx_sched_out() and ctx_sched_in() with
> > perf_ctx_disable() and perf_ctx_enable() using EVENT_CGROUP, where
> > perf_skip_pmu_ctx() skips any pmu_ctx with !pmu_ctx->nr_cgroups. Inside
> > that bracket, perf_cgroup_event_disable() can drop pmu_ctx->nr_cgroups
> > to 0 via event_sched_out() consuming event->pending_disable or
> > merge_sched_in() disabling an inactive pinned cgroup event. Subsequent
> > EVENT_CGROUP walks then skip that pmu_ctx, leaving scheduled-out
> > non-cgroup per-CPU events inactive and leaking pmu_disable_count. On
> > x86, a later active hardware event never gets hw.idx assigned by
> > x86_pmu_enable(), so x86_pmu_del() accesses hw.idx =3D=3D -1:
> >
> >   BUG: KASAN: wild-memory-access in x86_pmu_del (arch/x86/events/core.c=
:1818)
> >   Write of size 8 at addr 1fff88806c829440 by task cgroup_pmu_test/129
> >   Call Trace:
> >    x86_pmu_del (arch/x86/events/core.c:1818)
> >    event_sched_out (kernel/events/core.c:2503)
> >    group_sched_out (kernel/events/core.c:2536)
> >    __perf_event_disable.part.0 (kernel/events/core.c:2724)
> >    event_function (kernel/events/core.c:320)
> >    remote_function (kernel/events/core.c:96 kernel/events/core.c:76)
> >    ...
> >    event_function_call (kernel/events/core.c:157 kernel/events/core.c:3=
48)
> >    perf_event_for_each_child (kernel/events/core.c:6529)
> >    _perf_ioctl (kernel/events/core.c:6751)
> >    perf_ioctl (kernel/events/core.c:6768)
> >    __x64_sys_ioctl (fs/ioctl.c:52 fs/ioctl.c:598 fs/ioctl.c:584)
> >    do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall=
_64.c:89)
> >    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> >
> > Mark each disabled pmu_ctx in pmu_ctx->cgrp_switch during
> > perf_ctx_disable(), do not skip it in perf_skip_pmu_ctx(), and clear
> > cgrp_switch in perf_ctx_enable().
> >
> > Fixes: f06cc667f799 ("perf: Optimize perf_cgroup_switch()")
> > Cc: stable@vger.kernel.org
> > Reported-by: <co+6bf73c6ff8ad908c@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
>
>
> How about something like so? This makes is less about
> perf_cgroup_switch() and more about perf_skip_pmu_ctx() filter
> conditions.
>
> Note that we have the exact pattern with EVENT_GUEST as well; except of
> course that condition is currently unlikely to change between
> disable/enable.
>
> ---
>
> It is possible for the perf_skip_pmu_ctx() filter conditions to change
> between perf_ctx_{dis,en}able()), causing an imbalance in
> perf_pmu_{dis,en}able() calls.
>
> Therefore mark each disabled pmu_ctx and double check the state on
> enable.
>
> Signed-off-by: Peter Zijlstra <peterz@infradead.org>
> ---
>
> diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
> index b52348eca6ef..e21abd652350 100644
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
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index b9053434ad0a..9f465d022f51 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -807,8 +807,8 @@ do {                                                 =
                       \
>         ___p;                                                           \
>  })
>
> -static bool perf_skip_pmu_ctx(struct perf_event_pmu_context *pmu_ctx,
> -                             enum event_type_t event_type)
> +static inline bool perf_skip_pmu_ctx(struct perf_event_pmu_context *pmu_=
ctx,
> +                                    enum event_type_t event_type)
>  {
>         if ((event_type & EVENT_CGROUP) && !pmu_ctx->nr_cgroups)
>                 return true;
> @@ -831,8 +831,11 @@ static void perf_ctx_disable(struct perf_event_conte=
xt *ctx,
>  {
>         struct perf_event_pmu_context *pmu_ctx;
>
> -       for_each_epc(pmu_ctx, ctx, NULL, event_type)
> +       for_each_epc(pmu_ctx, ctx, NULL, event_type) {
> +               WARN_ON_ONCE(pmu_ctx->disabled);
> +               pmu_ctx->disabled =3D 1;
>                 perf_pmu_disable(pmu_ctx->pmu);
> +       }
>  }
>
>  static void perf_ctx_enable(struct perf_event_context *ctx,
> @@ -840,8 +843,18 @@ static void perf_ctx_enable(struct perf_event_contex=
t *ctx,
>  {
>         struct perf_event_pmu_context *pmu_ctx;
>
> -       for_each_epc(pmu_ctx, ctx, NULL, event_type)
> +       for_each_epc(pmu_ctx, ctx, NULL, 0) {
> +               if (!pmu_ctx->disabled) {
> +                       /*
> +                        * Warn if we would want to enable a context that
> +                        * wasn't disabled first.
> +                        */
> +                       WARN_ON_ONCE(!perf_skip_pmu_ctx(pmu_ctx, event_ty=
pe));
> +                       continue;
> +               }
> +               pmu_ctx->disabled =3D 0;
>                 perf_pmu_enable(pmu_ctx->pmu);
> +       }
>  }
>
>  static void ctx_sched_out(struct perf_event_context *ctx, struct pmu *pm=
u, enum event_type_t event_type);


Hi,

This still leaves ctx_sched_in() in perf_cgroup_switch() skipping the
pmu_ctx once nr_cgroups drops to 0.

ctx_sched_in() also walks for_each_epc() with EVENT_CGROUP, so if
ctx_sched_out() (or the EVENT_PINNED pass) drops nr_cgroups to 0,
ctx_sched_in() skips that pmu_ctx and leaves any non-cgroup per-CPU
events that ctx_sched_out() just scheduled out stuck in INACTIVE. With
your diff as-is, a non-cgroup flexible event on CPU 0 stops counting
after the cgroup switch.

Checking pmu_ctx->disabled in perf_skip_pmu_ctx() too fixes that:

    if (pmu_ctx->disabled)
        return false;

The WARN_ON_ONCE() in perf_ctx_enable() is under !pmu_ctx->disabled, so
it still tests the filter condition as intended.

Thanks,
Weiming

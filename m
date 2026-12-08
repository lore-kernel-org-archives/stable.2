Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796735170;
	b=3Ul7THo+/8Ka5zTZx+aeWVsuUnRF+3/wB7J+gx08Mq5X/uMfE+aAWEl3EQbhI6CVzuE7
	 Z+PCY77EStabJN65AE+uNbkwaxuQQetWZp2kR3HJ+sa2YXaMO7EYVYYlkf4i3CI4vpaDL
	 PJZQpgFtu52tX/BMEXkFFST+dullwMyjhZT9nWTLUX1ca0m7a6r9/xJ3FBwM4HnwDZ+8b
	 ph7g8ZVy/rYkH/1av3AI0PGHewAAiKuNrnMo8vEqe361MRqUjNzFHdfuRvGFNtsRJeMeF
	 XGkYgpfeZ7tZbnRkq6Y/RkDjijstAvTDmsTTsgXEJoFDCr3Tz6ygo5JM8TPsC9FT+hA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=A8X/WOgVQT/V5R9k+orSEndAdB5MrpZogvzxVwIbCUM=;
	b=0FK2t7uyT8Rxhc13MiDw+aS2zDuAV4UeLnJE8gnE+jWRNpPkizLvz2H0Qwc2jRbb4nzf
	 Aes7NeLLWHqQcL2Ki4C/GmY4TQ6UgiBKuM450IErLEGTDDP0V2cTboLc4prL+593iY34J
	 NnIvr/bpzwqGZZC0SztAhkt72uliFIhzS5IIiosY88XlFZr5s+IxYHcmIcUupy2Hy7JKi
	 t6Lmnvb4PfQ+6z5qvOIX5ioGsMFFvItpb3qq3JB9hvtBm7sJemt/up4sXWF1vGNdXOyAI
	 4kDjSENWruOhdPEWvtj+eBaIYnzRKd0d+tBqZGocPy5oe9/SmQJDhSIE3ZzI7+KuWjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RjZVBf7g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F05CF606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 13:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F05CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RjZVBf7g
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so1560204a12.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 05:06:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796735168; cv=none;
        d=google.com; s=arc-20260327;
        b=LgZyR3QnZvs1faxt3PCjKbl5iAg1Mjjxi0Mjly/sfMRBqC4Lkj/pmOgscdFoNwGhOT
         7poIOV1CR1CuYLdxA78h8WqVJ7RvD+1bhigjRSmqn7D4CEYTwtsG3W5DA/zjxAOe1zYm
         Evd29AnQGm0yJIsLJWd5Vw5Ko8hZCZ8/xYS45UIgpg798LUB6TNsMa1sw2FHXJx5jGs7
         /KpuAqmmapqBE6vywAMlw2V8UZNjZm8HUSfyaZSuqvsbfY8uf7/xV3Ec5MPJD2LuJINM
         6baqPELIuPs5J2HEcMA+Ch+svvRi2DODFD/PurupxmrJaGYiS6wxV/m+hvhUjrUvhcJG
         OzEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=A8X/WOgVQT/V5R9k+orSEndAdB5MrpZogvzxVwIbCUM=;
        fh=IiCJh565mJL5/jj+GWXocGvC88B5hg1y+1QfY8MC3tg=;
        b=bCGMbZq9L9IDrqBQagee6f/Bmeh5mVPTsF1IhrYfHzlmx+b/NT4+xGvJ8h2JYv0uMm
         drYB3hPEipnUBhaRpVd5w/z/yCqydDpMNbM4fdA4JEyP/ze6XYlh4B3yMD7DKWm9n5xJ
         gnF56Szn1vFPuoS+TfqgRU+rVshihrWhRb2XxAa0h4hv0pdt4c2kVzUwbIjQTlYYiDh7
         y82vM2zyz6FR2IrTJV0lGIAQ4GEHZD3LGpr0T9aHCH3bRaQZj2F3ZNo9wfG1aeHuQQFR
         eYeJJb/eNrBNPndsVcthp/5iJ042y8GjjXRESpFfdACv55BOXkEHDputGRNZ9tiO3nk2
         1zVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796735168; x=1797339968; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A8X/WOgVQT/V5R9k+orSEndAdB5MrpZogvzxVwIbCUM=;
        b=RjZVBf7g84ghjwkL3hPkW1i29gMoXUoXolSkdhaZg1Acvxcs0yhb+UtVx2TQxtVe7i
         6udLqPWdY81qMXeYkdTOXC4KT7/NzSE8lf2YhWv/62hbrBsxYGOebbS9s6SAdF/U4jXm
         KO9z0LFOFD3yCDL7i4X03d0ynYVv9ISqrK7npAOjyslZOrHqod45ijBV8Blg9S7wRuEd
         pWGXM+8d7VlXnLhYmKiUfPpL1/AEoDk0GSwx3Yn/laDMseAs4HyTJg4BnHpETwU2CeKe
         4laaIiYXzG9TWX9+T6TEO9PlBuyyYTqEwThHIYYhqlX+wSIIl5P8Ut6hphDc60LuQzH8
         vBXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735168; x=1797339968;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A8X/WOgVQT/V5R9k+orSEndAdB5MrpZogvzxVwIbCUM=;
        b=qOQiKsEd/ySlFIDzpkUunrcK7OYESal6Kjvlh6jMrHs4dsdfcVZ/ATzzWohCdbwWmY
         /ulWoIeK8/bstg2NTsxwj8pTO4zyO4p6V1satliUTtjxT+77M86+8bFqi/1+nuZnu76F
         pbyFWix1tPvMAnN/MiJ0p1RPMKLowVqe8JPgTjU13pK42oGqwtRSdpAAIwveiO6e3t8U
         f6O9c70kTBqOTrbha2xsfn2uZCJPi8WwankHaX83tNmV2bBroMW3M4ixRbbzX5B2vvNE
         uAdV7aV9Q4u8UWEO183Rh6YpmNEE4W767JhBn6F0c8CbnR0X1fVa3KHAyL4akqB9LbhZ
         l87Q==
X-Forwarded-Encrypted: i=1; AL+hErFUwPdE1ZXE0XQz3aIgCNujby7MjP6i2Eq5boK4gXojGHgdiUxhDqAwfmTo0TZY+4YKvqZBTUE=@vger.kernel.org
X-Gm-Message-State: AB4q+uERzXgJC6VZhtmH/ElmSJk0sPAaT8FYlR3HaorvdppZql19Ej9E
	14HX3tyxB8wkvmRCOnY6Dse4tdwfaOVtkhkZ67iH4uGjPo4DMNsBi0dVimfP3FuxEwqpMbfA3cr
	Gz7kIbNlYuAaLDbtRsPr8b0PRJi8UQe0fqdu1O/BEsg==
X-Gm-Gg: AZFdTZdJ34l8YSUJjIJ8u2y6J4zMo0zl0tuBkIS/h875610/yYrf7/aQRxeGNLqrILq
	u6vvlDqWC2SLvV7TETA+fMZQZi1F2nyAvWhiHb1B8VTQXlX2Vx1jZKTDE2w9TZghuQIBbb0huKc
	A1NPA3RB4t7xBQAuYvfZ6TOkutF8BNYXZPnv2Btag8xCfTG1/b25VfYSkeqKA6Iqx4Z6e53OgvR
	53aNj53eX1nYO2HllxxDear4oD7TufTbZs4gkhkYJSZwpodLJCHV1fX7eTw1HFNOyrou0uHQa5K
	5LiNlcy1Gm/wDHPzG+cZXvx6F2SNkaXrW0Ygfmh1bkfoqc2WQ/VEXUVj7gqpe74/ZB6CAhkUKSL
	laNpjR5qiVxbjqnlcLj10mBGbOlAoZXhLL4PEuPaCydxfiuXyvoe/k661ndZtJBEzoi7zYzc7fn
	BprI2N/nCJWUPPIAs=
X-Received: by 2002:a05:6402:2115:b0:6bb:579a:c506 with SMTP id
 4fb4d7f45d1cf-6bd699e1608mr1983827a12.2.1796735168126; Tue, 08 Dec 2026
 05:06:08 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122015729.2512645-1-penghuang@google.com>
 <cover.1795462673.git.penghuang@google.com> <2b1ef28e12d12a1f894827b951910c1979d54d45.1795462673.git.penghuang@google.com>
 <CAKfTPtAkNzqFbNsw2YKoNCsqzpC0wEs_LTrV0S_TU-FvDPu21g@mail.gmail.com> <20261208113623.GW2668564@noisy.programming.kicks-ass.net>
In-Reply-To: <20261208113623.GW2668564@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 8 Dec 2026 14:05:56 +0100
X-Gm-Features: Aa3M54pxMqi-VatmQMXlzlcGyaamw5K2C5b-ozyYM4hylkZA37Ji3JPhO5RnSr0
Message-ID: <CAKfTPtA2AjcrbKxesBuZaX+iM+k9JnO1efPyxd1m24Y7ACFLnw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] sched_ext, sched/fair: Drain blocked load on scx_switched_all
To: Peter Zijlstra <peterz@infradead.org>
Cc: Peng Huang <penghuang@google.com>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, 
	Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2026 at 12:36, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Tue, Nov 24, 2026 at 02:35:13PM +0100, Vincent Guittot wrote:
> > On Mon, 23 Nov 2026 at 21:13, Peng Huang <penghuang@google.com> wrote:
> > >
> > > Tasks that exit or migrate while sleeping queue their PELT load and
> > > utilization in cfs_rq->removed rather than deducting and propagating
> > > immediately. When scx_enable() switches all fair tasks to sched_ext,
> > > switched_from_fair() only visits cfs_rq chains that still hold live
> > > fair tasks, leaving unvisited leaf cfs_rqs undrained in rq->cfs.avg.
> > >
> > > Once __scx_switched_all is enabled, scheduler_tick() skips
> > > sched_balance_trigger() and fair_sched_class is bypassed, freezing
> > > blocked-load updates. Stale rq->cfs.avg.util_sum can then combine with
> > > active RT/DL util_sum in update_idle_rq_clock_pelt() to exceed divider,
> > > inflating rq->lost_idle_time and stalling rq_clock_pelt().
> > >
> > > Export __sched_balance_update_blocked_averages() and call it on each
> > > CPU in scx_enable()'s per-CPU scx_switched_all() loop so pending
> > > cfs_rq->removed entries and task-group propagations are drained cleanly.
> > >
> > > Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
> > > Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Peng Huang <penghuang@google.com>
> >
> > Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
> >
> > > ---
> > >  kernel/sched/ext/ext.c | 9 ++++-----
> > >  kernel/sched/fair.c    | 7 ++++++-
> > >  kernel/sched/sched.h   | 1 +
> > >  3 files changed, 11 insertions(+), 6 deletions(-)
> > >
> > > diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> > > index 10de6bd865e8..f7c573092e17 100644
> > > --- a/kernel/sched/ext/ext.c
> > > +++ b/kernel/sched/ext/ext.c
> > > @@ -9013,11 +9013,9 @@ static void scx_root_enable_workfn(struct kthread_work *work)
> > >                 static_branch_enable(&__scx_switched_all);
> > >
> > >         /*
> > > -        * Detach the fair_server bandwidth reservation now that the switch
> > > -        * is fully committed. In full mode (!SCX_OPS_SWITCH_PARTIAL) no
> > > -        * task will ever run in the fair class, so give that bandwidth
> > > -        * back to the RT class. The matching ext_server attach already
> > > -        * happened earlier; this only releases bandwidth and cannot fail.
> > > +        * Detach the fair_server bandwidth reservation and drain any
> > > +        * remaining blocked or removed fair load now that the switch is
> > > +        * fully committed and periodic fair blocked-load updates stop.
> > >          *
> > >          * In partial mode keep fair_server attached.
> > >          */
> > > @@ -9028,6 +9026,7 @@ static void scx_root_enable_workfn(struct kthread_work *work)
> > >                         guard(rq_lock_irqsave)(rq);
> > >                         update_rq_clock(rq);
> > >                         dl_server_detach_bw(&rq->fair_server);
> > > +                       __sched_balance_update_blocked_averages(rq);
> > >                 }
> > >         }
> > >
>
> I am a little confused; what guarantees this is called until
> rq->has_blocked_load == 0?

Nothing but rq->has_blocked_load is not used scx_switched_all() case.
This patch wants to make sure that the util_avg of the root cfs_rq is
back to 0. __sched_balance_update_blocked_averages() will iterate all
task groups up to the root and propagate the util_avg == 0

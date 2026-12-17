Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493608;
	b=Vxz8zmK+gKHoNzddFGvQcXnGZ7VD5Fp4Uakm48ZyXL5uKdHApeKzJeuX0GY2uSEtOZe3
	 RTGEjy/BMyr6gUPUHYuXbcxYh8U32KYXkuZ5UODybduW9nj8k1NjU8UsFeNmpbUFikeh2
	 ghu/L8itnQq6Tv1kOv4qzNZVC95Xo7krjkQyPm6WhAItqA1xYw05ddmPYgBCYFC45jngC
	 OtnmTrqSCf00RUUAxn0cFJGK6oe3URe6j3vlpDNs8fJj/gAuk9qTWCKgRpmqI1tvCJHT2
	 BwFG9urtG2NWalvod+EJE8e25HMxMQ6RrkW2xDQkpFNV98PLwa4GvFjVqdetOki+ROw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S6YLgIQEf+u3EhRrFfunVMw2QMu4cIpo/Iq2BjtyHFo=;
	b=cKJiaq5/EijJqdmTOps/GMvBdkLC9KXA/yaC36MFDSY8vHQclQOj05qwk3KM7cgxvg6D
	 ftVD1Feb2WdD9TljUAvfbUbq1cwYvI1p22N8qs1gPHrDZYqIZtAa2jEwperyQFgp5XWrU
	 V/nKJf4Lh4RWAozyNXtao6K2XWC+AabHI4UHEJ9HPiS8eXApRi03znporHJW8Af6Ad8I+
	 bdTvKOYYFth12LPZK//uLB8yuySlhDGdZs5PpZhz9eza+/xBcyEKdGzAw1Cwr8/eGFm7N
	 Va+k1VL2Y8L39QY/w9/vi0DG0bC9ijIiNUWr+C2++WkgLaDqX5KPKlDnAXdJwLPK3Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQWfL0a5;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5D2606A338
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C5D2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQWfL0a5
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so183504a12.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:46:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493608; x=1798098408; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S6YLgIQEf+u3EhRrFfunVMw2QMu4cIpo/Iq2BjtyHFo=;
        b=tQWfL0a5DdLhEALEUwq91iXgQ6wjIQoelXCrBqCMClZ+1LTMdQoD6lv73ilCcTABqX
         nwzdeiwKuaAyrklFX4QvcgkLGHFp3phBlsD9F94+HQ0WPviKkJjbTR2LsO+mEzOUENsD
         niiRswxf8R7hZk4uH6ZtSQYPcZSOSgOgKo6NtX38nAwNi2Kw1oX2VlpHwFdZc8uCiUBN
         dTwcDkrN7JZoJeGak6KwmLm66JGGhYXCEFY/2j9d+VK5M/y0AYVZtIpwfKwefV0cvdSc
         jCO8duuwWO6NRsGZhDcTW3PN+eoEDMBCddzkKyUBHlT6Bw8jUTcS2kgBwTSoD4Y5f1iE
         JsdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493608; x=1798098408;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S6YLgIQEf+u3EhRrFfunVMw2QMu4cIpo/Iq2BjtyHFo=;
        b=cgGstia8a+p1D7XZDyI/97QAAJ5vACIIT8j7SbnnCr9G9G1znlE41saS9xksuX4DKt
         DZH6nJhuikSu1vqfYK4KxarKQ4gVYd3Gj/eiLnkUIKG7t9xVxs+x1KaP40TNPqG9jCi+
         XVkLiYnpVODsxDU1bZ8O4JqsbSkMH2P3rSJ3daqfdZlJG/V5+vU6AW2UiJvXffM3asXf
         gmXVL8V5RGZ1+MLyr3QSNn7b5h4WErNBmalVLWF25tS5Gm0x0xhmrQ20C5xp+c3VcUsz
         V+SIF5k3kt4JwOWTvhc+I5RUikFe7EYy0JgmyYam/m5j73OZ+1v+n7lTy5GhIk65OL3g
         N+lg==
X-Forwarded-Encrypted: i=1; AL+hErG7HOB6RaHFjhbmpiBvRA1Io9bqruNZZwX3811wt45p6cJ1kq1kqNP8b1eKTuhm4/wZc5ZCEPI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+OtSt4ZByo5ncPpJmv7wYYqeLqEOEhRBjgQ9sMqH3U0GqJHnV
	d50Llcn5v5So/9Jy3HC1SgTX4haxKcXK5Aw+JwSrCC3XzXGIvAIEEQkg
X-Gm-Gg: AZFdTZfV9tPvysnlB+Kf1WOfpNtRQFQXIlofYbpiQ+edwDxoxXOzWYWgkjaiRqakUNy
	v2RaVx085MM+tk7ePlFGKc7uWBNo4+lgaH964Yk5vM1T4xTMZJhYca333v1X2SeYN8pdQtWednk
	+1CDOpj5sYzcXDz1723/k79cN6IW+fcRd595EgnRAwM1SFQMrr4Ey5h/985F5zKJVN5YBsBUFl6
	IbVFrhDHpleRWGptUxIVOO9yQZvjqivvV8c1SZvxCICVuq02AFstbWoGY39ikWA09lK+edELjmv
	QjYO0vUZa06PtJJvzKMWewIzEIBFUzJPJzslfks6mGd2omjg1tRMIvD7tmp9zgLDYtkrLCHpmcs
	6TRHF2e0lCQPEKNxf0DKHgmag+PzKGBjy8CbqLvBlxq7ZnP3lJDvYaPaIwRogTzssSVGF2QCnCZ
	kSqAJYxNptLms+cGYQCso38HEyHu+ZfGzgkPk5sAsDEQBgIZ4alY3R2ogwiwxrV1+J0fu4Rf2Nm
	2hpWRkI6XXGgDn2tDOP4ITC/AeCUhHaHoooO6E3IS+8V1lHf/z5uCRevdGlsqxO+GHqFHHFxWXx
	93uP4WEHedc3btHmQgpS6y/+yBWFg/ofR4MFYObOl48TC8wDHmB2z8Zre3JBogXu4/GuYclBwo0
	3kzuzqPmCtiSURhXaCsPFZSCXaqaK
X-Received: by 2002:a17:90b:4d87:b0:3b4:fea3:180 with SMTP id 98e67ed59e1d1-3b96fe34db6mr782746a91.11.1797493607580;
        Wed, 16 Dec 2026 23:46:47 -0800 (PST)
Received: from mi-HP-ProDesk-680-G6-PCI-Microtower-PC.mioffice.cn ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b970a5a0dcsm1829821a91.3.2026.12.16.23.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:46:47 -0800 (PST)
From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
To: Peng Huang <penghuang@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>,
	Tejun Heo <tj@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org,
	sched-ext@lists.linux.dev,
	stable@vger.kernel.org,
	zhidao su <soolaugust@gmail.com>
Subject: Re: [PATCH v4] sched_ext, sched/fair: Flush removed fair load on scx_switched_all
Date: Thu, 17 Dec 2026 15:46:41 +0800
Message-ID: <20261217074640.4124384-2-soolaugust@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209033523.680024-1-penghuang@google.com>
References: <20261209033523.680024-1-penghuang@google.com
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 9, 2026 at 03:35:23AM +0000, Peng Huang wrote:
> Tasks that exited or migrated while sleeping before the switch leave
> their PELT averages in cfs_rq->removed instead of subtracting them
> right away. If a cfs_rq has no live fair tasks left when the switch
> runs, switched_from_fair() never visits it, so those removed entries
> stay in rq->cfs.avg. Once __scx_switched_all is set, sched_tick()

I ported this to a 7.1 tree and traced it with a small probe (QEMU,
single vCPU, CFS_BANDWIDTH, cpu.max=1ms/100ms, scx_simple). The flush
does run once per CPU right after __scx_switched_all is set. But when a
cfs_rq is throttled and has no queued task, tg_throttle_down() takes it
off rq->leaf_cfs_rq_list, and the flush never visits it: I never saw an
update_cfs_rq_load_avg() call for that cfs_rq from the flush (its
pointer stayed untouched from throttle to SCXFLUSH and after).

The other half is harder: I couldn't construct a case where such a
cfs_rq actually holds removed entries. A sleeping task's wake+migration
in my setup didn't call remove_entity_load_avg() on the throttled
cfs_rq, and a throttled task can't run to exit. So I can't show the
stale util_sum itself; what I have is the coverage observation above.

If the intent is to drain removed on empty cfs_rqs before fair stops,
the unthrottle path looks like the place: tg_unthrottle_up() re-adds the
cfs_rq to the leaf list without flushing removed, and after switch_all
nothing will. Or maybe throttled cfs_rqs can't hold removed entries for
a reason I'm missing - would be good to know which one it is.

Would a per-cfs_rq flush in tg_unthrottle_up() be the right shape, or is
there a reason not to?

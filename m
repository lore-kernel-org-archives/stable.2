Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050142;
	b=Q8JhnfqDew2iZLIIkCvAC1MNXuA7i/KqnwG1S1+BN6oJRk+g2QNzH7qpKGULp81fCw99
	 UJi+7S5c+UMBH8IdyEeCgcmZIv6ix5a9j4HCId0/s+miD2oGwNZczmGWGWTfnYAakSiVQ
	 iPzP0rvQ6q5WEspiu45sHLbfV6IR/srHRn0f7gS2n2tbzWX1EKZvvA57s9QPukSvkg3SD
	 VJmjQq90e3ps4W5CwCEkVoHEK6LH21mFP0uToZZ/306x5hWYz1JNXPKpgidvH7B9fJT+k
	 lL7Qo2Cquf3pKH1CevNdpNwr0WmmgXjK9LskXmokbvAwoLpFTNWZVbM+OQThCo+aoMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050142;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5EbtkQ+5O2Izko2Pja3+QAoPQCOmiEmkdY14nHLtzmU=;
	b=fqYMr9aOWDwbq1S5RMk+HeC6CIhtUvHb6pBuMOC817cY/mhV8yytqzd21B+k0OYmP0i0
	 KM9nTMTHlLGLpA/+/huw7uGx1F5dIEnQ+tXOsR3MeXmHqvwYMLwwln4bx2C4j+9Jom9tZ
	 QO1yAo+KgAfkqUNn5S92HE+Ly6xKsTreBS+OxDNEkSLk57dghiuA0gDy8c0+iNcW7sgHu
	 qKtAclfGn/6j8++l9tdev22Fll3suPKurNVgr/nIDzIl+zVd3pxnzIbF/CHkGkrG033kW
	 Qnj3YreDj6pHpVnhU/asH+DT1oN2ow1N6U25/T/uo+/Il2alalthPO7HnkgLPnYoXFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QeHlVCqS;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GCfCBW7N;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 023A0606A329
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 14:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 023A0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QeHlVCqS;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GCfCBW7N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796050141;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5EbtkQ+5O2Izko2Pja3+QAoPQCOmiEmkdY14nHLtzmU=;
	b=QeHlVCqS8QKyea0Z+Mq5iK3dejlVcNa1KFY0VM2L/Wqd3mhXODAWC8XsLXRrl9UehgiyGD
	amZP4lVj63nC3cjGDC5hLNLnZuPqVO71tnd/wE9qgzLdiTzY3e+GstZYv0t6lmQgB73YGa
	ngHevAQJqx3BuDFnRfeNv7MVxBmiGb8=
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com
 [209.85.208.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-677-kvM9uuzNNGW-pbYRkAviPA-1; Mon, 30 Nov 2026 14:48:59 +0000
X-MC-Unique: kvM9uuzNNGW-pbYRkAviPA-1
X-Mimecast-MFC-AGG-ID: kvM9uuzNNGW-pbYRkAviPA_1796050138
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6bab3771146so4999047a12.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796050138; x=1796654938; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5EbtkQ+5O2Izko2Pja3+QAoPQCOmiEmkdY14nHLtzmU=;
        b=GCfCBW7N46TwJMtPlRB/cmzu/YethSLKfjn12VIQbfOal3Dpw+aPBWwhdwS+BiLcSL
         TtynY8qJ1mr60HUuoPJAouw0dgE9nShmcvgMGvSr0xkM0PnGzDr1hvw+xM/jXfeWq7q0
         pHrDJE/vhVcDrbWbR6bIVpovUDgACjoiW7aGZ8seOljRMxrwQjhJgCDWLrRTA/aS1dHK
         EIQhJBj6iyjj77HNGhepW+dic9WMAQqwgogwdSLtmVjF55eYhoWp/tFbNxMrl9MpGP2O
         +vzVMlO1AREBEl6QVHmSFLxYfNQpzwT4mYldOad5nCkMHK9WbyxY4U/1Tisky2GJSHmB
         ULBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050138; x=1796654938;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5EbtkQ+5O2Izko2Pja3+QAoPQCOmiEmkdY14nHLtzmU=;
        b=TW5aRqaxq8SnVeO/vFJFlmBTLoPUJ45MMRY4FcJj9tcTWmzOftEJ7BuFhmtmMXywL2
         jyIOGT0AOm61lzS+tfIrqxtV5dgsMyb4ylvwJm7k9ed6oG3wcz9EIndrRyAItH8J7Iz1
         uX1A2aVgISEC+YAD5NY6jQ6KNy9SU/1iB0ZDCulZdwoHa4juQbM4CBrRhhLoXA7VUaON
         VXY9rCPW/Kg8OGeZJgZURjYHn7T2ZvGYkUPid3XO2DI70Gyc1Wafko1BSen8yeNnov7q
         lu7yL9PzhRHJyacoooHOQ1D9tBYUkbTCL/7l++GIbHQgc76dN1nBBNE/j7Br3efma+zS
         N5cg==
X-Forwarded-Encrypted: i=1; AL+hErFG2KldRaKxPLpxRNeTEVWs15wD5EpMEeF8U3atz+w0W5D0v96/pHYR+ChSvzo5EmQuw6EZaf4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+N3HcTpClUIjXlXonn4vc5S6ArH0nWSGdS2yCKJjtRGW6FUci5
	zQb7O0MvMJpWE/udMG6eaw4xefntw8uSTEtFBjNwDXC3ExRaX1d2s5p7N3KWZjXp3ueQtc9tYPt
	ugiNzapeBnmDY1k2euGu0HgnsZN4t5iwFHXINs1lhSraT2nuiXmgUiFcsqtyscJnWkQF3
X-Gm-Gg: AZFdTZd9ZtK9+IavRR1aZFNxBrrEwzBZhPlPoAjyEdG5uowHMPGcmobsWV041qbwrZz
	m/YLeLfVDxd6+NAWXCKhUDMriehQx3kUehuI7blPtwunGTBthN2qRAaMEnHQmX8DF78oh5O0jFf
	wKTGhSlZa0gFpg2HXsrbeQM6pIH7MzFoKGnX8feIYcsnMIK1HTpC6IGoMWlxZXHLsBVAIqA+6Go
	Nlqsfo+/6QaGysyNU3L7tQhC9v6FPWGNOHF2xDt7K4cmZAgX+VvGJ53xieEEPOyOdN8yUvCd1bC
	3BgwRaYLCNhHldv63m7ePwcKs6VxeEA5+siYFEELa4bGJOjahD+LFWPZ0bSM7yAVDpGp1ZDW3Cv
	nlEzXZpMjSynh9n1EW3KHeBoY0MC7xi1/h9ZBoiFSHyx5a9MCHO6lKdchJMUK7sFJzhgcLwwXEv
	DbLQBj
X-Received: by 2002:aa7:da08:0:b0:6ba:144f:ae49 with SMTP id 4fb4d7f45d1cf-6ba37e8b7cemr18427534a12.27.1796050137755;
        Mon, 30 Nov 2026 06:48:57 -0800 (PST)
X-Received: by 2002:a05:600c:5303:b0:4a2:1a:a11d with SMTP id 5b1f17b1804b1-4bb88785d24mr661892355e9.0.1796050126950;
        Mon, 30 Nov 2026 06:48:46 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.146.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884ab091sm1280351045e9.11.2026.11.30.06.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:46 -0800 (PST)
Date: Mon, 30 Nov 2026 15:48:43 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, will@kernel.org, boqun@kernel.org,
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v12 27/43] sched/deadline: Replenish a throttled task
 boosted while asleep
Message-ID: <aw2MywDTn3-4OkuK@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
 <20a888f86e1cf2d286e5848b10e419c0a5e2a3af.1795771148.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20a888f86e1cf2d286e5848b10e419c0a5e2a3af.1795771148.git.mathieu.desnoyers@efficios.com>

Hello,

On 27/11/26 09:35, Mathieu Desnoyers wrote:

...

> The refill reads the parameters of the donor, from the timer. So this
> relies on two earlier patches. "sched/deadline: Do not replenish a boost
> from cleared parameters" keeps the refill from looping on cleared
> parameters. "rtmutex: Continue the chain walk when a waiter's deadline
> donor changes" keeps the donor pointer from going stale.

I think the second one should rather be "sched/deadline: Hold a
reference on the deadline donor of a boosted task" (23/43)?

What the refill from the timer needs is a donor pointer that points to
valid memory. The chain walk patch keeps the donor up to date in more
cases, but cannot guarantee that (its changelog leaves a stale donor as
a known limit and points to 23 for it). With the reference, a stale
donor is still readable, and if it left the class its cleared
parameters are handled by the first one. A stale but still valid donor
only makes the refill less accurate, as for a boosted task that is
queued today.

The other way around, without 23 this patch adds a reader of a donor
that can be gone, from the timer.

So maybe 23 and this one can go together, ahead of the rest of the
series? If it makes sense, could you please fix the changelog
accordingly?

With that,

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri

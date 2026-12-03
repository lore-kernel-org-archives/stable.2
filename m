Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282875;
	b=dOBki+Iao/Kc72QNzPZQfMBZTn0RYUToNmB/Wl9nrWcor3mHjCjKojSO+SE92Ofq+p8P
	 boHUtkBJ0U90+qPSor04xAwsdAU66BUTWQGuDxuKCOfman+Q8UhEx7DEMIwB2dd4x8M6u
	 dyvPUoI4YcD/xmeTXzPv3fGYuw9QOUtV42mCHZWeVk2mATndcEiV47Od4/G1DgFnwqZIi
	 dLpjsAAsQjq8s/7tgyz0+dqeV8euru29efptZlhqvjUSlOnKWm9PHhlPwxhhvIGcZnzWA
	 OJzudM7grVnBfXinSqAiGc3B+DolE+BaVgzRpoEV9fElgLJzcJnfaRc9GX5yTa7jK1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282875;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mcWdaXfVk/T54NwwQcOCsYFsmbjndwA+gLReKFBYpIA=;
	b=L2exNsNKDMq16/ywLl/qwuzTAhvjRtvii8xslwcFfQTwKmgDrEgZfh0lZmYS1GDpH/Ld
	 LjRnlY8LzlKskTBFVAL2Kgu5t7i10QJWugzQ3c/TIy4saehEkWFXhPiaotSpwmMvO+kAo
	 xhJR6+1XyZa9e7ISccuSRZz6NcGG3N14vrRYmI/zWQYqd7bF2NWaDbosiB/jaFOZZW75Y
	 0XebGurQbXMvSh+fnVYMKFsHhlN9DIU/jNamY7YnBC+IfT/zjaDzdHubuPKQX5qPI1uAm
	 ICnPzDax7QopxtOoV6VNVVnPIR3iBQ/g512W4EY6Gr3+4FOoRhBJS/Lx1LtqH01+h/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WeHaRnpm;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JVkjQNmz;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCA2606A32F
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 07:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CCA2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WeHaRnpm;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JVkjQNmz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796282874;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mcWdaXfVk/T54NwwQcOCsYFsmbjndwA+gLReKFBYpIA=;
	b=WeHaRnpmmEToS+UpJZHriHBFEtfNrm22crUN+Oq/MCWgC+nLDy2/dr7Iazxj03+fYRYS9p
	YUiBqk7eo9acSUgJlZMFpBi9H0qJ2UPkyqlb/qrS432p59BDCinefHPKYefF+8hDcXUGje
	znHM1aRB85xrSj1vpCm2qgnF9/sgBoM=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-107-tswU_H0yMcqkzYeovDM14w-1; Thu, 3 Dec 2026 07:27:52 +0000
X-MC-Unique: tswU_H0yMcqkzYeovDM14w-1
X-Mimecast-MFC-AGG-ID: tswU_H0yMcqkzYeovDM14w_1796282871
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb6bbc025aso107669585e9.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 23:27:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796282871; x=1796887671; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mcWdaXfVk/T54NwwQcOCsYFsmbjndwA+gLReKFBYpIA=;
        b=JVkjQNmznjTojIcqx/igGlc0WynZ417cEgF5S6OYqh8V1H/Ey1ha8wurvAZ/kElNG3
         sS3mnsRs0Yqy9HFS8YpidvIc4ccin+BAl05DUiLXwQtdHz19G97ybP/iV4Wvz93TsJ4t
         oEsn9h6SyIy4CaWxeOD7m4SpbMhW814aOMkZ8OySuc+e7R2zvNHz5mgiob3hbVTyu3U1
         EiCfKQjY2LCqVBpT3imV0enBgW6NGx37D9+rZRyf6/E8GU5+++4V647IutVbGJ5FEbhv
         WwUkKgctTsU7v/2Wm/0zpWdWWgB+7lJirngFuBtXC0FCRDQg2BdGQje+jwhjjcpx6QMd
         UNJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282871; x=1796887671;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mcWdaXfVk/T54NwwQcOCsYFsmbjndwA+gLReKFBYpIA=;
        b=DzNcN+JTeQCc2nOdIVZPTOgAz18DcM4m4P3Nlnxgb9pqN/h/LM72BHQKY4tKbg8i/d
         Z6LDgXBnDsw4oBVWbVNMDXPfVz6S/maM1OBv9Id3D7O7dAC97ttblXDciwERcL8A1I16
         ADFvcXyLjK97cbla6EXmqFslM4vcfWxToJgno7HeRLwZCDuB0Bjm9qllnzvIsq1yPPuA
         ObB66ne5oljBnEWapgWiG/V062VKJXsC+j2Avs9uB0N288YI4oNoJkatOs/VNMGrnuRS
         KAx43M8TGKEHNerfdVG3+gAQ8CziBpt9K+9gSJukRHPJWSyDMMYfMYsjYanlPdA9U76w
         sbtQ==
X-Forwarded-Encrypted: i=1; AL+hErEwvo4whUM7SLxkGphExw6ykO14CEIcce/hL3GhWZwojs0tKl0JuHosJ9Drxz9jR1WsuS2kx9Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0ndKUb4ie0zJ1NtKZl83e7RaqHIX5XzBM1rLsWf2hQCVzqK1D
	TOFNK0cbbGf5mVKf2PrWZPesgMJ4LO1UHkxNCsRrcGX5/Pu42vkkLY03oZNIdnuNQhAAw49t/++
	2BScwmk67d2x45BIyikMbvZcoymC7j9z+TXtdi+KYHUMCXY6Ie8w8YEuULw==
X-Gm-Gg: AZFdTZdDjxBTvapNPIw/CP4UU4EDW8Dq8LxFtZMP6SwfvXnA4LvGgJqcrfgIRzZFNTR
	zTyZXWZ0lhhoP+c8C+D+4RXv9i6XST/aQH5w3WFIsX076vRLqaku4DzWvF52Ewx7MPH7MFH8EWD
	SqK1VYfRVuoJBqrdfoEQdLZCDp4nYtKYpLqr61ii6laNK3baITc4iCRVpVICfT2X+WbCf0DGnL3
	tbGLsW5epRTJL/n0uekO4AsmtIuxw5V8Kbi1wRdb1fsCMzUzY3rC2FAqxnBcqa23BzBJwHM1HER
	iugI/gKVuLurRVaGG2J3kMVKn59J23hvh1lijGgHYAM/ksCtSSS54I7on0EMU+a8utz8OmBHkxV
	P+OwmrS0I8BT2aS97kH7A0Ri8g9+f/P0oYTYTa+uYkKCACfkOtl8cw9PkenhV+DKkkmJRTkcUFZ
	OvyDQ=
X-Received: by 2002:a05:600c:8906:b0:4bb:a60e:a316 with SMTP id 5b1f17b1804b1-4bba60ea355mr428688475e9.12.1796282871136;
        Wed, 02 Dec 2026 23:27:51 -0800 (PST)
X-Received: by 2002:a05:600c:8906:b0:4bb:a60e:a316 with SMTP id 5b1f17b1804b1-4bba60ea355mr428688025e9.12.1796282870739;
        Wed, 02 Dec 2026 23:27:50 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.146.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba6a0d65fsm679589125e9.3.2026.12.02.23.27.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:27:50 -0800 (PST)
Date: Thu, 3 Dec 2026 08:27:47 +0100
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
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v13 05/36] sched/deadline: Keep a departing constrained
 task until its next period
Message-ID: <axEZ88Ol8IJdCGBv@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1796146461.git.mathieu.desnoyers@efficios.com>
 <835511935d961be832cbaf24e902762d1926e611.1796146461.git.mathieu.desnoyers@efficios.com>
 <axAxdNEE1Q2OuxNQ@jlelli-thinkpadt14gen4.remote.csb>
 <9430f4cd-bdb6-4003-98a2-740296aed499@efficios.com>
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
In-Reply-To: <9430f4cd-bdb6-4003-98a2-740296aed499@efficios.com>

On 02/12/26 13:02, Mathieu Desnoyers wrote:

...

> One question. The inactive timer can be armed in one period. Its
> handler can then wait for the rq lock while the task runs a new period.
> If the task leaves the class then, task_non_contending() releases the
> bandwidth at once, as on v7.4-rc2. This is before the 0-lag time of the
> new period. The root domain can then admit another task into that
> bandwidth too early. The task itself keeps its deadline, so it gains no
> runtime. v13 closed this window with the timer restart. Is this window
> fine with you, or should the planned next version close it?

I'd leave it open. It is on v7.4-rc2 already, the rework doesn't make it
wider, and it is hard to hit: nothing holds the rq lock across the
wakeup, the run and the class change, and once the handler spins on
pi_lock/rq lock the queued spinlock lets it in after a few short
sections. The handler's CPU has to stall between __run_hrtimer() marking
the timer running and task_rq_lock(), for about a period of the task (a
preempted vCPU?).

Maybe we can list it as a known limit or corner case.

Thanks for picking up the two fixes and the bail as separate patches,
and for the new test case. I'll look at the reworked version when it's
out (but, again, it might take a while as, after today, I will only be
back for a week on the 14th before disappearing again until new year :).

Thanks,
Juri

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047950;
	b=dbc7HbJxknAtpMM7gSNYyrhGj+KPeYyQERsEtcBTjGtOB/HwjLBxPXmYHGVmzpClfHGB
	 Xhm3SOEYNZwo/6yhqbNVKESWDBmpMgpyqilk00yeqRqNXTV03dETdqNNe2hrtcbm/jbbo
	 5PqulwBSLzLpLQdZdUSlJWC6TMBgHe/AbRNI4/9aTigzsgKEMaVj+6Rkh/UaRF32CNucs
	 4cD2VeeHaYI0n5SBzcvkd68JhaI9dIpmWnhxv+6s3dq/4AarIQ9hIFrlYeW25JbjYhA3W
	 /55Ha2QEFbme2sZPJpJwDRhMJZ0kQE2F6J0ZPSvI1hq9YHtqeV7S7e4cUTamnlu/K+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=A8kaaLF3LbRoc4EYNSmMHmu1512JRet03500xbuEAl4=;
	b=WmArra/IfinIWeWKc3Y7aDg35+z0W0ZRsHWiYdIUhYOpHE65xgZK7TBfrcsEeET3DMeO
	 CDa/MfupXMpo4FZjKYaTw6xURdWNnchDt+dZKvF97qlDcaduYlzSmkO1OaLbncLKAB+0y
	 RdhEQtTwKHXtt9QXqmsXN+Lw2fXKAaUNam5I9WSaO6LPOUfDMUlFDDoHG8kW34JOHLWeM
	 76F44A1lYjhKHEnUO3tDFVnZ0lAyq7RVQO7XmLFcbbRJguF8B9N+fMgk9hF0ur+xNcmSg
	 y6LTiNqB/wrn4QS5QsEmxaE6/9bJSRxwKNL9pBMiQVi/yhgwCJBkH8UfbXwJaU9VSXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ree2+JV7;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52039606A32A
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 14:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52039606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ree2+JV7
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so95020955e9.2
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796047948; x=1796652748; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A8kaaLF3LbRoc4EYNSmMHmu1512JRet03500xbuEAl4=;
        b=ree2+JV7B9dL0hA0/YjwsMQkJjXTTIbwRfD65rEkLDZjqgr6fUv02BVmc3zWsrNlt+
         iTzz5AbhRSJVC73+Ix4fIwB7iaNT2baJNMlE+d/XlmoA8288kt7PSAeKEzFnUvYSIirv
         5psP6mCQxaepHkH/9K0jpsqx0S9hKwKnEBEUbhQZHu55damfXV64YrvxwfzVHSW5Lqve
         abD2PZ67meqYOWUAp0d8FZwwHY3j6SoDbECcZgR2dCaSlOaFI9+OiH80ARjyCu/FEXm6
         tyT6GkYLgKffJa6inRfc7NZYAyvz0G63lgi7cUpBQyPtvlZqgejXJXVTNZnQ0sWaVfrO
         NruA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047948; x=1796652748;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A8kaaLF3LbRoc4EYNSmMHmu1512JRet03500xbuEAl4=;
        b=W4oN10tcNGHaKVlLjtndXu704/beJQBiZ0+dNGaYNJexBPTaZtxQ3VPti90pSnDF78
         QazvkfDBSJECtDdnj+cr2QjswO7Xkly/DwkUuKsBK5lYUxIAeh//Difqb7dRh8VUiq2D
         HCgG5S4DPjE/bs4aUvynkvej7KEWV/5r5oPJcFfqFGKL9NHMiz2G/42IUHWNHuXs8sva
         7ZnzIRIWarC0ooEMTFLsjGVUDa1cuH4TdtiviMwligg5r7GYny1JH5SJP2Rz2b+dYYTg
         g2WIWE+fqPSaYJqI1CnxHAZNZeaByXy7RsWGGvOdlgGKKgf7sm0s4vhAx0XyhZ0x540H
         v2Vg==
X-Forwarded-Encrypted: i=1; AL+hErFX85Y2EV3oXyxSIUDuI733xASCuVfiu1kknJNSGylUnXvkCeiAWlikAD8W+x+uw81+URRYGwU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/d2/ZeWMw53jDSZxpRgkJvqOfzdIJQ1y/XUeH4X75A3w7U7peh
	/eWBQA/E9J/FCAtf/q6fZcFEUZ7Mxbieo8lxsUD3eWJe4hxOCgyx2aGr
X-Gm-Gg: AZFdTZcsd8tGRPrmfi7NxnQ+BogF/bi6bSXraKDOJX62zUwbj+7fIfLV66PWh/2eiAh
	VbTBfoLqB152k6MB/fAsTkhrVmTq3McFPfqwbCBpkO5zXIfNId38ocvwT1g83gXM96V0nCDgF9n
	wq+tpGuSceLztHi5HHZfRXsLZtGx8QGE+icssb9XlvGQeZSs1XiHHn/QlzmlWSq4ve34E4+b+nC
	01RNa8oRC5Zpb9YGkxLOc/Q0f+EAUJKVXO7wYCQMfLGVYaBvQaBi2xmluqaqi6e2V2oxBVat/Dx
	34Ibs3Ux0NH+Yb/j8EnzKjzbPaUZnwqh2NHgapToSX4oGOHcZwjgv/KAO0+gE0ck1lZyNpmmZXV
	jRz7vMs82cm4A3nwPzIA3lza39z/qIIGGO3+vF/a8zb7QRdOQSwdAbGcdfSW4jUE3fIpaMc2MV+
	eRVMi0CZOxDyzIet8f1QBumqTPE3qcm9q4hvlWjO5Ap7ZnwMzjhBAbZujIHVv4AgqspNsfNHh/y
	cRMsSAmTrnuHPrbboz8sZRBqykD3sjpToGBe5FK1IsKokeKi3FXU3Gtz3QDj5tNpqubl9AU+0UP
	tPxMPejW90/VOj6NHEPDGYfTZX+ivhO/Jj4yYaU6JrOSKTTOKDE38gsFWSW9CMAgHA==
X-Received: by 2002:a05:600c:34c9:b0:4a3:5d64:df91 with SMTP id 5b1f17b1804b1-4bb88810d28mr743644175e9.18.1796047947488;
        Mon, 30 Nov 2026 06:12:27 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm259499355e9.0.2026.11.30.06.12.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:12:27 -0800 (PST)
Date: Mon, 30 Nov 2026 14:12:25 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: juri.lelli@redhat.com, peterz@infradead.org, mingo@redhat.com,
 vincent.guittot@linaro.org, tglx@kernel.org, will@kernel.org,
 boqun@kernel.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, luca.abeni@santannapisa.it,
 tommaso.cucinotta@gmail.com, mathieu.poirier@linaro.org,
 longman@redhat.com, ridong.chen@linux.dev, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, shuah@kernel.org,
 bigeasy@linutronix.de, clrkwllms@kernel.org, parri.andrea@gmail.com,
 m.szyprowski@samsung.com, kayracizmeci@gmail.com, weihengqiuu@gmail.com,
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 stable@vger.kernel.org
Subject: Re: [PATCH v12 20/43] sched/deadline: Do not truncate a bandwidth
 to 32 bits in __dl_add/sub()
Message-ID: <20261130141225.1e78e5f2@pumpkin>
In-Reply-To: <3300daac81b2483e451bca006dfaa2da5b21fced.1795771148.git.mathieu.desnoyers@efficios.com>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
	<3300daac81b2483e451bca006dfaa2da5b21fced.1795771148.git.mathieu.desnoyers@efficios.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 27 Nov 2026 09:35:47 -0500
Mathieu Desnoyers <mathieu.desnoyers@efficios.com> wrote:

> __dl_add() and __dl_sub() spread a change of total_bw over the extra_bw
> of the active CPUs of the root domain. Commit daec57983670
> ("sched/deadline: Reclaim bandwidth not used by dl tasks") added this,
> for the bandwidth of one task. That is at most 1 << 20, the bandwidth
> of one CPU.
> 
> But cpuset_can_attach() reserves the sum of the bandwidths of all the
> deadline tasks it moves, with dl_bw_alloc(). __dl_add() and __dl_sub()
> cast the bandwidth to s32 before the division. Past S32_MAX, more than
> 2048 CPUs of deadline bandwidth, the cast flips its sign. The extra_bw
> of each CPU then moves the wrong way. GRUB lets reclaiming tasks run
> more than the free bandwidth, or less. This was found by reading. It
> needs a machine with more than 2048 CPUs, so no case tests it.
> 
> Fix this by dividing on 64 bits, with div_u64().
> 
> The Sashiko AI review of the first series found this.
> 
> Fixes: daec57983670 ("sched/deadline: Reclaim bandwidth not used by dl tasks")
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: stable@vger.kernel.org
> ---
>  kernel/sched/deadline.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 3f02d150e15d..7a6057326611 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
> @@ -205,7 +205,7 @@ void __dl_sub(struct dl_bw *dl_b, u64 tsk_bw, int cpus)
>  {
>  	dl_b->total_bw -= tsk_bw;
>  	if (cpus)
> -		__dl_update(dl_b, (s32)tsk_bw / cpus);
> +		__dl_update(dl_b, div_u64(tsk_bw, cpus));

It looks like the casts were added to avoid an expensive 64bit divide.
So I'm not at all sure it is sensible to remove them.
Changing to (u32) is enough to stop the sign being flipped and requires
4096 CPU before there is any overflow.

The code seems to have loops across all the cpu - so I'm not sure how
well it actually scales for large systems.

I'm also not sure of the locking for the 'rq->dl_extra_bw += bw' in
__dl_update().

If this code runs every time a deadline process suspends it could
get very expensive even without the divide.

David 

>  }
>  
>  static inline
> @@ -213,7 +213,7 @@ void __dl_add(struct dl_bw *dl_b, u64 tsk_bw, int cpus)
>  {
>  	dl_b->total_bw += tsk_bw;
>  	if (cpus)
> -		__dl_update(dl_b, -((s32)tsk_bw / cpus));
> +		__dl_update(dl_b, -(s64)div_u64(tsk_bw, cpus));
>  }
>  
>  static inline bool


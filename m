Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152608;
	b=344xN0SgtYDTaGyzTo/ZZBLwTgDE6H6WjsSqCWUfb9l/WGs9WCNiB1z0RljSXijCVW0r
	 h2An4m88KULXaSIFprsX4r0o6GMzX06INfxngA6Wha4rjoWLxWUUFGnipgTcCSQiCG3yA
	 9sx85Xxx6ScZbzwR80xs/KnbQD1M0oDjVjt92kJepCLPeUqhMkbkk7PFdIjfNyM0OQW1a
	 Uae08ubS62zyNa8i3liQmLk3pKcOuQAq/2wjdyzYp0xR9Yk/3ySUmueaz1iSe40tbzzeG
	 ewWD03jeGpYc0HlHMZ2HcMOB964F67aWZBeFyZ7kSWXxrzsTbuXDh1Lb+vFCxm8bLiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Xop86271L6f6x0BuHjSu/AnCAZqzghvAEkP9y+6lTAY=;
	b=Q64qwrw8F/F/hkFO3gDJT6+JYrmIqxwvW+kM4laQ/UXofwrJOlz2gaXr3NSa0ukGt0A7
	 16VvA0Hql/GHpvP3i/LnrNvQwCoZRo2+slrND0//xLNn27LmvvLVQ0VEllVl2M4FDwbY2
	 l/RvVfJoHLZN8/nQCKsC0RLUSc1JLM1m59ULlM61x6/lpFlLkO1HOJ6HpzrqPiTVp7ErM
	 /xp4dJpHIoab6EekTNHC5OM/0WSxG4952YSj3JlR3UO65FcE5zLXHg/6PqvCb3QgBSRGO
	 ZSy0mSGJXfIt5XvsrDzuqNRnUbrUqqD8ON2pglEMJmfN12EfBaa1BnQJA+yOGACb+Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wk4SMRLO;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA6A606A322
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 19:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA6A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wk4SMRLO
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48df3912dd2so878490f8f.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 11:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152607; x=1796757407; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xop86271L6f6x0BuHjSu/AnCAZqzghvAEkP9y+6lTAY=;
        b=wk4SMRLOSUbXzZlwrMo/w+XKAgvJuPm1h0qRZq0e9Vu+LYpKTOhpHFX4ouPrefxijk
         8Ogo3z5utQ5OjHqFL44kzTTSw7llVWyMM2u+0c13mjYhtuynJ2HYkn6oUVaKvBlPYzXf
         j9HiffKO4ms8L62JSkFr6+hfaoSmycoaS9vb2+dPDrxplbIePEFLO/XQrvt99+jschGY
         GkvAGud5Vql8uoGjFEuVoBOLp/5hJfdUMnp+q6xthud/C485i3LT50ACelRshx2b/mco
         k+InPAiSkpc9eBdojm+sTEvg1rocWNDP02i7BpbNt8QBIy6fARlrkQBJbm6AKSNeFTqt
         Oy/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152607; x=1796757407;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xop86271L6f6x0BuHjSu/AnCAZqzghvAEkP9y+6lTAY=;
        b=ZChOUIe5aL6PLHH0rwznS6DUXiANLaQeMN4W6zKSzHweuQ0uG8oyDHwIlbfhC69jqU
         TcdMEKdMwFejsj0BsbhEAXGO6N4kTSyxgLmYyOeNhynh191YikcgDeGzlYqqLnFNrjJ/
         2TXjfgSLLhMV6NtmkgS88q4Z68tZeuLeoZlFYpDgBq3uTmVIUlPQPefRHvfwPwfeFzMN
         0ItdBIPNqxMV0yw01dUe34yJ7ngsdxcMd1li8DL1lid8UvOkWcb9lhQc9FT5eqL6Xw1s
         YBG8MEQ8gUejCxIodt6ruG3yzCRwMyRI8CRC1OEeDDiQmWCdO0J52BD8Q23d9AiEd03c
         2/sw==
X-Forwarded-Encrypted: i=1; AL+hErHWnjqKDABIE3PZNVfY+UbG7WTW1Xv0hvOJVmXtE3c5n8Pn0vBIRzh4Fjhpwpc+QkVghLExYnc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yh5Z728Dmib4AqNnipv5lLExSyfxHuhrjypcqzZlFyw0MhRPo
	9Kq1QQl4ZZYQstTbJIG9E2gILb7vZpa1r0YFxTaRtkVPj7IBiXCWetp0
X-Gm-Gg: AZFdTZcVv9gZiviuFvwNqFZ1FFeAW7dzN8LJ+Du0nPw1TVfRcMpuyrub3OcDbnCm3Dl
	7k3KPfnL8W/Y+CNVExEzopTbphGiAr1/cHc5CbNOPfjDSQ3tyjw+H/ni4b99OLjRD5v5cYp20wY
	vTR6K+os/gJXGhkdRB78aL5lAYFnalTphZ3KjshvOYX8GXXOR1RksAyLpxUQdvmY1bkskh3U5Ds
	5r70CY17EmrY0TpALwf45+C7AumxeMT2/IWI2llHkDpegFS2fBZfbQwwUnY7hd4o9STb1Xz7jtq
	Rc0oPKiAAwL+pM8BiNNGW1OppYNpwQJ+o20GfjhnuBh79zlgbu4j2wRwW5SshgD7ccyT93BPZU4
	JRvsfiabhvCNTpCQlDucziGGHQ7E0OSdlvY+y0I2Rr2PxMv3d09QVMmiw6wP1Qt9m9mptyXoro0
	YNNYvmmPl3uiLFz7VTSW8h4j7SZAbu0aErK0q+ff7r2K6bIETgxR2zU+kaVj1HqaxKS0veAwEA5
	R8wPYPFuSBdKSUpKllxsCIViKVl9vEQw2alwNZGZ8ahmO+56MIVlxT4W0NEf80GqerpyS0VUVRi
	h/IneQmyza1YTUcCUpUx0LoepfmW+jIuAY0+dpldBTApDAAf6cLkWcU=
X-Received: by 2002:a05:6000:4812:b0:4a6:bc53:2472 with SMTP id ffacd0b85a97d-4abb3b41cf6mr71558896f8f.5.1796152606310;
        Tue, 01 Dec 2026 11:16:46 -0800 (PST)
Received: from scheduler.schedules ([85.100.65.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3c4dsm61112722f8f.46.2026.12.01.11.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:16:45 -0800 (PST)
Date: Tue, 1 Dec 2026 22:16:42 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Tim Douglas <me@timdoug.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] sched/fair: Fix removal of load and runnable sums on
 32-bit
Message-ID: <aw8LmNqVCR5tb0aG@scheduler.schedules>
References: <20261201164320.96708-1-me@timdoug.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261201164320.96708-1-me@timdoug.com>

On Tue, Dec 01, 2026 at 11:43:20AM -0500, Tim Douglas wrote:
> Since commit 089d84203ad4 ("sched/fair: Fold the sched_avg update"),
> update_cfs_rq_load_avg() drains cfs_rq->removed with -r*divider as the
> sum delta, where r is an unsigned long. On 32-bit, the product is a
> 32-bit unsigned value, which add_positive() zero-extends to the s64
> delta for load_sum and runnable_sum. For 0 < r*divider < 2^32, the
> resulting delta is 2^32 too large. (The u32 util_sum update is
> unaffected.)

Ah. I hate this stuff :/. It requires a lot of blank staring to the
screen...

> 
> For runnable_sum, that excess corresponds to about 90000 units of
> runnable_avg before decay, which saturates cpu_util_cfs_boost() and
> causes schedutil to select the highest CPU frequency on a mostly idle
> system. Seen on an Allwinner R16 (Cortex-A7) with runnable_avg up to
> 342000 and at most three runnable tasks. With the fix, the highest
> runnable_avg in 73000 samples under the same workload was 1828, and
> schedutil scaled with load as expected.
> 
> Make r an s64 so that the delta is computed in 64 bits.
> 
> Fixes: 089d84203ad4 ("sched/fair: Fold the sched_avg update")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tim Douglas <me@timdoug.com>
> ---
>  kernel/sched/fair.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 8a55571b9..74d4f9ced 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -5814,7 +5814,7 @@ update_cfs_rq_load_avg(u64 now, struct cfs_rq *cfs_rq)
>  	int decayed = 0;
>  
>  	if (cfs_rq->removed.nr) {
> -		unsigned long r;
> +		s64 r;
>  		u32 divider = get_pelt_divider(&cfs_rq->avg);
>  
>  		raw_spin_lock(&cfs_rq->removed.lock);
> -- 
> 2.56.1
> 

Sweet.

So the problem is that r is a unsigned long (u32) number that we try to
do: x + (-r). But x is 64 bits, so normally if r was 64 bits too, (-r)
would be just correct. But if r is bigger than 0 and we are on 32 bits,
things go like wrong-wrong-bam-boom-quiet.

Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>

(I'm holding myself from making more jokes, I think drinking 3 shots of
espresso in a span of 1 hour makes me want to make more jokes.)


Cheers!


Kayra

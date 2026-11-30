Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057233;
	b=A5iQe32JCgXVJTeF9XQivVcfYhbW2PfvDwD6kR0RWBiJZQGUiLBTODPfubnFLuisdQ5M
	 VgfN9s8Fmmeqd7epqyLro5djCf7X82QrCNcuSrShnCl4rvxMLkgjEKCw1SHLkFecJOxLn
	 HTp3DkbE8P3PZdpij88r2iCbVy4I6JGcZSYN0/mAgJXwYagWwUX9P4EsvlmplE3Fy4uVi
	 ritpeFZUUWIkq+yrqQrmtbGcY3vlj9psWn21doWwmYB4GVzayxX0JZBinNcINGykjqTIv
	 8LcCXbiAGYuEMapmAKmsSqPEhnR9grdKLnoH7ySQnyQnqpZS822EMOCJRNDG54p7xxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057233;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=R9N9YnOZFX984/dyxCOxd80P6hbJbsbMPxRdBzLvUdk=;
	b=WLZO7hABDz/+tJPcgrh6pZUf3TTqpGNNOjAWI16EWEHhSIpZHxGUwMzzkiAhUDrs4mmG
	 Nn7jQW18SAgX31qmSR4xb1s0uFDpzxdJ1RJCXl8XPI151cblmg5fNeHw8VxO17pX6NrBk
	 1e4V5r07FmxjGxHXCKWtWwQeoBxfGwEwr3tTrV5DxJMt94Zl31RPp3zdO9p/XSNqeExjR
	 i8mdLW2UN8YkvGU7K8M/D3jOnGvLfH0aXprcE92WST24Bv0GiuaP4QNcxnykEF1RRKBAk
	 U4sWd03fvjl9YgJFw0aQmN/zr0X31JDm+WI5sUGrsJ6EBQ7vTKyxXgwZ4vJNqiVfI8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mbcx7ZAI;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Oo4syQQj;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A647D606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A647D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mbcx7ZAI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Oo4syQQj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796057231;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=R9N9YnOZFX984/dyxCOxd80P6hbJbsbMPxRdBzLvUdk=;
	b=Mbcx7ZAI5UMxqhFRxyMkRVaa8UtYZjfR8HWMhgQ1xS/aEEbZyFCh+ZbOepxqyJ9BNBcOI2
	jIgvrDR2t2HTvFEKsJKwtJW3MWW2ou/qAQp96idx8L8DKChgHFeXj4dF+3jzu5B/vpClZd
	mkG6wie1PMTKLgSkrae2w2NG08kTenI=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-473-gJTg8bNwPguXusaLS08KWg-1; Mon, 30 Nov 2026 16:47:10 +0000
X-MC-Unique: gJTg8bNwPguXusaLS08KWg-1
X-Mimecast-MFC-AGG-ID: gJTg8bNwPguXusaLS08KWg_1796057229
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb6517ed8bso15794415e9.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796057229; x=1796662029; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R9N9YnOZFX984/dyxCOxd80P6hbJbsbMPxRdBzLvUdk=;
        b=Oo4syQQjpXz0qYSgsiA3RljGPCZiTjjJTtGYkqzSssr3d/M3hsXrxL9SsghBY7wkS3
         M8xX/VoS2nJtWTfWpFE65A21SLYAEMMEno/FJjmoH5aNjpsnorfZdZ5a/zTJlQEf8VcA
         397JSzfMxCRmdfVCW97wPQB6s2f8mnYm03iJyUrqb5eUnFmnI4Yt4SsIRWPQ1wmvx1ma
         vR9Sh3zb7McauXDaZdlshAE15z0QbM3AtF9rNp5C1tzFOso5XkAkSlGxdS4p0ufj33ji
         QUXIvT2tjN7RzskG5zj3RAFBwDTRn0FyUgmc3YkjUSOa9BuEy2col6HIVLI37oz4v0f/
         9kCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057229; x=1796662029;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R9N9YnOZFX984/dyxCOxd80P6hbJbsbMPxRdBzLvUdk=;
        b=zv7qKzdBEWs1dnLbMTh1cj/CPnyXW+zZpsj8Z+cHtzMRd824WODgOyrdJZ3vYw1DTW
         wRFqyMXyJzXUR9QZo3K7zMqeWSodnrNQqkG81jkH26pMQ56rxM4YyvWt7TktiXgtoLxv
         YhF1OMbvTxhQMeCV9Krs7h2mcKAbuuxd6FNmZts0T38MOtqjE2lweYK3TJBAfM2gtzCt
         jJstoE9cvgRyXYE7NAy6oHWddyKfkbxQVnOdFCAJgeOegL3C0I3UZxniWBHtFNDsMEDg
         Tu6OOmUr4ZXDLEWY8ZOG+mRhH2xkgKshETV1azFwWnveoZbByIBoDPpPpXvT8xUQonVR
         j2dw==
X-Forwarded-Encrypted: i=1; AL+hErH8yChj31g582ao9dQ+6Q82Az+wLNn+peUP3bFLO7KGX1OXdkuX0J8XMmEdQlBsM579Iw/U9ow=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xN76Yx4NYd6zvH1YHN9yufP0poxg4A3viqTotlbNHcQEfx4pq
	AigBRdYl3IUQ5rtNG9jM2IEiVzANSCm4qc56y8+29m6DFnktHdW/eIkFLym5J5LdEPVW2221KaS
	i7WW1PjYv/oUlJy9e3SzZqMvE6vm3eca5EalzzhexeKEmDd0WiG+F/gRo1g==
X-Gm-Gg: AZFdTZcYs0S1ZsO3y8myDk1XYzdti9g9mXJo4dlA7/fKfdyX8sJAmWVcrkxq7YFeNu7
	4hgKmiNRm7ynU28WHsdb137zaAKMTnk43CbKSABm5eZs6g3W69HXLgKLuf1E+EJ1CwrfGIrT0I/
	spu33MH1v//Dso9ty7vUKGXxYi6tXBNZtZtenB8RftFaXXft6/0etanVCr+kVY5SZjczQWaf/eT
	bsB0j7c5+cy47A7C6KUAKfa2zEscS8RdSwJ82GIh/WyztOYa6dMkX8GBmiM5TxIAOQCm+7slzNY
	Jc+SjPzvYRV5q6WWVYyeNI+phMD1IPFNN0+L98Rnms2/Kg7Koqoh8dZSbwD4o2valM1KgckLMxl
	wWw2lCm5HrFT0RUOGKgT22EfWdYK+E6Cc0NkvqfTi3eH4udgIoVAwPVdmcDHA0iGTFMPJk+vC0k
	BDtAs5
X-Received: by 2002:a05:600c:870b:b0:4bb:c3b3:13c3 with SMTP id 5b1f17b1804b1-4bbc3b31449mr84436375e9.32.1796057228831;
        Mon, 30 Nov 2026 08:47:08 -0800 (PST)
X-Received: by 2002:a05:600c:870b:b0:4bb:c3b3:13c3 with SMTP id 5b1f17b1804b1-4bbc3b31449mr84435985e9.32.1796057228439;
        Mon, 30 Nov 2026 08:47:08 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.146.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm802328665e9.2.2026.11.30.08.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:47:07 -0800 (PST)
Date: Mon, 30 Nov 2026 17:47:05 +0100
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
Subject: Re: [PATCH v12 25/43] sched/deadline: Count the 0-lag time from the
 next period
Message-ID: <aw2oiW0VDlbUiq7N@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
 <6d4923bb2cc2d45c2b06e81a9246a77bb9c60cab.1795771148.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <6d4923bb2cc2d45c2b06e81a9246a77bb9c60cab.1795771148.git.mathieu.desnoyers@efficios.com>

Hello,

On 27/11/26 09:35, Mathieu Desnoyers wrote:

...

> Fix this by counting the 0-lag time from the next period, with
> dl_next_period(). Update the formula in
> Documentation/scheduler/sched-deadline.rst too.

...

> @@ -1756,7 +1764,7 @@ static inline void dl_check_constrained_dl(struct sched_dl_entity *dl_se)
>  {
>  	struct rq *rq = rq_of_dl_se(dl_se);
>  
> -	if (dl_time_before(dl_se->deadline, rq_clock(rq)) &&
> +	if (dl_se->deadline && dl_time_before(dl_se->deadline, rq_clock(rq)) &&
>  	    dl_time_before(rq_clock(rq), dl_next_period(dl_se))) {
>  		if (unlikely(is_dl_boosted(dl_se) || !start_dl_timer(dl_se)))
>  			return;

Nit: the patch also makes dl_check_constrained_dl() skip a task with no
period yet (deadline of 0), which could otherwise be taken for one in
its constrained gap right after boot. That isn't obvious from the code,
so maybe a comment before the check, something like

	/*
	 * A deadline of 0 means the task has no period yet: this enqueue
	 * starts one. Skip it, or the check below would see a deadline in
	 * the past and, while rq_clock is still below dl_period (right
	 * after boot), throttle the task until a next period computed
	 * from that 0.
	 */

and a sentence in the changelog?

Apart from that, this fix maybe should go at the top of the series so
that it can be picked up more easily?

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri

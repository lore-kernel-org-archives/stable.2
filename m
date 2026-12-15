Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350151;
	b=sO5YcPCaXZIzzqO7PsPbGS7DIlPWwAtxvjj3E/4OtC5pswOd3XvfrSLbxOpfslBDZnnM
	 6sT5iNK+hwmsajV5a0I6KGiMJZdSA+055yesxQY4gAAXBPkZoYDz8yYp4huFMh+mNjEwT
	 y/w2Tpbx8UG3crdXCFiC3Z0eMj0dMiVsOmly4DuWOXQpCoLsIPcoXv0cBYNL6Rx7hMdZz
	 ohvH9przOmJjEqCrXwG3pDYNIrQuqTFVmCWUawQMRZyt3MFYlhOh3dVzsLd6ERRzNCO9K
	 Fj4cMmTygwGsbq2/U5/s6x5rjoGmicAkpcw0qlyKYx0Bt/420hi0ZTyi3YWPa+kZQ5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350151;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=yu/ML+ikq2ovRR2BabRiex64rbobJN3a/Yji77DMPts=;
	b=G7WzctNSTq/CjA+536dbRZES9smIPkn7fjZKPJFX2d3K2dxt6Yo9Lk5CFmu6gmzPwL4a
	 XNezqm7GEQsAcbglEerFEiOmg11lazDl+L1foAvy36Wy4CjRSbrIRquPl/IoCVq6IQNo0
	 9lAkuqSuDs7ho+/UjUtOGK5QoYUOeHNbB3LK2grFZP6C1xsYH70msKLfc05ZJa6wP7I+A
	 61BsnZ0fLG2495mU4a5l6OUJFnMlD1f1IIyca784StkCYf5fyqXx0GCowZGhITUBeP5+K
	 p4jLcLyaLNAQh4zywR/w9OXU2dNUcihE3A3hULTwOUcFlJBtxxm8Bj5IuHjnkmL05RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="m1b/tm07";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=aTTR9eYE;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E95E606A31D;
	Tue, 15 Dec 2026 15:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E95E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=m1b/tm07;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=aTTR9eYE
Date: Tue, 15 Dec 2026 16:55:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797350148;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yu/ML+ikq2ovRR2BabRiex64rbobJN3a/Yji77DMPts=;
	b=m1b/tm07noC1k0t0Aq1BpyIPKWLLTA8bEFuFGs2Dd0cb9kGhAtw04cPs8WoNOJWtyxNgnq
	s73sh1mdQUMiii4ij9rC30jguAfAfPWCEPLTrMg/4eXelx1PdVxrPHqZRz1qW4hx0JuTM5
	3u5ZpCO/MRG5NWblRsRLGF+MLumglkZZQ57j03LWTxWU95hjDDCDmHAPEP2SCDladAz7L4
	4pt01biGsvbeB9fSRbnpRCMy7hCwQKQWkB87pBgPPKB2X2UPghuKds2eZBwZ4XyTBZ4l7t
	LGhk0iT7gpLcKKNkpJ5WN8A2zprnl+dk9SO3ruhlUJQxX/w3ydSaiCEV/69Rdg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797350148;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yu/ML+ikq2ovRR2BabRiex64rbobJN3a/Yji77DMPts=;
	b=aTTR9eYEdVjQtt9Ow0aF5mno/J1KQxr1NEugKIDQpBNbU2FIBolC7rvHs/bUUdQHhs804D
	olCajtBvTwLzvDCA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, tglx@kernel.org, mingo@redhat.com,
	will@kernel.org, boqun@kernel.org, longman@redhat.com,
	rostedt@goodmis.org, clrkwllms@kernel.org, dvhart@infradead.org,
	dave@stgolabs.net, andrealmeid@igalia.com, shuah@kernel.org,
	juri.lelli@redhat.com, linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 4/8] locking/rtmutex: Do not stop the chain walk at an
 owner whose top waiter changed
Message-ID: <20261215155546.yHxHp2Vi@linutronix.de>
References: <20261209165638.570115-1-mathieu.desnoyers@efficios.com>
 <20261209165638.570115-5-mathieu.desnoyers@efficios.com>
 <20261210182550.HZ-V5c4C@linutronix.de>
 <6859a50f-a66b-444c-9d3b-5c534ecb8889@efficios.com>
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
In-Reply-To: <6859a50f-a66b-444c-9d3b-5c534ecb8889@efficios.com>

On 2026-12-11 08:59:19 [-0500], Mathieu Desnoyers wrote:
> The next version will add this case as top_waiter_moves_timeout. It
> fails without this patch and passes with it, with and without
> PREEMPT_RT. The changelog of this patch will also say that a timeout
> can hit the check.

I *think* signal/ timeout cancellation is more likely in real world than
priority change but overall rare. I'm not trying to downgrade it, just
why impressed that nobody run into this :)

> > The important part is that the priority of O and M should drop to 20.
> >
> >> the priority of Z, 20, and stops at M. O keeps running at 50 until it
> >> releases L2.
> >
> > So why does it stop at M?
> > It stops because it is no longer the highest one in the chain and as
> > such it makes no sense to traverse further as it would make no change
> > _or_ did not make change which would have to be reverted now. Therefore
> > it makes no sense to continue and this is considered an optimisation. In
> > this case however the priority changed and therefore we are no longer
> > highest one.
> > Is this the only case that causes this? I'm wondering if adding and
> > removing is not effected by this, couldn't we just make the whole walk
> > in this priority-change case and on every boost?
> 
> Yes, it is an optimisation. 67792e2cabad gives its reason: once the
> waiter is not the top pi waiter, "there is no change at all". That
> holds when the walk raises a priority. The top pi waiter of the owner
> then has at least the same priority. It does not hold when the walk
> lowers a priority. The new top pi waiter of the owner can then be on
> another lock, like Z on L1, and the priority of the owner drops.
> 
> So adding a waiter is not affected, because it only raises priorities.
> A priority change and a removal are.
> 
> The patch removes the check for all walks. The next check still stops
> the walk when the waiter of the owner on the next lock already has the
> priority of the owner. Where the old check was right, the priority of
> the owner did not change, so the next check stops at the same owner. A
> full walk would requeue at every lock, even when no priority changes.

Oki. I would like to preserve an optimisation here if possible which it
looks like. A boost and an additional boost (by adding another waiter
with a higher priority somewhere in the chain) happens more often than a
removal. So if we can avoid a full chain walk if not needed for
correctness that would be win.

> Thanks,
> 
> Mathieu

Sebastian

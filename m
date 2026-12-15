Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362843;
	b=2pSU3x5yEOP6vsz/4JA4yGN0HytWBahCrrSNBaXpksqq1w21ooQdKHbYzpAgI4G0YvRS
	 Ck1m9pYDmXY9DGWSwL2w01zg3SxJrmYhM8SgkdTme3QFd32n1NrT+OC3JpXxoD7aZqTgy
	 b9ZAAvqydCR5IWYASfgcJolqabUlUGXiweQXtFQU24YqAslkWju6GnyLp674GixTa/pr5
	 02e+an2K/lu+PgXSbmCTzlYNfTA44vSyuQPIfJa+OLGPE6aM6PqrdQoDMvzLJvK/3yhA6
	 hbdw6UpeKxzk0Y8b5Geke+TvkoiqPUG2DmGQV3TSKiRk7wXkalByQdTN/PJh/UmiEww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362843;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=w6o/mkppUYDMvkQ/aKRCh9GAih37XF7jByoGyiTWH2U=;
	b=4tIzZcSpquOx1XyYPJ+fhaje6HYoyXj8j6T+GqTWzA3ox0jwb/eOe47qY5YQJae/WDkt
	 4PNPcpFnfRdLpVbzf3ej/hqIMRPVfwoYQcLN3Lcgmc0epZ/WVT9Xx1/1TZmnVXuwan09b
	 3I03hNui8rKrOqhNw+2J/EwBZ2JwPKhGcsAPHo/a9s0yr8LTH/qH2MyrdUFjXRbvHmKKf
	 uT7cSOTLylF3hd6zNHKPnl2zTKEAXdzWDvlz/B7ZYbBhuuAcCDopJzhGodngrODVx1BGv
	 +xW9WSq3mGRG9COz4AXwWx25cXntNCj5o6OrAcCqN9EaIdSa61mjJCv9oYUoZ03V0LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dE0oRMPN;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=69uKuQM7;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C93B606A31D;
	Tue, 15 Dec 2026 19:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C93B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dE0oRMPN;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=69uKuQM7
Date: Tue, 15 Dec 2026 20:27:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797362841;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w6o/mkppUYDMvkQ/aKRCh9GAih37XF7jByoGyiTWH2U=;
	b=dE0oRMPNP5b+I7kaqfslRohlk1VwyWPXjGpQayor6z2pxSf+qRDs4Zc6afCUxwg1uAzDbw
	JUrpE35JdcNl5Kcwt+gdsBtmGjKtdNC0bRgY03roYoZStuTcLJmFWx1NVg2hIoaOxduNJP
	XH1ynYTqEKHYS95KiFnStql6BRR+SWBFazsESFaJikcZlN9VYGZtBboV/edXXm78bbf5+A
	HEX/dN+ftJQFH5ANGy4Ihc1TpxRo9N0MY6mZNqrcDTD7goBYfqf87RqGyC9UX7GFIK/YkF
	bgVfZAvzeBLgouJ10mSfNTpB9mBGsqmtZfVD7vdjddTQ7C9o2Z00eVfHSWTRDg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797362841;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w6o/mkppUYDMvkQ/aKRCh9GAih37XF7jByoGyiTWH2U=;
	b=69uKuQM7p6CZCrKuYUbzp04S8shlJEFLNTpcl64Be0udAAD1I8/pdw+ckb+uyeYaLKShol
	7re0qwvGtqDw9fDg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev@vger.kernel.org, Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev, stable@vger.kernel.org,
	Victor Nogueira <victor@mojatatu.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH net v3] net/sched: sch_frag: keep the fragment state off
 the per-CPU lock
Message-ID: <20261215192719.FnJszyqC@linutronix.de>
References: <QDISC-R0QC.v3.r0.20261214121019-1@mojatatu.com>
 <20261215180733.ntXzcWsr@linutronix.de>
 <CAM0EoM=ftT_3kgc3ju7G3kDweckbncciG00UbXnVted31qaLow@mail.gmail.com>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <CAM0EoM=ftT_3kgc3ju7G3kDweckbncciG00UbXnVted31qaLow@mail.gmail.com>

On 2026-12-15 14:07:55 [-0500], Jamal Hadi Salim wrote:
> On Tue, Dec 15, 2026 at 1:07=E2=80=AFPM Sebastian Andrzej Siewior
> <bigeasy@linutronix.de> wrote:
> >
> > On 2026-12-14 12:33:14 [-0500], Jamal Hadi Salim wrote:
> > =E2=80=A6
> > > across ip_do_fragment()/ip6_fragment(). Their sch_frag_xmit() callback
> > > calls data->xmit(), which is dev_queue_xmit() for a cascaded act_mirr=
ed
> > > redirect and can re-enter TC egress on the same CPU:
> > =E2=80=A6
> > > - on non-RT the nested call overwrites the shared state, so the outer
> > >   fragment loop resumes with the inner call's dst, cb and L2 header.
> >
> > Is this also an issue for non-RT? It overwrites the shared state, so
> > matters or no?
>=20
> It is real on non-RT too, but the ordering decides whether it bites =E2=
=80=A6
> v3 removes the shared slot, so both cases are gone; i.e it was never
> an RT-only concern.

Okay. I was double checking because Fixes said=20
| Fixes: 20d677d389e7 ("net/sched: Use nested-BH locking for sch_frag_data_=
storage")

Which is the commit where I introduced the RT-locking. If it is not
RT-only then it existed before that commit so Fixes should point
somewhere earlier.

> Thanks for reproducing it and for the review.
>=20
> Moving st to the top is a good cleanup; I'll integrate it if a v4
> happens for other review reasons (sashiko always has something to say)
> - 32 bytes is not worth churning the posting on its  own given i only
> get feedback ~6-7 days after posting (and some are still on queue 10
> days later).
> But i will respin if something more shows up..
> On the field order I kept the reverse-christmas-tree order; the 8
> bytes are not worth breaking it here unless you prefer packing.

No, all good. I said micro optimisation. If you think something of it is
worth, do it otherwise keep it as-is.

> cheers,
> jamal

Sebastian

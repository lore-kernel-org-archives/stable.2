Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366706;
	b=21A9Rykpi4mA/j0x3Oyw2B5xrDzvFG729gJtVA7KyjuhMNHjOm4VBx9mm2Dcv5PrzJsl
	 aA6ttBXdTxMACOB/HC6C01+o132HOSyleX6ShIYu9h2XYyzS0Nlul2NTaYzpCYjOPoh4M
	 O7WBs0I3f/y++edO3FYZkZSR8FSvr2P901XoNJH2BHaGRpJXKuJZyklVJcjBoc0xrBoR6
	 UT9RpdZhw4YU8mRYlr2NCjmnmfLgyHfH4SST4U/AsUVM9Hzym3pLmU2Pefgn4c7jU1ByV
	 mvBi4heNmYKVDXMUCuKee4TPfJQCSexmAhsBnxtvqBHYCiXc2iqmubyiMykQ2Quc0xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366706;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=pTRvUusxrbdF7y0nWgeuRLiHXfAhGMolE+PSiJU/Bvg=;
	b=bT/49WAdfZ8+EhXCr2HywqvdQ4WWmA2P0XdPEv6SKiI7WSIDc9473MtnBmYc3SQShJqM
	 y6+zPfIAuWsrDVg6oL8/SDAqmebE46/sMA14e02WpweULv1CB9Z3iuBdenSjusz9XvtQX
	 A7/onDX7Ib0BPil7p/9fLgZ8pbDT04PCagSWLWyG1ApIG9HQckPRl7Sph9vle4Z+AL54K
	 Oo9VWR60m6O7aJyTWL5PHr+NTVMujsp2lfSXM8DjNT1jUBZSLpBED4fdMHZH+lDpPVxXU
	 UYBm1E0LNpTjt3RvIhzb8KAXFXq96TqxcJHn0HTqQIWjV2MnJFQNThAk4Hf65xtETfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1hHl8rzB;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=S9tDEPqx;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B8B606A31D;
	Tue, 15 Dec 2026 20:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29B8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1hHl8rzB;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=S9tDEPqx
Date: Tue, 15 Dec 2026 21:31:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797366704;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pTRvUusxrbdF7y0nWgeuRLiHXfAhGMolE+PSiJU/Bvg=;
	b=1hHl8rzBQLKAANS3QT+F7tx3N6WR0bmP07hrTuhUn6910Tx1U3h8ydzK2WS29iXHKh/OdA
	hucAdvlCMgQqBYfIAzmRBBTNJgXL7DwueQzbdNSMdjqh2NsXZ2FAdY2IJJlqNq5KU3/QtY
	auBnDsbhd62XJHERMEF1jO9/gRwBR6C5k+JZycs0UqEXiR9zLulH61om3/G164WNw2mjKu
	ruQWvsL6I75cPqGS4ycmtf59tXKaA316TKFF6GdJdzZSMfjIrOHjvgw060lIknPOW16U9V
	6rIvGdsfpmIg0TFfTRa0JfcuZkokS9hWcbTo7kTEIGUT0JMkObjtQTBbgbt82g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797366704;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pTRvUusxrbdF7y0nWgeuRLiHXfAhGMolE+PSiJU/Bvg=;
	b=S9tDEPqxT6V/F8CaVCC98J5+cHZgNdNS3XhdrOgb3YiQPYnJ33b4rOTTk1myny62pEiEdJ
	Ia6iUaJaevLOBHBA==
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
Message-ID: <20261215203142.5_lBPUJQ@linutronix.de>
References: <QDISC-R0QC.v3.r0.20261214121019-1@mojatatu.com>
 <20261215180733.ntXzcWsr@linutronix.de>
 <CAM0EoM=ftT_3kgc3ju7G3kDweckbncciG00UbXnVted31qaLow@mail.gmail.com>
 <20261215192719.FnJszyqC@linutronix.de>
 <CAM0EoMkjgj6vii56BTSh8SOSKxr=NNXG4P9Uh6SA+Of3cA+q3A@mail.gmail.com>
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
In-Reply-To: <CAM0EoMkjgj6vii56BTSh8SOSKxr=NNXG4P9Uh6SA+Of3cA+q3A@mail.gmail.com>

On 2026-12-15 14:57:46 [-0500], Jamal Hadi Salim wrote:
> True, c129412f74e9 introduced the feature, but re-entrancy into that
> path was never safe; the shared scratch was clobbered from the start.
> 20d677d389e7 is where re-entry became fatal (RT deadlock, non-RT
> recursive-lock splat) and where the bh_lock/root_lock inversion
> enters, so that's the regression that earns "net" designation. The
> Some context: paragraph tries to explain this.

Okay, thanks for clearing that up. It was not obvious to me that
re-entrancy was possible.

> cheers,
> jamal

Sebastian

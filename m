Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468337;
	b=XBaF+uXoTWAQRSuIARztNIHNibkJ44y3cu77MKGi4tpLnI9U0p5yyN328LUGYXcL9XMl
	 Y9LLjylEvm02Wwyef5JtLxYxP5SgK7B1D+pz8M10YkSNe7IenjEpFwIu2rOzN1+ggg3Ai
	 y05imAeYPVPPtDeusl4Y60bMi2H/X+0DbNLj6KPcB1KTHWQQWOs6b7rYOMAGKbTpC1F3R
	 +wq1tbHd4GDiodJ/0yDiJEVEbO2WsPrKGtRw/vtO8yBiWOqMkBDwSwv7mc76GKsYEQZru
	 qdy/Nxsb3GIAr7NHJBuaCeiu+IoRz0erS6eQDSQZ1V8g9wRJ66Uh/dCMMGwtbiNPYzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468337;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=bh47A/yrInv9xhvHZlEASfbxQYJ/9Nb6N+GxRtllUwM=;
	b=RzqBha7pxHaJX8dbYZZrg7pAvXVrNGGgM3F2d0Ge7d3FuUiPOVYG9BAcVgWsGElLvCMj
	 i6J6w336Mue6Z8LYgg9hHoJ+HE9gQ9En52BXGYMQWKYnP2lgKTX3yuu7Dzpl+uAcfksGr
	 niwhRhYnrnEOcmKs7gd9fXhsu+NzvEnurgEgH2GLWq19MnTK/puaoYS51DDOvnyuAlNQ8
	 iUhAvSv26bApXK/UmrdDdp61BIk7w/qTwoQPjHMwNZAzAA+WANHiUM6PjqswdP0Hp8o4B
	 eIHvEuCG9tyMAZ9amM6Yt0VBdVhRsJdDhJ8QH+ZukAV1g8P98ky7V/U7beZSoUK12lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=bDkazkJF;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0990E606A31D;
	Thu, 17 Dec 2026 00:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0990E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=bDkazkJF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797468335;
	bh=bh47A/yrInv9xhvHZlEASfbxQYJ/9Nb6N+GxRtllUwM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bDkazkJFQpV+pII4nmMuLpYk6hBkmD06tThNBPC8aK/aazDMMrBkKOAy/oEjy9kib
	 hP/jFhYgzg09gG2byAmhgdyI7fQCdCjhUIGtDkgqB0gzo8nZ5hiKGqiCZVYM4c98rz
	 hgBY8wmbjJ3AG+xDRTuW4WDhOiReVPlFu/LXsaUyeMsPykq2kAqke1Q1ok4UiEQ5E9
	 Bhlsigg5dT5elVGsxv8bO2glMWeqxH2zeABgI0Zg4QSX5p5PrHIXItWmois50XlBlD
	 7INAumHGajehn8vPDok9TzWFz2PLL/c3Vgk7etVPjPLK9LRrIyM6oIuQb1/Og7dZuq
	 Kn7VzY+jI1kUA==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id E19B66005C;
	Thu, 17 Dec 2026 01:45:34 +0100 (CET)
Date: Thu, 17 Dec 2026 01:45:32 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Eli Cohen <elic@nvidia.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Victor Nogueira <victor@mojatatu.com>,
	Qihang <q.h.hack.winter@gmail.com>, sashiko-bot@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net/sched: cls_api: unwind a failed indirect bind
Message-ID: <ayMwrNhCgnNixSJ_@chamomile>
References: <CORE-YCVG.v3.r0.20261207115554-1@mojatatu.com>
 <axlJ8smRlaihn7Wt@chamomile>
 <CAM0EoMnWynN8pjgOnmOrhJ--D=KepfwcEWT0ct2ZQ=2Tiby-NA@mail.gmail.com>
 <axmTb_-0LB2rWk7M@chamomile>
 <CAM0EoM=T+7uRV6Mz466VbbXFvwZxJcdueEVrSDjHYi77GPz7WA@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAM0EoM=T+7uRV6Mz466VbbXFvwZxJcdueEVrSDjHYi77GPz7WA@mail.gmail.com>

Hi jamal,

On Wed, Dec 16, 2026 at 06:50:29AM -0500, Jamal Hadi Salim wrote:
> On Wed, Dec 9, 2026 at 12:44 PM Pablo Neira Ayuso <pablo@netfilter.org> wrote:
> >
> > Hi Jamal,
> >
> > On Wed, Dec 09, 2026 at 09:33:45AM -0500, Jamal Hadi Salim wrote:
> > > Hi Pablo,
> > >
> > > On Wed, Dec 9, 2026 at 7:30 AM Pablo Neira Ayuso <pablo@netfilter.org> wrote:
> > > >
> > > > Hi Jamal,
> > > >
> > > > On Wed, Dec 09, 2026 at 02:33:36AM -0500, Jamal Hadi Salim wrote:
> > > > > This is a followup of commit 1fac52da5942c ("net: flow_offload:
> > > > > consolidate indirect flow_block infrastructure") as reported by Sashiko.
> > > > >
> > > > > The issue:
> > > > > When an indirect bind fails, tcf_block_bind()'s err_unroll frees the
> > > > > callbacks that the indirect provider created. flow_indr_block_cb_alloc()
> > > > > had linked each callback on flow_block_indr_list, but err_unroll leaves
> > > > > that link in place, so the next flow_indr_dev_unregister() walks the list
> > > > > and reads freed memory; the cleanup it then runs touches the same freed
> > > > > node.
> > > >
> > > > It looks like a notifier to drivers is missing, so they can clean up
> > > > what they have internally allocated and registered on this error path.
> > > >
> > > > Would it be possible to follow that path instead?
> > > >
> > >
> > > The driver is already asked to clean up on that path: the failed bind
> > > frees each callback, dropping its per-bind state. The only thing left
> > > over is the core's own entry on the indirect list i.e following the
> > > unbind notifier wouldn't reach those callbacks. On a failed bind they
> > > never made it into the block's callback list, so the providers would
> > > just report they can't find them, and the unbind would then ask for
> > > filters that were never added. That's why I kept the unlink in the
> > > core for this fix. I can implement the provider-notified side as a
> > > separate net-next cleanup.
> >
> > Please, let me take a look and see if I can provide anything else,
> > give me a few days, otherwise we can proceed with your patch.
> 
> Pablo, Sashiko pointed out some issues. Can I post a v4 while you
> continue to think about it?

The indirect flow_block already started being a complex piece of code,
which got more complexity in incremental updates it seems.

I am exploring if there is a way to address this without adding
another layer of complexity.

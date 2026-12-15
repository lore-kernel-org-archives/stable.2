Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338025;
	b=RG6Mec428im/cBWBCTU8HrkH7qgSUKO9S5RHK6IlmEydFBKn7YuaDkvt2XjlLrVXJzLe
	 u+5dGKx61gyeI4oYy6ALG8u13O3Zq/TF+FZkeVO1j2Z9KpNaoPMtU8U1LUwRGTbOk3GGm
	 AE1yqXMWvDjg/j6TS6FAZZu0374dptTeJaOAX8iNbBy3kp5CyZ6f0VwmiWk4UaX1Jt5sT
	 NBwrmbYxibF39Rl1K/VtEeKQQXElRSDd1bgt+gQGZAql5W8Vcxjj++ZLaOp/fdR0hnCCS
	 KKDKov1nL/yBs2tSN5S+xqaMG7EB4QYMDOcZxoQI/Kdt6/gCT6YbUeARbGnpvYgcKPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338025;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RYR765OC80xnWP3xGHB0DyKwOMg/+ECk0+NRhv0sriA=;
	b=4ai+vrrqOvYJr88EdKFmXZzVxnl6sIiICx4fsUDcPjjkPN4+TSXAUhpLkgm0qKtEahbx
	 jpnCE+JSxu9A8EHVkgGdLA+s6EDpG0sIhbT/vgBMhI4/k81g6LYh50odvJVjQUAj/23wk
	 E2+KRJtcuzk/mOdMYnhoCNmTUTBbrEZcK2DD/y/Hvj8xbqYxMJKwbvxn1UuiXSdSd5t/n
	 QSuts83EGlV2oVO4KrOUPk67ftieLp0gDdWHl1yNwQUVoEuBHT481cYd0nzi78jtDcdKs
	 xHogNzIx/PfWo/qpSz2dT+/trsgrY4yPPUlAUkusUOqGqb+ZP4jOV9xD4xyzvV+OGJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jDYFL1ny;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D978C606A31D;
	Tue, 15 Dec 2026 12:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jDYFL1ny
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D8371F00936;
	Tue, 15 Dec 2026 12:33:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338025;
	bh=RYR765OC80xnWP3xGHB0DyKwOMg/+ECk0+NRhv0sriA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jDYFL1nyEjjnvMH7BKIUHH3BI963V91+YVJZEb9wndqhU0VuGL/4cKs6dX0oSM7f9
	 yFtICTwvQPFOiDh3BnwazShj261BvZFVQmNoEg4sQr0aIoyNw5IHzdGyOy2a+LSDng
	 mWdnIxYFGZUZ5M7dZC6SL2ea3twydLgSdHJvzDOcUsMrgqwsd0svJSoKwMtc3Njr8l
	 JcnFIgZZ8/rzVoQ+hx6PR9eFjmz+6hie6NUQnI5VPs0FXVIb8iKvorTY67ihS/hioM
	 MxNqV4wOdzPZLzyd10uk+0hjg7flCUv/eIRr+bFTejxSd1CbNyIk0S0V0z8wxvn51i
	 KxAvxPICOS6ug==
Date: Tue, 15 Dec 2026 18:03:41 +0530
From: Vinod Koul <vkoul@kernel.org>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Lee Jones <lee@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Rosen Penev <rosenp@gmail.com>, Sylvain Munaut <tnt@246tnt.com>,
	Andrey Volkov <avolkov@varma-el.com>,
	Dale Farnsworth <dfarnsworth@mvista.com>,
	Grant Likely <grant.likely@secretlab.ca>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 6/9] dmaengine: bestcomm: Defer publishing bcom_eng
 until initialisation completes
Message-ID: <ayEzpcFimZ27fvQn@parshuram>
References: <20261213165545.3432049-1-lee@kernel.org>
 <20261213165545.3432049-7-lee@kernel.org>
 <ayAs7JSeeiK_7Asf@SMW015318>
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
In-Reply-To: <ayAs7JSeeiK_7Asf@SMW015318>

On 14-12-26, 11:52, Frank Li wrote:
> On Sun, Dec 13, 2026 at 04:54:46PM +0000, Lee Jones wrote:
> > mpc52xx_bcom_probe() assigns the newly allocated struct bcom_engine to
> > the global bcom_eng pointer before calling bcom_engine_init().  A
> > concurrent call to bcom_task_alloc() can observe a non-NULL bcom_eng
> > pointer before its spinlock, prefetch control, and task descriptor
> > table are initialised.
> >
> > Initialise the engine via a local pointer (disabling prefetch directly
> > on eng->regs), publish bcom_eng with smp_store_release() only once
> > initialisation has completed, and pair it with smp_load_acquire() in
> > bcom_task_alloc().
> >
> > Fixes: 2f9ea1bde0d1 ("[POWERPC] bestcomm: core bestcomm support for Freescale MPC5200")
> > Closes: https://sashiko.dev/#/bug/linux-0a202799-4946-44bf-b035-fbb2e329e666
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> 
> This patch is okay, but not sure why need global variable bcom_engine.

Right, lets avoid that and also drop fixes for these.. I dont want them
to be backported.

-- 
~Vinod

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239285;
	b=Eh2rH3axiIGsH3IaLWOOuiMBc44TpI8i98JwP4rmtmvi3DfSzd9MWbt5KGAXAGmqKkMN
	 5m9UIMtK4cfU6ZS83t4Uounaj3KEe+1eMVgJL8lHc0xET6Xc4O/wI96LyxlS6zkWEnNlU
	 RInL2Eo0MoDqS1fn1wgAqRkAvYULjPtTI8J4jtkx7JANNRqvx27XKuV5yw+0QM3iNK8F4
	 8pUmjPGLy0M0TJCGUlqbF0B1KG+ss4fCDgsCEXHi7nOtixSrXUETo3nCLHOoe0Je5Xj7X
	 Wu5r0xIb4eaNGEN6frd7LXlM3vReiH3VaUGxZKlWiUCT02aW3xDPxd1kIy+0Ecfz0qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239285;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/yRUfgkYyze7mG4xGpGDRp85fOP8ZvlIlypc6W2wO7M=;
	b=V13st1Qz94/GVp7knHFTXERVJSomLVFge3sQsxgDhORgUZ7Imn4G3hsdI4pdTgtZ42Lv
	 GIeB43/lILgLKJopty2GEUAub/cNrgeV6kPkfFYp1n+JaockKBAFtTPMVRWcfhVGLZqxm
	 h5NIInMiR6uvC2gGqBdo1mqndgaw81O4+ru5NjXUkg+frJuSmh4Z1LkSI2RTW+0lRKZ56
	 /9f5dnn+p/ejWFsIerxC6TCDX89ef5o2+X7sxqJncCJY5wvCdn7GZRsk8YifZO1nOQF8K
	 rR1fjHHRX6HzUALRWmDW/0iOBTS8Ph2EyfIyCY4cN3DQycZ0HkA7jAFJSS5veISYA3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNZ8beL2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D1C606A684;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNZ8beL2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 042941F01D7D;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239285;
	bh=/yRUfgkYyze7mG4xGpGDRp85fOP8ZvlIlypc6W2wO7M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TNZ8beL2C0fKrg1ZdYtkCL+Kq6dA4jdVeNscQ6kosblDr6e6Tkwhtlu9ofY1FK1RZ
	 A2ndF9Ma57DUyPTUQMeNp/UiHuJvOLpMlNXQ6gIL2z4wb7s7nO9+Ikrq8Dp1IVpkMR
	 MycD9PrwZZZUqkS3suWQJzAVdrNqNVidp3ZPlVaQeSJ+c+rY3sDc3IveqRR6KJdgGE
	 zgJSCJbXZc8f/8Z/KI159ZTnH+SHLmmvUnzopPeECLuprJqiuNP6wd1rV33N5jJ2mB
	 QSVd7QjlJYUF6TQt666UEhjZvIl7YkMG89dB5ganL1ix476xBOJy37uy0nCMl2G7li
	 GJHmDqfI/wjSw==
Date: Mon, 14 Dec 2026 10:08:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, linux-kernel@vger.kernel.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Paolo Abeni <pabeni@redhat.com>, 
	"David S. Miller" <davem@davemloft.net>, netdev@vger.kernel.org
Subject: Re: [PATCH net] net: 7990: initialize devlock before requesting the
 interrupt
Message-ID: <20261214-fantastic-labrador-of-valor-cd5cf0@quoll>
References: <20261211152502.1720141-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211152502.1720141-1-yuanfuxie@stu.pku.edu.cn>


On Fri, 11 Dec 2026 23:25:01 +0800, Yuanfu Xie wrote:
> lance_open() registers lance_interrupt() as a shared interrupt handler
> and only then initializes lp->devlock, while lance_interrupt() locks
> lp->devlock as its very first action.
> 
> A shared interrupt line can deliver an interrupt as soon as
> request_irq() returns.  lockdep then reports "trying to register
> non-static key" for the zero-initialized lock (DEBUG_SPINLOCK reports
> bad magic when lockdep is not enabled); on a production kernel the
> zeroed lock is silently used and can be re-initialized by
> spin_lock_init() while the handler holds it.
> 
> Move spin_lock_init(&lp->devlock) before request_irq().
> 
> Found by a static analysis of initialization order in network drivers.
> 
> Trace (v7.3, handler invoked after request_irq() returned):
> 
>  INFO: trying to register non-static key.
>  The code is fine but needs lockdep annotation, or maybe
>  you didn't initialize this object before use?
>  Call Trace:
>   <TASK>
>   register_lock_class
>   __lock_acquire
>   lock_acquire
>   _raw_spin_lock
>   lance_interrupt
>   </TASK>
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/net/ethernet/amd/7990.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> Tested on Linux v7.3 (KASAN+LOCKDEP+DEBUG_SPINLOCK debug build) with a kick
> module that calls the unmodified lance_open() on a synthetic net_device and
> invokes the registered interrupt handler after request_irq() returned: before
> this change lockdep reports "trying to register non-static key" with
> lance_interrupt in the stack (3/3); after it the same handler call is clean.
> Builds with no new warnings vs the unpatched build; checkpatch is clean.
> 
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof





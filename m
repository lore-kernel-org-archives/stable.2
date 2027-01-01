Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813584;
	b=4L6cGXWZqiCG6sZ8AdwaFY0Ss8p8P+G1O4OTzVd8cc7uLcuTqvpAVPFR7SymuycgxHk+
	 BO8kRZFXYeIrRB7htYAOBwEgjwAQVad8MLmceiCdXDoT2oMCaiklpX7knbD82FQPlUi/n
	 6oUIF9eDezhju1wGl9qcKRP7uSJIeWzjwGz617AND85S5fietDQ6400evFYty3h1iEgOK
	 eaBng/a0bEqrVnQs45GUeS/rzHBKuqyxvbhp7uj7QTKCaz7SlvNqbOJWvEuAGQFrvsmQO
	 UvDRq+NP23Y6wqL7K3nKD6w/W5E18gouyRTzNnmNFZcCbEyGZD1b1b9dUKSAiEsOXtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813584;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iQbWPeKhpwkVgzn/zohbeSg8hn8pBHl4aTFSUk1jLVc=;
	b=YIwuyt0TAlN7q5pM4Pqgu2R5r5VEXhrgFHTlTfjKw3TwZrdiCg6MlteOfpVkDpHnT7Ea
	 lECXt72vXttI3SjKQYhdbTkz8Zap4OssIySNIuOSO3BVG4FPpUqtNYh/nJWfEtmx7wzz3
	 D36U86Ef8fm+Ev2RqzscjcezS5skLbDy7X73RHd7vers77/pmWjm4Y6JDIeBv0AT9U4aM
	 2T0trDt9VkWJCpWsJ3QRPNEwgfZsgoOQx287dQkBR2oysImy/4ceIXTMaJrNs+8Y4RjQa
	 0QSqoOVeFQYd7dr0lq7dqRj8DKJua/9rE5zxsRJCdQXDFzf47OAnEPyBBr+Tn9/jEDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zqy6eUIU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA562606A31F;
	Fri,  1 Jan 2027 14:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zqy6eUIU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B8D41F000D0;
	Fri,  1 Jan 2027 14:26:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798813583;
	bh=iQbWPeKhpwkVgzn/zohbeSg8hn8pBHl4aTFSUk1jLVc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=zqy6eUIUobo2869oF39tFIl92JaTnZxKgAm0ukTX6G9a/Z4hN68oKjE253+C0R08D
	 +ZKv4m/hKt7GIF4rkwTKRdvNAT+QTm8DqBQPJtD55rfJyodcM9xUUt5HAGFLWPZsG2
	 8v4hUhKeahgOtTXNLj+cYL+/nOhjGTbcAb7MFPFI=
Date: Fri, 1 Jan 2027 15:26:07 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Junlin Li <junlin_0118@163.com>
Cc: krzk@kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] w1: use sysfs_emit_at() in
 w1_master_attribute_show_slaves()
Message-ID: <2027010102-estimator-duffel-102e@gregkh>
References: <20270101140402.3171297-1-junlin_0118@163.com>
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
In-Reply-To: <20270101140402.3171297-1-junlin_0118@163.com>

On Fri, Jan 01, 2027 at 10:04:02PM +0800, Junlin Li wrote:
> w1_master_attribute_show_slaves() tracks remaining sysfs buffer space
> in a signed int c initialized to PAGE_SIZE and decrements it by the
> return value of snprintf() for each slave in md->slist.
> 
> Because snprintf() returns the length that would have been written
> rather than the bytes actually written and each slave entry is 16
> bytes, attaching PAGE_SIZE / 16 slaves (256 on 4 KiB pages, possible
> via w1_master_add or raising w1_master_max_slave_count) brings c to
> zero and returns PAGE_SIZE, triggering WARN() in sysfs_kf_seq_show().
> The next slave makes c negative (-16), and a further slave passes an
> out-of-bounds buffer pointer and a negative size converted to size_t
> to snprintf(), triggering WARN_ON_ONCE() in vsnprintf().

But it's impossible to hit this in a real system, right?  How did you
duplicate this?

> Use sysfs_emit_at() and sysfs_emit() and stop iterating once the
> sysfs page is full.

sysfs files should NEVER get to this size at all, sysfs files should be
"one value per file".

> Found by LLM-assisted static analysis.
> Tested in x86_64 QEMU (KASAN + lockdep) by attaching 260 slaves via
> w1_master_add and reading w1_master_slaves (vsnprintf and sysfs WARNs
> before vs. 0 errors after).

Are 260 w1 devices in any real system?

What uses this file?  Shouldn't it be moved to debugfs instead if it is
only for debugging?

thanks,

greg k-h

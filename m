Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239271;
	b=WPCmMSsOBwrjM3n0FS7do5+zzafIrKKnj9X19RmHxrosaezaUjOAefwFbnumuZX0/IXR
	 hL7nQb34G7t6hGl/QIn0sGKmpSIf+jaXjRi9Q4LcYgXc80L+xUzLf/Q1G0Gz+eEgNgJWr
	 58UIx10Lh4nlp8cGwg4ZhgPBMqCs57ouvoSeQroqt6pHTaAoQ0UPAlTqa75ONC0F5nord
	 9qe+c+5DyJ89HuVqZ4u9uDk0Ddf08cE+Yw0PjYXSu5dR/mYlA3jpzYFjgrCvARXBfraCc
	 B+X7+uewLIeBdNWLFk6jrB5jiyMTNuv4LQ5i7sNBjhoQOfa+VpXJNjFwL7B8EYLY8QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239271;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RXVFsMRzvMLcWsxFKlxUzFhCf36cj3MzBCpdJAaDWLc=;
	b=w8JZJc94iv5aCcdTzU7MCseXlL0/hCUZHTe5+KKbOMydr6AZy/HOashMFJxu8P394tEE
	 AQMuDIZk11T+CRtZ3k5cw7QDH7hqYwKB0Jwz27wRah7+AJwOyRciMcHhltrBzJXuYxNG8
	 PAiwhq0aWAfpjImMQ/0F68f6H4vDkSEb21w/LmTuueEEdOe2kysvZ2o7RQDoA0jiHdtcC
	 c71zRE0RzjYAMrq5pZbuljXXpj2C/9n4sUHOiac3PxWWFuRkd3US5Mz+isMVf+nWWc+rr
	 YICY33eFpBXCiKZrJoBzYpkJFaDmAa8oWFFP6/v+yOJhf38D+2qcDYx5EDG0jzVibpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WrfN/8Cg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6FE606A32D;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrfN/8Cg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E9BF1F01563;
	Mon, 14 Dec 2026 09:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239270;
	bh=RXVFsMRzvMLcWsxFKlxUzFhCf36cj3MzBCpdJAaDWLc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WrfN/8CgYppMnEo+RfUatVFU2ZzGBTgY/n9FbjzLnqpx7Xm8xurKdcOrt6NqLrBSA
	 9LNd6I9b8/+wtHEeL3DqQHOVVZ6VohO1qSi9xQlyfFqqXZh1u7IZc0pWdjMBlEGKgZ
	 nhD8LzP1C2GUVZS0Fo0qZy95vdtC5etPwGfYFvZfZm6sqXrP04a9+E6CHV0NvXR0u6
	 KAvUrB4lZ+IG0l14E4i04dyOygawmvjQ4tAGXPyjK4/QhqoIaLILCLUQIx/dKcnee4
	 2C+xKo7f/fNi7W1NQcFLuvXlLZ+9M6d3+mCksBGQUU6qBI3XMTa7o0o2JruXtzz8Hk
	 grzcR7hCO342Q==
Date: Mon, 14 Dec 2026 10:07:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Subject: Re: [PATCH] i3c: master: svc: initialize locks before requesting the
 IRQ
Message-ID: <20261214-psychedelic-serious-vicugna-586738@quoll>
References: <20261214082936.2497467-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261214082936.2497467-1-yuanfuxie@stu.pku.edu.cn>


On Mon, 14 Dec 2026 16:29:36 +0800, Yuanfu Xie wrote:
> svc_i3c_master_probe() requests the controller interrupt before it
> initializes master->xferqueue.lock and the IBI slot bookkeeping.  A
> leftover SLVSTART interrupt from the bootloader, or an IBI from a slave,
> delivered in that window reaches svc_i3c_master_ibi_isr(), which locks
> the zeroed xferqueue spinlock (the IBI bookkeeping is initialized later
> as well).
> 
> Initialize the queue, locks and IBI slots before devm_request_irq().
> 
> Fixes: dd3c52846d59 ("i3c: master: svc: Add Silvaco I3C master driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Compile-tested on v7.3 (c03c1a14507d) with the default and W=1
> configurations: no new warnings.  The patch applies cleanly to
> v7.4-rc6 (292ac9b693fa).  Not runtime-tested: reaching the interrupt
> window needs a Silvaco I3C controller described in a device tree, which
> this x86 test environment does not have.
> 
>  drivers/i3c/master/svc-i3c-master.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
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





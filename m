Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239274;
	b=dKF/qBr7oktLT/Y9MPlJtdzZ89tlcMw3BT81XuvPy8LLr4+udWbIlJnzwfuWfBReea91
	 jhAOxKM0MIpCKfKIXiSHCf5ijwyzVfdKwTx1mHF2+dT+EnlrW1wZNjR1yiaVdmee2WLPl
	 A0SpGVaoTHTsxKGg+JOqdYrDipWXpYYXtOYruswZBAeLguhsZgxwqQoW8IPQcDVsH3vkh
	 cRpdEh1Q2+qH/uOVTi+M4lL48nHvtMQJmooGBhi3/uiN5oE8zlGUjanmVKbzh+hzzutcB
	 ebTYJ/e+Y/DPtSHtvfZUrldi3VpBL11ZZbRyD2nDbGawgjSCRFrGRL92pL+G2cl7CPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239274;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zJaTKqnQyjFQk/9efbQgJdgILz3IO0q1Ewneb0QzfXo=;
	b=KCVRv1n7aGxK4QOUspYw0vp6qk6mbVSFzzwgx3QlpxkyW3HYl0uX7Rf32kUh3VZ6L6Qc
	 ZgSf79lofZgc4zb4IH9mUsfXzD4RdRDuntI6hGVRd7ArZvlxoIZdIOTwfLPPJvdbFYRdH
	 aTfkHc+LKzLLtmA4Fg5B96uVlDumYvIJtuXxIyOoLJDeuKk+M7CgdG9DwM/IQwySPbNua
	 c5gf4Z6HnTZyEjV6GQY7wQvljztTryQgUYq0hyBceLoB58/qhEsIvmbPfaEaaPH3TQyXa
	 c3xzJNArN7hXU3kFvCKWOa1ri5HHIegxUH0iWDo/ceM+OLZaWF4aDPlXxjkUsZq3B9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c25XKoH+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB4D60A6F57;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c25XKoH+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A3B61F01812;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239274;
	bh=zJaTKqnQyjFQk/9efbQgJdgILz3IO0q1Ewneb0QzfXo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c25XKoH+bWhWIVMtf8JMVv7JSnJxO6pD0n0fQo1TZUnOq3IDMOeSMGwgh/NR6BNbe
	 IoO+OKKiI07LIMUnyfmiimH+BQNwVIX1G4I0DOwsDGdbVYGT0oWZGc65es++mym4mg
	 8f4DV3U3gmM03bDo10JP1LBLVUKPy/ih+U7UWprhjE2ZxM6F51teFJaRsm2pS3CZVb
	 9ZwuNOY2iry2q5Yk1VCkDCDb7vorQEgOIamVlubRIOJiTeolud+taX7R55RRsQ6r5F
	 AqLl24pJiXdOXX53u63AHCZvigqeo3SCMdHrx7fPBN3QKlFY8Z+t2IakGhBEGd4o+b
	 kfeqp5VjkWSbQ==
Date: Mon, 14 Dec 2026 10:07:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, Vignesh Raghavendra <vigneshr@ti.com>, 
	linux-kernel@vger.kernel.org, Miquel Raynal <miquel.raynal@bootlin.com>, 
	linux-mtd@lists.infradead.org, Richard Weinberger <richard@nod.at>
Subject: Re: [PATCH] mtd: spear_smi: initialize the wait queue before
 requesting the IRQ
Message-ID: <20261214-spry-horse-of-opportunity-e8cbd0@quoll>
References: <20261213143701.1154661-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261213143701.1154661-1-yuanfuxie@stu.pku.edu.cn>


On Sun, 13 Dec 2026 22:37:01 +0800, Yuanfu Xie wrote:
> devm_request_irq() starts the interrupt before cmd_complete is
> initialized, so a pending SMI interrupt left by the bootloader runs
> spear_smi_int_handler() and wakes an all-zero wait queue.  Initialize
> the mutex, wait queue and hardware before requesting the IRQ.
> 
> Fixes: f18dbbb1bfe0 ("mtd: ST SPEAr: Add SMI driver for serial NOR flash")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on an x86_64 v7.3 KASAN+LOCKDEP guest with a synthetic SMI device
> (MMIO page + virtual IRQ) and the unmodified driver built out-of-tree:
> a pending SMI interrupt in the probe window crashed 3/3; this patch
> completed the same probe 2/2 with no report.
> 
> Crash signature observed in the window (full log in the private report):
> 
>   BUG: KASAN: null-ptr-deref in __wake_up_common+0x62/0x110
>   Read of size 8 at addr 0000000000000000 by task swapper/1/0
>   __wake_up_common+0x62/0x110
>   __wake_up+0x36/0x60
>   spear_smi_int_handler+0x6e/0x80 [spear_smi]
>   Kernel panic - not syncing: Fatal exception in interrupt
>  drivers/mtd/devices/spear_smi.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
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





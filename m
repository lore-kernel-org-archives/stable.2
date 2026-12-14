Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239272;
	b=jIA7lYNrlm2X2CiMoPnQspJU4DfUJm/U3HbjLLBoG1FQrwaXG3CvVfOXWy0nabL/YcDY
	 mpdYcK+mRVRgmHfluubSHEYgBpFD9LQkcPQHVJC7doYDAG7Y9KBSCnNddS9JI6Dlzg5Ot
	 KSPaegcG0qPCqCNcDHzqKDWb5D33FfDouZlDtNw1M+iJgpUmI7XHw8WPzFaWJWs7+7odo
	 3z0otUP0ITNxbqiSs3iL5bGUOXgJiUTRIkSNvvsRjomuzLk/9zCtMn8NYEuboE381PA6A
	 lHPbhUfahUrn08JDRKz4oevn+/tHNDHcMUMnZPiK884lFHLbWlXFtf1eba4rc2di3bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239272;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nGKZtIPXVrMMmPnDvAM8vL5xKoQN3dQOV/xYFkmYZEg=;
	b=asIRZLmdjp/k70JUEpPHQ1w8j+zzLOTUybwWg/Rz8xInYUPbr0ef08FOPlAzliwvMXzx
	 hTNfHOpIAZKjKShAy7qfdUOQ5BqBucGk0aUJOku0egQbRu92wHxpaHYMWirud04Q90roP
	 D/RbtJG4fqp0KaTFQakj7jbbbkVEqxJtP2YRZOSH0JuBw1vTRbEazdnZ0eDNllwflIyS1
	 M/1a6+18aXtRgT/ZHTTj8bhGKcmbQqgx6OROmYRf5Co+EtlKYXleaHwsu2tDETYtLQYW2
	 JwjT9BvKT6xEMWNd6Tmo4teC/2W/U64EJof8pjaNDJTnJN4c0rpjLQIEhLAbCqB6kzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y/g2kCs2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A4660A260B;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/g2kCs2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C80931F01567;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239272;
	bh=nGKZtIPXVrMMmPnDvAM8vL5xKoQN3dQOV/xYFkmYZEg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y/g2kCs2PYfOlx4y8KOmKAkZAp3BLo4OJLnOBm4mO2NXU3ptFDC2QJDRnnNJLyd0l
	 F5NnxazQadtF7DJY2rujtSezgW7t0jfQb5YucmknK5U3ZQlME7B4q6zyIyGurpt+vz
	 qzXA+LmFtTRLAq6SajmpUaMZ8vjk1q7GSXxL03YMGv/YFzBz9QzEx2pHMnMKB59dGu
	 /OVDX6ElFvTslxQ+DH/cRZxRQepdzz0ggMtJaNnA0oUuQtSGacDNssBSt7uWYJdOvN
	 OgQmsy6/yXQuezFMC3/A6H/0JVq3fIUgTQ114rcN1vjyR5NxPBo7Cyuj03xQQT7wz3
	 Tx2JeJErEEeJg==
Date: Mon, 14 Dec 2026 10:07:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	stable@vger.kernel.org, oe-linux-nfc@lists.linux.dev
Subject: Re: [PATCH] nfc: st95hf: initialize the locks before requesting the
 IRQ
Message-ID: <20261214-nocturnal-omniscient-bumblebee-1f610e@quoll>
References: <20261214082909.2497114-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261214082909.2497114-1-yuanfuxie@stu.pku.edu.cn>


On Mon, 14 Dec 2026 16:29:09 +0800, Yuanfu Xie wrote:
> st95hf_probe() registers the threaded IRQ handler before it initializes
> exchange_lock and rm_lock.  A falling edge on IRQ_OUT in that window
> finds the zeroed semaphore with count 0, so down_trylock() returns 1
> (already held) and bypasses the !down_trylock() guard; the thread
> handler then locks the uninitialized rm_lock mutex and dereferences the
> NULL skb_resp.  Initialize both before the IRQ request; a stray edge
> then sees the semaphore initialized to 1 and takes the existing
> "unknown context" exit.
> 
> Fixes: cab47333f0f7 ("NFC: Add STMicroelectronics ST95HF driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Compile-tested on v7.3 (c03c1a14507d) with the default flags and with
> W=1, before and after the change: no new warnings.  The patch applies
> cleanly to v7.4-rc6 (292ac9b693fa); checkpatch.pl --strict is clean.
> No runtime test was possible.
> 
>  drivers/nfc/st95hf/core.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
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





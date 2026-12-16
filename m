Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460085;
	b=tcEokUhiRJBvxpJd4EEWzBVNBO+zxtfE+kFxSy4sRhN3YA/OebK+mULxutcGEyplNJyV
	 S9vJ6IShy4ApyUSGczOcMfe0y290m7SwypIMuztWWGdMUY/ZHM3tDMN2LgCIrFxbj852q
	 L8muEthEhYa8lfpS6kf05aWmsuJEVwhsJT7b0vXQLSfB4n4y6XvBGYeQdXkdSizrzz8Z4
	 9v+owgN5o1W/yRBwuis+hPOVGigCC1rQ3/CdHSFc2DabTFpyXXZI+fSz9UQY5AhZbetrI
	 jf17lRQ895yITRgK+923U6X3xqgTntxS4+C9Ay9/zzWBU+T09w6fukD33OgR6xkHszg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460085;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Qmf2mUV/+nZlWuwsFDcViz9S/4I0kdbWQR9BTEbU49E=;
	b=Tn3K9IGV0mOp2d+FkcjSl8qA1SlSOGw4FZShcp+v3PDckz9yxtqkPJHXzdDTEHhCt1+3
	 ipi4TA0zbmnawCgEvd1mKC/JZHcylRe4Cb4Drjd2tqYWpGXnfp69icmGOkYh9kNH+JQ3H
	 rJ9oner2IMA1TwCaLEU6fsCHSdTucUVMTFqSxMkyWXh/jufmSGhKsiw9p2/eXwC+tNJyN
	 SnuXuH3rDZk8bNxeuNNFP0PZDUjbjlYF8VdM2RhUDVNkBIwsjWEF/5drpEeNOUsqH60Ow
	 KY75tw97bjric2JWb5js4aq0OX4oZrVELcWMS8xZRQBTag4R/aQS4WVEBTTUO5ZCSRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXzGSlfB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18182606A321;
	Wed, 16 Dec 2026 22:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXzGSlfB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00D8A1F01567;
	Wed, 16 Dec 2026 22:28:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797460084;
	bh=Qmf2mUV/+nZlWuwsFDcViz9S/4I0kdbWQR9BTEbU49E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GXzGSlfBiWvWK4FcDeA7I2vrG5EDvfcvx3JkWeUZwt2PBpnmkK7boa2zneuaEej5n
	 1vsPm2L9fp7Xyxffx/cog0BzhJzBYAZEKrbRv+0hiGmkBowkeUR/AKf4Dk/qXR/UrB
	 MjgRY11nJ2K81tJmP7VQbNagh9Fe9DxFlJjEofKGwG7MrjUHyOwrddJ8Hy5CKQucg8
	 1710UJap9xUOwdWSQyfXA30QNzEv9yeDMHsJvPxZWb8nBeKbEbGMmWYk4bftz7Um3P
	 tlnaeZ33UCFWRJthBxisIkyZIa4wL+30CShkMP5zykNCq68frl8r79x66ylnqC4urM
	 OqSyn+RG8q17g==
Subject: Re: [PATCH net v3] net/sched: sch_frag: keep the fragment state off
 the per-CPU lock
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org,
 rostedt@goodmis.org, linux-rt-devel@lists.linux.dev, stable@vger.kernel.org,
 victor@mojatatu.com, sashiko-bot@kernel.org
Date: Wed, 16 Dec 2026 22:28:03 +0000
Message-ID: <179746008358.3136.6539067553102843364@kernel.org>
In-Reply-To: <QDISC-R0QC.v3.r0.20261214121019-1@mojatatu.com>
References: <QDISC-R0QC.v3.r0.20261214121019-1@mojatatu.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch's Fixes: tag is too narrow for one of the three bugs
  its own commit message lists.

--

net/sched: sch_frag: keep the fragment state off the per-CPU lock

This patch drops the per-CPU sch_frag_data scratch and its nested-BH
local_lock. The fragment state now lives in an on-stack sch_frag_state
that embeds the fake dst, and sch_frag_xmit() gets it back from
skb_dst() with container_of(). Re-entry through dev_queue_xmit() then no
longer recurses on the lock or overwrites shared state.

Link: https://lore.kernel.org/netdev/20260827092345.2301937-1-fouriezhang@tencent.com/
Link: https://lore.kernel.org/netdev/179724002276.3136.13136276041353052247@kernel.org/

> - on non-RT the nested call overwrites the shared state, so the outer
>   fragment loop resumes with the inner call's dst, cb and L2 header.

[ ... ]

> The fake dst has always been per call; only the bookkeeping attached to it
> was per CPU.  The scratch and the re-entry path came with the fragment
> support, so they predate the anchor; the nested-BH locking change turns the
> re-entry into the recursive-lock report and the RT deadlock, and is where
> the root_lock inversion enters.

[ ... ]

> Fixes: 20d677d389e7 ("net/sched: Use nested-BH locking for sch_frag_data_storage")

[ ... ]

> Cc: stable@vger.kernel.org

[Severity: Medium]
Should there be a second Fixes: tag for the non-RT overwrite listed as
the third issue above?

The per-CPU struct sch_frag_data and the this_cpu_ptr(&sch_frag_data_storage)
scratch in sch_frag_prepare_frag() and sch_frag_xmit() come from
c129412f74e9 ("net/sched: sch_frag: add generic packet fragment
support."). So does the data->xmit() re-entry path.

20d677d389e7 only added the local_lock_t bh_lock, the
local_lock_nested_bh() calls in sch_fragment() and the
lockdep_assert_held() in sch_frag_xmit(). Its message also says it does
not change behaviour for !PREEMPT_RT.

The commit message here already says the scratch and the re-entry path
predate the anchor. Because stable selection works from Fixes:, trees
that have sch_frag but not 20d677d389e7 (for example 5.15, 6.1, 6.6 and
6.12) may not be flagged.

Those trees would keep the case where a nested call through
tcf_mirred_forward()->sch_frag_xmit_hook()->sch_fragment() overwrites the
outer loop's saved dst, cb, l2_data and xmit.

Could this add:

Fixes: c129412f74e9 ("net/sched: sch_frag: add generic packet fragment support.")

or else explain why the older trees do not need the non-RT part of the
fix?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-R0QC.v3.r0.20261214121019-1%40mojatatu.com

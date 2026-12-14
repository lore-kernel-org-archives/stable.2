Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239283;
	b=ad52zEbZ+3kpKbZudzC57T6sSo0rjTcbP9+5ppq4nbSM3RSKnGkhledPj1YEeRqBgfPR
	 AyZEhnVjEb/P8G0YjOI6W01Wehn9OUjs7coTCrTm0NL5KN6kPmrnuJaq7ILXbWIl4ck6m
	 UGVjgurp/G+OUZx5bhTn42s/vtssknN6KbAZAaGcMBzPjlpUah6EBbv2Cy/BhQVSQi/tn
	 dhv3Tp9AvT+R8+feV3f1OnVfgGBhQRrrKha1btPLuiGVAZbMt3m6OrqFWCYacJnrT/iHF
	 oo0e1tFE/KFxhZFQBw3uEOjTujdIIQzUYJq7nn6gu8U6WILcqm/oI9xkau7vs2AOPLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239283;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3r/MGNAlHJ2rNjiFautQwz8qDoA6elT2xoRwr7HsG+M=;
	b=lumGi44jpWSNTl6ltGFQpPU93nH3V3Ef/VkKxGFw0c3aAA0Z9ZYhEaxWY+3TOoKjFwPc
	 k1Sk94GEqpLeYOKAeyiJ40guEqY3+Lcef1ztE4tNdHSZexPZ/B9XIEC8mvmP03jfnr7Mo
	 edVFSV+78oaU+0weXKE/f5JQ3NlNvbHLyKT3qfUusSEuzgeoWOJJGkMq9hb57SvX1czWJ
	 4b0eitHaoc0b9/c7/4ODUq/EdyNCZfUwNTvBcaP4cRLlsyZB4HMjmbFLJY7Ke/YYIulL7
	 am3+rS1OH2IWccL0y/0bpb0E0TK2wqRzQDJVSmahjDBOxUonU/PYuHaW79HenTggz6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOl7xHiK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0E460A2630;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOl7xHiK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0962B1F01D62;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239283;
	bh=3r/MGNAlHJ2rNjiFautQwz8qDoA6elT2xoRwr7HsG+M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iOl7xHiK8pv7F2g22EjDDDwr23yqlbpt5n1FaS05Et0yss/ci0v2rdbOVUg6Itt0A
	 elfMMeAZLqNmkp2x0Sb+luObr2joT6TBJz98yNbYbBDLOxS+/8NIOyfx8abEQrxHYb
	 RCHvZzQ0bCrT7Ey0qlGl4aTT/T86bPHbr90IBVJiP7b0w3LAni7/XWCrYkBsYMMEoC
	 O3SqI0Lq18UPDYKea/+be0Zwid0kVeAyDyn88okP4Z43WQdmFj+OJKWBQCKcmcvL/y
	 MbBXheEpg5VqxlvCCz/Yu56JGd5VOPEplKnIO7n91hbrk9Z3b9Ay7Hr9AS8WbwjJgt
	 mZAKdofmnPKBw==
Date: Mon, 14 Dec 2026 10:08:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Magnus Damm <magnus.damm@gmail.com>, 
	Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	linux-media@vger.kernel.org, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>, stable@vger.kernel.org, linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH] media: rcar-isp: set driver data before video device
 registration
Message-ID: <20261214-stylish-hoatzin-of-penetration-f8e4b1@quoll>
References: <20261212043833.2932630-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212043833.2932630-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 12:38:32 +0800, Yuanfu Xie wrote:
> risp_core_io_create() calls video_set_drvdata() only after
> video_register_device() has returned. The device node becomes usable
> for open() inside __video_register_device(), as soon as the
> V4L2_FL_REGISTERED flag is set and videodev_lock is dropped, which
> happens before control returns to the caller. An open() arriving in
> that window makes risp_io_open() obtain a NULL driver data from
> video_drvdata() and pass it to mutex_lock_interruptible(&io->lock),
> causing a NULL pointer dereference.
> 
> Trace from a v7.3 KASAN kernel with the unmodified module; the
> registration-to-drvdata window was held open by a test module so an
> open() could land in it:
> 
>  BUG: KASAN: null-ptr-deref in __mutex_lock+0x109/0x1500
>  Read of size 8 at addr 0000000000000060 by task cat/87
>  CPU: 1 UID: 0 PID: 87 Comm: cat Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   __mutex_lock+0x109/0x1500
>   risp_io_open+0x3c/0xb0 [rcar_isp]
>   v4l2_open+0x11a/0x250
>   chrdev_open+0x159/0x370
>   do_dentry_open+0x253/0x850
>   vfs_open+0x5a/0x1b0
>   do_file_open+0x17c/0x2a0
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 0000000000000060
>  Oops: 0000 [#1] SMP KASAN NOPTI
> 
> 0x60 is the mutex magic word of &NULL->lock: io is NULL and lock sits at
> offset 8 of struct rcar_isp_core_io.  On a kernel without KASAN the same
> read faults and the opening task is killed by the Oops.
> 
> Move video_set_drvdata() before video_register_device(). The value only
> depends on the io argument and fields initialised earlier in the
> function, so it is ready at that point. If video_register_device()
> fails, the stale driver data is not consumed: risp_core_io_destroy()
> returns early for devices that were never registered.
> 
> Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on a v7.3 QEMU guest with KASAN and lockdep, running the module
> built from the unmodified driver source: an open() landing in the
> registration-to-drvdata window (held open by a test module, as described
> above) reported the trace above in 4/4 runs; with this patch applied the
> same trigger produced no report in the negative-control run.  Builds
> with W=1 and with default options before and after the patch with no new
> warnings.  The patch applies to torvalds/master b83b037f934ea2bc
> (git am) and checkpatch.pl reports no issues there beyond the missing
> Signed-off-by, which the sender adds before sending.
> 
> A reproducer is available privately on request.
>  drivers/media/platform/renesas/rcar-isp/core-io.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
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





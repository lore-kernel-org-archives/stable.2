Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239282;
	b=ZsQK362Gd2E3ZGqd7e2YSDl+neUneAiD66+XbbENeHuBlhee74zC1tmEtW65vAaSrrXd
	 vAuarlCiOdrF8ST5KPXKIDi5m5Vp97PMdMb7OcG+/Gswr4ZQ/r11G/nQmSXq8zKnlgxqP
	 A9klj/uz52O4+dgEs6bF7fYqxn4WxQN4ojdMpu1Cnhvn5Ll45JEf9T7VUKgAkBiwzlnIH
	 QrOpZLFBw9anww1bMD5HycGr5yLzMnJl0/OLW5EwIdDlbgVQ7Gs3GhLGVuz4XhSbIuaTC
	 rjm8suquWrb0jAw9zvEYUjCt0ZQOfc2On8hl4Hj2qV2DKtLC+K3eqKFN/IRnN6qmdbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239282;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=b32SDCNyTYxlPvdPmN0PdA7/d+jyRiUYpapj4cBvrWU=;
	b=j1hGoKL0moKNRgAUHeYLXpKmOr3aOLOYzgNUmdX8hH6Am/IcBBIoJDAHYfi/mMD0LFuc
	 1JaRLNMWeFcENzZpLxGEd7rqZColqGr3kheJCH2RGIGqDzG7njwTyTb97UA06Xko56Hha
	 l2O9YHtY840a+eutXGtIamfxu8kzXA2OJuEv9dTrQaLjahJEIMyvTpLuFxTxOgNloN3gx
	 PDmbxXLAPnX8EoCh01uG9SQs0xlLkDzPDI7qLkyg5oTVm5NDOu+pLBInzj5pRReeACEBa
	 9Kr7dlpZllEEmqea27CNsL6ntud7UYPEBhoFYM4LEc0YTYkstcDmhlxH4fjY35uYk7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmX5dCwj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DF860A2639;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmX5dCwj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27EB71F02821;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239282;
	bh=b32SDCNyTYxlPvdPmN0PdA7/d+jyRiUYpapj4cBvrWU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lmX5dCwj/k9yk8//5mQWgXZCKpElTaN47D5C1tovPDFI4ahABLRHhadBX9TCs4buY
	 6dcaXWbKmZRJNAu5kYyHNUcVnHNhmg25JrfxtkYyQkh6IbR/LskGIR2vv255ExmCQC
	 bvRkxmIv/ca47qncANBsszuB48OptyakxZqic80HVwwn7PBQaJiJf5Z3fwW1Zn/07j
	 6HIq5VdONcgwJHD6nTPtP9AKc/CL3cRq3Lr4vD6jLneWYOTT2R6BYEB3mRDe2ujiWP
	 kgLYOIVi7jl/nf0KpVluj1rLWKrF2/hYWX9fRk6EK5PnNpSbuGIc3N/CsZfZ/zlgod
	 TWcVhC4wpLdgw==
Date: Mon, 14 Dec 2026 10:08:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Daniel Almeida <daniel.almeida@collabora.com>, 
	linux-media@vger.kernel.org, stable@vger.kernel.org, 
	Mauro Carvalho Chehab <mchehab@kernel.org>
Subject: Re: [PATCH] media: visl: init bitstream state before
 video_register_device
Message-ID: <20261214-whimsical-macaque-of-mastery-93bb5f@quoll>
References: <20261212073901.3135279-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212073901.3135279-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 15:39:00 +0800, Yuanfu Xie wrote:
> visl_probe() publishes /dev/videoN with video_register_device()
> (drivers/media/test-drivers/visl/visl-core.c:479) before the bitstream
> tracing state is initialized.  INIT_LIST_HEAD(&dev->bitstream_blobs)
> and mutex_init(&dev->bitstream_lock) only run later in
> visl_debugfs_init() (visl-core.c:501, drivers/media/test-drivers/visl/
> visl-debugfs.c:20-22), which visl_probe() calls after the device node
> is already openable by userspace: __video_register_device() sets
> V4L2_FL_REGISTERED (drivers/media/v4l2-core/v4l2-dev.c:1111) before it
> returns, so a concurrent open() can reach visl_open() in that window.
> 
> With CONFIG_VISL_DEBUGFS=y, the module parameter
> bitstream_trace_frame_start set to a value >= 0 and
> bitstream_trace_nframes >= 1 (both default off: -1 and 0), debugfs
> mounted, and a decode job started in that window so that
> run.dst->sequence falls into [frame_start, frame_start + nframes)
> (visl-dec.c:641-644), visl_trace_bitstream() locks the still-zero
> bitstream_lock and lists onto the still-zero bitstream_blobs head:
> 
>   mutex_lock(&ctx->dev->bitstream_lock);        (visl-debugfs.c:68)
>   list_add_tail(&blob->list, ...);              (visl-debugfs.c:69)
> 
> Trace from a v7.3 KASAN + lockdep test kernel with the unmodified visl
> module (QEMU x86_64; the window between video_register_device() and
> visl_debugfs_init() was held open by a test module to make the race
> deterministic):
> 
>   DEBUG_LOCKS_WARN_ON(lock->magic != lock)
>   WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xa42/0x1500, CPU#1: visl-run/87
>   Call Trace:
>    <TASK>
>    visl_trace_bitstream+0x1e5/0x2f0 [visl]
>    visl_device_run+0x8da/0x2760 [visl]
>    v4l2_m2m_ioctl_streamon+0x9d/0xb0 [v4l2_mem2mem]
>    __video_do_ioctl+0x317/0x650
>    </TASK>
>   list_add corruption. prev is NULL.
>   kernel BUG at lib/list_debug.c:25!
> 
> With CONFIG_DEBUG_MUTEXES, CONFIG_DEBUG_LIST and
> CONFIG_BUG_ON_DATA_CORRUPTION this is DEBUG_LOCKS_WARN_ON(lock->magic
> != lock) followed by "list_add corruption. prev is NULL." (kernel BUG
> at lib/list_debug.c).  With CONFIG_DEBUG_LIST but without
> CONFIG_BUG_ON_DATA_CORRUPTION it is only a WARN and the list operation
> is skipped; without CONFIG_DEBUG_LIST, __list_add() writes through the
> NULL head pointer.
> 
> The same uninitialized state is also reachable without the race:
> visl_probe() error paths after video_register_device() succeeds call
> visl_debugfs_deinit() via visl_device_release(), which walks
> bitstream_blobs with list_empty()/list_for_each_entry_safe().
> 
> Split the two initializations into a new visl_bitstream_init() and call
> it from visl_probe() before video_register_device().  The helper is a
> no-op static inline when CONFIG_VISL_DEBUGFS is disabled, since the two
> fields only exist inside that #ifdef in struct visl_dev.
> visl_debugfs_init() keeps creating the debugfs directories, otherwise
> unchanged.
> 
> Fixes: 0c078e310b6d ("media: visl: add virtual stateless decoder driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Tested on a v7.3 KASAN + lockdep test kernel (c03c1a14507d, QEMU x86_64,
> no hardware: visl registers its own platform device), with
> CONFIG_DEBUG_MUTEXES, CONFIG_DEBUG_LIST and CONFIG_BUG_ON_DATA_CORRUPTION
> all enabled. With the unmodified visl module and
> bitstream_trace_frame_start=0, bitstream_trace_nframes=1, an M2M decode
> started in the window between video_register_device() and
> visl_debugfs_init() hits DEBUG_LOCKS_WARN_ON(lock->magic != lock)
> followed by kernel BUG at lib/list_debug.c:25 in visl_trace_bitstream()
> (4/4 runs). With only this change applied to the same setup, the same
> test completes cleanly with no warnings (1/1 run with this patch; 1/1
> with an earlier equivalent revision of it), and CONFIG_VISL_DEBUGFS=n
> builds with the patch. Tested on master b83b037f934ea2bca only by
> git am and checkpatch --strict (no full build there). A reproducer is
> available privately on request.
>  drivers/media/test-drivers/visl/visl-core.c    | 2 ++
>  drivers/media/test-drivers/visl/visl-debugfs.c | 8 ++++++--
>  drivers/media/test-drivers/visl/visl-debugfs.h | 2 ++
>  3 files changed, 10 insertions(+), 2 deletions(-)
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





Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239286;
	b=W7Bx5ivAK1jS70eP3JxuAeB+XcztPVHGIsjJHIFkUrDA3UAFNMi59iCp3cppv4shxB/C
	 C+H0rlrHrXBIs1d3Zk6jy9XgWWX1LvfPn0ffmZcBxGkjMZgkh0DOcuajODtIk2pAuoz65
	 yTZU1tHl9EkRHjjGH7dfrOeCiOAhrrtaYVo2+A9kpgS5HVGUrEdJc4aAPO7iUElDDRGyw
	 ZgHjvrZGf7mirpT9MK5pgdRVw1dc7A9AtzXCCq3js/1kWqS7NCRhtsNrVwxFNmJo/lfnN
	 gqxR1r/rhihz+XaF/cb1tBgHP0i2TVotLvWC9qxPYx5TIBKGsKJCjQnyF45qOErUt/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239286;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mCBhiyjy33YYTREn0w29yw9v39+4tHC5kzVNpVTHxDA=;
	b=0a4UzN3C19JenA1w+9Gc4H3xJTP7yFRmwUMMzECRgU1otuB/WMCs0Nkbo/TqHmk2ovpr
	 UB6yRCMVkHiHdcMijxwEyOWJgccp31auenAXi6P5xIVnAwpzswU5Dg4CW1UyyUDhj4V6x
	 ZOFxu4vB++rLFN99+a4pqBm5tc5VzQzWbG7fg3m7qTq+XIKFllzkQDyUsKrKZlVwtMWYi
	 ihupXwszW+w5wzYpOna8BZ0epAYshYSz/aqsX+uInaJLiRDpkK6ZZwZqoeX0X/Z5BqcLT
	 uX5idkVW6024d1Dz9scRQFWzqj6zqIgLmCz9Azj995eb1c9pa0jiKTJ4YzBwcjNJlkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=If9u01DJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40A560A3821;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=If9u01DJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 250281F02813;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239285;
	bh=mCBhiyjy33YYTREn0w29yw9v39+4tHC5kzVNpVTHxDA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=If9u01DJOycXgGz5a62ZU1QbQr2pLvO3ba3M3P4gnx0jPlZ0yNyiP3/M+X0P4zNnV
	 WxC1fOo3gYxy1UszT2I8wOHgSZpOwMmhX694dcvxvtpTPECFiAqbtLSCo5/TWrvtWM
	 OqjpGbvAHHdDaWnE7PuaOUQFF+lfqKoCHrzJk5Le4OjggyENHagdtffDy1SbuGoELv
	 ddOMxrSrjOUgRJBjDGVd+n7FG0J/VbearEGN15aa7xO4H/zEfd6RiPBTI/In1WkSjY
	 lrADBQPzYk8Dw9pYThlrK3IgtVLBHR1UAlhe9OZdU1PJjXlh1CLTjJbRDKX/sJ7FXD
	 UNtIlr7TwPmbg==
Date: Mon, 14 Dec 2026 10:08:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, Dmitry Osipenko <digetx@gmail.com>, 
	Jonathan Hunter <jonathanh@nvidia.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Thierry Reding <thierry.reding@kernel.org>
Subject: Re: [PATCH] media: tegra-vde: init m2m before registering the video
 device
Message-ID: <20261214-kind-bonobo-from-ganymede-9ec170@quoll>
References: <20261211152409.1718101-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211152409.1718101-1-yuanfuxie@stu.pku.edu.cn>


On Fri, 11 Dec 2026 23:24:08 +0800, Yuanfu Xie wrote:
> tegra_vde_v4l2_init() publishes /dev/videoN with video_register_device()
> before vde->m2m is initialized by v4l2_m2m_init().  A user can open the
> new device node in that window.
> 
> tegra_open() calls v4l2_m2m_ctx_init(ctx->vde->m2m, ...) with m2m_dev ==
> NULL; v4l2_m2m_ctx_init() only stores the pointer and does not dereference
> it, so the open succeeds.  When the file is released, tegra_release() ->
> v4l2_m2m_ctx_release() -> v4l2_m2m_cancel_job() takes
> m2m_ctx->m2m_dev->job_spinlock, dereferencing the NULL pointer.
> 
> Move v4l2_m2m_init() before the media/v4l2/video device registration and
> release the m2m device on the error paths that now sit after it.
> 
> Trace (v7.3, opening and closing /dev/video0 during the window):
> 
>  BUG: KASAN: null-ptr-deref in range [0x230-0x237]
>  Oops: general protection fault, probably for non-canonical address
>  RIP: 0010:kasan_byte_accessible+0x15/0x30
>  Call Trace:
>   <TASK>
>   __kasan_check_byte
>   lock_acquire
>   _raw_spin_lock_irqsave
>   v4l2_m2m_cancel_job
>   v4l2_m2m_ctx_release
>   tegra_release
>   v4l2_release
>   __fput
>   __x64_sys_close
>   </TASK>
> 
> Fixes: 24d5d2bafb46 ("media: staging: tegra-vde: Support V4L stateless video decoder API")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/media/platform/nvidia/tegra-vde/v4l2.c | 18 ++++++++++--------
>  1 file changed, 10 insertions(+), 8 deletions(-)
> Tested on Linux v7.3 (KASAN+LOCKDEP debug build) with a kick module that
> calls the unmodified tegra_vde_v4l2_init() and opens/closes /dev/video0 while
> video_register_device() has returned but v4l2_m2m_init() has not run yet:
> before this change the close crashes in v4l2_m2m_cancel_job() (KASAN
> null-ptr-deref), after it the same sequence completes with no report (3/3).
> Builds with zero new warnings (default and W=1); checkpatch --strict is clean.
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





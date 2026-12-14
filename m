Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239280;
	b=eaMVr4IUWzOgsZ0G6Fut2Wp03aRSm07QOlt0h7J5+XZOFxe/HmEKDUzEPT+6kzxV8oMn
	 /+OCvzFrdAPDOUpA38lri8n+2ORx+itTff5TF3ydz0Md5oa3RrsPDXHPsnPLUMrMGSTU/
	 sx95oKZgFFWm9RJxihljSg9DCriCq/YbEyIE6KnLHaJf3jmFKcWLGr5Yz9XnBmH/WzsAR
	 sneVbs0GB6IQQXy0WeauYCrg6GMXSSKgGJ3fKO2ws4Y8IELKrhV1tml0RA1/Az9gvcAW2
	 rhbSgEKWT+FaKV3sOnX7tYJhab/v076UAwmvniFUUp2wvdIblcy1jV3H9ieTC8hcRMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239280;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=09luYYenNq5J78j9DLFBgAFPR9HmRvDnahJcrrr6WCk=;
	b=guG+5FnttL2eE3eym8wEqUAZKYAsFE0Nw/RZHDPf3n5AAutaQrUDyphnQIYB4GM3EPzx
	 ScOeJmOaD53/yeSfWfZiILkmqEoV6VgAUSAH2byOVvEaZHKMThDbckuvvtjxr8cC7jvYk
	 Mkm0FZHWuEbtMbeCbwJ5Lpt3UloO4IPqKdoGz3T3ebGKVdr6A/TCbCrQGoy+8lAZuuELo
	 ktCRJdjRJJ8HSFvhLr8QMK2IR4zrKuSt6ROpKNwA/Y0c29TaY2nmQyNnaBfunz5OLQ9PS
	 7d2jnaLojzCU1vATTR3l0vSxiCV6X6XnW4CMsKz2BNflDblZNAmiQ9cWqRumC/G0BJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTwKav65;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB34606F0F7
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTwKav65
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55F451F01D7A;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239279;
	bh=09luYYenNq5J78j9DLFBgAFPR9HmRvDnahJcrrr6WCk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bTwKav65Np6D8AxCaviKAvyLb9SJTr+3Tpy36Ss/FjUocMlC+rn4BX3o/BAVv/AOE
	 pR17hG8lgDoT580pYG4KmgAmXqtd5QmlDU2pBsqD2MSkl9Z8Yl3arV0VL8L3WLddAM
	 ZobyJmS3/NUsZIhtoJTEOvTWkwUzd8hTje6KhZekKKFBnRm+FqMtb0hjNVgn0WIr09
	 UDQVJNiUaCnhMzq3ohtyQbJ21Z6VkBFTLKn/7L4S4eUCjUWoe//75nAgpioOsSYHKB
	 5trUl1E+L+NGWyBx9TC8Dn5yg3G1Y7WWVm1v8YxU8vA7tS8MzE3qowp0PuCyt+BCni
	 UqTQJ1HE9Jg6w==
Date: Mon, 14 Dec 2026 10:07:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, Maxime Ripard <mripard@kernel.org>, 
	Liviu Dudau <liviu.dudau@arm.com>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	David Airlie <airlied@gmail.com>, dri-devel@lists.freedesktop.org, Simona Vetter <simona@ffwll.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>
Subject: Re: [PATCH] drm/arm/komeda: Guard sysfs show handlers against
 unbound device
Message-ID: <20261214-analytic-ebony-bird-ae696a@quoll>
References: <20261212074151.3139471-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212074151.3139471-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 15:41:51 +0800, Yuanfu Xie wrote:
> komeda_platform_probe() publishes the core_id, config_id and aclk_hz
> sysfs attributes from inside komeda_dev_create(), but only assigns the
> device driver data after komeda_kms_attach() succeeds.  The show
> handlers resolve the komeda_dev with dev_to_mdev(), which returns NULL
> while dev->driver_data is unset or while mdrv->mdev is still NULL
> (the attributes become visible inside komeda_dev_create(), before the
> assignment that follows its return).
> 
> A user reading one of these attributes during probe therefore makes
> the show handler dereference NULL: core_id_show() reads
> mdev->chip.core_id at NULL+offsetof(struct komeda_dev, chip)+4 and the
> kernel oopses.  config_id_show() and aclk_hz_show() have the same
> problem.  Observed on a fabricated Mali-D71 platform device during
> module probe:
> 
>   BUG: KASAN: null-ptr-deref in core_id_show+0x1f/0x40 [komeda]
>   Read of size 4 at addr 0000000000000014 by task cat/96
> 
>   Call Trace:
>    <TASK>
>    core_id_show+0x1f/0x40 [komeda]
>    dev_attr_show+0x3b/0x90
>    sysfs_kf_seq_show+0x129/0x1b0
>    seq_read_iter+0x2a3/0x7d0
>    do_syscall_64+0x11a/0x610
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>    </TASK>
> 
>   RIP: 0010:core_id_show+0x1f/0x40 [komeda]
>   CR2: ...
> 
> Return -ENODATA from the three handlers when the device is not yet
> bound, and set the driver data before komeda_dev_create() so that the
> wide window between attribute creation and dev_set_drvdata() is closed
> as well; clear it again on the probe failure path.
> 
> Fixes: 26bd43a759963981ad685b3ed917abd9c41c65f8 ("drm/komeda: Build komeda to be a platform module")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Tested on Linux 7.4-rc6 (KASAN + LOCKDEP debug kernel, komeda built
> out-of-tree, driver unmodified, QEMU): probe is triggered by a stub
> module that fabricates an "arm,mali-d71" device tree node (fixed
> clocks, pre-written pseudo-MMIO registers) and creates the platform
> device; the race window is widened with a kretprobe module that
> busy-waits 1500 ms at the return of komeda_dev_create(), where the
> attributes are already published but the driver data is not set.  With
> the unmodified driver, reading core_id in that window hits KASAN
> null-ptr-deref in core_id_show with CR2=0x14, 3/3 runs; without the
> widening module the same read also faulted during probe in several
> runs (the natural window is short and other runs missed it).  With
> this patch the same read in the same harness returns -ENODATA and
> probe completes without any warning.  The patch was also git-am'd onto
> torvalds/master b83b037f934ea2bca81cc159e11e6814bb435ac7; a
> reproducer is available privately on request.
> 
>  drivers/gpu/drm/arm/display/komeda/komeda_dev.c | 13 ++++++++++++-
>  drivers/gpu/drm/arm/display/komeda/komeda_drv.c |  3 +++
>  2 files changed, 15 insertions(+), 1 deletion(-)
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





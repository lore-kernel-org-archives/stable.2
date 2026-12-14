Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239280;
	b=JYJ0PKcxmjjESjtuwh63LVO/+WYLxG0RSh84QU6DEJk7lfYGF23YZZGFCo0wQ2XzYYn5
	 llh5aYWOECM1WWFc0rJHhqhaKC8hC36egi/ZJO9S5oMQJjHbV6UCWMMNtpFAP41vLykoz
	 tUhDJ8cCJBqpB9lMY8EQ0GdEBcYYmwZRBhotINiunYT5hzE8DNrvyTGaMBokJ8f8nAr4K
	 9he4UgrHDShmrLi47VDvx/PbkVZoZecZY9z/lrC/6cxfZpZeO9h3DvfKTWIta72Kj0VqH
	 lSDuxuk2PGjKUrjEsjAiw0aZw8rIGXg3lZPVo7P95JMCg0qxrNBsSL+ZhzcOLHjGGHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239280;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cqPgkCcivdi21+RELwpdrqnxDtm6ZZ4XWlMv0DrCUzU=;
	b=DwxRdwQ4hbgj3j2SCiIm361oUwMc4IzY/dEPjbW+NBt2ZxK5gQOP5y07CX8vOolOx7Nv
	 P9a8lEAfW0C7buJEGzKbrP0DF6Eyi4Kx51NCJG/VbdOGQ+FfJZJt82vJn5p9/OEEXIX+E
	 I1ictMLDkj7yDHfUZQuoggizMQqBohUWdO/00nJrlOKF/zXSJV7xRhOg8mA8OmsIRbHrt
	 MCQOHkZq4IBbiYgLkmKn1kGrBKJZ8PIzoCJfg3S7M0Ptnuo/OTZDrou7XOVWE1PG/dctP
	 Zzd5LvON3g1yeUiYiXTzmc7k4wyueD51UTtKPp6rkcanq4BYGf4SuiOXPGcj2gdi+7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcFoSXST;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7D8606F0E5
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcFoSXST
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42DD71F01823;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239279;
	bh=cqPgkCcivdi21+RELwpdrqnxDtm6ZZ4XWlMv0DrCUzU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UcFoSXST0ERN1gDCVjF8deyY8G+XGejpiAhXtCj2OTsFvIlxSZQVuwvNXmTlFtzV5
	 D7EZIXXYGaaG3Dsae4SzEdYkLXgIKcvG1bSK7yyVA1Xjfx9VN4urX1sTSJt1u58+lw
	 tMLRNRWgNTdOm391d36Lt4LxSU6g9uMuq/fL53k4YFECFH7UXfwij5+lu6eibUMJkF
	 sH5QkjTn6Xa7EDV7lPaalZIJ+9qEwlyBOYf5LAG1khaaWXC6a0hG6rlX/bGrXwtajV
	 w2OeR+UXpJRFbh5qAckwVbRsQRM1TyMC3a5RA1Oi+/i1REjLltEMOUnQgk/J8dmIpK
	 3MqAkHPESLo4A==
Date: Mon, 14 Dec 2026 10:07:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: liviu.dudau@arm.com, maarten.lankhorst@linux.intel.com, 
	airlied@gmail.com, tzimmermann@suse.de, stable@vger.kernel.org, simona@ffwll.ch, 
	dri-devel@lists.freedesktop.org, mripard@kernel.org
Subject: Re: [PATCH v2] drm/arm/komeda: Publish sysfs attributes only after
 probe succeeds
Message-ID: <20261214-daft-rustling-rat-9e4b54@quoll>
References: <20261212074151.3139471-1-yuanfuxie@stu.pku.edu.cn>
 <20261212-b131-v2-v2-1-acfdf4ab84c0@stu.pku.edu.cn>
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
In-Reply-To: <20261212-b131-v2-v2-1-acfdf4ab84c0@stu.pku.edu.cn>


On Sat, 12 Dec 2026 21:53:42 +0800, Yuanfu Xie wrote:
> komeda_platform_probe() publishes the core_id, config_id and aclk_hz
> sysfs attributes from inside komeda_dev_create(), but only assigns the
> device driver data after komeda_kms_attach() succeeds.  The show
> handlers resolve the komeda_dev with dev_to_mdev(), which returns NULL
> while dev->driver_data is unset, so a user reading one of these
> attributes during probe makes the show handler dereference NULL:
> core_id_show() reads mdev->chip.core_id at
> NULL+offsetof(struct komeda_dev, chip)+4 and the kernel oopses.
> config_id_show() and aclk_hz_show() have the same problem.  Observed on
> a fabricated Mali-D71 platform device during module probe:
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
> Register the group through the driver's dev_groups, the way
> malidp_drv.c does, so that the driver core adds the attributes only
> after ->probe() has succeeded, when mdrv->mdev is fully set up, and
> removes them again before ->remove() runs.  No sysfs read can observe a
> half-initialized komeda_drv any more, and the attributes are no longer
> created and removed on every -EPROBE_DEFER retry.
> 
> Set the driver data right after allocating mdrv, before
> komeda_dev_create() and pm_runtime_enable(), so that the runtime PM
> callbacks find it, and drop the now duplicate store at the end of
> probe.
> 
> Fixes: 55223394d56b ("drm/komeda: Add sysfs attribute: core_id and config_id")
> Fixes: 5fcd055193c5 ("drm/komeda: Add ACLK rate to sysfs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Changes in v2:
> - Register the sysfs group through .dev_groups, so the attributes appear
>   only after ->probe() succeeds and are removed before ->remove(); the v1
>   NULL guards are dropped as dead code.
> - Drop the duplicate dev_set_drvdata() after komeda_kms_attach().
> - Point the Fixes: tags at 55223394d56b and 5fcd055193c5, which added the
>   sysfs group and the aclk_hz attribute.
> 
> Link to v1: https://lore.kernel.org/r/20261212074151.3139471-1-yuanfuxie@stu.pku.edu.cn
> 
> Testing: v1 was run on 7.4-rc6 (KASAN + LOCKDEP, QEMU) with komeda built
> out-of-tree from unmodified sources and the window widened by a 1500 ms
> kretprobe at the return of komeda_dev_create(): reading core_id in that
> window hit a KASAN null-ptr-deref in 3/3 runs, and the same read without
> widening also faulted in several runs; with the v1 patch the read returned
> -ENODATA and probe completed without warnings. v2 compile-tested with
> default and W=1; v2 runtime negative control was not rerun.
> 
> A reproducer is available privately on request.
> ---
>  drivers/gpu/drm/arm/display/komeda/komeda_dev.c | 15 ++++++---------
>  drivers/gpu/drm/arm/display/komeda/komeda_dev.h |  2 ++
>  drivers/gpu/drm/arm/display/komeda/komeda_drv.c |  5 ++++-
>  3 files changed, 12 insertions(+), 10 deletions(-)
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





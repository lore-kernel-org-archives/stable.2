Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239284;
	b=SqlVfQRGgIqU7kSZgCfB/LFhffzLuuuHy+749OaKMzLMs+CoPZ13H29uhrJypIQ8ARl5
	 v2+Gkt8psf5BlmcoFiWcLSCgx0Zs7wcwI7tvj3a9gHT+83pOWLvp6/iVTnNUo4zAcMAkb
	 aBJMFrublRHr6fQATbCpB53eWs5OuFJOvzl8/3Xn7Ln6uQvyfEcQPWkCEwwRI8Oz4gGxX
	 A9YAGwAqDVMisSAwF9jdzOZBR3uhpI8vBsse2kGw2k4AjU2GgaLVWYSWQ5q0DpENfMOCx
	 eLIk7A+8tHWM4cxvsVxxPOk/JRdhzXbD7XvAyqii97kytaszyNbl4MU3RvgbgSgHu8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239284;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8StKfBIfQ3omUWwSOnA+OrGFsEV+dDLTs/uLpz/ypLg=;
	b=4XJpB2PmtyfFtP1R3UTMaTdI90T9T533zJnFZjOLXl2rvfs2mtjxl7QWJblqGosp/E+q
	 5il+B+/AySoHDu2QbvQ1u1BeP6RPWTsoVyl8Qzg1uSeszzJ0lOTwlDKBQ55Po/nLg2Rn1
	 B2wuAOOwOIhc3EsuVHc3oX5xQ9xZC2pcqLTTpfSh3whEMM5r9ff8RGYgJ6IIQOanYKkAk
	 ga0korFCiwHBQbiEBamjZLhOdd+VAoY/l+zgQPqK5qnfiJ0qpztyaW137D4UywY4Rb0t/
	 M3YGdtIAfaJVvMO1BHusKKWv1SYpH+uxtGA9qKXfNIs3Dr7ulVygrw9IxvoeMiAvpCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoEVF5TG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5C96073958;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoEVF5TG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DB021F01824;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239283;
	bh=8StKfBIfQ3omUWwSOnA+OrGFsEV+dDLTs/uLpz/ypLg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RoEVF5TGmftQi9C/sJClArOVMzD972dl5GyAnHinSjByc9er+qQ7JlCqeF0IBKN4d
	 W/v+IA0yz1ZSx76HcT59pTSeloBxinngG78niyqHd9lf/wCrkl+jgwR5JL1X8fxJtB
	 KpCysCo0CBBZWi3vrS7n1njWoyS3dBYEZuY+tcPYhPPsIJpnyy6ymI/18w8CIKd4Hp
	 p/KZIxWRG1YgDm+sl+W7cb5kRPXPVI0T+O2SS3T7bcvwTJgT9ldlYR1tiVPitvWNkN
	 6pV0fbEvJGfYDX17+PGBxZyr5IpjGJLyvDv19oQbQ8p7iemt4MzRxPhgHzhYH8T0zF
	 UoFfERVqqIUrg==
Date: Mon, 14 Dec 2026 10:08:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, abhinav.kumar@linux.dev, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, mchehab@kernel.org, 
	dikshita.agarwal@oss.qualcomm.com, linux-media@vger.kernel.org, vikash.garodia@oss.qualcomm.com
Subject: Re: [PATCH] media: iris: set drvdata before registering the video
 device
Message-ID: <20261214-crab-of-splendid-honeydew-6e0ae0@quoll>
References: <20261212043748.2932141-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212043748.2932141-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 12:37:47 +0800, Yuanfu Xie wrote:
> iris_register_video_device() calls video_register_device() before
> video_set_drvdata().  video_register_device() fully exposes the device
> before it returns: the char device is added with cdev_add(), the device
> is registered with device_register() (which emits KOBJ_ADD and creates
> the /dev/videoN node), and V4L2_FL_REGISTERED is set, so a process with
> access to the node can open it at that point.  The driver private data,
> however, is only attached two statements later.
> 
> An open() arriving inside this window reaches iris_open(), which
> immediately does video_drvdata(filp); the returned pointer is NULL
> because video_device_alloc() zero-initializes the video_device and
> nothing else writes driver_data.  iris_open() has no check for this and
> passes core->dev to pm_runtime_resume_and_get(), dereferencing NULL.
> Opening the node inside that window gives:
> 
>  BUG: KASAN: null-ptr-deref in iris_open+0x80/0x780 [qcom_iris]
>  Read of size 8 at addr 0000000000000000 by task cat/90
> 
>  Call Trace:
>   <TASK>
>   kasan_report+0x96/0xd0
>   ? iris_open+0x80/0x780 [qcom_iris]
>   iris_open+0x80/0x780 [qcom_iris]
>   v4l2_open+0x11a/0x250
>   chrdev_open+0x159/0x370
>   do_dentry_open+0x253/0x850
>   vfs_open+0x5a/0x1b0
>   path_openat+0x96d/0xe40
>   do_file_open+0x17c/0x2a0
>   </TASK>
> 
> Move video_set_drvdata() before video_register_device().  The statement
> only depends on the local vdev and core, both already valid at that
> point.  If video_register_device() fails, the device is released through
> err_vdev_release without ever being usable, so the earlier drvdata
> assignment cannot be observed on that path.
> 
> Fixes: 38506cb7e8d2 ("media: iris: add platform driver for iris video device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on a 7.3-based x86_64 debug kernel (KASAN + LOCKDEP) with the
> unmodified driver built out-of-tree.  The race window was widened to
> 3 seconds by holding probe right after video_register_device() returns
> (kprobe), and the platform device was created by a helper module since
> the test kernel has no device tree; the driver code itself is untouched.
> An open("/dev/video0") inside the widened window hits "BUG: KASAN:
> null-ptr-deref in iris_open+0x80/0x780 [qcom_iris]" (3/3 runs); with
> only this patch applied, the same run produces no BUG, Oops or WARNING
> (1/1 run).  Applied to torvalds/master b83b037f934e and checkpatch.pl
> --strict is clean; no runtime test was done on master.  A reproducer is
> available privately on request.
> 
>  drivers/media/platform/qcom/iris/iris_probe.c | 4 ++--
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





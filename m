Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239278;
	b=HYn90+NtwGLFYBO+I2hs7xGsJEgbh4vaJA14FpbulUJu8U+Nq11FjQLDe+WAxaAMwkDB
	 iqgnX0cBbMm5S9YWOIk74TU8gdwNiS8Wk0C+DVXGunJMqP+wRhRziom8DMMcZnvkCjhmo
	 p1QYbu5ympcBLt8FABmDOjcegtImAzG5LxyC+KlzWb/9wZ8wY8w7qJc1XBLwVFwiIQbr2
	 47aUNIIchNwKyr38PTG0S16YtI78lvYlgr2tmxUf3i6GO4/r1GZHt8PoLgeihTpsRMujE
	 iKtRVhS569w7P0s3TR4LeBAAwFajMzno4Qb6eEIhl7gArThCSRCc/b/r+2hasQjjUXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239278;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EhKefCIz2GJsJeTAV29ffAUp49ySSbja98550oORSTw=;
	b=5NrNiNOqKYpaH4xHMrO7FPx4/+WHBiiLgSGXlNPVpu4YvmObXORcNc1ht+DbkdHBDX6j
	 argqUYv9s8c6spjwu9wOA+Bx0hqhdNm4hYz3zEWo0o0YjbKu96kp34LdrOjMD6/G6BHPb
	 9+p0JuTZrjMQx+3yt//Ibrl/yQTd7vaJ0hWd++HMmqbw99ZVIV7hFOOB6FDYswevM81Ih
	 pCz8dIeXG5eAxyFQpqRECtvENuVaEkbodSOM7nJBJYsfp/zm85ysGWZWwrVSKa52iXx5/
	 OaNuNKD4Awm8iS4+nivuv9XBnJVyGvOUHxbhwUxpwtjzF34IAFkX9j76QQZPVCJU5ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lfpb282c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35BA606DD8A;
	Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lfpb282c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B6881F01D63;
	Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239278;
	bh=EhKefCIz2GJsJeTAV29ffAUp49ySSbja98550oORSTw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lfpb282cxP/ZwsmVqv7GyCJu7U9xYnSSzbtJN57WbpEsgZhijA1HZg4eju9CZFEMq
	 +ACW0zmnKY+ctiYa9lF7KFPMwF47WN1swnHYoiqedsekmkoiTt1gsh1cY5EdhexHWq
	 YVhLvciJr0VJBonIgavulbTGrr9IrZ8ARKuw2wuatAQsjQk0hUrfY3twXLzDw8kHSu
	 CPMdGizL22k60HXJBZzVgUHUzRPzSRTiY3AUwRIEPno05lVIArDoknn7mQHnkRUR8n
	 ecNztjBmY+yQIAXjRqDPEVml8U+35ccFaefn/cp1kQXs748qQEaaci1kjreUY08EiH
	 072SZKwtiqd0A==
Date: Mon, 14 Dec 2026 10:07:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Simona Vetter <simona@ffwll.ch>, 
	Alex Deucher <alexander.deucher@amd.com>, dri-devel@lists.freedesktop.org, stable@vger.kernel.org, 
	David Airlie <airlied@gmail.com>, linux-kernel@vger.kernel.org, amd-gfx@lists.freedesktop.org, 
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>
Subject: Re: [PATCH] drm/radeon: initialize backlight data before registering
 device
Message-ID: <20261214-adamant-thoughtful-galago-34bd3d@quoll>
References: <20261212150538.3853426-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212150538.3853426-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 23:05:38 +0800, Yuanfu Xie wrote:
> radeon_legacy_backlight_init() allocates pdata with kmalloc_obj(),
> which does not zero the memory, and registers the backlight device
> before assigning pdata->encoder.  backlight_device_register() creates
> the sysfs attributes, including actual_brightness and brightness, so
> userspace can call radeon_legacy_backlight_get_brightness() or
> radeon_legacy_backlight_update_status() while pdata->encoder still
> holds uninitialized heap data.  Both callbacks dereference that
> pointer.  KASAN reports the read, and the same callback then faults
> on the stale value and kills the accessing task:
> 
>  BUG: KASAN: use-after-free in radeon_legacy_backlight_get_brightness+0x35/0x80 [radeon]
>  Read of size 8 at addr ffff888009456000 by task cat/945
>  Call Trace:
>   <TASK>
>   radeon_legacy_backlight_get_brightness+0x35/0x80 [radeon]
>   actual_brightness_show+0x5d/0xc0
>   dev_attr_show+0x3b/0x90
>   sysfs_kf_seq_show+0x129/0x1b0
>   seq_read_iter+0x2a3/0x7d0
>   do_sendfile+0x5a2/0x670
>   __x64_sys_sendfile64+0x142/0x160
>   do_syscall_64+0x116/0x5f0
>   entry_SYSCALL_64_after_hwframe+0x77/0x7f
>   </TASK>
> 
> Move the assignment of pdata->encoder and the backlight level and
> polarity setup before backlight_device_register().  The setup reads
> RADEON_LVDS_GEN_CNTL and only stores into pdata, so it has no failure
> path and does not affect error handling: when registration fails,
> pdata is still freed as before.
> 
> Fixes: 63ec0119d3720034dfd626c9785aefa5a6f972ca ("radeon: expose backlight class device for legacy LVDS encoder")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/gpu/drm/radeon/radeon_legacy_encoders.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, using
> QEMU's ati-vga device (model=rv100) and the radeon module built from
> the same tree.  The driver was loaded with backlight=1
> connector_table=2; a kretprobe on backlight_device_register() held the
> probe for 1 s after registration, and a reader on the second CPU read
> actual_brightness during that window:
> 
> - unmodified driver: KASAN use-after-free in
>   radeon_legacy_backlight_get_brightness() and the subsequent NULL
>   dereference in the same callback, 3/3 runs
> - with this patch applied: no report and the probe completed, 1/1 run
> 
> The module builds with no warnings before and after the patch (W=1 V=1,
> x86_64).  checkpatch --strict is clean.  On master b3b75d4f18c4 the
> order is unchanged and the patch applies.
> 
> A reproducer is available privately on request.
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





Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239278;
	b=pIxVXH+Eqs8PsJtIVusjFNIvhUQWz4J47cNdLl6RIUa/c20NDkM1DS21PyCQ4jJeBNuQ
	 efCIS4B9b5hFGU79EAuOq/2Egk85QS3jfWviuCyaqbywMnzIJhwES2YRpGDnJ7vpcbQIs
	 PYTGOBwyQdSUlxZVouVDlsG5XnytQQpc5yKd2QQLANSTYb18xOFzrdYEIMeCp5guDMlVN
	 LyBBGOZTcEr0/EXPdqgI0RxoumfqwIE9HPm1DMgvk3HAFBCLwtTmUael/WWRcC96XqFCu
	 9jyTMEucDEiuDlozZq0JVuUwP9iLGpNMxWuZrFk3+4H9yRGoz2H6YojWY4BVqPgdSAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239278;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BEy9A2WAv8LFZvr5VkqpXcapLzvwCEd6EpbgsqvasAQ=;
	b=Yvi2dt/digB3qV++j/ziQMv1F0/pl1AL6JAwFQVWpo8yoxW7sAO1jq4OWe5hg7hGvCRG
	 xA3ulKjlwAbn11Uq1T5PjOs7dm7g5V8nSYaODKW+bol8I88W+LADha0HFxWbEYPr3a0Lt
	 dhZEHrFOts/ST64Tq6c/iuGJ3/pZznAqrdbyEoE+elgDG2PhEf3nhehKBIJCGGsA2HBuT
	 DKUwv+PxOUT7UxRFI5CyqQU3N8i1cXG4AX1UGQpp9SF4NyEZYDkTtdrsT1AdGAkTt2jWX
	 AzqZpxSGJyPPoPq2ZHlbGEmCne6HfVVv/9IgBbRmJcro9lh47id3jWXhLNpNyJ9oW/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAhVRVSn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD12C606BF4E;
	Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAhVRVSn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E06D41F01D6D;
	Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239278;
	bh=BEy9A2WAv8LFZvr5VkqpXcapLzvwCEd6EpbgsqvasAQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GAhVRVSn44wzahr2kJ7gyflww1ug5a+Iq9HEBvs44Smv17Un6Y5DoiiIsD74Vmcon
	 y5hsl+4ikyFDrDlP8S9PRTAUr7d/zYXRkN0XB8hlHCvwZtqS01KN/CeMSrp5koQ1mP
	 QAXjFQEbhOMo6d3+wvRPCnC84dbWQ2Qukt0t7V/YmC5dpbZKMlnfggGZM4HKhOtS1M
	 bLlCr2XXj/n2KyOz0ukORGPbNbQmc8GSPQLFwKLs6n/2EwWr4xOuBUsiAjSRTVUm90
	 EfnWXbV3yQ9gweLlX/ObU6miIYxuRRFEGcprx0g+he6OPjqf7E+M1P6CCd5BA5Yg/R
	 PCbyxdGTAs2/w==
Date: Mon, 14 Dec 2026 10:07:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Alex Deucher <alexander.deucher@amd.com>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>
Subject: Re: [PATCH] drm/radeon: initialize backlight data before registering
 device
Message-ID: <20261214-nonchalant-subtle-ocelot-4eb8dd@quoll>
References: <20261212150010.3831162-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212150010.3831162-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 23:00:09 +0800, Yuanfu Xie wrote:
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





Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239282;
	b=ggRY9Jjhhaxl8tQ8XrmgxTe/yIjA6KMyGq90rjuoaId0QiJ6JJqd+5jKnp8oRe5ZX5OP
	 JdwS7Uggc34LQTJFN3dlK5LVv+lvyFyCJYK2NhjNkiPAlW37LKU2fGJW0KSzPfuc9GhxS
	 YJsxobdzaLfZ2m3GF5iBNP//GbIdXt8Gmw6d3lUIOkyZMl8B+85Yqu3uuWI2wOhoTjHoM
	 L+mbuFrbybKc8TpCAiDI0FZujcjdkoQvjssKF8iIbz8/9KqtntiL60CugO/SU6+LeAzaS
	 E/36YC7x2Jw3e9aa9eyilmY6UGluMhm1dDa+inEyXsNXAO+zqE50Z0pVMebYBwFWK6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239282;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1bpFAZpJEmY3+lYV71bWkZcbq94ZYRs2km7PSJ5f9Yo=;
	b=UataSdItZRz68UPcPamcDXXMd/q0AUt60MsLXuqyWhlK+9FnLe8E0N0iH0gOpPrP2jJA
	 rSAEW9sI5iWpsuGYp/z4m8JLz1cQ9kwaa3BLMJgPkhSDtnPhzah3HqumWxTccQNp7LUJs
	 6TihNlc+JSeF4E01W8rIndBzeWT6mlmUobMzgsBUVkTvckUXkqescUiNS4MPSIB3yaSpB
	 Ejf90Mh+Yp8znv2u4DZLw4tMhsFLvqiYIQHeZ97J+P03kAGNgmNkyBdtaUEEL6sNZ6nPL
	 UL2ydfGtthEOQ1a8ZCDyb+ue/pylgE+wdVv42tdGgBqvcvh+F2R1rSDCsrsCvuzeQ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKlEj0Bs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D8660A263D;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKlEj0Bs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E8C71F02833;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239282;
	bh=1bpFAZpJEmY3+lYV71bWkZcbq94ZYRs2km7PSJ5f9Yo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kKlEj0BsS5djiVJig8Duq1tT/Han/ztaqSbHQDkOcJUAe5JJ1f81alF88reMcQXXk
	 zdfJpMjLDulX1iPLEva7dMytGeCuR2AC0HD3MSxETrF/bbMAAVz3lU5e/lc6GFuvp1
	 LZ55CaSWK5HY7XcSefXM4ekiCiPmNOp4bZCbb4jBJLJW5wr/WAHt1UW0Qn4gykpHlc
	 YaumT0Kpvyh0FTSvx7bn2NUlUiZzJ0BcRQTgPKA6dTzLygd/0raH/nHKXchJ0h2E1B
	 LK9gP/nsFvvQwdvCRp+eshQDiY/cPm5cjqoUfOTzaIB5s1y1/sEZXf5daEF7Fz/jvW
	 0VfxLQPPTCzlQ==
Date: Mon, 14 Dec 2026 10:08:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: hansg@kernel.org, stable@vger.kernel.org, jorge.lopez2@hp.com, 
	linux@weissschuh.net, linux-kernel@vger.kernel.org, 
	platform-driver-x86@vger.kernel.org, ilpo.jarvinen@linux.intel.com
Subject: Re: [PATCH] platform/x86: hp-bioscfg: allocate password data before
 publishing
Message-ID: <20261214-amazing-serpent-of-serendipity-7cfedf@quoll>
References: <20261212074003.3136197-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212074003.3136197-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 15:40:02 +0800, Yuanfu Xie wrote:
> hp_init() publishes the string, integer, enumeration and ordered-list
> attributes to sysfs before the password attributes are populated.  The
> current_value store callback of a published attribute calls
> hp_set_attribute(), which dereferences bioscfg_drv.password_data in
> hp_get_password_instance_for_type(); the same store callback then calls
> hp_clear_all_credentials(), which dereferences the same pointer.
> 
> hp_alloc_password_data() runs after the other attribute types, outside
> the mutex taken by hp_init_bios_attributes(), and sets
> bioscfg_drv.password_instances_count before assigning
> bioscfg_drv.password_data.  A write that lands between the two
> assignments iterates over a non-zero instance count with a NULL
> password_data pointer and crashes in strcmp():
> 
>   BUG: KASAN: null-ptr-deref in strcmp+0x21/0x60
>   Read of size 1 at addr 0000000000000000 by task sh/77
> 
>   Call Trace:
>    <TASK>
>    strcmp+0x21/0x60
>    hp_get_password_instance_for_type+0x5d/0x90 [hp_bioscfg]
>    hp_set_attribute+0x32/0x140 [hp_bioscfg]
>    current_value_store+0xfc/0x1c0 [hp_bioscfg]
>    kernfs_fop_write_iter+0x1d7/0x280
>    vfs_write+0x602/0x7d0
>    ksys_write+0xc9/0x160
>    do_syscall_64+0x116/0x5f0
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>    </TASK>
> 
> On a kernel without KASAN the same access is a NULL pointer dereference
> oops.
> 
> Allocate the password data before the first hp_init_bios_attributes()
> call and drop the HPWMI_PASSWORD_TYPE case from
> hp_alloc_attributes_data() so the data is not allocated twice.  On
> allocation failure, unwind through the existing
> err_release_attributes_data path.
> 
> That path calls hp_exit_sure_start_attributes(), which passed
> bioscfg_drv.sure_start_attr_kobj to sysfs_remove_group() without a NULL
> check.  At that point the kobject is still NULL and sysfs_remove_group()
> dereferences kobj->sd.  Guard it the way
> hp_exit_secure_platform_attributes() already does; this also covers the
> pre-existing error path taken when kset_create_and_add("authentication")
> fails.
> 
> Fixes: 8646a3b5ee3a ("platform/x86: hp-bioscfg: passwdobj-attributes")
> Fixes: 63e8f906e94e ("platform/x86: hp-bioscfg: surestart-attributes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on Linux v7.3 (KASAN + LOCKDEP) as an out-of-tree build of the
> v7.3 sources, verbatim.  The natural race window is a single kzalloc()
> inside hp_alloc_password_data(); the runs below widen it, using a kprobe
> module that stalls inside that allocation, and an ACPI table providing
> the HP WMI GUIDs so that module load reaches the point where attributes
> are published.  With the unpatched driver, a concurrent write to a
> published current_value attribute during module load crashed the kernel
> in strcmp() via hp_get_password_instance_for_type() on every run (3/3);
> with this patch applied, the same setup runs clean (no KASAN report, no
> oops).  On torvalds/master e844957d87c0 the patch applies with git am
> and passes checkpatch --strict; it was not runtime-tested there (the
> runtime evidence was gathered on v7.3, c03c1a14507d; b83b037f934e and
> e844957d87c0 carry identical blobs for the touched files).  A
> reproducer is available privately on request.
> 
>  drivers/platform/x86/hp/hp-bioscfg/bioscfg.c              | 7 ++++---
>  drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c | 5 +++--
>  2 files changed, 7 insertions(+), 5 deletions(-)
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





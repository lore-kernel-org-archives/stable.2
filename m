Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239286;
	b=RKL/divsjlDjwjUJpyyLGTGZoWcUmnQM2uq74cgBLi+FoIC320emm1/Nkr0Oo51OS/EO
	 w4+pkRnCUcy3YquODxI7bU0ZaTevnFgfXrkGY6X5+6tlzpaUY7LtNubL/qWvpjh4rUz6t
	 RFHp3wuuS3IH/MnRO3viFf/hwwHF2xVPtHfZBG4FQjafNzOmq2IyrpxDpBCK16xPzxlet
	 KKbbGmxIOg1PhesMGYBHndwwHuLiWx+dPx5hRJ7Uy+xjI73gik4wC36c0IdDaGmQjxYGD
	 IqUxMBBk0Z+vTDKBYooKtKUIO1+mVBYJq2W+HZpibm2O4RqvaB+Vj37qMCNjbe4M/gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239286;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jZ6epEKC9ImV2xHSEmaxRE5/wXHfQUW9QsDKYzNAMpo=;
	b=b39reyRnkRN9v4yAyD7x5TQMxhOXqYJ+40j+ylWrXNeAu34Q+emoYMAAFvSXWCJGv8OE
	 X8oEZLjBFRau6tpOdqc2gkyqjLKnVWn3QFcjIXultOBJMhIFQxOIQrRAb3iAQ6cTjmywq
	 heg5S84TUf40NHPm6wCAU+39RRlllD0zo2t5DR19EqaPWzS6V5WBPweP6z+lGF9uMet10
	 /dS4D67Wy9Bmb853eUQyFQPDEBIcDOau2kWwBQWETwQb2TCIfzMOinCybSyYzzLr5th7y
	 Sk9fhCymxfuJj5p0f8rI8qA4fo/wDD3FahBQESqxvtNDUnJZr+VQg1vwUldI6MXQ+hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuHFz+DI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E9360A3822;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuHFz+DI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 334AD1F01567;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239285;
	bh=jZ6epEKC9ImV2xHSEmaxRE5/wXHfQUW9QsDKYzNAMpo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BuHFz+DIvk5HP6w5gQFXJClPLlz4DhKcoDEpO1TGk0EjKVZxz+bUQVniJgWaXCdag
	 xS+0FIpVEdQ6CRe4R/yRx/ZRCMXicm8maOgj923gKPwek2XtxHnlY5+2Snyr2aKsAJ
	 ms1WkwYJGpT6El/uuxHzUZlgsHJgYDVVSexRScTbDJ1nfi5wCn3a6laMBc1UiHQ0lJ
	 V9e/IyX9bngH7yJCQ/C2Be6n1o0yNNoFTDqr1KR9QgmyXAFNTlU2wJA1sVmz0MYbU5
	 jE4k67oj9j0rCieGsY9zVxnEAD3Pha/bRsG8IFPIJ7bhEPxkCSkpcJlOi8p1vxzGxW
	 k3YEhFzDV8oug==
Date: Mon, 14 Dec 2026 10:08:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: platform-driver-x86@vger.kernel.org, hansg@kernel.org, 
	ilpo.jarvinen@linux.intel.com, malattia@linux.it, stable@vger.kernel.org
Subject: Re: [PATCH] platform/x86: sony-laptop: publish sonypi after
 cur_ioport is set
Message-ID: <20261214-juicy-important-bobcat-904c29@quoll>
References: <20261211152143.1712811-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211152143.1712811-1-yuanfuxie@stu.pku.edu.cn>


On Fri, 11 Dec 2026 23:21:41 +0800, Yuanfu Xie wrote:
> sony_pic_probe() calls sonypi_compat_init(), which registers the
> "sonypi" misc device, before spic_dev.cur_ioport is assigned in the
> request_region loop. Once /dev/sonypi exists, an ioctl(SONYPI_IOCSBLUE)
> reaches sonypi_misc_ioctl() -> __sony_pic_set_bluetoothpower() ->
> sony_pic_call2(), which dereferences spic_dev.cur_ioport->io1.minimum
> without a NULL check. During the window between misc_register() and the
> assignment cur_ioport is still NULL (spic_dev is statically zero
> initialized), so the ioctl crashes the kernel with a NULL pointer
> dereference at address 0x3.
> 
> Trace from a v7.3 KASAN test kernel with the unmodified sony-laptop
> module; a kretprobe test module held misc_register() for 1 s so that
> /dev/sonypi existed while cur_ioport was still NULL, and a user-space
> program issued SONYPI_IOCSBLUE in that window:
> 
>  BUG: KASAN: null-ptr-deref in sony_pic_call2.isra.0+0x4a/0x1d0 [sony_laptop]
>  Read of size 2 at addr 0000000000000003 by task trigger/80
>  Call Trace:
>   <TASK>
>   sony_pic_call2.isra.0+0x4a/0x1d0 [sony_laptop]
>   sonypi_misc_ioctl+0x43e/0x4a0 [sony_laptop]
>   __x64_sys_ioctl+0xc6/0x110
>   do_syscall_64+0x116/0x5f0
>   entry_SYSCALL_64_after_hwframe+0x77/0x7f
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 0000000000000003
> 
> 0x3 is the offset of io1.minimum in struct sony_pic_ioport (ACPICA
> pack(1)).  On a kernel without KASAN the same read faults and the task
> is killed by the Oops.
> 
> Move the sonypi_compat_init() call after the request_region loop and the
> existing !spic_dev.cur_ioport check. Adjust the failure paths: when
> request_region fails, compat has not been registered yet, so jump to
> err_remove_input instead of err_remove_compat; when sonypi_compat_init()
> fails after the regions were requested, release them inline and jump to
> err_remove_input; the now-unused err_remove_compat label is removed and
> err_release_region falls through to sonypi_compat_exit(), which is only
> reached when compat was registered.
> 
> Fixes: 015a916fbbf1 ("sony-laptop: call sonypi_compat_init earlier")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/platform/x86/sony-laptop.c | 17 +++++++++++------
>  1 file changed, 11 insertions(+), 6 deletions(-)
> 
> Tested on v7.3 (c03c1a14507d, KASAN + lockdep) in QEMU with an SSDT
> providing a SNY6001 SPIC device and SMBIOS type 1 values naming a Sony
> VGN-B134P (needed to pass the driver's DMI table): with the unmodified
> module the NULL dereference above reproduced in 4/4 loads; with this
> patch applied the same procedure produced no report in 2/2 runs and the
> ioctl returned normally.  The natural window without the kprobe hold
> was not attempted.  Both module builds are warning-free (W=1 and
> default options).  On master b83b037f934e the change was only verified
> with git am and checkpatch --strict.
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





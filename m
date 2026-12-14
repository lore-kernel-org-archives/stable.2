Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239273;
	b=rQs1At0OiEUwa4kpGsMSw8Dc9WzpQTcPOXdRF1HwAI4HCVV9MZB8P0Qxkma6wAHJx2EC
	 altOEs2CrgjnHhewGV++PdYploVngILyWrhECwCe4Jj3nWcN+BHfVb21JqfOEF5ooEtf7
	 ePRgVEFvuRpqwU1sO6h1vozCpPe1HU/UcpJ2kenxbqkia4Nr3CPkAMSd1lQS7mWig5ci3
	 r1T7HY4v5cd88eyfRhdiMFndUemfzEjox3WCc5cOynqaVuXZbLqCopAmNgvcPKlZCbuae
	 X8DFmuFeiQzjilDTDGhNEH1d4DcXxpQOul/3ZbpsCqGJygWT+pa+XPvlH5JwD04PSNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239273;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yt9tZrmoGRPZnSICsTKFPumEETEm/lOgylwu0afKjDs=;
	b=qngzqg55r7aSOVaPNs4JJz0hOeUwUxMbsblTJOpjDFv2I9hQurmIwU/gGeWIT1I4+lCR
	 9kqkJNfXUT35zAGRf0ktKRovNg1siYck/M8alU+2eNcacxllPV7xxp2jxpmAcjbRHA25F
	 c6hyT934QAfBEWG6XMh0Jc4CUfUggaA6uY3Fz08COVUt+WcvEgtBDZ/6P+UYjTLlP0weL
	 0kS/5FVCBm8OyNOM7SRjaT11oJNidvsr/KEQ8SFL5pXlVXr7Sb839tv4lBbHUlc6NgW/z
	 ypq3hVnxWlhCh0zl5rqa7zgxYUIZ0GgHh0gHIwG+MArToCooU6NjbqlowpTnUvJFAbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i9AmcFgp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1E660A3806;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i9AmcFgp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79EA81F01572;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239273;
	bh=yt9tZrmoGRPZnSICsTKFPumEETEm/lOgylwu0afKjDs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i9AmcFgp+gdRRocPBFjIA4DmJBUkU9vQdkDjxBijrCwB0dI4l6qjh4KWULKuMHfQU
	 UFsV1jkQjkyeXPJuDoh9cUOodsWul4irifP3XeLdxFVZSBz1xNeUjqJc7PdXXDzO+Y
	 JviAtq+fRpdMDoh5kCXY7tLiLANS42YcGbj3sRC9gFMVAO98zfRFpybois7lxNrPIr
	 Wo7TgHrmiJv4IkTWvqnsMJ2Xxpfo/hEX5l8ESkj0LkUXhG/MSFeEtUdA5pyyTNUGZC
	 8OdlzZrcgyVt59ROdHDHQ8gUyP4d9MQhQfPAYNgzpWTlPVJosE2ghIiy/aAwRNdUbS
	 kNRKZPmeoxgnw==
Date: Mon, 14 Dec 2026 10:07:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Pawel Laszczak <pawell@cadence.com>, linux-usb@vger.kernel.org, 
	stable@vger.kernel.org, Roger Quadros <rogerq@kernel.org>, 
	Peter Chen <peter.chen@kernel.org>
Subject: Re: [PATCH] usb: cdns3: fix NULL deref in cdns_role_stop() during
 probe
Message-ID: <20261214-lumpy-nostalgic-pegasus-befebb@quoll>
References: <20261211192141.2238007-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211192141.2238007-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 03:21:40 +0800, Yuanfu Xie wrote:
> cdns_init() registers the USB role switch at drivers/usb/cdns3/core.c:439
> with allow_userspace_control set, so /sys/class/usb_role/*/role becomes
> writable as soon as usb_role_switch_register() returns.  cdns->roles[] is
> filled later: cdns_idle_init() stores the idle role driver at
> core.c:279, called from core.c:114, and cdns_core_init_role() runs only
> after cdns_init() has returned (drivers/usb/cdns3/cdns3-plat.c:169 and
> cdns3-plat.c:175).  cdns comes from devm_kzalloc_obj(), so
> cdns->roles[USB_ROLE_NONE] is NULL from the registration until
> cdns_idle_init() fills it.  Between core.c:439 and that point lie only the
> wakeup irq request at core.c:447, cdns_drd_init() at core.c:456 (ioremap
> and register reads/writes) and the spin_lock_init() at core.c:460, so the
> window is short rather than blocked on any outside event.
> 
> A write to the role attribute inside the window reaches cdns_role_set()
> (core.c:378), which calls cdns_role_stop() with
> cdns->role == USB_ROLE_NONE.  cdns_role_stop() reads
> cdns->roles[role]->state at core.c:61 without checking the pointer
> first, so it dereferences NULL + 0x28, the offset of state in struct
> cdns_role_driver, and the writing task is killed by an oops:
> 
>  BUG: KASAN: null-ptr-deref in cdns_role_stop+0x53/0xe0 [cdns3mod]
>  Read of size 4 at addr 0000000000000028 by task repro/86
>  Call Trace:
>   <TASK>
>   cdns_role_stop+0x53/0xe0 [cdns3mod]
>   cdns_role_set+0x9f/0xe0 [cdns3mod]
>   usb_role_switch_set_role+0x6d/0xd0 [roles]
>   role_store+0x85/0xf0 [roles]
>   kernfs_fop_write_iter+0x1f3/0x2b0
>   vfs_write+0x5fd/0x7d0
>   ksys_write+0xc9/0x160
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 0000000000000028
>  RIP: 0010:cdns_role_stop+0x53/0xe0 [cdns3mod]
> 
> cdns_role_start() has had the matching check (core.c:39) since the
> driver was added, and both functions are called one after the other from
> cdns_role_set(); the stop side never got one.  The role attribute is also
> writable by whoever holds the role switch through the role-switch class,
> not only through sysfs.
> 
> Return early from cdns_role_stop() when the slot is empty, as
> cdns_role_start() already does.  Inside the window this only skips the
> stop call; cdns_role_set() then runs cdns_role_start(), which reports
> -ENXIO for the same missing slot.  Outside the window nothing changes: a
> slot holding a role driver is never NULL.
> 
> Fixes: 7733f6c32e36 ("usb: cdns3: Add Cadence USB3 DRD Driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/usb/cdns3/core.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> Tested in a QEMU guest on a 7.4-rc6 kernel with KASAN and lockdep.  The
> driver is built unmodified from that tree as a module; a stub module
> registers a platform device named "cdns-usb3" with three dummy IRQs, 16 KB
> of reserved memory as its three MEM resources, and the usb-role-switch
> property.  A kretprobe on usb_role_switch_register() then holds the probe
> for 2 s, and a second CPU writes "device" to the role attribute inside
> that window: the report above in 3/3 runs.  Without the kretprobe the
> window lasts from usb_role_switch_register() to cdns_idle_init() and was
> not measured here.  With this patch applied, no report in 1/1 run, and the
> write returned -ENXIO.  checkpatch --strict is clean and the patch applies
> to master b3b75d4f18c4.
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





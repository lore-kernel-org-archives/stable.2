Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239277;
	b=fMQJ829X4E3grRKf5awrA9SOPFd20jSGZOwwC+hEzzd4lq751SbIPCcMn9W+4Fy2ASGn
	 0rw6NuZP93Lp+uav2L03WOvJ8MEHWIWH/WVv0Vs0jHtqfuEi7ctqfpTLWNRXLtH9Wymc/
	 a2FTcgHf08x4/1wcJ9G/IIrFjU7kt/K8QRBnflnxAhYsxX/+Kq1Lt1hsavMJPbOre6OS/
	 +St2utjCe2UyBiQ5FMwNLQ+EOUcKaAy8CHtQAjaCyXtiuC1dzrDxeTvFRDBSV1aeUkIOE
	 8IvpFZckyJYZsHW/SVWybWHZlWVGyTMoAQU60UIOX+y17gDO6ez0ARayy+5hdKEnpiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239277;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=N+UJTZGXzz9U5mJEdgPpB/szcRgxXcpiidyweBeKbxU=;
	b=ipEW23gOKsDhcWDviNVVw4l6calhfPQq/gEwLB9JGpIfrwva7+AhvtpZ+O2mNL+V8H/2
	 AQUGXdxCjpg6dmRKb9Ivh+GY11GYNPmoe8l3bXPkocP+tVv7tTf0eLgmUzZzBIm3daspr
	 WqRt4HM2u+WF4fWIgQaciCKlpXl1nWxl5P1pGqnFM8hk41smzUHg7ctA7bRLIyeiTPG2P
	 NmhuaIg4n9FWibnAbJc36/qlekWnnfyXEvt/44eG+z02CJR9QHlEakqOe4YfFRcg2oiC9
	 ZkMCiXmfUio2pVHdJ0qMGl+uz04w72tI2yMX9EF8T3oorxvkNw41uPZe3aSJIPolOwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcciwZvS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A25D606C83D;
	Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcciwZvS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D894D1F0156D;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239277;
	bh=N+UJTZGXzz9U5mJEdgPpB/szcRgxXcpiidyweBeKbxU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BcciwZvSOluDwKZUxdbKy7qNwXA6wlze8gu2FuHV8B6/eSmsKc1HR+E8M9vGGIyFi
	 oYVrNshKk+BAIGcdtxGhxtpkUGdSFJ6osk1s11vGmrlHp27/JtbH9XjnoaQ++a57VC
	 QNcWVw6AwrQpnuhyroHYjJJkvAswZr26HkhwD9QYN7jHeGdsNVtHOIt3g7bwjVm7zD
	 get+KcipZRN8injL1uc5CPPiYK1qJ1e5SCPnU3pDCGrY/ZFBOIKRcS0ooVN86r3gDe
	 gBw1tlakDYEV+a9nSwqVPzynZxbMs1jda2VIsevDYHih0VIzzZCaG5Oi5tQKU5vZBb
	 fTd/VbX/xsBlg==
Date: Mon, 14 Dec 2026 10:07:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-usb@vger.kernel.org, Kees Cook <kees@kernel.org>, 
	stable@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-kernel@vger.kernel.org, "Jiangong . Han" <jiangong.han@windriver.com>
Subject: Re: [PATCH] USB: usbmon: initialize mon_bus0 before cdev_add()
Message-ID: <20261214-uncovered-aggressive-flounder-ef1142@quoll>
References: <20261211145241.1633984-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211145241.1633984-1-yuanfuxie@stu.pku.edu.cn>


On Fri, 11 Dec 2026 22:52:40 +0800, Yuanfu Xie wrote:
> mon_init() publishes the usbmon character device before it initializes
> mon_bus0.  mon_bin_init() registers the device region with cdev_add()
> (drivers/usb/mon/mon_bin.c:1425), and minor 0 becomes openable there,
> while kref_init(), spin_lock_init() and INIT_LIST_HEAD() for mon_bus0
> run in mon_bus0_init() (mon_main.c:305, the three calls at :309-311),
> which mon_init() calls at :350, after mon_bin_init() at :347.
> 
> An open() of minor 0 in that window goes mon_bin_open()
> (mon_bin.c:678) -> mon_bus_lookup(), which returns &mon_bus0 for 0
> (mon_main.c:330) -> mon_reader_add(), which takes mon_bus0.lock (:41),
> links into mon_bus0.r_list (:54) and takes mon_bus0.ref (:57).
> mon_bus0 is a static object (:28) that is still all zero: the lock has
> magic 0, and list_add_tail() adds to a head whose prev is NULL, so
> __list_add() stores through a NULL pointer.
> 
> Observed on a v7.3 test kernel with CONFIG_DEBUG_SPINLOCK and the
> unmodified usbmon module, with an open() of minor 0 in that window:
> 
>  BUG: spinlock bad magic on CPU#1, dd/87
>   lock: mon_bus0+0x10/0xe0 [usbmon], .magic: 00000000, .owner: <none>/-1, .owner_cpu: 0
>  CPU: 1 UID: 0 PID: 87 Comm: dd Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   do_raw_spin_lock+0x160/0x1b0
>   _raw_spin_lock_irqsave+0x48/0x60
>   mon_reader_add+0x29/0x1c0 [usbmon]
>   mon_bin_open+0x1d0/0x270 [usbmon]
>   chrdev_open+0x159/0x370
>   path_openat+0x96d/0xe40
>   __x64_sys_openat+0xd0/0x140
>   do_syscall_64+0x116/0x5f0
>   entry_SYSCALL_64_after_hwframe+0x77/0x7f
> 
> Move the three initializations to the top of mon_init(), before the
> first call that can expose anything.  They take no resources, so the
> failure paths below them are unchanged.
> 
> Fixes: ecb658d387dc ("usbmon: bus zero")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/usb/mon/mon_main.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel (c03c1a14507d) with KASAN,
> lockdep, DEBUG_SPINLOCK, DEBUG_LIST and BUG_ON_DATA_CORRUPTION, usbmon
> built as a module from the unmodified v7.3 source.  A test module with a
> kretprobe on cdev_add() held the insmod thread for 2 s after that call
> returned, and opening minor 0 from the other CPU then reported "BUG:
> spinlock bad magic" for mon_bus0+0x10, "list_add corruption. prev is
> NULL." and "kernel BUG at lib/list_debug.c:25", with mon_reader_add()
> and mon_bin_open() in the stack, in 3/3 runs.  With this patch applied
> the same trigger opened minor 0 with no report, in 2/2 runs.
> checkpatch --strict is clean, and the patch applies to master
> 07aa4b02beee, where the order is unchanged.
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





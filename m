Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239274;
	b=TaBmflMS6PRUFEFsMn7Ee0RzqmF3Y4V1vZqSkKXU4dzgdpLmyq71KFHxmksEBxawyE52
	 e4SfZncS6GAbcAarBsTbIbXfMMErbkqPPlID060GMgT0eLHsQ5T6vKirzK3mgw8kkynSp
	 Fy7sbWknaoveBKVJF69bSGME/2seHBiBTDgEP1/AffSJmZjlr88yBd1dA+hIgNtriurwC
	 b4dUTS0xPtoH9LEXmigeYpAKEPGyPTe9MBqWP5HUZSiLJV3zfOBYjKPZ9Y+Sq0ok9CQCc
	 L2tEko6qRXIf5UW6UyQVSsgZGvzqCQRM3LhPrV8/ej8Mg3us6ENaxqqx8vL2dlY2jxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239274;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RxWzHkpEjPRRBXBXRW4mypDfOSaKxDveSyfnpmNl03U=;
	b=SY8ZNYtFJ9KCGn4MkZOqnZCZmGEH/ltgDHs00Zad2+g0VPasZwp/fWoOyon1UZHgpnhZ
	 2fRHIJoxMUpxazil7HWpdcSlbV989QQAEbaMoZLcIGEGLTuBcI8/UXVg3BN/YbvBZNJEo
	 kBye0tmO0awUNv0DNRw4sFPMGrFi7Mr1tnrkr5ffUB+v239C06Pi+AJ8rmkHPGtL6l8Bm
	 K87KFEWalyVup4EDOCGMbe5lvn+yQnQQ3ibIm1ab6s9Cl9v0ZsIE1wLxwYVdbCL8HC55s
	 sPo5igHbp9MWi+fBgRcDpUd2MwCtqa2pJVLhTG7TzjF9o3V3zF2+3YdnUIUMBFC1wyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4unxOil;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF20960A383E;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4unxOil
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37C351F01577;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239273;
	bh=RxWzHkpEjPRRBXBXRW4mypDfOSaKxDveSyfnpmNl03U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O4unxOil/kA8UQm1sf1pv3YACOHM5ihQmRcNgSyGbqtOpOldR/z8PnJRgW/AYQVMA
	 PYJaaIKWmNIJFRKLt8OlZ4EE87EQsZj+dtqfDOx94hqO0mRQdPMgq8zxDlYgRDIHmq
	 /gmy6DVC8OTFjeTzPxEusNydv75inX1rX1iXR4dQA4mCwYFtOLCaApDRU+bherEd+O
	 GHeRdgzNs36mh8QSfXekZa6gT9ZN6cR8vw+Gdv3EOfhQx+meIq49qsMZ42QG6e/TiB
	 vv9bvpvA4Ha5x3pgzNxEXqK7GXfQ4lr7ihlTXbv8fDTjM1rW93kD0x6AIRZW1goYDg
	 QFYIYEIDAaSEw==
Date: Mon, 14 Dec 2026 10:07:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Arnd Bergmann <arnd@arndb.de>, Scott Branden <scott.branden@broadcom.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Subject: Re: [PATCH] misc: bcm-vk: create tty workqueue before requesting its
 IRQ
Message-ID: <20261214-likable-warm-gecko-3ab3eb@quoll>
References: <20261212150537.3853350-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212150537.3853350-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 23:05:37 +0800, Yuanfu Xie wrote:
> bcm_vk_probe() requests up to six MSI-X vectors with IRQF_SHARED up
> front; the loop that arms bcm_vk_tty_irqhandler is at
> drivers/misc/bcm-vk/bcm_vk_dev.c:1386-1393 (master b3b75d4f18c4; the
> file is identical to 292ac9b693fa). vk->tty_wq_thread, the workqueue
> that handler feeds, is only created by bcm_vk_tty_init(), called at
> bcm_vk_dev.c:1448, which runs INIT_WORK() and
> create_singlethread_workqueue() at
> drivers/misc/bcm-vk/bcm_vk_tty.c:279-280.  The handler itself
> (bcm_vk_tty.c:52) calls queue_work(vk->tty_wq_thread, ...) with no guard
> (:56) -- unlike the msgq and notification handlers, it does not check
> bcm_vk_drv_access_ok() first.  misc_register() at bcm_vk_dev.c:1413
> additionally publishes /dev/bcm-vk.N before INIT_WORK() (:1419),
> create_singlethread_workqueue() (:1422) and bcm_vk_msg_init() (:1429),
> so an open() can reach bcm_vk_open()
> (drivers/misc/bcm-vk/bcm_vk_msg.c:974) and the spin_lock(&vk->ctx_lock)
> in bcm_vk_get_ctx() (:218) while that lock and the pid hash lists are
> still zeroed; they are only initialized in bcm_vk_data_init()
> (bcm_vk_msg.c:941-953), reached from bcm_vk_msg_init().
> 
> Once devm_request_irq() has returned, the tty vector is enabled and an
> interrupt from the card runs bcm_vk_tty_irqhandler() with
> vk->tty_wq_thread == NULL; vk comes from a zeroed allocation
> (bcm_vk_dev.c:1292).  queue_work() ends in __queue_work()
> (kernel/workqueue.c:2416 on master), whose first use of wq reads
> wq->flags (:2428) -- a read through the NULL workqueue pointer.
> 
> Trace from a v7.3 KASAN test kernel with an unmodified bcm_vk module.
> The probe thread was held for 1.5 s right after misc_register() by a
> kretprobe test module -- in this driver misc_register() sits between the
> tty IRQ request and bcm_vk_tty_init() -- and a test stub kernel thread
> injected the tty MSI-X interrupt every 20 ms during the hold:
> 
>  BUG: KASAN: null-ptr-deref in __queue_work+0x96/0x970
>  Read of size 4 at addr 00000000000001c0 by task bcmvk_stub_fire/98
>  CPU: 1 UID: 0 PID: 98 Comm: bcmvk_stub_fire Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  Call Trace:
>   <IRQ>
>   __queue_work+0x96/0x970
>   queue_work_on+0x7c/0x80
>   bcm_vk_tty_irqhandler+0x31/0x40 [bcm_vk]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_edge_irq+0x1a1/0x360
>   handle_irq_desc+0x60/0x80
>   irq_work_single+0x94/0x110
>   irq_work_run_list+0x46/0x60
>   irq_work_run+0x18/0x30
>   sysvec_irq_work+0x6b/0x80
>   </IRQ>
>  BUG: kernel NULL pointer dereference, address: 00000000000001c0
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> 0x1c0 is the offset of the flags member of struct workqueue_struct in
> the test kernel.  The fault is taken in hardirq context and the kernel
> panics ("Fatal exception in interrupt"); on a kernel without KASAN the
> same read faults directly.
> 
> Request the MSI-X vectors after bcm_vk_tty_init() and the message queue
> init, and register the misc device last, so that an interrupt or an
> open() never reaches state that is not set up yet.  The error paths
> follow the moves: a failed devm_request_irq() or a failed
> misc_register() unwinds through bcm_vk_tty_exit(), the panic notifier,
> the workqueue, the name and the ida and then reaches the IRQ loop, which
> frees exactly the vectors requested so far and, after the handlers are
> stopped, cancels the pending tty work and destroys the workqueue that
> bcm_vk_tty_init() created; a failed bcm_vk_trigger_autoload() now
> deregisters the misc device first; and a failed
> create_singlethread_workqueue() jumps straight to err_kfree_name,
> because at that point nothing has been registered.
> 
> Fixes: 91ca10d6fa07 ("misc: bcm-vk: add ttyVK support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/misc/bcm-vk/bcm_vk_dev.c | 83 +++++++++++++++++---------------
>  1 file changed, 43 insertions(+), 40 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep.  With
> the bcm_vk module built from an unmodified v7.3 source, a kretprobe test
> module held the probe thread for 1.5 s right after misc_register() and a
> test stub injected the tty MSI-X interrupt every 20 ms inside the hold,
> which produced the report above in 1/1 run.  With this exact patch
> applied, no report in 2/2 runs; /dev/bcm-vk.0 was created,
> /proc/interrupts counted the injected vector and the guest shut down
> normally.  The patched module builds without new warnings (the single
> W=1 warning is the same -Wformat-truncation warning the unmodified
> driver already produces), and checkpatch --strict is clean.  The probe
> order is unchanged on master b3b75d4f18c4, where the patch applies.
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





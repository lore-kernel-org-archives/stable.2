Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239285;
	b=MAJksSECrVd/g6OP5oBs4oNLDgJZy6UPLoaaJN3QPdF0zF+BmG4Y9NCCceFoSDhsphhW
	 fe1FZEsrWcW2wNDcRlyg1+Xpc5IsCvjnKqF7tlLAmiusLvYV+PgvcX+z2RZZcGnaI6/4d
	 nyCohw6hVhZbSvM7COhnq/UQkC9ptqFHfx+8SaTB+YPIvkH8iQ3HygxLetX6ZZKIT90XS
	 rcoiLiK90b3M+rApLu4NwPtBf08pqHz0rMkTO0cM9s3F034Nl9tX9IphSaqEriikpZwE/
	 gb0jb+e6uzf/QuTsCZHBoaJZLmN57OS/qFL4MmDSpcGXT23YiL43MA6y2NQkQcnBGVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239285;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tK4hKK9Piac9c21miiHZsAaaroE0K2s46mh/tdMlcj4=;
	b=GNtGSo4L2wBxDl86BktseI0SYmMoXaVR0kzWPNPoefYnEp6xeTabzYWb+0qWnQTAXnOI
	 jUihizd+Op9yCNlnwATzt+Axdx+PQXMFaxLeA7iWRbwfHo66BP7N7DyNQauVKWONHLLkp
	 6VC38esZ2QG6wi4bLmrPo5ZcvO2TAtlX84+1G5mtLcmV3MAqfryftVTpGuv/g65F8m4Ye
	 NCduoNslb5Tp5zdcOMTqWg0AfYoqUUQY37zXLWXD+IocPeXFaxJO9/jzH95UtFsEaCFVm
	 kmBJ+g1xBfMayP+VfWhd3FDNaCcjTUFy5U2wlQMluYyq1RIvjsJ9t0t0lkMzJu42CXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y/Qoi7da";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04943606A339;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/Qoi7da
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 703C91F01D70;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239284;
	bh=tK4hKK9Piac9c21miiHZsAaaroE0K2s46mh/tdMlcj4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y/Qoi7daNFP4KOJOtl48sMlGVbgXFlXeGt51NcHcaSOMFFNWZVg/VOBtoSZ90vIzh
	 Kx11q5luQ8uXtUdGC/F3xUui3GYmgGI5YbV8S0wEoe50eEf8kM9AtR6VG8ff9vq8Wj
	 sQjpyDoPbhO+nGe8uwLQ9RGgsveiFWEVVhaTo/pb8tfu/dhO5UKLfSfSbC42Iujva8
	 1LF7umr2BLZ8gaAm4sw4EaDkrg30HDmIclCbu4IJxhc3pb6jLzoqtB/bkA5PW1oi9v
	 JlDYa3ktQns2qdnZfoSRqGh03uIZc5DLryOvH3x114ZtAZ67CQCCEhJ2zzwtpcVJd2
	 QCjIcPz5vedrw==
Date: Mon, 14 Dec 2026 10:08:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-rpi-kernel@lists.infradead.org, stable@vger.kernel.org, 
	Ray Jui <ray.jui@broadcom.com>, linux-arm-kernel@lists.infradead.org, 
	Scott Branden <scott.branden@broadcom.com>, linux-kernel@vger.kernel.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>
Subject: Re: [PATCH] mailbox: bcm2835: fix NULL deref in IRQ handler during
 probe
Message-ID: <20261214-eminent-bullfinch-of-defiance-9be5d6@quoll>
References: <20261211192607.2249341-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211192607.2249341-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 03:26:05 +0800, Yuanfu Xie wrote:
> bcm2835_mbox_probe() calls devm_request_irq() at
> drivers/mailbox/bcm2835-mailbox.c:159 and allocates
> mbox->controller.chans at :170 (master b3b75d4f18c4).  The request passes
> IRQF_NO_SUSPEND but not IRQF_NO_AUTOEN, so __setup_irq()
> (kernel/irq/manage.c:1771) starts the line before devm_request_irq()
> returns and the handler can run while probe is still between the two
> statements.
> 
> bcm2835_mbox_irq() takes &mbox->controller.chans[0] (:70) and hands it
> to mbox_chan_received_data() (:75), which dereferences chan->cl
> (drivers/mailbox/mailbox.c:152).  chans is NULL in that window, so the
> first access is a read of struct mbox_chan.cl at offset 16 of a NULL
> pointer:
> 
>  BUG: KASAN: null-ptr-deref in mbox_chan_received_data+0x1c/0x50
>  Read of size 8 at addr 0000000000000010 by task repro/85
>  Call Trace:
>   <TASK>
>   mbox_chan_received_data+0x1c/0x50
>   bcm2835_mbox_irq+0x8b/0xe0 [bcm2835_mailbox]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_level_irq+0x120/0x250
>   handle_irq_desc+0x60/0x80
>   ...
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 0000000000000010
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> The interrupt is level-triggered and probe neither clears the pending
> message nor the receive enable bit, so the window is reached when the
> firmware or a previous kernel (kexec) leaves MAIL0_CNF bit0 set and a
> message in the FIFO before the driver binds.  Nothing on the path checks
> chans, the controller registration or chan->cl; the MAIL0_STA
> FIFO-not-empty test (:72) is the condition that lets the handler
> proceed, not a guard, and probe and the handler share no lock.  A driver
> binding is required, so an unprivileged user cannot reach this.
> 
> Moving the allocation earlier is not enough on its own: chan->cl is set
> only by __mbox_bind_client() (drivers/mailbox/mailbox.c:367), and no
> client can bind before devm_mbox_controller_register() at :174, so cl is
> NULL for the whole window wherever chans is allocated.  Clear MAIL0_CNF,
> which gates the receive interrupt, before the handler is installed - the
> write bcm2835_shutdown() already does at :106 - and move the chans
> allocation and the rest of the controller setup ahead of
> devm_request_irq().  bcm2835_startup() (:97) enables the interrupt again
> once a client is bound, and by then cl is set.
> 
> Fixes: 0bae6af6d704 ("mailbox: Enable BCM2835 mailbox support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/mailbox/bcm2835-mailbox.c | 11 ++++++-----
>  1 file changed, 6 insertions(+), 5 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
> bcm2835-mailbox module built out of tree from an unmodified v7.3 source
> and bound to a stub platform device.  A kretprobe held the probe for 3 s
> right after request_threaded_irq(); inside that window a stub kernel
> thread called generic_handle_irq() on the line, the same path into the
> driver as a hard interrupt (handle_level_irq -> handle_irq_event ->
> __handle_irq_event_percpu -> action->handler).  The report above appeared
> in 4/4 runs.  With this patch the same test gave no report in 2/2 runs
> (the stub observed MAIL0_CNF cleared by the driver and did not deliver).
> The two failure returns left in probe (the chans allocation and
> devm_request_irq) both unwind through devm; no new resource needs to be
> released by hand.  checkpatch --strict reports 0 errors, 0 warnings and
> 1 check (the alignment of the moved devm_request_irq() continuation
> line), the same check checkpatch reports on the unmodified file.  The
> order is the same on master b3b75d4f18c4, where the patch applies.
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





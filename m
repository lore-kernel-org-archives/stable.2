Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690680;
	b=lDZwnray2Kif96+MiVx8NLidKkhB4d8k4XWnWZX+lmltVyJbF82grjxrEbL3D1z/GnjA
	 9OyLdkiSqrfXinRp+2bepdY9lqH2xIOXxXKrx+yqeSa8IbdS4RYnviv9IcNduodL+V1HM
	 2/nObSqyHgXIR07z+2nh3d4jMu3adriTpZnxP5ChZo5sh1idzReI71cx5D1P5lwIz/nUI
	 aRdpj6dvfGjtQ/hXdxrlmdVRzIDJEcbyjH+WQZXylzrLImE0xK569RLl0GUcYj9sqGzCZ
	 ATp1vq8vVT9l7leMoQJ0TldxhMMbsHoNuW5Usuw9g39/GsAnW2Fo4hogKZjPBlEWVJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690680;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mhtSir/6m3PNf/5MDU3FwQR2Bt8rNIw7D+gwtRzhgXg=;
	b=n/IGlVUBd5JOoOtCV9LOv65PXM48XETQONTAT4qI4u2PiWHCIx1ZVF4VBtEt+Cozuw8i
	 RUgd4tPm8df+YXS8C0ZsEVwZPpXgsndTZDNG3bMpsyG9HJ5mzhmNxgCRRfstKRqvpl297
	 fuoAFJ7Zy7J+0OK41Sq96BdtlfeHZ37qssF1mv6VoreTW88TfAyr2ZbJFEU4WYyWOl5O5
	 DzlvK+UdYR6K+s7QP71RjdZ5HutdZI9aXkaXvRAuRQBqiH/XRcpmrh0LyWKxszkaeKH7o
	 YCgxk0QznURDaffqe4WrxstTJuWalnISMb2R44rIScdIXiCSmhVqbUWOxmZy0iXAteA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tOZQKMBA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914A7606A68D;
	Tue,  8 Dec 2026 00:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tOZQKMBA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EAD61F00A17;
	Tue,  8 Dec 2026 00:44:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796690680;
	bh=mhtSir/6m3PNf/5MDU3FwQR2Bt8rNIw7D+gwtRzhgXg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=tOZQKMBAVDG5rEyAOGCk7Vx/TT5i+Iz15fWuHCANZ1gDYT4WVrii9+b3rTPog6GQ3
	 w85NaCff8FGdmTFho+D5NNevVxTgKrLOAIhERNPWMAztMyj+eXjj93Y9GgZLSrfZvW
	 LosPtO27MmyrN7bvTo5K3G8wViAoQbvBfZEDjVnA=
Date: Tue, 8 Dec 2026 09:44:37 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Kees Cook <kees+treewide@kernel.org>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	=?iso-8859-1?Q?=22Uwe_Kleine-K=F6nig_=28The_Capable_Hub=29=22?= <u.kleine-koenig@baylibre.com>,
	Jin Qian <jinqian@android.com>, Yurii Zubrytskyi <zyy@google.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Bjorn Helgaas <bhelgaas@google.com>, stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] platform: goldfish: pipe: Fix NULL deref in open()
 during probe
Message-ID: <2026120850-impending-avalanche-1b65@gregkh>
References: <15740C8F-368D-47BE-9772-D2423B8903D7@stu.pku.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <15740C8F-368D-47BE-9772-D2423B8903D7@stu.pku.edu.cn>

On Tue, Dec 08, 2026 at 02:46:45AM +0800, Yuanfu Xie wrote:
> goldfish_pipe_device_init() requests the IRQ and calls misc_register()
> before it allocates dev->pipes and dev->buffers, so both are still
> NULL when the interrupt handler can run and /dev/goldfish_pipe can
> be opened.
> 
> If an open() is served while probe is still between misc_register()
> and those allocations, goldfish_pipe_open() finds
> dev->pipes_capacity == 0 and dev->pipes == NULL.
> get_free_pipe_id_locked() then takes the grow path, where
> kzalloc_objs(*pipes, 0) returns ZERO_SIZE_PTR, and the store
> dev->pipes[id] = pipe faults:
> 
>  BUG: KASAN: null-ptr-deref in goldfish_pipe_open+0x17c/0x3e0
>  Write of size 8 at addr 0000000000000010 by task sh/82
> 
>  Call Trace:
>   <TASK>
>   goldfish_pipe_open+0x17c/0x3e0 [goldfish_pipe]
>   misc_open+0x1a0/0x1f0
>   chrdev_open+0x159/0x370
>   do_dentry_open+0x253/0x850
>   vfs_open+0x5a/0x1b0
>   path_openat+0x96d/0xe40
>   do_file_open+0x17c/0x2a0
>   do_sys_openat2+0xbe/0x160
>   __x64_sys_openat+0xd0/0x140
>   do_syscall_64+0x116/0x5f0
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 0000000000000010
>  Oops: Oops: 0002 [#1] SMP KASAN NOPTI
> 
> Later in the same window, with dev->pipes_capacity already set but
> dev->pipes or dev->buffers still NULL, the same path reads
> dev->pipes[id] and writes dev->buffers->open_command_params through
> NULL. An open() loop racing the probe reached the dev->pipes[id]
> read without any artificial delay.
> 
> misc_open() calls ->open() with misc_mtx held, so the task that faults
> dies with the mutex held: afterwards every open() of a misc device
> blocks, and the driver can no longer be unbound.
> 
> Allocate dev->pipes and dev->buffers first, then request the IRQ and
> register the misc device. The interrupt handler reads dev->buffers,
> so the allocation has to precede the IRQ request as well. The error
> paths of devm_request_threaded_irq() and misc_register() now free
> both buffers.
> 
> Fixes: 726ea1a8ea96 ("goldfish_pipe: An implementation of more parallel pipe")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
> the platform device supplied by a stub module. The probe was stalled
> for 1 s after misc_register() with a kretprobe, and open() on
> /dev/goldfish_pipe was issued from the second CPU during the stall:
> 
> - unmodified driver: the oops above, 10/10 runs; with master's file
>   (its devm_kzalloc_obj() line spelled as in v7.3, see below), built
>   as a module the same way: 2/2
> - with this patch applied: no splat, 3/3 runs; open() after probe and
>   unbind behave as without the patch. The module for this was built
>   from the patched goldfish_pipe.c for the v7.3 kernel, with
>   devm_kzalloc_obj() in goldfish_pipe_probe() spelled as in v7.3.
> 
> On master (d14d00a5fea1) the patch was compiled as a module with W=1
> (no compiler warnings) and checked with checkpatch --strict; it has
> not been run on a master kernel.
> 
> On master 292ac9b693fa (v7.4-rc6) the unmodified driver, built as a
> module from that tree, was run with the same stub platform device and
> the same 1 s stall on a v7.4-rc6 kernel: 6/6 runs hit "BUG: KASAN:
> null-ptr-deref in goldfish_pipe_open+0x191/0x3f0 [goldfish_pipe]",
> with the same write of size 8 at address 0x10, and the allocation
> order in goldfish_pipe_device_init() is unchanged.
> 
> The reproducer is available privately on request.
> ---
>  drivers/platform/goldfish/goldfish_pipe.c | 47 +++++++++++++----------
>  1 file changed, 27 insertions(+), 20 deletions(-)
> 
> diff --git a/drivers/platform/goldfish/goldfish_pipe.c b/drivers/platform/goldfish/goldfish_pipe.c
> index e30128e771ca..8e15becc95ab 100644
> --- a/drivers/platform/goldfish/goldfish_pipe.c
> +++ b/drivers/platform/goldfish/goldfish_pipe.c
> @@ -805,30 +805,17 @@ static int goldfish_pipe_device_init(struct platform_device *pdev,
>  {
>  	int err;
>  
> -	err = devm_request_threaded_irq(&pdev->dev, dev->irq,
> -					goldfish_pipe_interrupt,
> -					goldfish_interrupt_task,
> -					IRQF_SHARED, "goldfish_pipe", dev);
> -	if (err) {
> -		dev_err(&pdev->dev, "unable to allocate IRQ for v2\n");
> -		return err;
> -	}
> -
> -	init_miscdevice(&dev->miscdev);
> -	err = misc_register(&dev->miscdev);
> -	if (err) {
> -		dev_err(&pdev->dev, "unable to register v2 device\n");
> -		return err;
> -	}
> -
> +	/*
> +	 * goldfish_pipe_open() and goldfish_pipe_interrupt() use these as soon
> +	 * as the IRQ is requested and /dev/goldfish_pipe exists, so set them
> +	 * up before both.
> +	 */

That is the way that all drivers should be written, no need to add a
comment saying "this driver is doing things properly"...

We should have caught this in reviews, thanks.

Can you fix this up by removing the comments?  LLMs love to add needless
comments...

thanks,

greg k-h

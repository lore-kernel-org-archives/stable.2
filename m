Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712013;
	b=M6mCjDji6mXysyNh4Yt9E0hHG/fAMCSUFXPXGUrGu7EzpBVhyJpiAdybGep54mmQbKZR
	 t674fPPiL5g/63dY16hCvEwAYTQ0tLnpJoRDMG9PrGC2E+xUs7vsAl+usHvEDQXD7KDVv
	 KKKQG650dSeAp058Gd8A3l9j4BIrIR3vU8zF9gW5+iYFdOFvJIHTg4+MaR+mb9usiyG4H
	 t9hKJXij9WwR3LVuLMAPGku7MsOqTV2aH4C3qrR1oHH1DqaHCbRxa0Qr+qJ0pkaLEczi5
	 e0pYlk8C769PdfNsnIcxFXnjIZUH0Y9lrJYt2+q4beLyK175IeKwyzgT9YKzMzRJ/QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712013;
	h=DMARC-Filter:Received:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=yKR7RuxXdocAR0OBgJbgkVIILgYpk9DcxUixeKtHIbk=;
	b=rlKHPJGH7VYW1TrdM4uEArznR7UYK2RWTrWQ/c/7FB8jb+fF3shrMTEdqs4eJGFe8sIw
	 9OLAtHQlCeWub3vMa2JcUQ0e4fzYSLusk7xZrMS9voC+mXIQIC16rkfmziUpk9jh4d/0J
	 KdEro34XxwjcuxWCOocCOfOnEzygMFxD1otO3MEPYaynY62RvccrBiEoVdFLc+SWvQC/s
	 /Ainl4cz2Rt+i35eKoZwzfSts9G3uFsLi3JaJ06dno3vMS0NnbhGezh78SMVcZaO23kEU
	 n2Uz1e91JiDaraM9XoUNluTvAnHpjFG+WSq3EXN2aB+FVFfiAEJF+KySuRWlKVahzng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=aTdvGBOP;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816DE606A31D;
	Tue,  8 Dec 2026 06:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 816DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=aTdvGBOP
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 701d6b074;
	Tue, 8 Dec 2026 14:40:05 +0800 (GMT+08:00)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH v2] platform: goldfish: pipe: Fix NULL deref in open() during
 probe
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <2026120850-impending-avalanche-1b65@gregkh>
Date: Tue, 8 Dec 2026 14:39:55 +0800
Cc: Kees Cook <kees+treewide@kernel.org>,
 "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 =?utf-8?Q?=22Uwe_Kleine-K=C3=B6nig_=28The_Capable_Hub=29=22?= <u.kleine-koenig@baylibre.com>,
 Jin Qian <jinqian@android.com>,
 Yurii Zubrytskyi <zyy@google.com>,
 Danilo Krummrich <dakr@kernel.org>,
 Takashi Sakamoto <o-takashi@sakamocchi.jp>,
 Bjorn Helgaas <bhelgaas@google.com>,
 stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <2DD29739-94B4-45C2-A1F7-133000F3F303@stu.pku.edu.cn>
References: <15740C8F-368D-47BE-9772-D2423B8903D7@stu.pku.edu.cn>
 <2026120850-impending-avalanche-1b65@gregkh>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25461808003a1kunm98856bbf14e01d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGRhCVk1LTE0eTUodQ04aTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=aTdvGBOPSbEBSGMBNa4dCLWRsIDalB+pWdt0wwxxWTIg8fPwo9Qg/ZKT13C3wsC5+LLsGm4dbCt63+cBsPnB7mvItM4RB9Kd/eqRJY7Zl92tFQeH5AW37nU4crVqDzdRC2c3Fh+rf/b8JM+ge7UipsYKfG3bxDCa8dahbbjCEeE=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=yKR7RuxXdocAR0OBgJbgkVIILgYpk9DcxUixeKtHIbk=;
	h=date:mime-version:subject:message-id:from;

goldfish_pipe_device_init() requests the IRQ and calls misc_register()
before it allocates dev->pipes and dev->buffers, so both are still
NULL when the interrupt handler can run and /dev/goldfish_pipe can
be opened.

If an open() is served while probe is still between misc_register()
and those allocations, goldfish_pipe_open() finds
dev->pipes_capacity =3D=3D 0 and dev->pipes =3D=3D NULL.
get_free_pipe_id_locked() then takes the grow path, where
kzalloc_objs(*pipes, 0) returns ZERO_SIZE_PTR, and the store
dev->pipes[id] =3D pipe faults:

 BUG: KASAN: null-ptr-deref in goldfish_pipe_open+0x17c/0x3e0
 Write of size 8 at addr 0000000000000010 by task sh/82

 Call Trace:
  <TASK>
  goldfish_pipe_open+0x17c/0x3e0 [goldfish_pipe]
  misc_open+0x1a0/0x1f0
  chrdev_open+0x159/0x370
  do_dentry_open+0x253/0x850
  vfs_open+0x5a/0x1b0
  path_openat+0x96d/0xe40
  do_file_open+0x17c/0x2a0
  do_sys_openat2+0xbe/0x160
  __x64_sys_openat+0xd0/0x140
  do_syscall_64+0x116/0x5f0
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000010
 Oops: Oops: 0002 [#1] SMP KASAN NOPTI

Later in the same window, with dev->pipes_capacity already set but
dev->pipes or dev->buffers still NULL, the same path reads
dev->pipes[id] and writes dev->buffers->open_command_params through
NULL. An open() loop racing the probe reached the dev->pipes[id]
read without any artificial delay.

misc_open() calls ->open() with misc_mtx held, so the task that faults
dies with the mutex held: afterwards every open() of a misc device
blocks, and the driver can no longer be unbound.

Allocate dev->pipes and dev->buffers first, then request the IRQ and
register the misc device. The interrupt handler reads dev->buffers,
so the allocation has to precede the IRQ request as well. The error
paths of devm_request_threaded_irq() and misc_register() now free
both buffers.

Fixes: 726ea1a8ea96 ("goldfish_pipe: An implementation of more parallel =
pipe")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
the platform device supplied by a stub module. The probe was stalled
for 1 s after misc_register() with a kretprobe, and open() on
/dev/goldfish_pipe was issued from the second CPU during the stall:

- unmodified driver: the oops above, 10/10 runs; with master's file
  (its devm_kzalloc_obj() line spelled as in v7.3, see below), built
  as a module the same way: 2/2
- with this patch applied: no splat, 3/3 runs; open() after probe and
  unbind behave as without the patch. The module for this was built
  from the patched goldfish_pipe.c for the v7.3 kernel, with
  devm_kzalloc_obj() in goldfish_pipe_probe() spelled as in v7.3.

On master (d14d00a5fea1) the patch was compiled as a module with W=3D1
(no compiler warnings) and checked with checkpatch --strict; it has
not been run on a master kernel.

On master 292ac9b693fa (v7.4-rc6) the unmodified driver, built as a
module from that tree, was run with the same stub platform device and
the same 1 s stall on a v7.4-rc6 kernel: 6/6 runs hit "BUG: KASAN:
null-ptr-deref in goldfish_pipe_open+0x191/0x3f0 [goldfish_pipe]",
with the same write of size 8 at address 0x10, and the allocation
order in goldfish_pipe_device_init() is unchanged.

The reproducer is available privately on request.
---
 drivers/platform/goldfish/goldfish_pipe.c | 42 ++++++++++++-----------
 1 file changed, 22 insertions(+), 20 deletions(-)

V1 -> V2: Drop the comment in goldfish_pipe_device_init(), as requested =
by
    Greg Kroah-Hartman.  No functional change.

Link: =
https://lore.kernel.org/r/15740C8F-368D-47BE-9772-D2423B8903D7@stu.pku.edu=
.cn

diff --git a/drivers/platform/goldfish/goldfish_pipe.c =
b/drivers/platform/goldfish/goldfish_pipe.c
index e30128e771ca..d96a45155048 100644
--- a/drivers/platform/goldfish/goldfish_pipe.c
+++ b/drivers/platform/goldfish/goldfish_pipe.c
@@ -805,30 +805,12 @@ static int goldfish_pipe_device_init(struct =
platform_device *pdev,
 {
 	int err;
=20
-	err =3D devm_request_threaded_irq(&pdev->dev, dev->irq,
-					goldfish_pipe_interrupt,
-					goldfish_interrupt_task,
-					IRQF_SHARED, "goldfish_pipe", =
dev);
-	if (err) {
-		dev_err(&pdev->dev, "unable to allocate IRQ for v2\n");
-		return err;
-	}
-
-	init_miscdevice(&dev->miscdev);
-	err =3D misc_register(&dev->miscdev);
-	if (err) {
-		dev_err(&pdev->dev, "unable to register v2 device\n");
-		return err;
-	}
-
 	dev->pdev_dev =3D &pdev->dev;
 	dev->first_signalled_pipe =3D NULL;
 	dev->pipes_capacity =3D INITIAL_PIPES_CAPACITY;
 	dev->pipes =3D kzalloc_objs(*dev->pipes, dev->pipes_capacity);
-	if (!dev->pipes) {
-		misc_deregister(&dev->miscdev);
+	if (!dev->pipes)
 		return -ENOMEM;
-	}
=20
 	/*
 	 * We're going to pass two buffers, open_command_params and
@@ -840,10 +822,25 @@ static int goldfish_pipe_device_init(struct =
platform_device *pdev,
 	dev->buffers =3D kmalloc_obj(*dev->buffers);
 	if (!dev->buffers) {
 		kfree(dev->pipes);
-		misc_deregister(&dev->miscdev);
 		return -ENOMEM;
 	}
=20
+	err =3D devm_request_threaded_irq(&pdev->dev, dev->irq,
+					goldfish_pipe_interrupt,
+					goldfish_interrupt_task,
+					IRQF_SHARED, "goldfish_pipe", =
dev);
+	if (err) {
+		dev_err(&pdev->dev, "unable to allocate IRQ for v2\n");
+		goto err_free_buffers;
+	}
+
+	init_miscdevice(&dev->miscdev);
+	err =3D misc_register(&dev->miscdev);
+	if (err) {
+		dev_err(&pdev->dev, "unable to register v2 device\n");
+		goto err_free_buffers;
+	}
+
 	/* Send the buffer addresses to the host */
 	write_pa_addr(&dev->buffers->signalled_pipe_buffers,
 		      dev->base + PIPE_REG_SIGNAL_BUFFER,
@@ -858,6 +855,11 @@ static int goldfish_pipe_device_init(struct =
platform_device *pdev,
=20
 	platform_set_drvdata(pdev, dev);
 	return 0;
+
+err_free_buffers:
+	kfree(dev->buffers);
+	kfree(dev->pipes);
+	return err;
 }
=20
 static void goldfish_pipe_device_deinit(struct platform_device *pdev,
--=20
2.43.0


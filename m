Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798844701;
	b=yQMw6+CTfAimrHF2sH3dhRarYNQspbO9WjupXs7VBnbl0LbmcvTVWqUrfB1BFs7Kz0Uy
	 OnNDPyu9VSq7UhJuNAUmcCjfTAF7iqezZOsaeZk4eH+bNpZlFOpyuv4PA6ENjFgcXSPEd
	 sOBe5Rd1jYdn52YVzw6Q+4SUC6GAejUMMmQSBGzkkfGzENhCz51ldetJ4i2YXOuXWroSV
	 MOL9SKvAsC5pbJ4U3STzxolYdvHBzRDVlg5/30oRSub22wpPzEYt12sHP46BRiruFtSVR
	 YWbH2fE+AU4Nh2/d9LY4xXNGTk50c4I/ibmA0c4Obo9rdAt9A6WgABWTsawWTBC5A0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844701;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=u38BknGkOfAFhMD70V2UrtAkUl8+fBh5DMmmPN6DRhE=;
	b=jvtx+XVRJKIYLhaN/wabGibSJjCyoe2M8qAnrg+Q/1imP9rOn2y5WRt8lJ7CbZNmsdN3
	 mbq7DdqBwOm3N9X9XePDSndniSuOgVSX2f/TbxjhFhb2yblWfev+O8Pv2mDIeznfXzaow
	 oRjtZEJG8UCh2VO4g1XfGRttOtz0e9dhNtvvyjmTc9Sf4XXNhlZE4poGtHyPmzW9JgP2e
	 6KDCh9sKlGdxwqTSQFUFe/Ex4awE5LOrpVfFUbU546wpGYJ8+cGfWFYvi9mcjuRVnC2/b
	 FBoXUlGbNgjqpel0yr7oVf0vOd8DecD+LRDcp4txbuhrnRv6EKIX5Ef92X/zBsJ+kcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHXXt2YW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459BB606A683;
	Fri,  1 Jan 2027 23:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHXXt2YW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798844700;
	b=YwtJgQRFx5yoSOelakXkzX3F0bpJAfV3Q7pNPH/7seexUtyG5qmwHjpcvmxz6fOB40AW
	 fY2Br/qnzbR5dMWQUHDtvM5xnou+pW5fb7jfwA9Batem0b/oPwwT+pzqvaUJY6NbmJSD9
	 TIYDFrNXyp1YyD6ObXZHOUpPOAwgIGJTVMD0WvR/M00svRWFkl9KfGp53rkXaXnojIuny
	 3janYom0dE+G1/5xkLmJu0v1EYWfL6ffxm2txUKuPmlGBSvsmW5WkdV1DzvvDAp5CKINV
	 JlfUsyN+AIQFpORWhsZVV07tkS29AY0LVJSeb7JwnDPDigEWcS1LQKLeybNdgYytVcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798844700;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=u38BknGkOfAFhMD70V2UrtAkUl8+fBh5DMmmPN6DRhE=;
	b=U59X92jGEU+Gs56/y7pB6IWWG8rAcziRTl5ngtKLkDfGsULrTOJE0atHUenDhPwjZYVB
	 BeDVThOgAFrPja7vvIcd67h5q0lRGfFiRyDF7VKzR1ElQkmbhcg6T3feOPeR2kiM0QxrB
	 I2rzg5BQcz7Hbg9Ij7ETEXXPCBTTsYHp4BCDxNwv2alLGtAxwkvgSoLk7GvK3FT42bHnX
	 s+pU/Fmwn49yaGxf7QCNiVZ5m1CtqDYogOKG6qjT9GAQRzy/ZMXNXqvWYuQh/hjBK/A3p
	 kBPrzvHuJTBCoqhnTMbGi5GI26mWQADrk8DUO90tGglYm6cQXKNBZ+9zqKop2se75nw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4B6041F000CA;
	Fri,  1 Jan 2027 23:05:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798844700;
	bh=u38BknGkOfAFhMD70V2UrtAkUl8+fBh5DMmmPN6DRhE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dHXXt2YW5k4khVR4Go9IZs9yVgzMF2l0V2jJ9xFdAR9O3Y0NZ1acHfPe0q8QFGQWt
	 KbdjU5iSfsfeANO/wg5xi6uh01cmoUKAM4DCd4r89DhTCI+30V8Y/VhugNJs17fpko
	 OqRWeL96BEQ9zoVfeZ6CLzE7sLeZbMH2RrrWOw/SAMKKhwW4z2ushpAomtmvpV/jJh
	 OnMc5C/GsvDeb3CDeQ3wO+UOS2wGivmb0/8BqUhx2Cuw15o4YWHQSLIwRqKifYmyiM
	 NmjCbI/FODr8rcTCgR3k4qPCggwZSn/qRKlqXfvJXo+haKGZcFhBM1HY6KzS61V5wY
	 PgIV7pCBhMAZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D1B515936E;
	Fri,  1 Jan 2027 23:04:59 +0000 (UTC)
From: Akshai M via B4 Relay <devnull+akshai.m.analog.com@kernel.org>
Date: Sat, 02 Jan 2027 00:04:56 +0100
Subject: [PATCH] xen/xenbus: fix lost wake-up in late Xenstore init
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-xenbus-late-init-wakeup-v1-1-2b1345470203@analog.com>
X-B4-Tracking: v=1; b=H4sIABcxOGsC/yXMwQrCMBCE4Vcpe3YhiYdaX0U8pHGiqxJLNtFC6
 bs36vFjmH8hRRYoHbuFMt6i8koNdtdRuPl0BculmZxxvbHG8ow0VuWnL21KUvjjH6gTHwbs4RD
 DECO195QRZf6VT+e/tY53hPLN0bpubKPtG3sAAAA=
X-Change-ID: 20270101-xenbus-late-init-wakeup-89e3e2efc9ff
To: Juergen Gross <jgross@suse.com>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
Cc: Boris Ostrovsky <boris.ostrovsky@oracle.com>, 
 Luca Miccio <lucmiccio@gmail.com>, xen-devel@lists.xenproject.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Akshai M <akshai.m@analog.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798844699; l=5006;
 i=akshai.m@analog.com; s=20270101; h=from:subject:message-id;
 bh=6tSlLs8NNEIF8AWKXtwzDyPbGKL91D7RIrGRcdDnigE=;
 b=5u28MSDYkGUiExxAXyCgxVVo4+BVpB9llXAsfTEXnzTuMPXe0R7oXcw5+qsgfJDrG+JSdlJrr
 RxmXX2XcbgvCE2dASnMUlvWzKNpdfDfzWD9KZNq31eAfTlRtK9kjLCK
X-Developer-Key: i=akshai.m@analog.com; a=ed25519;
 pk=/8FMQRm6MZnE7pZdhW+1ftGbcZoGuhNf6NRXR7ZdKJE=
X-Endpoint-Received: by B4 Relay for akshai.m@analog.com/20270101 with
 auth_id=2079
X-Original-From: Akshai M <akshai.m@analog.com>
Reply-To: akshai.m@analog.com
Content-Transfer-Encoding: 7bit

From: Akshai M <akshai.m@analog.com>

A dom0less guest gets its Xenstore after boot: the domain running the
Xenstore server connects it and notifies the guest through the Xenstore
event channel. xenbus_init() binds xenbus_late_init() to that channel,
and xenbus_probe_initcall() starts xenbus_probe_thread(), which sleeps
on xb_waitq and calls xenbus_probe() once it is woken, normally by
xenbus_late_init().

The thread sleeps without testing a condition, and it is started (device
initcall) after the handler has been bound (postcore initcall). If the
notification arrives before the thread has called prepare_to_wait(), the
wake-up is lost. The thread then sleeps until something else wakes
xb_waitq, here the first request from user space through
/dev/xen/xenbus.

xenbus_probe() and xs_init() then run with user space already talking
to Xenstore. xs_init() ends with xs_reset_watches(), and a Xenstore
server that offers XS_RESET_WATCHES then drops all watches of the
domain, including the one user space has just set.

This was seen in a dom0less driver domain (Linux 6.12.25, Xen
4.19-unstable, Raspberry Pi 5): "xl devd" lost its watch on the backend
directory, and a guest created later got neither disk nor network.

Record in xenbus_late_init() that the notification has been seen, and
do not sleep in xenbus_probe_thread() if it has. The XS_LOCAL case is
not affected, as the flag is never set there.

Fixes: 5b3353949e89 ("xen: add support for initializing xenstore later as HVM domain")
Cc: stable@vger.kernel.org
Signed-off-by: Akshai M <akshai.m@analog.com>
---
Without the patch, in all 4 boots in which the notification came before
the thread was waiting, xenbus_probe() ran only when "xl devd" started,
about 6.4 s into the boot, and "xl devd" lost its watch. The 7 boots in
which the thread was waiting first were fine. The control domain here
connects Xenstore within the first half second of the guest's boot.

Tested on Linux 6.12.25 (Raspberry Pi kernel), where this applies with
line offsets only. In 3 boots in which the notification came before the
thread was waiting, xenbus_probe() ran about 0.4 s into the boot instead
of about 6.4 s, "xl devd" kept its watch, and a guest created afterwards
got its disk from the driver domain and booted.

The race can be forced with an msleep(2000) before kthread_run() in
xenbus_probe_initcall(). With only that delay, "xl devd" lost its watch
in 3 boots of 3. With the delay and this patch it kept its watch in 3
boots of 3, and xenbus_probe() ran right after the delay.

On this tree the patch is compile-tested for arm64 and x86_64
(defconfig + xen.config, W=1).

This setup is not the usual one: the control domain is Zephyr, with
the Xenstore server of xen-troops zephyr-xenlib, and that is why
Xenstore is connected so early.

With a Linux dom0, xenstored and init-dom0less the race is in the code
as well, but I expect it to stay hidden there: dom0 connects the guests
only once it has booted, and the guest's thread is waiting by then.

The race was found during bring-up of a Xen platform on the Raspberry
Pi 5. LLM tools (Claude) were used to track it down, to draft the patch
and its description, and to run the tests. I have reviewed the change
and the results.
---
 drivers/xen/xenbus/xenbus_probe.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/xen/xenbus/xenbus_probe.c b/drivers/xen/xenbus/xenbus_probe.c
index 9a8c83326f91..c80b97b6c23a 100644
--- a/drivers/xen/xenbus/xenbus_probe.c
+++ b/drivers/xen/xenbus/xenbus_probe.c
@@ -66,6 +66,8 @@
 
 
 static int xs_init_irq = -1;
+/* Set by xenbus_late_init() once it has seen a valid Xenstore page. */
+static bool xs_late_init_seen;
 int xen_store_evtchn;
 EXPORT_SYMBOL_GPL(xen_store_evtchn);
 
@@ -848,9 +850,15 @@ static int xenbus_probe_thread(void *unused)
 	/*
 	 * We actually just want to wait for *any* trigger of xb_waitq,
 	 * and run xenbus_probe() the moment it occurs.
+	 *
+	 * The trigger from xenbus_late_init() may have come before this
+	 * thread was ready to wait. That wake-up found no waiter and is
+	 * lost, so do not sleep in that case.
 	 */
 	prepare_to_wait(&xb_waitq, &w, TASK_INTERRUPTIBLE);
-	schedule();
+	/* Pairs with smp_store_release() in xenbus_late_init(). */
+	if (!smp_load_acquire(&xs_late_init_seen))
+		schedule();
 	finish_wait(&xb_waitq, &w);
 
 	DPRINTK("probing");
@@ -986,6 +994,11 @@ static irqreturn_t xenbus_late_init(int irq, void *unused)
 		return IRQ_HANDLED;
 	xen_store_gfn = (unsigned long)v;
 
+	/*
+	 * Pairs with smp_load_acquire() in xenbus_probe_thread(): a thread
+	 * that sees the flag set also sees xen_store_gfn.
+	 */
+	smp_store_release(&xs_late_init_seen, true);
 	wake_up(&xb_waitq);
 	return IRQ_HANDLED;
 }

---
base-commit: 937f44def44a11fe79880dffaf2e2f88011178a1
change-id: 20270101-xenbus-late-init-wakeup-89e3e2efc9ff

Best regards,
--  
Akshai M <akshai.m@analog.com>



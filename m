Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420670;
	b=oNKxlHEQdOOuNIy6BgAiCpJlsVKbXvvcXIC85SyUWx9HQlFYZvKHOtJ4PuHjVeb249U7
	 2U3g363AQMra/fDlLkP4UmUrA0s9ZwMNSaU/dBhZQAwvWKGsU0jjWfIRj/7JY/fLz+12Q
	 YwC+4sOLoTUYuyvchcQJPrZA7yrxx59S2SlA1XncqH0P7AR03KupFz9pa6qaLMLi4SOpR
	 gJ7yG/fbwp7tDs4teB23d8jqhbF445a2RvzFPFV7VYAVfXzEE9sF5Wvkg2Va1V70zuzH4
	 bysDq0v8HykUSqf/S86TekgjiYcPACagO6SWCX4wutqBH2omBz86kDnC+kTNzyqPr/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420670;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FmD1Hs2J7r1yM6v3uUHmYlHJC1RvcOdzIb0CaQFDlMs=;
	b=mZkwFSUUDlapfhRJTtdVNffk/GUFD+OqLVibLWfydnhA14BJVRPmqcruItAKaxAMn/EA
	 9WUD8XyYM/BDgQx002TbZ0tI7kpe4BCUVfMdVADFu9u0QD0kl7hvvYPzM+EebFFWzBWyQ
	 BPyP59Oz3tJg6PDgq2Y1Z4XoHMTwLcMpOha2itvpVXwUJmpH7kRGf7J7hTdJ2iR/0QyOW
	 /d+HMVJd4i3GGZfvi0FwYGfHdxitrFv36An6xb2v4oG5NTvTnxyU5NXHlfnZJRsRMiQBv
	 ++iQJOy2sH7Sdwk/Qpn+Qwc5Fz2lQdvBJQm7uz4HwWONAHtskNN4CTdcTPmAbI2HD8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fM35kQIB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F195606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fM35kQIB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 707591F00936;
	Wed, 16 Dec 2026 11:31:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420670;
	bh=FmD1Hs2J7r1yM6v3uUHmYlHJC1RvcOdzIb0CaQFDlMs=;
	h=Subject:To:Cc:From:Date;
	b=fM35kQIBKe/8RgeYLnRHC4uNE417mOLpLBgF+S5qvJcxVAhiewAKRIfAKueYIm1MC
	 fJK4avlGTNttRsNT8Xs2cq2CJ2Sc0jV7ffNy+CGCc59uelf5UrP8T2ouc3DGWN48ix
	 p3eSqGoWh85Mn2+7UZmLmcM28PsZaIKifI3imwnA=
Subject: FAILED: patch "[PATCH] misc: fastrpc: make put_work scheduling lock-free" failed to apply to 6.1-stable tree
To: vinayak.katoch@oss.qualcomm.com,ekansh.gupta@oss.qualcomm.com,gregkh@linuxfoundation.org,shengchao.guo@oss.qualcomm.com,srini@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:52:36 +0100
Message-ID: <2026121636-decade-prideful-0048@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x d2aa638ce2187b0bf32a7027316b3c1701885d53
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121636-decade-prideful-0048@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From d2aa638ce2187b0bf32a7027316b3c1701885d53 Mon Sep 17 00:00:00 2001
From: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 23:24:34 +0000
Subject: [PATCH] misc: fastrpc: make put_work scheduling lock-free

fastrpc_context_schedule_put_work() guards the once-only schedule_work()
with fl->lock. That helper is called from fastrpc_rpmsg_callback(), which
runs in hard-IRQ context on the glink rx interrupt, while every other
user of fl->lock takes it with a plain spin_lock() in process context
with interrupts enabled.

If the glink interrupt fires on a CPU that is already holding fl->lock,
for example fastrpc_context_put_wq() -> fastrpc_context_free() or
fastrpc_free_map() running in a kworker on that CPU, the handler spins
on the lock the interrupted code holds. The holder can never run again,
so the CPU hangs with interrupts masked, an RCU stall is reported for
it, and the system is eventually reset by the watchdog. It is easy to
hit because schedule_work() queues onto the local CPU's worker pool, so
the worker that takes fl->lock tends to run on the very CPU that
receives the glink interrupt.

The same helper is also called by fastrpc_notify_users() while it holds
user->lock, and ctx->fl == user, so a context left on fl->pending or
fl->interrupted when the channel is removed deadlocks on the same lock
there too.

The flag is only used to make sure put_work is queued once, so no lock
is needed. Turn it into an atomic_t and claim it with atomic_xchg().
Whichever caller sees the old value 0 queues the work; any later or
racing caller sees 1 and does nothing. This makes the helper safe from
hard-IRQ context and with fl->lock already held.

Fixes: 28b1f55cba43 ("misc: fastrpc: fix context leak and hang on signal-interrupted invoke")
Cc: stable@vger.kernel.org
Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261201232434.537327-2-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 56284a7e42ca..ca5af64f3931 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -276,8 +276,8 @@ struct fastrpc_invoke_ctx {
 	bool is_work_done;
 	/* process updates poll memory instead of glink response */
 	bool is_polled;
-	/* set once put_work has been scheduled for this ctx, guarded by fl->lock */
-	bool put_work_scheduled;
+	/* set once put_work is queued; atomic as it's set from IRQ context */
+	atomic_t put_work_scheduled;
 	struct kref refcount;
 	struct list_head node; /* list of ctxs */
 	struct completion work;
@@ -656,17 +656,13 @@ static void fastrpc_context_put_wq(struct work_struct *work)
 	fastrpc_context_put(ctx);
 }
 
-/* Schedules put_work at most once per ctx; racing callers may both try. */
+/*
+ * Schedules put_work at most once per ctx. Must stay lock-free: it runs from
+ * the glink rx hard-IRQ and from fastrpc_notify_users() with fl->lock held.
+ */
 static void fastrpc_context_schedule_put_work(struct fastrpc_invoke_ctx *ctx)
 {
-	bool do_schedule;
-
-	spin_lock(&ctx->fl->lock);
-	do_schedule = !ctx->put_work_scheduled;
-	ctx->put_work_scheduled = true;
-	spin_unlock(&ctx->fl->lock);
-
-	if (do_schedule)
+	if (!atomic_xchg(&ctx->put_work_scheduled, 1))
 		schedule_work(&ctx->put_work);
 }
 


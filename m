Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420661;
	b=gZj+ymHj4bNKb4pS/P0NGrLAMzjGG/xVvSdwm6x3tY1XmJhjN4rOP5sJts4aGEker9p6
	 l/ji7GeQd0k6ETPOCDNrRTUsE4ua1G0HvwdOMtXaANAmgfvCDGAnRz2+ggp9elhVFf7Ix
	 QKnXM1M4UHHr5AXzrzM0b+ZFzNvNeXWUoW6DYNh+3IVwNWid6b0Am9AdvJ3z6ThA8tI8m
	 AVuvCXUxmu5Ez9IB1jJn0M06d5ivXRow79i0OHiaNGC+tcr71fu1PPJs2qFO1dvvarx2i
	 mqBKU8e0zw+HwSxiwnavJHTxmS1Srcek7/tGcjrnMxxT1DovDbUkgxkTJEaXsVsjsMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420661;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=F83zwdoDsiwUJSRGC/vFejBKVKPwJt1vwOUh5Ykw+A4=;
	b=zBU9umpfK0bj1jqukzr0B21nxl7SqYuUqYvNQfesnOKGbDZ0kHLaeD6jlOkIPGdCPMsb
	 6bXxc1TMaS7lTAvbd4B3d5G16XTqqwKAhw0UXmODiLqcUPoBkjsdvOC3xxFelIsaRK5KT
	 yOOSleXzVFx0+zaZV3X6DfMHPUWQkdvgGbRYEZBCrKeVdI7Uv3xD/N+ec+pE+s1+yLtEd
	 v++R9xw8d67mB6YcikWeTToZMJEXNE4QMEVjwnRe1hFuJIo2VPOf9Indp47+lm52cidpK
	 AV4Yxekb+Dh5ey72OkUHTVLqD4eDM6MrcPv9QJIbQMBTFYmeTKuBql4sKhLgo+FFY7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TQBYxmjj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A540C606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TQBYxmjj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04EDA1F01562;
	Wed, 16 Dec 2026 11:31:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420661;
	bh=F83zwdoDsiwUJSRGC/vFejBKVKPwJt1vwOUh5Ykw+A4=;
	h=Subject:To:Cc:From:Date;
	b=TQBYxmjjLdaYiZm3eg8tMz3Alb+d8Oq7bMZtw8Q32Zd7er0VfKsoAW8eOKqLNF13y
	 GYkJoYTrSIgFxXzCD7r3RjorSG8yKUZGbhjwqIVIsqtrDI2VQf+sEdTAyuxKdsvnLa
	 IYc8pSMuWjZqIyz0RZUw40gW31gt4I7irlOQiQro=
Subject: FAILED: patch "[PATCH] misc: fastrpc: make put_work scheduling lock-free" failed to apply to 6.18-stable tree
To: vinayak.katoch@oss.qualcomm.com,ekansh.gupta@oss.qualcomm.com,gregkh@linuxfoundation.org,shengchao.guo@oss.qualcomm.com,srini@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:52:33 +0100
Message-ID: <2026121633-settle-debate-bf86@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x d2aa638ce2187b0bf32a7027316b3c1701885d53
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121633-settle-debate-bf86@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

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
 


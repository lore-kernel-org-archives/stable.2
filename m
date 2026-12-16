Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420659;
	b=Ph0GMPWlG5fVCiPO9Md/qKP2vh/GpLv1jkbhUlzMGNlZWSTzqyJyRa16giB1T0BcfVUh
	 A/PgjisjQqZaifC1E/K21SaEB6Znc/2q8IrbjqWd4GCR+kbzJsFPJlg6ZweypeHvFZZVV
	 Hrw9Y3AYFBZ3OlS19/AVBng7APj2zXEcAQFml1AwWBa3W8fTNUTmRWNQMySxBwSPKnGx7
	 ncdThJ+NYNMvp2gBp1PqfgK9DKYcGlIma0hFaY79g4IyO9nPrdLL4wNFRiNvzBVNorSg9
	 4AbdhEOY7P0H/IjPGdmmy+2bu4+8yzD4AWaNbjOnYUSYh0WoE0AUh3SSpRtJmhsIBKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420659;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=86DjUfmge8fh6Utg2nJAhEvzPS3tSpg/P/3KQ9Vcthk=;
	b=1VURF6dl0F3aqQyseraLB8xsuje3ACxCNrFciEdO/SRn29YxPeTRT7Uq2+2txPCMVi+V
	 3ff4WEubq/Ytv/uHnjhi/YXphGGX4TjHocDuhHFd07xooM9kIAUJ9UMpMbP2HtvJN37kY
	 cvPX4MeLiZQNM9TT5nH3b9j1EqadSEgkxkWjjKEGU1IXuH3q8+7gA0TBWsvIjP09CgGD/
	 W4+XGzYoTyAfNRM6JOXKrwa+sCPtM9Iz59IdmGD9C4nhIgQPDkCojAWVRmElZGz6h3kcn
	 r9CiJL2cA6C9iBNv2LeS+xwiMBsvRw+985RLMI8wKMLf/bLmQj5kxmI24lLShGmNBUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aUPgXgcM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BA6606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aUPgXgcM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 426C71F01562;
	Wed, 16 Dec 2026 11:30:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420658;
	bh=86DjUfmge8fh6Utg2nJAhEvzPS3tSpg/P/3KQ9Vcthk=;
	h=Subject:To:Cc:From:Date;
	b=aUPgXgcM4EwsK2oB5h33aHIN4uminjGYWKMHOohhdR9DMcfmPdfdZQJmMRnU6VOMl
	 Qaig7w3j9BJ500u6nSzYHJ7S+AJlbqA+TTGIqeSgQOt78DGgGJP3M6lvhtzrm/HZh+
	 NG8oCXz2xQY18Qzwd/nEHbUp/B9OvTPTg7fg5UDs=
Subject: FAILED: patch "[PATCH] misc: fastrpc: make put_work scheduling lock-free" failed to apply to 7.3-stable tree
To: vinayak.katoch@oss.qualcomm.com,ekansh.gupta@oss.qualcomm.com,gregkh@linuxfoundation.org,shengchao.guo@oss.qualcomm.com,srini@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:52:32 +0100
Message-ID: <2026121632-catalog-payroll-792d@gregkh>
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


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x d2aa638ce2187b0bf32a7027316b3c1701885d53
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121632-catalog-payroll-792d@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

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
 


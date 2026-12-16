Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425668;
	b=aFNOjgB8Z1yuvlZVhL0Vi362hJSzp68uCZ209xnLf0tAth9GoOng98SPmxpV4lfz3ZA9
	 2tvlJZ+yJ1LsDNuGGZ6Iqyll+7gKcP0NHqEu8jelhGFdVsBVRM4dmcE7bObdnyLd6v6X+
	 HZLGHd5DrSxBB+UFGr3bX/+h99qa+17d4qz0wcNcjw8e4jruwI+eqdiErbF5caVPxdsfJ
	 3g+QNcRm5RWPKucyPnUrUioeHy7W/8/PAlsGFu455vPEWmd5NVJ0BwfLLgJdDvurzNE/R
	 VYsbmGuj0I1H87BEcL3qPftzt6cw6idnVkyZ3ZBIS17le04gjxCzSDK1CwQ+B/jVHjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425668;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4meged58JPp/VjMhcsfN8Z9HVyg8Tg4fz8TbMxdUxiM=;
	b=qftObcRlh+8gHrI1hzrIdbPIyq0TB3Y0C6us6XdkUNtQl9e763VcQjaQtylPSHiMRNZ4
	 p8wafaSkwvYI7oZMZQRYqCWcgviM7qghsCRv4DjIn/Mm/zAyU3eVEs0AVfCkia+N6lBpm
	 y9tZzABnyD9AoQ8lJNjQs+D9dIFdRlWEqI9VRTYq7PxuNy0Qrp8pNUk65EA8Q2+OCTcJ/
	 t7JYlJVF+UgzuP4CAgmvkNRwX0uuEI5Sv0nW941//BsrXYF0XC4HztOaYamr0PZOTpHZv
	 o56F8xvGTh99yo8WjK9qZdmfGJnFUKZyHKEHDuhzxUoILKW+mqx+6tTNmw68sq3OX3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=unOigCFu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EAE9606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:54:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=unOigCFu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F35821F00936;
	Wed, 16 Dec 2026 12:54:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797425668;
	bh=4meged58JPp/VjMhcsfN8Z9HVyg8Tg4fz8TbMxdUxiM=;
	h=Subject:To:Cc:From:Date;
	b=unOigCFumISLKzKremYJYI2QOhgQHw3Tmv6IIhgwnJbCiezgkCyVmgJYqJ1jTo5yC
	 S3bGmRf2EZE9E80JQiSY2t3fcHB31w9Y7qYR2PhjNnW7wn7EEtTRe72ZicZp1ji49P
	 x/HuVGuPBArSRaAPFVBScenMPDszksqEMe1IUd38=
Subject: FAILED: patch "[PATCH] smb: smbdirect: don't deregister an MR before its" failed to apply to 6.18-stable tree
To: metze@samba.org,linkinjeon@kernel.org,pc@manguebit.org,sashiko-bot@kernel.org,tom@talpey.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 11:11:10 +0100
Message-ID: <2026121610-wildly-paddling-ae22@gregkh>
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
git cherry-pick -x 889adf190f6b1796d3c665d787d3e001f255d4af
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121610-wildly-paddling-ae22@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 889adf190f6b1796d3c665d787d3e001f255d4af Mon Sep 17 00:00:00 2001
From: Stefan Metzmacher <metze@samba.org>
Date: Mon, 30 Nov 2026 23:29:14 +0100
Subject: [PATCH] smb: smbdirect: don't deregister an MR before its
 registration completed

If the connection is no longer connected,
smbdirect_connection_deregister_mr_io() disables the mr right away,
which deregisters mr->mr and unmaps its pages. But the QP is only
drained later by smbdirect_socket_destroy(), so the IB_WR_REG_MR that
smbdirect_connection_register_mr_io() posted for it may still be
pending:

CPU0                                  CPU1
smbdirect_connection_register_mr_io()
  ib_post_send(IB_WR_REG_MR)
                                      smbdirect_socket_schedule_cleanup()
                                        sc->status = SMBDIRECT_SOCKET_ERROR
smbdirect_connection_deregister_mr_io()
  smbdirect_mr_io_disable_locked()
    ib_dereg_mr(mr->mr)
    ib_dma_unmap_sg()
                                      the device processes or flushes
                                      the IB_WR_REG_MR of the freed mr

E.g. the cifs client deregisters the mr of a read or write that failed
to send its request because the connection is being torn down, before
smbd_destroy() drained the QP. Providers like rxe keep the ib_mr
pointer of a pending IB_WR_REG_MR and use it when processing it.

The same happens if posting the IB_WR_LOCAL_INV fails.

As the IB_WR_REG_MR is signaled, count the posted ones that are not
yet completed in mr->reg_pending and wait until it's 0 without holding
mr->mutex before the mr is disabled. It's a counter and not a
completion, as the IB_WR_REG_MR of an earlier registration of the same
mr may not be polled yet, if the peer invalidated the mr remotely and
it was registered again. The completions come from the device or from
the drain in smbdirect_socket_destroy(), which can take mr->mutex while
we wait.

Also read mr->socket only under mr->mutex, after checking that the mr
is not disabled, as smbdirect_connection_destroy_mr_list() clears it.

Fixes: b0432201a11b ("smb: client: let destroy_mr_list() keep smbdirect_mr_io memory if registered")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-200f771b-df1a-475d-9279-29e23b8f6c3e
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>

diff --git a/fs/smb/smbdirect/mr.c b/fs/smb/smbdirect/mr.c
index c839bae0d81b..45408750fa1b 100644
--- a/fs/smb/smbdirect/mr.c
+++ b/fs/smb/smbdirect/mr.c
@@ -37,6 +37,7 @@ int smbdirect_connection_create_mr_list(struct smbdirect_socket *sc)
 
 		kref_init(&mr->kref);
 		mutex_init(&mr->mutex);
+		atomic_set(&mr->reg_pending, 0);
 
 		mr->mr = ib_alloc_mr(sc->ib.pd,
 				     sc->mr_io.type,
@@ -193,6 +194,16 @@ void smbdirect_connection_destroy_mr_list(struct smbdirect_socket *sc)
 		smbdirect_mr_io_disable_locked(mr);
 		list_del(&mr->list);
 		mr->socket = NULL;
+		/*
+		 * Wake a smbdirect_connection_deregister_mr_io()
+		 * waiting for reg_pending, the mr is disabled now.
+		 * wake_up_var() checks the waitqueue without a lock,
+		 * so the store of SMBDIRECT_MR_DISABLED needs to be
+		 * visible before, otherwise the waiter may miss it
+		 * and the wake up.
+		 */
+		smp_mb();
+		wake_up_var(&mr->reg_pending);
 
 		/*
 		 * No kref_put_mutex() as it's already locked.
@@ -279,6 +290,7 @@ static void smbdirect_connection_mr_io_register_done(struct ib_cq *cq, struct ib
 			ib_wc_status_msg(wc->status), wc->opcode);
 		smbdirect_socket_schedule_cleanup(sc, -ECONNABORTED);
 	}
+	atomic_dec_and_wake_up(&mr->reg_pending);
 }
 
 static void smbdirect_connection_mr_io_local_inv_done(struct ib_cq *cq, struct ib_wc *wc)
@@ -470,6 +482,7 @@ smbdirect_connection_register_mr_io(struct smbdirect_socket *sc,
 	mr->need_invalidate = true;
 	spin_unlock_irqrestore(&sc->mr_io.all.lock, flags);
 
+	atomic_inc(&mr->reg_pending);
 	/*
 	 * There is no need for waiting for complemtion on ib_post_send
 	 * on IB_WR_REG_MR. Hardware enforces a barrier and order of execution
@@ -490,6 +503,7 @@ smbdirect_connection_register_mr_io(struct smbdirect_socket *sc,
 	spin_lock_irqsave(&sc->mr_io.all.lock, flags);
 	mr->need_invalidate = false;
 	spin_unlock_irqrestore(&sc->mr_io.all.lock, flags);
+	atomic_dec_and_wake_up(&mr->reg_pending);
 
 	smbdirect_log_rdma_mr(sc, SMBDIRECT_LOG_ERR,
 		"ib_post_send failed ret=%d (%1pe) reg_wr->key=0x%x\n",
@@ -553,7 +567,7 @@ EXPORT_SYMBOL_GPL(smbdirect_mr_io_fill_buffer_descriptor);
  */
 void smbdirect_connection_deregister_mr_io(struct smbdirect_mr_io *mr)
 {
-	struct smbdirect_socket *sc = mr->socket;
+	struct smbdirect_socket *sc;
 	bool need_invalidate;
 	unsigned long flags;
 	int ret = 0;
@@ -563,7 +577,40 @@ void smbdirect_connection_deregister_mr_io(struct smbdirect_mr_io *mr)
 	if (mr->state == SMBDIRECT_MR_DISABLED)
 		goto put_kref;
 
+	/*
+	 * Only valid while the mr is not disabled,
+	 * smbdirect_connection_destroy_mr_list()
+	 * clears it under mr->mutex.
+	 */
+	sc = mr->socket;
+
 	if (sc->status != SMBDIRECT_SOCKET_CONNECTED) {
+		/*
+		 * The QP is only drained by smbdirect_socket_destroy(),
+		 * so our IB_WR_REG_MR may still be pending and the
+		 * device may still use mr->mr and the mapped pages.
+		 * Wait for its completion before
+		 * smbdirect_mr_io_disable_locked()
+		 * deregisters mr->mr and unmaps the pages.
+		 * reg_pending also counts the IB_WR_REG_MR of an
+		 * earlier registration of this mr, whose completion
+		 * may not be polled yet, if the peer invalidated it.
+		 *
+		 * We still hold the reference to mr
+		 * so we can unlock while waiting,
+		 * smbdirect_socket_destroy() waits for mr->mutex
+		 * before it drains the QP, which completes it.
+		 * smbdirect_connection_destroy_mr_list() also
+		 * wakes us after it disabled the mr, so we
+		 * don't depend on the completions alone.
+		 */
+		if (atomic_read(&mr->reg_pending)) {
+			mutex_unlock(&mr->mutex);
+			wait_var_event(&mr->reg_pending,
+				       !atomic_read(&mr->reg_pending) ||
+				       READ_ONCE(mr->state) == SMBDIRECT_MR_DISABLED);
+			goto lock_again;
+		}
 		smbdirect_mr_io_disable_locked(mr);
 		goto put_kref;
 	}
@@ -590,9 +637,15 @@ void smbdirect_connection_deregister_mr_io(struct smbdirect_mr_io *mr)
 			smbdirect_log_rdma_mr(sc, SMBDIRECT_LOG_ERR,
 				"ib_post_send failed ret=%d (%1pe)\n",
 				ret, SMBDIRECT_DEBUG_ERR_PTR(ret));
-			smbdirect_mr_io_disable_locked(mr);
+			/*
+			 * This changes the status, so we disable
+			 * the mr above once our IB_WR_REG_MR
+			 * completed.
+			 */
 			smbdirect_socket_schedule_cleanup(sc, ret);
-			goto done;
+			atomic_dec(&sc->mr_io.used.count);
+			mutex_unlock(&mr->mutex);
+			goto lock_again;
 		}
 
 		/*
@@ -621,7 +674,6 @@ void smbdirect_connection_deregister_mr_io(struct smbdirect_mr_io *mr)
 	if (atomic_inc_return(&sc->mr_io.ready.count) == 1)
 		wake_up(&sc->mr_io.ready.wait_queue);
 
-done:
 	atomic_dec(&sc->mr_io.used.count);
 
 put_kref:
diff --git a/fs/smb/smbdirect/socket.h b/fs/smb/smbdirect/socket.h
index a0f8c6a2d57e..285c90a2e36f 100644
--- a/fs/smb/smbdirect/socket.h
+++ b/fs/smb/smbdirect/socket.h
@@ -878,6 +878,11 @@ struct smbdirect_mr_io {
 	};
 
 	bool need_invalidate;
+	/*
+	 * The number of posted IB_WR_REG_MR that are not yet
+	 * completed, see smbdirect_connection_deregister_mr_io().
+	 */
+	atomic_t reg_pending;
 	struct completion invalidate_done;
 };
 


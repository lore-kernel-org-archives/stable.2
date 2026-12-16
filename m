Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425646;
	b=qYnHbgJudOJNp6mltV3gu6qUomvoq4BB8Sozzl616/BYx41g+oGO/POjPSBT90Q0S5wX
	 tVQN9D6CqzYmkOtv3ZUZPDVpbBm2FDRdownD/QOGymETIlUNXEtazzbd/WyjUZRP74I2v
	 v4/twv55qgs3YBL+e1/EVx6ASQaTE6y7O8GN61hfQQX1mrhrQHGK8fSZK4EF1UepEaZEc
	 zOsbRcHUHLpeqTMoNy51LANn0PTH7u+xPd7YAVcXN7BvuhQp2RzccqYGTJ2Tmbdd9PXm8
	 hfC+4IeJIUOJbdJncPHnC2lIoqeMjGXkYUbUInlPYK/bTf1STsqTLarGx/B620Ntzxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425646;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OynjeS201rQ6m8lnfNHzbmQfMXGcOeCN9XAryt0heUc=;
	b=HelTcOqMAMiadd+Y0juotWcti65TXM19EzJ8g0b8QE8U3SYVDP4SBVhzMTNjC+ZBM6Ew
	 1Mb/rCx5lIWY31ml8UoLR6gQaPfZzJUfitQ8eBL0RADgu7xK86q1dyiss1vBHg6D4gJb6
	 tPC7QmjXyryJHEGMAeYT+ov2wgVQcLgU7exMT4TTuXcDLY9WuOVq/i2s0DUnMhgmEmiTN
	 uZ2xFYMaepVQko9KjZvfLmIbNvyzuE60lImaDYQNb4BZhdZdastB96hTES6zl6D0Mi6hc
	 vvZzYb5aDeWO2ieMNnid8MsFa0+b7+O1tbnlKy4gY81jcda2OpDCLLf6lFx0inAslBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ytpk1+8/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80A5606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ytpk1+8/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3A3E1F00936;
	Wed, 16 Dec 2026 12:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797425646;
	bh=OynjeS201rQ6m8lnfNHzbmQfMXGcOeCN9XAryt0heUc=;
	h=Subject:To:Cc:From:Date;
	b=ytpk1+8/gh25t+jYwoWEVvcbrJrTzGYKTgFWm/UA4WnoNV2b1Oe0SkjopVceatrap
	 pf97JGpUtMEnZeFu59DHFCkSj4QXqIQNSnK96uJafEUW2vH/CBbPWTuCFNMj17+x8E
	 LmRqn8Zfo6/cC0qGgfeJbBVSTmytn2aivwCkOh3A=
Subject: FAILED: patch "[PATCH] smb: smbdirect: introduce" failed to apply to 6.18-stable tree
To: metze@samba.org,linkinjeon@kernel.org,pc@manguebit.org,tom@talpey.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 11:10:32 +0100
Message-ID: <2026121632-skinny-trembling-c9a7@gregkh>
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
git cherry-pick -x 3258f5edc0944c0e75950adcfc879959b47b760c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121632-skinny-trembling-c9a7@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 3258f5edc0944c0e75950adcfc879959b47b760c Mon Sep 17 00:00:00 2001
From: Stefan Metzmacher <metze@samba.org>
Date: Mon, 30 Nov 2026 23:29:03 +0100
Subject: [PATCH] smb: smbdirect: introduce
 smbdirect_connection_invalidate_rkey() and its logic

We remember all smbdirect_mr_io structures with their base_tag
in a per connection xarray to find them again.

This keeps track of remote invalidations done by the peer
and skips the IB_WR_LOCAL_INV in such a case.

Note we now ignore the 'need_invalidate' argument
of smbdirect_connection_register_mr_io(), it will
be removed in a follow up commit.

The logic to let the caller decide and pass in
'need_invalidate' is wrong as there can be errors
in the server, so that it may skip the remote invalidation.

Now we explicitly track remote invalidations by
looking at the IB_WC_WITH_INVALIDATE flag in
smbdirect_connection_recv_io_done().

Remote invalidations we can't match are only logged at the info
level: they are races with our own deregistration or keys we don't
track, the MR is then invalidated locally as before, and as error
messages a peer could flood the log with them.

smbdirect_mr_io_disable_locked() clears need_invalidate under
sc->mr_io.all.lock before it deregisters mr->mr, so a concurrent
smbdirect_connection_invalidate_rkey() for a receive with
IB_WC_WITH_INVALIDATE never looks at a deregistered mr->mr.

Fixes: c7398583340a ("CIFS: SMBD: Implement RDMA memory registration")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>

diff --git a/fs/smb/smbdirect/connection.c b/fs/smb/smbdirect/connection.c
index 9a824f4f76c5..871750529a98 100644
--- a/fs/smb/smbdirect/connection.c
+++ b/fs/smb/smbdirect/connection.c
@@ -1646,10 +1646,14 @@ void smbdirect_connection_recv_io_done(struct ib_cq *cq, struct ib_wc *wc)
 	}
 
 	smbdirect_log_rdma_recv(sc, SMBDIRECT_LOG_INFO,
-		"recv_io=0x%p type=%d wc status=%s wc opcode %d byte_len=%d pkey_index=%u\n",
-		recv_io, sc->recv_io.expected,
-		ib_wc_status_msg(wc->status), wc->opcode,
-		wc->byte_len, wc->pkey_index);
+		"recv_io=0x%p status=%s opcode %d byte_len=%d wc_flags=0x%x inv_rkey=0x%x\n",
+		recv_io, ib_wc_status_msg(wc->status), wc->opcode,
+		wc->byte_len, wc->wc_flags,
+		(wc->wc_flags & IB_WC_WITH_INVALIDATE) ?
+		wc->ex.invalidate_rkey : 0);
+
+	if (wc->wc_flags & IB_WC_WITH_INVALIDATE)
+		smbdirect_connection_invalidate_rkey(sc, wc->ex.invalidate_rkey);
 
 	/*
 	 * Reset timer to the keepalive interval in
diff --git a/fs/smb/smbdirect/internal.h b/fs/smb/smbdirect/internal.h
index 69d0c9f899de..fec71278421a 100644
--- a/fs/smb/smbdirect/internal.h
+++ b/fs/smb/smbdirect/internal.h
@@ -128,6 +128,8 @@ void smbdirect_connection_recv_io_done(struct ib_cq *cq, struct ib_wc *wc);
 
 int smbdirect_connection_recv_io_refill(struct smbdirect_socket *sc);
 
+void smbdirect_connection_invalidate_rkey(struct smbdirect_socket *sc, u32 rkey);
+
 int smbdirect_connection_create_mr_list(struct smbdirect_socket *sc);
 
 void smbdirect_connection_destroy_mr_list(struct smbdirect_socket *sc);
diff --git a/fs/smb/smbdirect/mr.c b/fs/smb/smbdirect/mr.c
index 182bf64426ea..775c47c98da7 100644
--- a/fs/smb/smbdirect/mr.c
+++ b/fs/smb/smbdirect/mr.c
@@ -60,6 +60,25 @@ int smbdirect_connection_create_mr_list(struct smbdirect_socket *sc)
 		mr->socket = sc;
 
 		list_add_tail(&mr->list, &sc->mr_io.all.list);
+
+		mr->base_tag = mr->mr->rkey & ~U8_MAX;
+		ret = xa_insert_irq(&sc->mr_io.all.tags,
+				    mr->base_tag,
+				    mr,
+				    GFP_KERNEL);
+		if (ret) {
+			smbdirect_log_rdma_mr(sc, SMBDIRECT_LOG_ERR,
+				"xa_insert_irq() for base_tag=0x%x failed: ret=%d (%1pe)\n",
+				mr->base_tag,
+				ret, SMBDIRECT_DEBUG_ERR_PTR(ret));
+			/*
+			 * Already added to sc->mr_io.all.list,
+			 * so below we can just call
+			 * smbdirect_connection_destroy_mr_list()
+			 */
+			goto xa_insert_failed;
+		}
+
 		atomic_inc(&sc->mr_io.ready.count);
 	}
 
@@ -71,6 +90,7 @@ int smbdirect_connection_create_mr_list(struct smbdirect_socket *sc)
 	mutex_destroy(&mr->mutex);
 	kfree(mr);
 kzalloc_mr_failed:
+xa_insert_failed:
 	smbdirect_connection_destroy_mr_list(sc);
 	return ret;
 }
@@ -78,12 +98,23 @@ int smbdirect_connection_create_mr_list(struct smbdirect_socket *sc)
 static void smbdirect_mr_io_disable_locked(struct smbdirect_mr_io *mr)
 {
 	struct smbdirect_socket *sc = mr->socket;
+	unsigned long flags;
 
 	lockdep_assert_held(&mr->mutex);
 
 	if (mr->state == SMBDIRECT_MR_DISABLED)
 		return;
 
+	/*
+	 * smbdirect_connection_invalidate_rkey() only looks at mr->mr
+	 * while need_invalidate is set, so clear it before mr->mr
+	 * is deregistered.
+	 */
+	spin_lock_irqsave(&sc->mr_io.all.lock, flags);
+	mr->state = SMBDIRECT_MR_DISABLED;
+	mr->need_invalidate = false;
+	spin_unlock_irqrestore(&sc->mr_io.all.lock, flags);
+
 	if (mr->mr)
 		ib_dereg_mr(mr->mr);
 	if (mr->sgt.nents)
@@ -93,8 +124,6 @@ static void smbdirect_mr_io_disable_locked(struct smbdirect_mr_io *mr)
 	mr->mr = NULL;
 	mr->sgt.sgl = NULL;
 	mr->sgt.nents = 0;
-
-	mr->state = SMBDIRECT_MR_DISABLED;
 }
 
 static void smbdirect_mr_io_free_locked(struct kref *kref)
@@ -121,6 +150,11 @@ void smbdirect_connection_destroy_mr_list(struct smbdirect_socket *sc)
 	LIST_HEAD(all_list);
 	unsigned long flags;
 
+	/*
+	 * This means we don't need explicit
+	 * xa_erase() calls below.
+	 */
+	xa_destroy(&sc->mr_io.all.tags);
 	spin_lock_irqsave(&sc->mr_io.all.lock, flags);
 	list_splice_tail_init(&sc->mr_io.all.list, &all_list);
 	spin_unlock_irqrestore(&sc->mr_io.all.lock, flags);
@@ -274,12 +308,13 @@ struct smbdirect_mr_io *
 smbdirect_connection_register_mr_io(struct smbdirect_socket *sc,
 				    struct iov_iter *iter,
 				    bool writing,
-				    bool need_invalidate)
+				    bool _ignored_need_invalidate)
 {
 	const struct smbdirect_socket_parameters *sp = &sc->parameters;
 	struct smbdirect_mr_io *mr;
 	int ret, num_pages, num_mapped;
 	struct ib_reg_wr *reg_wr;
+	unsigned long flags;
 
 	num_pages = iov_iter_npages(iter, sp->max_frmr_depth + 1);
 	if (num_pages > sp->max_frmr_depth) {
@@ -300,7 +335,6 @@ smbdirect_connection_register_mr_io(struct smbdirect_socket *sc,
 	mutex_lock(&mr->mutex);
 
 	mr->dir = writing ? DMA_FROM_DEVICE : DMA_TO_DEVICE;
-	mr->need_invalidate = need_invalidate;
 	mr->sgt.nents = 0;
 	mr->sgt.orig_nents = 0;
 
@@ -360,6 +394,8 @@ smbdirect_connection_register_mr_io(struct smbdirect_socket *sc,
 	}
 
 	ib_update_fast_reg_key(mr->mr, ib_inc_rkey(mr->mr->rkey));
+	if (mr->mr->rkey == mr->base_tag)
+		ib_update_fast_reg_key(mr->mr, ib_inc_rkey(mr->mr->rkey));
 	reg_wr = &mr->wr;
 	reg_wr->wr.opcode = IB_WR_REG_MR;
 	mr->cqe.done = smbdirect_connection_mr_io_register_done;
@@ -372,6 +408,10 @@ smbdirect_connection_register_mr_io(struct smbdirect_socket *sc,
 			IB_ACCESS_REMOTE_WRITE | IB_ACCESS_LOCAL_WRITE :
 			IB_ACCESS_REMOTE_READ;
 
+	spin_lock_irqsave(&sc->mr_io.all.lock, flags);
+	mr->need_invalidate = true;
+	spin_unlock_irqrestore(&sc->mr_io.all.lock, flags);
+
 	/*
 	 * There is no need for waiting for complemtion on ib_post_send
 	 * on IB_WR_REG_MR. Hardware enforces a barrier and order of execution
@@ -389,6 +429,10 @@ smbdirect_connection_register_mr_io(struct smbdirect_socket *sc,
 		return mr;
 	}
 
+	spin_lock_irqsave(&sc->mr_io.all.lock, flags);
+	mr->need_invalidate = false;
+	spin_unlock_irqrestore(&sc->mr_io.all.lock, flags);
+
 	smbdirect_log_rdma_mr(sc, SMBDIRECT_LOG_ERR,
 		"ib_post_send failed ret=%d (%1pe) reg_wr->key=0x%x\n",
 		ret, SMBDIRECT_DEBUG_ERR_PTR(ret), reg_wr->key);
@@ -452,6 +496,8 @@ EXPORT_SYMBOL_GPL(smbdirect_mr_io_fill_buffer_descriptor);
 void smbdirect_connection_deregister_mr_io(struct smbdirect_mr_io *mr)
 {
 	struct smbdirect_socket *sc = mr->socket;
+	bool need_invalidate;
+	unsigned long flags;
 	int ret = 0;
 
 lock_again:
@@ -464,7 +510,12 @@ void smbdirect_connection_deregister_mr_io(struct smbdirect_mr_io *mr)
 		goto put_kref;
 	}
 
-	if (mr->need_invalidate) {
+	spin_lock_irqsave(&sc->mr_io.all.lock, flags);
+	need_invalidate = mr->need_invalidate;
+	mr->need_invalidate = false;
+	spin_unlock_irqrestore(&sc->mr_io.all.lock, flags);
+
+	if (need_invalidate) {
 		struct ib_send_wr *wr = &mr->inv_wr;
 
 		/* Need to finish local invalidation before returning */
@@ -492,7 +543,6 @@ void smbdirect_connection_deregister_mr_io(struct smbdirect_mr_io *mr)
 		 */
 		mutex_unlock(&mr->mutex);
 		wait_for_completion(&mr->invalidate_done);
-		mr->need_invalidate = false;
 		goto lock_again;
 	} else
 		/*
@@ -535,3 +585,60 @@ void smbdirect_connection_deregister_mr_io(struct smbdirect_mr_io *mr)
 		mutex_unlock(&mr->mutex);
 }
 EXPORT_SYMBOL_GPL(smbdirect_connection_deregister_mr_io);
+
+void smbdirect_connection_invalidate_rkey(struct smbdirect_socket *sc, u32 rkey)
+{
+	u32 base_tag = rkey & ~U8_MAX;
+	struct smbdirect_mr_io *mr;
+	unsigned long flags;
+
+	/*
+	 * This might be called from an interrupt context,
+	 * so we can't call mutex_lock(&mr->mutex); here.
+	 *
+	 * We run under the sc->mr_io.all.lock spin_lock
+	 */
+	spin_lock_irqsave(&sc->mr_io.all.lock, flags);
+
+	mr = xa_load(&sc->mr_io.all.tags, base_tag);
+	if (!mr) {
+		smbdirect_log_rdma_mr(sc, SMBDIRECT_LOG_INFO,
+			"xa_load() for base_tag=0x%x rkey=0x%x failed\n",
+			base_tag, rkey);
+		goto done;
+	}
+
+	if (!mr->need_invalidate) {
+		smbdirect_log_rdma_mr(sc, SMBDIRECT_LOG_INFO,
+			"invalidate rkey=0x%x for base_tag=0x%x not registered\n",
+			rkey, base_tag);
+		goto done;
+	}
+
+	if (WARN_ON_ONCE(mr->base_tag != base_tag))
+		goto done; /* internal error */
+
+	if (WARN_ON_ONCE(!mr->mr))
+		goto done; /* internal error */
+
+	if (mr->mr->rkey != rkey) {
+		/*
+		 * Maybe a local invalidate was faster
+		 * than the remote invalidate
+		 */
+		smbdirect_log_rdma_mr(sc, SMBDIRECT_LOG_INFO,
+			"invalidate rkey=0x%x for base_tag=0x%x stale rkey=0x%x\n",
+			rkey, base_tag, mr->mr->rkey);
+		goto done;
+	}
+
+	/*
+	 * We can skip IB_WR_LOCAL_INV in
+	 * smbdirect_connection_deregister_mr_io()
+	 */
+	mr->state = SMBDIRECT_MR_INVALIDATED;
+	mr->need_invalidate = false;
+
+done:
+	spin_unlock_irqrestore(&sc->mr_io.all.lock, flags);
+}
diff --git a/fs/smb/smbdirect/socket.h b/fs/smb/smbdirect/socket.h
index dc1e906316ff..4dcbd9c86aaf 100644
--- a/fs/smb/smbdirect/socket.h
+++ b/fs/smb/smbdirect/socket.h
@@ -411,6 +411,7 @@ struct smbdirect_socket {
 		 */
 		struct {
 			struct list_head list;
+			struct xarray tags;
 			spinlock_t lock;
 		} all;
 
@@ -671,6 +672,7 @@ static __always_inline void smbdirect_socket_init(struct smbdirect_socket *sc)
 
 	spin_lock_init(&sc->mr_io.all.lock);
 	INIT_LIST_HEAD(&sc->mr_io.all.list);
+	xa_init_flags(&sc->mr_io.all.tags, XA_FLAGS_LOCK_IRQ);
 	atomic_set(&sc->mr_io.ready.count, 0);
 	init_waitqueue_head(&sc->mr_io.ready.wait_queue);
 	atomic_set(&sc->mr_io.used.count, 0);
@@ -837,6 +839,7 @@ struct smbdirect_mr_io {
 	struct list_head list;
 
 	enum smbdirect_mr_state state;
+	u32 base_tag;
 	struct ib_mr *mr;
 	struct sg_table sgt;
 	enum dma_data_direction dir;
diff --git a/include/linux/smbdirect.h b/include/linux/smbdirect.h
index f56c7a2ee098..61fa5f34ded7 100644
--- a/include/linux/smbdirect.h
+++ b/include/linux/smbdirect.h
@@ -178,7 +178,7 @@ struct smbdirect_mr_io *
 smbdirect_connection_register_mr_io(struct smbdirect_socket *sc,
 				    struct iov_iter *iter,
 				    bool writing,
-				    bool need_invalidate);
+				    bool _ignored_need_invalidate);
 
 void smbdirect_mr_io_fill_buffer_descriptor(struct smbdirect_mr_io *mr,
 					    struct smbdirect_buffer_descriptor_v1 *v1);


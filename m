Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425660;
	b=CypRBFt1vDcPdslMKQnAwLzacSFdoHchDRgdn0IqrnQw7HhImhLWMFdbuZDtUBdAiogS
	 /bb7VluIAyE89duq/azHtHUfxMiFYHp8C2pVvCfxQkFaRMPDb6qGJh1+5iYAe0nguQgyC
	 wccmVvjfcx+3NMlnSuefuBnVsGuKfaf4mWcUHxLD4ZykV/sV37MuzLWKmK0O0Ke6lYwPQ
	 M/jInLJa7j1oLC+GgIazfxxZDiFeMq5nXzlkqywbWu99RFpD8SpjCGVCmOXNWXVYzMc7J
	 2PfAUBWhj9KDuNbRL8rpEDQ7WXHMbpgSCMbfwVSM/r9ukXmiSmXX8XfJM4SwVijLEXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425660;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=stsXgPPo24aqMgnY+INGoUTx77Ha5YSEPwI3E2svbqo=;
	b=ydNKPu4e9Zhx3ORGJpnThW/5e4rjrV751Rq48bjbRpftgH20z3w6FCTpo3OkRQWDpGjA
	 faCc9o9uPvyhmceVJK4CBnNT/uZkNDxTPRbxExyE455VWkhL9Ie3zfc5kQLzmtpXm+iXP
	 ytmm2r3dd9mE0BaWhp7VDneV9G16e9A9asjr2W8KuavzthNlXh7MOMyd2Bjpe0w6Fj6HY
	 BbYnobWjErrK0YMUDs1Yx8sD6XD1g1pinr6MlYRVFfK00AGFesYE7CJGzwvidEMJUeWen
	 849ThhXNAiVkxUuy4BnB0DoKUxD+MX2tLVaLc8Xe54tKHEq1pD6rcwVn59s1iLWx7Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sZ553qJe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C027606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sZ553qJe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C05E61F00936;
	Wed, 16 Dec 2026 12:54:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797425660;
	bh=stsXgPPo24aqMgnY+INGoUTx77Ha5YSEPwI3E2svbqo=;
	h=Subject:To:Cc:From:Date;
	b=sZ553qJeZ7MnKLCp549zUNaeuf/wCiC3CkaFolaDGlfWCimEIOnzgaEv+gIjuyN3k
	 1I8GWooM79Gw5I3raf2aUf7THE5wlfe4H0IlGjc4GkSAiH7jVvVw/EtSO7auEu4Nkd
	 yHaZzN9QZcTogupDqgkQxKRdgqSaYZzYOyEjNEzU=
Subject: FAILED: patch "[PATCH] smb: smbdirect: use separate cqes for MR registration and" failed to apply to 6.18-stable tree
To: metze@samba.org,linkinjeon@kernel.org,pc@manguebit.org,ronniesahlberg@gmail.com,tom@talpey.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 11:10:47 +0100
Message-ID: <2026121647-darwinism-cavalier-8b80@gregkh>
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
git cherry-pick -x 108fabae9ab2430f29bc0510b158c92506f6331f
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121647-darwinism-cavalier-8b80@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 108fabae9ab2430f29bc0510b158c92506f6331f Mon Sep 17 00:00:00 2001
From: Stefan Metzmacher <metze@samba.org>
Date: Mon, 30 Nov 2026 23:29:04 +0100
Subject: [PATCH] smb: smbdirect: use separate cqes for MR registration and
 invalidation

smbdirect_connection_register_mr_io() posts a signaled IB_WR_REG_MR
with mr->cqe.done = smbdirect_connection_mr_io_register_done, and
smbdirect_connection_deregister_mr_io() reused the same mr->cqe for
IB_WR_LOCAL_INV, overwriting cqe.done with
smbdirect_connection_mr_io_local_inv_done.

If the deregistration happens before the REG_MR completion was
polled, that completion already ran local_inv_done(): it set the mr
to SMBDIRECT_MR_INVALIDATED and completed invalidate_done too early,
so the mr went back to SMBDIRECT_MR_READY (and ready.count++) while
the LOCAL_INV was still outstanding. Its real completion later set the
already reused mr to SMBDIRECT_MR_INVALIDATED again, leaving
ready.count counting mrs that are no longer READY, which can make
smbdirect_connection_get_mr_io() spin forever.

Rename mr->cqe to mr->reg_cqe and add a separate mr->inv_cqe for the
LOCAL_INV.

Fixes: c7398583340a ("CIFS: SMBD: Implement RDMA memory registration")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>

diff --git a/fs/smb/smbdirect/mr.c b/fs/smb/smbdirect/mr.c
index 775c47c98da7..6c37206474bb 100644
--- a/fs/smb/smbdirect/mr.c
+++ b/fs/smb/smbdirect/mr.c
@@ -242,7 +242,7 @@ smbdirect_connection_get_mr_io(struct smbdirect_socket *sc)
 static void smbdirect_connection_mr_io_register_done(struct ib_cq *cq, struct ib_wc *wc)
 {
 	struct smbdirect_mr_io *mr =
-		container_of(wc->wr_cqe, struct smbdirect_mr_io, cqe);
+		container_of(wc->wr_cqe, struct smbdirect_mr_io, reg_cqe);
 	struct smbdirect_socket *sc = mr->socket;
 
 	if (wc->status != IB_WC_SUCCESS) {
@@ -256,7 +256,7 @@ static void smbdirect_connection_mr_io_register_done(struct ib_cq *cq, struct ib
 static void smbdirect_connection_mr_io_local_inv_done(struct ib_cq *cq, struct ib_wc *wc)
 {
 	struct smbdirect_mr_io *mr =
-		container_of(wc->wr_cqe, struct smbdirect_mr_io, cqe);
+		container_of(wc->wr_cqe, struct smbdirect_mr_io, inv_cqe);
 	struct smbdirect_socket *sc = mr->socket;
 
 	mr->state = SMBDIRECT_MR_INVALIDATED;
@@ -398,8 +398,8 @@ smbdirect_connection_register_mr_io(struct smbdirect_socket *sc,
 		ib_update_fast_reg_key(mr->mr, ib_inc_rkey(mr->mr->rkey));
 	reg_wr = &mr->wr;
 	reg_wr->wr.opcode = IB_WR_REG_MR;
-	mr->cqe.done = smbdirect_connection_mr_io_register_done;
-	reg_wr->wr.wr_cqe = &mr->cqe;
+	mr->reg_cqe.done = smbdirect_connection_mr_io_register_done;
+	reg_wr->wr.wr_cqe = &mr->reg_cqe;
 	reg_wr->wr.num_sge = 0;
 	reg_wr->wr.send_flags = IB_SEND_SIGNALED;
 	reg_wr->mr = mr->mr;
@@ -520,8 +520,8 @@ void smbdirect_connection_deregister_mr_io(struct smbdirect_mr_io *mr)
 
 		/* Need to finish local invalidation before returning */
 		wr->opcode = IB_WR_LOCAL_INV;
-		mr->cqe.done = smbdirect_connection_mr_io_local_inv_done;
-		wr->wr_cqe = &mr->cqe;
+		mr->inv_cqe.done = smbdirect_connection_mr_io_local_inv_done;
+		wr->wr_cqe = &mr->inv_cqe;
 		wr->num_sge = 0;
 		wr->ex.invalidate_rkey = mr->mr->rkey;
 		wr->send_flags = IB_SEND_SIGNALED;
diff --git a/fs/smb/smbdirect/socket.h b/fs/smb/smbdirect/socket.h
index 4dcbd9c86aaf..1fc4aebcdda5 100644
--- a/fs/smb/smbdirect/socket.h
+++ b/fs/smb/smbdirect/socket.h
@@ -826,7 +826,14 @@ enum smbdirect_mr_state {
 
 struct smbdirect_mr_io {
 	struct smbdirect_socket *socket;
-	struct ib_cqe cqe;
+	/*
+	 * Separate completion entries for IB_WR_REG_MR and IB_WR_LOCAL_INV:
+	 * smbdirect_connection_deregister_mr_io() can post the LOCAL_INV
+	 * before the REG_MR completion was polled, and with a shared entry
+	 * that completion would then already run the LOCAL_INV handler.
+	 */
+	struct ib_cqe reg_cqe;
+	struct ib_cqe inv_cqe;
 
 	/*
 	 * We can have up to two references:


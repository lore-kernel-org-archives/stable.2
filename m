Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687459;
	b=FllO+BZuNpvw/UZjCWNy5VF8BLXDzwAoMYNHKcScVNaTu7zg4kDjfJuVbIJYVkwkyNoh
	 0/sPyvYJTGcfuqRHDEspbdTW88juZEvL17pIDLXQm9w1AqiDoU6FrSTNTNXrLVEusz4kl
	 naR3iDRRFazOSSEPaYu7xUrlGu4/KLp2lq5t+WGSJGtrHzuYe46/g9jfRzJduVuk6XnX5
	 kCc/nvYqRgzjFiKNk5XAO0Y2BgLnwzsAmMeSh+A7+gmIh9y4Mrxq6DCqGFBZpKrQR4UNx
	 G5ySi0wIHj1zSwOk04MPmfQPSlHnNXq+FZK+Glm1Z0y3Hra3ZFglyXNb8WDj/wb1V/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687459;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GI+KQYL5o6VQnBfvxKJF0FjGqa87vddWwOc+8qPFAxg=;
	b=5PsyorpqVGyfSF2kqugkfpC9MBF+nj/hvefMJabH86lxteaUrq5sSEFW7lWOi/7xqYRg
	 AoCZLnqO/4sWQCxK7wvrp7qIJD0kW0Eop1dXUDuWv5gg0R2a6xmCDeVw8ojr7rCWf4leS
	 Vo90Dd4k54979AJOGB/z5DuMzgI33VdNmJT5h+x5JTR5rjCmicvWj9MSfIQOJJDh6yLKV
	 C2uze2BFcw5buxBeGGuQG+jrRPwWhC37lT5c+fpFThHdndlTyVlFBxBOsE2UaDLhcrMeu
	 3mlWEQ+r6ljtsJL4XnhtFv29sPaHgOs6UZDXt2wB1CnqF4Gmcli2zQEfZR9N+STq3KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dZkPcpxI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC140606A339
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dZkPcpxI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A64311F000DB;
	Sat, 19 Dec 2026 13:37:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797687459;
	bh=GI+KQYL5o6VQnBfvxKJF0FjGqa87vddWwOc+8qPFAxg=;
	h=Subject:To:Cc:From:Date;
	b=dZkPcpxIyNLmN0ah5tXFB101GisXk2A7c3ZkkeJhqyedSAP01mIVyVhjnGlOLpCkk
	 sYEsdEQxDhYpNMxwC0tX/2QT7LaaCSUTCg95oEwdJ0/M1l7CnOhEk5Y8/jkxnYZZxy
	 36DlFBS27quiq1bDREr2/XsA74BGEQLf6L418S7I=
Subject: FAILED: patch "[PATCH] idpf: ignore Tx timestamp replies once removal has started" failed to apply to 6.18-stable tree
To: tianxun.ng@bytedance.com,Samuel.salin@intel.com,anthony.l.nguyen@intel.com,emil.s.tantilov@intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:31:58 +0100
Message-ID: <2026121958-tiara-freely-3a46@gregkh>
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
git cherry-pick -x e2f982de55b0eeeb8df05412f39158c169ea99e2
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121958-tiara-freely-3a46@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From e2f982de55b0eeeb8df05412f39158c169ea99e2 Mon Sep 17 00:00:00 2001
From: Tian Xun Ng <tianxun.ng@bytedance.com>
Date: Tue, 13 Oct 2026 20:12:22 +0800
Subject: [PATCH] idpf: ignore Tx timestamp replies once removal has started

On remove, idpf_vc_core_deinit() keeps the virtchnl transaction manager
up until the vports have been torn down, so mbx_task keeps processing
replies while idpf_ptp_release() frees the Tx timestamp trackers. An
async VIRTCHNL2_OP_PTP_GET_VPORT_TX_TSTAMP reply handled in that window
reaches idpf_ptp_get_tx_tstamp_async_handler(), which reads
vport->tx_tstamp_caps and takes its lock after
idpf_ptp_release_vport_tstamp() may already have freed it.

Once IDPF_REMOVE_IN_PROG is set, wait for a mailbox task that may be
running a callback before releasing anything, and make the Tx timestamp
callback return when the bit is set. Matched replies to synchronous
transactions are not affected, so the vport teardown still receives
them; mbx_task is requeued straight away for that.

The last patch of this series sets IDPF_REMOVE_IN_PROG on shutdown too,
which would otherwise expose shutdown to the same window.

Fixes: 1a49cf814fe1 ("idpf: add Tx timestamp flows")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xun Ng <tianxun.ng@bytedance.com>
Reviewed-by: Emil Tantilov <emil.s.tantilov@intel.com>
Tested-by: Samuel Salin <Samuel.salin@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>

diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
index c89783966bae..348c7875134a 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -3262,8 +3262,18 @@ void idpf_vc_core_deinit(struct idpf_adapter *adapter)
 
 	/* Avoid transaction timeouts when called during reset */
 	remove_in_prog = test_bit(IDPF_REMOVE_IN_PROG, adapter->flags);
-	if (!remove_in_prog)
+	if (!remove_in_prog) {
 		libie_ctlq_xn_shutdown(adapter->xnm);
+	} else {
+		/* The transaction manager stays up for the teardown below, so
+		 * async replies can still arrive. Wait for a mailbox task that
+		 * may be running an async callback; callbacks that run later
+		 * see IDPF_REMOVE_IN_PROG and leave the state released below
+		 * alone.
+		 */
+		cancel_delayed_work_sync(&adapter->mbx_task);
+		queue_delayed_work(adapter->mbx_wq, &adapter->mbx_task, 0);
+	}
 
 	idpf_ptp_release(adapter);
 	idpf_deinit_task(adapter);
diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl_ptp.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl_ptp.c
index 14dba40a993f..1422b30d09a3 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl_ptp.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl_ptp.c
@@ -550,7 +550,8 @@ idpf_ptp_get_tx_tstamp_async_handler(void *ctx, struct kvec *mem, int status)
 	u16 num_latches;
 	u32 vport_id;
 
-	if (status)
+	/* The Tx timestamp trackers are released on remove and shutdown */
+	if (status || test_bit(IDPF_REMOVE_IN_PROG, adapter->flags))
 		return;
 
 	recv_tx_tstamp_msg = mem->iov_base;


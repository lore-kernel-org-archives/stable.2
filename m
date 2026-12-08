Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689613;
	b=wZQM3NCXJbTrzqMuu7LneU627TvCVnYikwHwyLHHPjFsMFSxEYHv5reY/ZviOfyOWenF
	 DZ1YzuI4sxnb58QwV3E03HSSKsd2WOUbRUFvMXiVix2Nw+vAp55usVuL+vxTwukQ5thdG
	 MGx9jimbOgtZcJL4jEQe5IEPuZqvVKtxi4rRVmLJXHTqTd95Zt5V4CPXkQN9Bzvr2NdC3
	 KauHX2OdqhtzAYUEM/IARslpGvnDAzYqwn9caAdXYBbPiSO20aP6PBIDkjyIu2ogujabp
	 qPyLe6hvUCnHDW5T/wME2wAemEZhc42Ru/jKn1RQXsiuSXblE5Wj2QLCpIl7cwEmm5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689613;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=msM06P+QtnN1B2CFXWT9uS0dh7QH+LxFGFCivPpRYO0=;
	b=z7hrWqql6uUuEafm5ubk+MQ/+ubYT6GyUdCh5XKeOeuEIgDP6drZCfzMj2PvqKw2helT
	 w27Fz4/mghaPz4eHF+UgTJsLEcYDeemOOI4QAdrsAIhUCPw/CJUpR5nTuI9j4zxdc0oy8
	 z09dm5qGI4Y5b2THJE+PB/7XzYpaWUWBSZFGVuvPBDPv3h3ISxWnKzpyRWAmp65JftVc0
	 C1cNltHMnPKTKLG3lEk+Nt0SUgQFc7vVo5vcKXRavTrnOgenVMGORapJKR0eL8050lsro
	 nx0HMMtmw2YzyeKWmrHc/hGbicCta/WlbdZG//paMu9m8Kx0yMeXDlGlvD/kUFeT+2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWEcWUsy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D52B606A335;
	Tue,  8 Dec 2026 00:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWEcWUsy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796689613;
	b=oa+gWEBwiGd3vqae735t6IfBwMRZNNbGusc1YBFpgMgJBwhB+KzIGeVXRygyGMV/vtfH
	 eQWRU3mtFxVA9/LYmC/nq62+SDpKlDTFuko+88PjL4l1UvJHenZ2LKDscIM4H/TXN02yL
	 rfynI/G302Yi6lZv7DNzOHdi+1mBu3HUNVTu7rZ4bHUaVYuiFUP9o4DCkm+LV84XIQf2x
	 942OoKpTH7tDblFaxqtpE5m6OE3z0yq+lTQokn4I8Zc8VtVfBJzKiG8xiHPmizPumg/Fd
	 y+PP8HN/UuXac8LfJoh7obX/eFJ3/+CMxzvJ7/GxcPSR5wBuWeg+DEAmK4+5ZJMYJYg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796689613;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=msM06P+QtnN1B2CFXWT9uS0dh7QH+LxFGFCivPpRYO0=;
	b=G7mQSGiVsBrV1NbAxCv4EReV9LfysL82srrm7DvLMaGXu+Q+k7tTH16M7+d9yJRBLEFt
	 Ai5GQLryT3vh5FrvGpKoY9L9OXJaWaXGq7Hf6iaNa/onpHPD8Qli2ldrKmFtiU6IOdcji
	 XWEk/fFmQih3I9IQdilyxbKzEVs2JIb5MWao2vYw3cuhO7EF43Fy1NedRTJo/KYjdy0av
	 9zGSYKFcWQaOAx26edn9hceWZBOiFBCu8cSaSMjaCxwZ+bXkkCbsPheVMDFQBJPKNJl3b
	 k9BgZAB/uztQEpuHeqjvricdyPGs/0zoetPsgx6Ms3sHLW48iZahfCwKFnhuw5D7DyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9DE991F00A06;
	Tue,  8 Dec 2026 00:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689613;
	bh=msM06P+QtnN1B2CFXWT9uS0dh7QH+LxFGFCivPpRYO0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QWEcWUsycUtfZD0N/J8QGupDLjAYh1ZA9g84cJwAZmwGNGdITS50onHx7cx3uq7rb
	 7zLNFgEl+E5fuAXTlFD7zdJv09DQEKgVRoj0BU+8Br0Lokbh+O8gSxTCJb0gL97UOp
	 Uf8hf2icumDFT55cGp+3n6C4IiAeH1lGdQ22ktQUmDmro++L27+0uZMmPj+bgpQTXu
	 F6PlMH2ITqQ+8yjC0wUZH5S9D05gUxyEwknVHh/koc8V43UmcWZWcCEDkKsHn3L22N
	 58ynIxnRvHpFiJVFn1uAXv1rFTn5ZIhwsX6EPdScJ8Db91CeZHo9JY5HDPYLkZPm04
	 N0geeKreyHQZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2DF1750FDE;
	Tue,  8 Dec 2026 00:26:52 +0000 (UTC)
From: Bernd Schubert via B4 Relay <devnull+bernd.bsbernd.com@kernel.org>
Date: Tue, 08 Dec 2026 01:26:34 +0100
Subject: [PATCH 3/9] fuse-uring: detach a cmd from its entry before
 completing it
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-fuse-fixes-for-7-5-v1-3-eb4f38af7c76@bsbernd.com>
References: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com>
In-Reply-To: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com>
To: fuse-devel@lists.linux.dev, Miklos Szeredi <miklos@szeredi.hu>, 
 Bernd Schubert <bschubert@ddn.com>, Luis Henriques <luis@igalia.com>, 
 Shuah Khan <shuah@kernel.org>, Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <mszeredi@redhat.com>, 
 Joanne Koong <joannelkoong@gmail.com>, 
 Pavel Begunkov <asml.silence@gmail.com>, linux-kselftest@vger.kernel.org, 
 Bernd Schubert <bernd@bsbernd.com>, Lee Seong Hyeon <ihopenre@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=4998; i=bernd@bsbernd.com;
 h=from:subject:message-id;
 bh=FbZV6CuVbMCfIoHvtNO7v0UmGLVEnpi4s4SA+BDXiCI=;
 b=owGbwMvMwCFm9Dnz3fRepz+Mp9WSGLLF/U5ceJZYFWrcyTCRcR+b7ar00kszv+3Odm2a3vjpU
 8a7OQ/WdZSyMIhxMMiKKbJ0SeyxnfKPT1bt6/rrMHNYmUCGMHBxCsBEruxi+Kd21a5bucjUbc5c
 o8tFb46VW7F3LT+wVH6PcdieWOtXZnkM/6NnyhjP2WbQ3dNs8TcowKz6+YOcDr8tbgzPQtjEy3p
 jWAA=
X-Developer-Key: i=bernd@bsbernd.com; a=openpgp;
 fpr=8A18BC3D94FE0E1D26F5AFD732F369EE978D42FC
X-Endpoint-Received: by B4 Relay for bernd@bsbernd.com/default with
 auth_id=772
X-Original-From: Bernd Schubert <bernd@bsbernd.com>
Reply-To: bernd@bsbernd.com

From: Lee Seong Hyeon <ihopenre@gmail.com>

fuse_uring_send() and fuse_uring_entry_teardown() complete the io-uring
cmd after dropping queue->lock. Until io_uring_cmd_done() has removed it
from the cancelable list, the cmd can still be passed to
fuse_uring_cancel(), and its pdu still points at the ring entry.

The entry does not belong to that cmd any more at this point. In the
fuse_uring_send() case the request is already on the processing queue, so
the server can commit it with another cmd right away. If no further
request is queued the entry ends up in FRRS_AVAILABLE again, now with
ent->cmd set to the new cmd.

fuse_uring_cancel() only checks ent->state. A cancel of the old cmd in
that window therefore completes the old cmd, which its sender then
completes a second time, and frees an entry that the new cmd still
points at. The next cancel of the new cmd reads the freed entry:

  BUG: KASAN: slab-use-after-free in fuse_uring_cmd+0x2870/0x2d30
  Read of size 8 at addr ffff888002c81a28 by task init/63
   fuse_uring_cmd+0x2870/0x2d30
   io_uring_try_cancel_uring_cmd+0x17d/0x340
   io_uring_try_cancel_requests+0x6ec/0x770
   io_ring_ctx_cancel+0xfb/0x1d0
   io_ring_ctx_wait_and_kill+0x262/0x660
   io_uring_release+0x36/0x40
  Freed by task 1:
   kfree+0x154/0x420
   fuse_uring_cmd+0x1dd8/0x2d30
   io_uring_try_cancel_uring_cmd+0x17d/0x340

The cancel path takes the ring uring_lock, so the window only exists when
the completing side does not hold it, i.e. when the commit is issued from
io-wq (IOSQE_ASYNC).

Record the queue in the cmd pdu and clear pdu->ent under queue->lock
whenever a cmd is detached from its entry for a completion outside of the
lock. fuse_uring_cancel() takes the lock through the queue, which outlives
all cmds issued on it, and only touches the entry if the cmd is still
attached to it.

Fixes: b6236c8407cb ("fuse: {io-uring} Prevent mount point hang on fuse-server termination")
Fixes: 198f45eeb9f7 ("fuse-uring: fix moving cancelled entry to ent_in_userspace list")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 fs/fuse/dev_uring.c | 36 ++++++++++++++++++++++++++++++------
 1 file changed, 30 insertions(+), 6 deletions(-)

diff --git a/fs/fuse/dev_uring.c b/fs/fuse/dev_uring.c
index 2697607fb906..c8d4652614d5 100644
--- a/fs/fuse/dev_uring.c
+++ b/fs/fuse/dev_uring.c
@@ -30,7 +30,9 @@ bool fuse_uring_enabled(void)
 }
 
 struct fuse_uring_pdu {
+	/* protected by queue->lock once the cmd is cancelable */
 	struct fuse_ring_ent *ent;
+	struct fuse_ring_queue *queue;
 };
 
 struct fuse_zero_copy_bvs {
@@ -82,6 +84,22 @@ static void uring_cmd_set_ring_ent(struct io_uring_cmd *cmd,
 		io_uring_cmd_to_pdu(cmd, struct fuse_uring_pdu);
 
 	pdu->ent = ring_ent;
+	pdu->queue = ring_ent->queue;
+}
+
+/*
+ * The cmd is about to be completed outside of queue->lock and stays on the
+ * io-uring cancelable list until then. Detach it from the entry, which may
+ * get a new cmd (or be freed) before the completion is done.
+ */
+static void uring_cmd_clear_ring_ent(struct io_uring_cmd *cmd,
+				     struct fuse_ring_queue *queue)
+{
+	struct fuse_uring_pdu *pdu =
+		io_uring_cmd_to_pdu(cmd, struct fuse_uring_pdu);
+
+	lockdep_assert_held(&queue->lock);
+	pdu->ent = NULL;
 }
 
 static struct fuse_ring_ent *uring_cmd_to_ring_ent(struct io_uring_cmd *cmd)
@@ -418,6 +436,8 @@ static void fuse_uring_entry_teardown(struct fuse_ring_ent *ent)
 	spin_lock(&queue->lock);
 	cmd = ent->cmd;
 	ent->cmd = NULL;
+	if (cmd)
+		uring_cmd_clear_ring_ent(cmd, queue);
 	req = ent->fuse_req;
 	ent->fuse_req = NULL;
 	if (req) {
@@ -581,17 +601,20 @@ void fuse_uring_stop_queues(struct fuse_ring *ring)
 static void fuse_uring_cancel(struct io_uring_cmd *cmd,
 			      unsigned int issue_flags)
 {
-	struct fuse_ring_ent *ent = uring_cmd_to_ring_ent(cmd);
-	struct fuse_ring_queue *queue;
+	struct fuse_uring_pdu *pdu =
+		io_uring_cmd_to_pdu(cmd, struct fuse_uring_pdu);
+	struct fuse_ring_queue *queue = pdu->queue;
+	struct fuse_ring_ent *ent;
 	bool need_cmd_done = false;
 
 	/*
-	 * direct access on ent - it must not be destructed as long as
-	 * IO_URING_F_CANCEL might come up
+	 * The queue outlives every cmd that was issued on it. The entry does
+	 * not: it is only valid while this cmd is still attached to it, which
+	 * is what pdu->ent tells under queue->lock.
 	 */
-	queue = ent->queue;
 	spin_lock(&queue->lock);
-	if (ent->state == FRRS_AVAILABLE) {
+	ent = pdu->ent;
+	if (ent && ent->state == FRRS_AVAILABLE) {
 		list_del_init(&ent->list);
 		need_cmd_done = true;
 		ent->cmd = NULL;
@@ -1230,6 +1253,7 @@ static void fuse_uring_send(struct fuse_ring_ent *ent, struct io_uring_cmd *cmd,
 	ent->state = FRRS_USERSPACE;
 	list_move_tail(&ent->list, &queue->ent_in_userspace);
 	ent->cmd = NULL;
+	uring_cmd_clear_ring_ent(cmd, queue);
 	fuse_uring_add_to_pq(ent);
 	spin_unlock(&queue->lock);
 

-- 
2.55.0



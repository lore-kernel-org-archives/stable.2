Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522398;
	b=w2/r75bYFO7aU/DbgvTf9NGMBNW8YoRd8hf3Z0NmV3BgntJlIhYeUu57cX4BQqUqrWzP
	 IwWIYZsRWC4MOarM3TylqINxYfq5oUUlo41MgE/BUPVLaX36H3Z+PTBK4M9hH9yvEow8M
	 8OmwNdu2Yy77/zsftfXTCMM58I1kmaDQmkGeCJJx3hEzy2awpvElNVzYME1jG49HN+i8w
	 A7uGklRBXGYWbxbwQkje9t9C8yUhFZThwI4R2VtC3Js5ZPOhwPPNDHl182mA7IbKgictc
	 EBpIbl5prdkdGFsFiUsvvXdlSxqugxDbPz4vuciIuBOqA660qR5nlSf6gSA+hLpbaAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522398;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rfhON9sPhNC8LtvCXB3E0NJb2ek7A6Ufr7VCAmxy80Y=;
	b=sIHQWT3X+Acom84nnd8mdMar5pJXAOVJTJVAondx+uJDqOZztA+H1b8acTQ8JIPTaQBK
	 Z8+iaGc7DXlJOTN9taz0HxQCJHC0vWj3eLBGw0M/3OvBeLyJ3b5alT20duYeZHLdY4x57
	 6p/xJwqVIYF2gNGeJjX0J436Hvv5lWoekrY7PxAKt0LiSNahAH+sID6lQBJo+ikYs4D9f
	 UsCrRbT/RklrxFTvHbBWKqN/k5z9EULULM1oib82jS+lxHlJvuAmB4YqAV3PidUUrq3DV
	 McALBey17z+lz925rtgwVO/PhDspb9FzgJ2QXXfOSj+qUqiKULgu0IlO6dJgFLjdcLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UL9MwIJz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32056606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UL9MwIJz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46E2F1F000D9;
	Thu, 17 Dec 2026 15:46:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522397;
	bh=rfhON9sPhNC8LtvCXB3E0NJb2ek7A6Ufr7VCAmxy80Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UL9MwIJzxzcIMjWjUfPCoN6zQnhNsTXK5So834tpHL19QAehEs8eMYx7eJsclFMQu
	 BShNe4eU/Wg8h08dym6Adu4oLPANaU7IfZPS76KCsJWNINcC/AppnWeL4gyjMvqTl5
	 PAgKyBE4A2kescyizWYpLIdTobmwypJtmFqc7XSQAEXl6asJ7378d0Xz206MOiKxAe
	 /cczMpOGyGGkHUIMdce9w/oUbjg3WcbmLkuJkd6EgzNmYWflBB3aRbwfOj/Z1aTInx
	 5chRJ1I6TfsXevfNzMfCGCq5XcrWN2WfZD5UPKF62K2YrYFvA6r09Z1dNQsUxVPu1b
	 DsEMHP3yW+8XQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Qihang <q.h.hack.winter@gmail.com>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] virtiofs: fix lost wakeup on a full virtqueue
Date: Thu, 17 Dec 2026 10:46:36 -0500
Message-ID: <20261217154602.3200549-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121619-geranium-blooming-12c9@gregkh>
References: <2026121619-geranium-blooming-12c9@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Qihang <q.h.hack.winter@gmail.com>

[ Upstream commit fc4ad17583311d0d2ff2941790724813a83e75c6 ]

virtio_fs_enqueue_req() drops fsvq->lock when virtqueue_add_sgs() fails
with -ENOSPC, and the caller requeues the request in a second critical
section.  Completion processing can run in between: it reaps a
completion, finds queued_reqs empty, and does not schedule dispatch.  If
the queue then goes idle, the request can remain on queued_reqs and keep
in_flight above zero.  A subsequent virtio_fs_drain_queue() can wait
indefinitely.

On -ENOSPC, add the request to queued_reqs before releasing fsvq->lock,
as send_forget_request() does.  This prevents
virtio_fs_requests_done_work() from checking queued_reqs between the
failed submission and the insertion.  Both callers can then return
immediately on -ENOSPC.

Free req->argbuf before adding the request to queued_reqs.  Once
fsvq->lock is released, the dispatch worker may already have taken the
request, so the -ENOSPC return path must skip any further access to req.

Count the request in in_flight on its first submission.  A retry keeps
the existing count.

Fixes: 106e4df1206b ("virtio-fs: improved request latencies when Virtio queue is full")
Cc: stable@vger.kernel.org # 6.11+
Link: https://lore.kernel.org/all/sashiko-outbox-204365@kernel.org/
Signed-off-by: Qihang <q.h.hack.winter@gmail.com>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
[ sashal: Adjusted the virtio_fs_send_req() comment to refer to fc->bg_lock. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/virtio_fs.c | 37 ++++++++++++++++++++++++-------------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
index f8d76efead878..d6cdf7b248c54 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -595,12 +595,8 @@ static void virtio_fs_request_dispatch_work(struct work_struct *work)
 		ret = virtio_fs_enqueue_req(fsvq, req, true, GFP_KERNEL);
 		memalloc_nofs_restore(flags);
 		if (ret < 0) {
-			if (ret == -ENOSPC) {
-				spin_lock(&fsvq->lock);
-				list_add_tail(&req->list, &fsvq->queued_reqs);
-				spin_unlock(&fsvq->lock);
+			if (ret == -ENOSPC)
 				return;
-			}
 			req->out.h.error = ret;
 			spin_lock(&fsvq->lock);
 			dec_in_flight_req(fsvq);
@@ -1432,7 +1428,11 @@ static unsigned int sg_init_fuse_args(struct scatterlist *sg,
 	return total_sgs;
 }
 
-/* Add a request to a virtqueue and kick the device */
+/*
+ * Add a request to a virtqueue and kick the device.  If the virtqueue is
+ * full, queue the request on fsvq->queued_reqs for the dispatch worker and
+ * return -ENOSPC; the caller must not queue it a second time.
+ */
 static int virtio_fs_enqueue_req(struct virtio_fs_vq *fsvq,
 				 struct fuse_req *req, bool in_flight,
 				 gfp_t gfp)
@@ -1502,6 +1502,20 @@ static int virtio_fs_enqueue_req(struct virtio_fs_vq *fsvq,
 	vq = fsvq->vq;
 	ret = virtqueue_add_sgs(vq, sgs, out_sgs, in_sgs, req, GFP_ATOMIC);
 	if (ret < 0) {
+		if (ret == -ENOSPC) {
+			/*
+			 * Queue the request before dropping fsvq->lock, so
+			 * virtio_fs_requests_done_work() cannot check
+			 * queued_reqs between the failed add and the
+			 * insertion.  Release argbuf first, as dispatch may
+			 * retry the request as soon as the lock is dropped.
+			 */
+			kfree(req->argbuf);
+			req->argbuf = NULL;
+			list_add_tail(&req->list, &fsvq->queued_reqs);
+			if (!in_flight)
+				inc_in_flight_req(fsvq);
+		}
 		spin_unlock(&fsvq->lock);
 		goto out;
 	}
@@ -1526,7 +1540,8 @@ static int virtio_fs_enqueue_req(struct virtio_fs_vq *fsvq,
 		virtqueue_notify(vq);
 
 out:
-	if (ret < 0 && req->argbuf) {
+	/* On -ENOSPC, dispatch may already have taken req. */
+	if (ret < 0 && ret != -ENOSPC && req->argbuf) {
 		kfree(req->argbuf);
 		req->argbuf = NULL;
 	}
@@ -1563,13 +1578,9 @@ static void virtio_fs_send_req(struct fuse_iqueue *fiq, struct fuse_req *req)
 	if (ret < 0) {
 		if (ret == -ENOSPC) {
 			/*
-			 * Virtqueue full. Retry submission from worker
-			 * context as we might be holding fc->bg_lock.
+			 * Retry from worker context: we might be holding
+			 * fc->bg_lock here.
 			 */
-			spin_lock(&fsvq->lock);
-			list_add_tail(&req->list, &fsvq->queued_reqs);
-			inc_in_flight_req(fsvq);
-			spin_unlock(&fsvq->lock);
 			return;
 		}
 		if (ret == -ENOMEM) {
-- 
2.53.0


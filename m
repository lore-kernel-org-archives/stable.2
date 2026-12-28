Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466046;
	b=x1seTCQlim6ywP5Wcgvt2XA6S97CPV9SuHSm3T0Z5pYC7fTe0WUwApfrVGbelnv8nZ2C
	 3bX8u7mr7qqunHS76OVH9a4LW6DLHUnrmsUV27nNe6GsEbwBjq2BR/Z98Pe+rFt19/6JW
	 3lnRiAu1qaH5NxmKvJ3/YDOwiVuRUlsniKT/Arx4nPM3IijT5hhiiF6iMvw2p6OBcdNHa
	 hXEtEIRzsEG3/1ckacFJfRU7dEyNIJc+MlR0FZE58v+ldjACOal2lC6+2X8LWC1kXuMx5
	 BLU7CXwHSHNd2teV/kb7TjLMn0+aKebZUhnocXO//qptfg/ModNu7PAFXtQzN/FEUgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yQKPCbuv9cO2wc55Eta7neQ6HXaZTb4Fx9Fwb8sxNhk=;
	b=fM0btFGBEatc3RJj0jW/s8SUshfZhLBJ5XOINLlie+oPgDx2hzyfC//A1f1f2kXDmSkF
	 0W+QxeRoUYSb7NtXHTTkVMquy4u9/lcFQjrZRHENh2nMurxnBxHgDK+woRLeZIwDjWQWY
	 YZlxkvIdJESwaPmERd1kvOQ0FPs0c3WZ8v5+Zg0vGeIeLMdQlp3k+X+JeO4mgX/x2Kib4
	 MrqA2ryvzqiIa3cpaD3fK06jwkd67yqElWnywvi/vlQqYvcsIBoSAsob4ZrVUU+sbuL5X
	 vLjmPlLfvCo6H2G7z/EjXB+7T0PIUuJzRJ5/MJGQBnTTZoE0/pQVenthYuK1TC17gyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1o7xkzi;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B547606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B547606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1o7xkzi
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-52573bfc96aso2216837fac.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466045; x=1799070845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yQKPCbuv9cO2wc55Eta7neQ6HXaZTb4Fx9Fwb8sxNhk=;
        b=Z1o7xkzilSwOdBEsT2VLkVEWmTUmdGoWNzYyUXbh0vOY/75GoZg9Edj+p86ocRkHi6
         /6HOVVNMnDWKat1askAl5Qz0B3HsqL3fLZ6PLGZWqKciNCyjPGRjN7+U+LHSGYk9ySzN
         LF4lsMvERKVcGhVFy7eCmUi0Ml9bFwOsQR4fjfBhAvzt4iYVRCZ8zZM8XyfO4IXYu4Xw
         JwT7hTP1viGIwEU8tlJgAE6moq0pEPK/9+nDmPTEYfp4uget0qbzcK3bcqdR9Vifo1Qo
         Si4KPTVnQBzrwfYgwMw/o2hDgu0BLp5eekrUHLXDCSwS4gA9Fp4Ow31uroQP7o+g/dZJ
         Q49g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466045; x=1799070845;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yQKPCbuv9cO2wc55Eta7neQ6HXaZTb4Fx9Fwb8sxNhk=;
        b=p2RBNK+3yQML5/k3eBE2h+qKWMBO/KmMwbMinuwOGaJwqGWBLH5F+5inpo4DlnfesO
         B+658t/vx69fQL8ceB5oBhCgTeB7S0znThEbhYy7H10ZdfF6c8MRu00ehfedc29TR+sq
         gxjqKX+091TCTmC+pnKX/YRVYXvCmQhoC1w9jXDRYGMua2gSFjRr2PpEs57x+Fb9YDqk
         PMYWLC/hE7V7Reewxu+If4bLomLuuJxMETChWOunQFQC1HgHvrdQYD3ER7D4tDNQZoNN
         7VZUpIqeqwU7c9IZ/rEWKcPHSIDikhGJKZ0m84f1WN57xyddc6lN3ljMGRWmhwbnWU5U
         V5fw==
X-Gm-Message-State: AB4q+uHZST5bs7nRF6xjsE4bLoQyIwpvj+em7jhtwYt/97T7ZedxuS9N
	Qu+H7AolQf4laSrqyGvdmKn4u+PyOOX/dfTZ5osBdnGgOAbV+aNbnT0UG2lV3S2CZxs=
X-Gm-Gg: AZFdTZd20JfdEIZimgP4lTRiC+2yaaukRtafbZh1Yz3TtFInzyEsdgWLjRZY+I+6BdS
	/MFbFjSn3y8Rm2C2gwCNv2R0W39XV+aEMA1SZbv3L0wrNrOULPYeHEJ4VbXS0y32ruNTOsg2thj
	EX3Tg8pLysD4xMGtf7kUymRYQVFqYI5N67sfFliVKq9NaPV21n1K+SB1FHtkszgp9Ru2hyAIDwt
	3RJxXvv33i1CmGw8BrtkFQDBNHLjSWnbFndTyAdJGR5B8Tc1tYnU9JDCZtDBNkv3R32RgGewO5q
	IhJhl1q3pe3MT8P8fa3CBqpV5ldtZ9qdZ4glNBeywjwipnj24dspQFZS9Hf7Fz4WLV/6x9/Pbor
	R+tGX2v7dt6zah5aWriiuAgpOj1hTyw8rg5FsRhN4d2QVEbqaaHK4G0OSigmGSAllV736oXe1dO
	FVphWV1I3rYeuGutz2ScK4UiSY5hWDdyf7nHY2SkiZlxxQNqW56fFi7oCcXZdTptcIzUK6plS5r
	IscsH2tN5ahRW0ZGzqdY1N4Il989f2TAZX5j7Du69GlUpKUtn+7ZJywgP1ZIei1LBzp5SWVV1WP
	xk9t2K/l7/Xf2Hp4oTFi2IRD1cIVTtJXsrIMu/kcYqp46lngtHBlDmxH2POEYhNfueh3NfDrkEd
	dH8IwHxAv15p2HvCPXK2P5C7GApOraWfpnlWrbD4IEsfGsn/zuT3X5Pufd60OQY0lNF7xD3wYMz
	Y5oPs8dc9/d8bvGI9TfVBC2vLpcjJk4AUcvlLyNNFC
X-Received: by 2002:a05:6808:10c4:b0:580:4756:3426 with SMTP id 5614622812f47-5892d1904a6mr12561601b6e.19.1798466045361;
        Mon, 28 Dec 2026 05:54:05 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.54.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:05 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Uday Shankar <ushankar@purestorage.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Ming Lei <ming.lei@redhat.com>,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 06/15] ublk: properly serialize all FETCH_REQs
Date: Mon, 28 Dec 2026 21:53:14 +0800
Message-ID: <20261228135323.3014430-7-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228135323.3014430-1-tom.leiming@gmail.com>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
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

From: Uday Shankar <ushankar@purestorage.com>

[ Upstream commit b69b8edfb27dfa563cd53f590ec42b481f9eb174 ]

Most uring_cmds issued against ublk character devices are serialized
because each command affects only one queue, and there is an early check
which only allows a single task (the queue's ubq_daemon) to issue
uring_cmds against that queue. However, this mechanism does not work for
FETCH_REQs, since they are expected before ubq_daemon is set. Since
FETCH_REQs are only used at initialization and not in the fast path,
serialize them using the per-ublk-device mutex. This fixes a number of
data races that were previously possible if a badly behaved ublk server
decided to issue multiple FETCH_REQs against the same qid/tag
concurrently.

[ Ming: adapted: 6.12.y has ublk_support_user_copy() instead of
  ublk_need_map_io(). Pass tag and issue_flags to ublk_fetch(), since
  ublk_prep_cancel() has to run before ublk_fill_io_cmd() there. ]

Reported-by: Caleb Sander Mateos <csander@purestorage.com>
Signed-off-by: Uday Shankar <ushankar@purestorage.com>
Signed-off-by: Ming Lei <ming.lei@redhat.com>
Link: https://lore.kernel.org/r/20250416035444.99569-2-ming.lei@redhat.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 80 +++++++++++++++++++++++++---------------
 1 file changed, 51 insertions(+), 29 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index d9e0c4d54ddf..584b03588fd6 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1817,8 +1817,8 @@ static void ublk_stop_dev(struct ublk_device *ub)
 
 /* device can only be started after all IOs are ready */
 static void ublk_mark_io_ready(struct ublk_device *ub, struct ublk_queue *ubq)
+	__must_hold(&ub->mutex)
 {
-	mutex_lock(&ub->mutex);
 	ubq->nr_io_ready++;
 	if (ublk_queue_ready(ubq)) {
 		ubq->ubq_daemon = current;
@@ -1830,7 +1830,6 @@ static void ublk_mark_io_ready(struct ublk_device *ub, struct ublk_queue *ubq)
 	}
 	if (ub->nr_queues_ready == ub->dev_info.nr_hw_queues)
 		complete_all(&ub->completion);
-	mutex_unlock(&ub->mutex);
 }
 
 static void ublk_handle_need_get_data(struct ublk_device *ub, int q_id,
@@ -1886,6 +1885,54 @@ static inline void ublk_prep_cancel(struct io_uring_cmd *cmd,
 	smp_wmb();
 }
 
+static int ublk_fetch(struct io_uring_cmd *cmd, struct ublk_queue *ubq,
+		      struct ublk_io *io, unsigned int tag, __u64 buf_addr,
+		      unsigned int issue_flags)
+{
+	struct ublk_device *ub = ubq->dev;
+	int ret = 0;
+
+	/*
+	 * When handling FETCH command for setting up ublk uring queue,
+	 * ub->mutex is the innermost lock, and we won't block for handling
+	 * FETCH, so it is fine even for IO_URING_F_NONBLOCK.
+	 */
+	mutex_lock(&ub->mutex);
+	/* UBLK_IO_FETCH_REQ is only allowed before queue is setup */
+	if (ublk_queue_ready(ubq)) {
+		ret = -EBUSY;
+		goto out;
+	}
+
+	/* allow each command to be FETCHed at most once */
+	if (io->flags & UBLK_IO_FLAG_ACTIVE) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	WARN_ON_ONCE(io->flags & UBLK_IO_FLAG_OWNED_BY_SRV);
+
+	if (!ublk_support_user_copy(ubq)) {
+		/*
+		 * FETCH_RQ has to provide IO buffer if NEED GET
+		 * DATA is not enabled
+		 */
+		if (!buf_addr && !ublk_need_get_data(ubq))
+			goto out;
+	} else if (buf_addr) {
+		/* User copy requires addr to be unset */
+		ret = -EINVAL;
+		goto out;
+	}
+
+	ublk_prep_cancel(cmd, issue_flags, ubq, tag);
+	ublk_fill_io_cmd(io, cmd, buf_addr);
+	ublk_mark_io_ready(ub, ubq);
+out:
+	mutex_unlock(&ub->mutex);
+	return ret;
+}
+
 static int __ublk_ch_uring_cmd(struct io_uring_cmd *cmd,
 			       unsigned int issue_flags,
 			       const struct ublksrv_io_cmd *ub_cmd)
@@ -1938,34 +1985,9 @@ static int __ublk_ch_uring_cmd(struct io_uring_cmd *cmd,
 	ret = -EINVAL;
 	switch (_IOC_NR(cmd_op)) {
 	case UBLK_IO_FETCH_REQ:
-		/* UBLK_IO_FETCH_REQ is only allowed before queue is setup */
-		if (ublk_queue_ready(ubq)) {
-			ret = -EBUSY;
-			goto out;
-		}
-		/*
-		 * The io is being handled by server, so COMMIT_RQ is expected
-		 * instead of FETCH_REQ
-		 */
-		if (io->flags & UBLK_IO_FLAG_OWNED_BY_SRV)
-			goto out;
-
-		if (!ublk_support_user_copy(ubq)) {
-			/*
-			 * FETCH_RQ has to provide IO buffer if NEED GET
-			 * DATA is not enabled
-			 */
-			if (!ub_cmd->addr && !ublk_need_get_data(ubq))
-				goto out;
-		} else if (ub_cmd->addr) {
-			/* User copy requires addr to be unset */
-			ret = -EINVAL;
+		ret = ublk_fetch(cmd, ubq, io, tag, ub_cmd->addr, issue_flags);
+		if (ret)
 			goto out;
-		}
-
-		ublk_prep_cancel(cmd, issue_flags, ubq, tag);
-		ublk_fill_io_cmd(io, cmd, ub_cmd->addr);
-		ublk_mark_io_ready(ub, ubq);
 		break;
 	case UBLK_IO_COMMIT_AND_FETCH_REQ:
 		req = blk_mq_tag_to_rq(ub->tag_set.tags[ub_cmd->q_id], tag);
-- 
2.56.1


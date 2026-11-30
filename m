Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795997874;
	b=WNq1zKGyhxH9Dfk2oUg18aiaH3hAsvc3gzsWfcyUVTbZJjP/RrJJmRVMv7HVSDwEKOxf
	 DPXND2Yi7d9aPtctGFDdDELbDZMgANAsmqgEApLYbmJSDT8oVmi7S8kZRSMD8pZQvpPo1
	 RKvcgIUYU7SUyfys3rcJIgIXB715VHkLHDFt2JUiPqrV74aFWyoNaOIYEWxnQMwwQFxoj
	 0Iqa2KiOqe3x49alh2vhP8QcFn/Wv9oMNdUd8XUvCQ7yUKm5I/x82AhvwJu01xnBIEEqj
	 dyy8nYl4kodY+en8pgwL2DSbbLOax3+0JtGntrwkVMuAyDBfQnow6yzY4odtSfjoHPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997874;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=X75V3MmR8yQsKKTfzAJnfC4ZGVSsyjMLypAd6xQ/TxM=;
	b=Jy3wAa1+jknUYX2t7S59aHBTM2YoK9/r4AuNXzSj/9pAFYfx0u3auCyWP0CzNBQIm7E7
	 N4944DijZwVonMAwyjhJgmJl6lo2u74uBQOpSL9K80DoSYKX2+57Xz9pUFIDsC66XPc6Z
	 889megSHXOdk+UJn7KFT8XtjdnjhZswlgpKKcCt0c6kedhkzZsIq3AEGG1lUrT3UYCSB6
	 sj4FeuVxB9FSIe91uUe1o598kVH8RBzWKVZcvrbMv1Ae1ol8PJRNc6jDdt/0yNdbeyVLl
	 y3+S68UgNJG0uOzq/wcC6U8WCAO2CL09wMJj68vQkaOAQu7frb+uP5ATQI8CUYNZfUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sw4+bVds;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4D0606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 00:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sw4+bVds
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795997873;
	b=24UT8xgpNbdQCBzl+tnCLM6LbVhjbln8YxpZRuHeVaffZxjw/1etJ/jEDjNTSoD3bXZJ
	 mUvtPCocTG3lfRvKDrlRUSnDFpTcIWy+VKxnj6NlI7EJRYQHJSnDibXODPm4VGA3ew+CT
	 BvjMXUkBfDpsEWKMjZhz3QKWBrWIU6Vzt6HhzTWJgdFWR+xk0+0g5TeyKQts5HzqMwRgG
	 m7gOr4HfR2zTjGiP+iwbnFM/eNlfxckMk6K0/NtPnvkccYCsjmRE/kAkRgeLa+qZiaKfJ
	 ZgJ7giM4teCb1f18jHPmHEP4B4/zld4ZJ+Ul03MBUB4kzWeJ3O7uqKzM7jesYRBOHCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795997873;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=X75V3MmR8yQsKKTfzAJnfC4ZGVSsyjMLypAd6xQ/TxM=;
	b=f5uqikaX5IOjD2X3EKLO0nDnhYFuLkiMNkqBKEoRPPo5ipEjafEiaWmDPaILOtVCgUzw
	 UHxo50pwqYUaPHmTpnHRjPPNalyvNxUgbxyK9caYnUTrsN3KV0tZN2ot/pEt29zWoGBcy
	 Kyyg2nBjgM6++uKoLk56sN9gC3LuVil9kGDv0GNpuY8r3tmcn3Eu4evVYsoWg0TuNpxea
	 I+lf63MdIrG6QP9mIfgjWMPZpYGxzkBkzQ62n8EXL1F9FWhCFjq2/LpmBrH4O9GHq1vsb
	 Tb4o8K5WDJeyyMknyhqHQqfYbJyl+PiWMmtJFJVgi8/17M5QWZfmtZwlZZYFoE3+QjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ACD341F00919;
	Mon, 30 Nov 2026 00:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997873;
	bh=X75V3MmR8yQsKKTfzAJnfC4ZGVSsyjMLypAd6xQ/TxM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Sw4+bVdsXtyxi54dF6KfIxQphCjtgCf1YrAFEBEvXhQHx7SGvqrx7Vh1FxrB2mV7O
	 synNpBzpV9MEGvo3146GQ8DWFsYnY5FjYznfe2bqvwepp/lLes1z41qeBDzLfi4klx
	 AWql6Kyqu8O3Rc+rG+O28e5VgTDr427EjX/W2n2Job7hzgzm7E3+HSe7/3qLRwZ4iv
	 vNhdF3T1I8V31VcRNvRa7L4W9q81bQmIpxtDPmmk7a8rfqsYWh2h6H2Cb9/RfgmXxE
	 /4SDHueZyK8IF/+9K25aiUVnkUG/BRkrFi/A5RKmzA26EXiGC69t0IZ+/2wK1thjid
	 4i696iNhjGbCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4278A4E60D;
	Mon, 30 Nov 2026 00:17:46 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Mon, 30 Nov 2026 00:14:02 +0000
Subject: [PATCH 6.1.y v2 2/2] nvme-tcp: sanitize request list handling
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
Message-Id: <20261130-nvme-r2t-61v2-v2-2-bcb5d92ced96@certik.com>
References: <20261130-nvme-r2t-61v2-v2-0-bcb5d92ced96@certik.com>
In-Reply-To: <20261130-nvme-r2t-61v2-v2-0-bcb5d92ced96@certik.com>
To: stable@vger.kernel.org
Cc: Hannes Reinecke <hare@kernel.org>, Sagi Grimberg <sagi@grimberg.me>, 
 Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@kernel.org>, 
 Jens Axboe <axboe@fb.com>, linux-nvme@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795997640; l=2511;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=B3Xv/awJWbeOaZBaXvQSD9RVZXeL74n+3KGNSyaKnFc=;
 b=LwU+pJ1gMMhpRfu5EstoPmErfyLlw3zU44VjD+rLmXDGcmiaj6c1nyXLp1p/JhjNsAKfGoLAp
 RkIHgNmk44OBpty3Wb77XE36zHJpe3726q4KJRYQgwAa/UXGLxHifzM
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Hannes Reinecke <hare@kernel.org>

commit 0bf04c874fcb1ae46a863034296e4b33d8fbd66c upstream.

Validate the request in nvme_tcp_handle_r2t() to ensure it's not part of
any list, otherwise a malicious R2T PDU might inject a loop in request
list processing.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
Signed-off-by: Christoph Hellwig <hch@lst.de>
[ adapted to 6.1.y: async queue_request() has a third argument ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Same added and removed lines as upstream; the only context
difference is 6.1.y's three-argument nvme_tcp_queue_request().
6.6.y carries this as 8f27d152b2a5.

Tested on 6.1.193: W=1 build of drivers/nvme/host/tcp.o on base
and patched, no warnings; both kernels boot under KVM and complete
an NVMe/TCP loopback connect, I/O and disconnect.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 drivers/nvme/host/tcp.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index d434c24e035d..d9bd7b757d3a 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -386,7 +386,8 @@ nvme_tcp_fetch_request(struct nvme_tcp_queue *queue)
 			return NULL;
 	}
 
-	list_del(&req->entry);
+	list_del_init(&req->entry);
+	init_llist_node(&req->lentry);
 	return req;
 }
 
@@ -494,6 +495,8 @@ static int nvme_tcp_init_request(struct blk_mq_tag_set *set,
 	req->queue = queue;
 	nvme_req(rq)->ctrl = &ctrl->ctrl;
 	nvme_req(rq)->cmd = &pdu->cmd;
+	init_llist_node(&req->lentry);
+	INIT_LIST_HEAD(&req->entry);
 
 	return 0;
 }
@@ -740,6 +743,14 @@ static int nvme_tcp_handle_r2t(struct nvme_tcp_queue *queue,
 		return -EPROTO;
 	}
 
+	if (llist_on_list(&req->lentry) ||
+	    !list_empty(&req->entry)) {
+		dev_err(queue->ctrl->ctrl.device,
+			"req %d unexpected r2t while processing request\n",
+			rq->tag);
+		return -EPROTO;
+	}
+
 	req->pdu_len = 0;
 	req->h2cdata_left = r2t_length;
 	req->h2cdata_offset = r2t_offset;
@@ -2376,6 +2387,8 @@ static void nvme_tcp_submit_async_event(struct nvme_ctrl *arg)
 	ctrl->async_req.offset = 0;
 	ctrl->async_req.curr_bio = NULL;
 	ctrl->async_req.data_len = 0;
+	init_llist_node(&ctrl->async_req.lentry);
+	INIT_LIST_HEAD(&ctrl->async_req.entry);
 
 	nvme_tcp_queue_request(&ctrl->async_req, true, true);
 }

-- 
2.43.0



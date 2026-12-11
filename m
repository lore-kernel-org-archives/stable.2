Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.247
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976724;
	b=CRSGgY31ARpcG7FJ9NKxJ6JkNWLyp8BEvt/1JETfQVm0nK0b1l1S4qpMQcVHb7xqlrtB
	 wHEm0aWPy6NaKNdTAaZ5rT710+VDMgxprhoYGmamAugXFacCS0FWL71sYqY6TGiEWDJmo
	 dBsF4EnkGLEjHOlEF9rN/m/f/v+7a/MG1d6drJMjmhFsaeKLZBW5Ymuo6cOE5SS0Fn0LE
	 YhihfdJWIGveRIfrbRNIrOoynrxj1ECYQFjMlNeiTPedI5A1NUb61zmR327WOpq121gie
	 2yDbtI+KZstEPkZ5m4bQl6/BJ1qzcc7LwMljCZ0dwzf68hhmiuC/aJo5XW2asdOzHTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976724;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=+goFobJ6Njcitl2U02wpeAc6xOIFjg6swJ0aWl8oSi8=;
	b=C6HNMXVK4drxmFzb9XsBGbG/9YbwQwrcWOb5Hqwb9bWeJBlevOQlmI05U2YoyE0C7RZV
	 FrTFN8rTF3Ok/x/04vmjNqB7BAiz+/MSibs67M6It8q3x/L0QzT0iFflj3vBfclA2pqtj
	 V6SZlPDe5xmEH/+qSEDYSspxWrwiwzwl40dUfXOyjxrsd5D9AolBxBOSNW22Ua4S5fjdS
	 Rg3LCFqEolCXaWf5LuHfL1NvRa6Gtx2Il2DUNlcAv0uSg8bR5bvRND5XaVPf8oWfmhEKT
	 /D3wl0DBnva2ofY5zHR2/pegh8I7AHY/POKnh+NnN7wsFDNs0lOWkqDfeivk+U4bv8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=easystack.cn;
	spf=pass smtp.mailfrom=easystack.cn;
	dkim=pass header.d=easystack.cn header.i=@easystack.cn header.a=rsa-sha256 header.s=default header.b=WH2rbHIU;
	arc=none smtp.remote-ip=45.254.49.247
Received: from mail-m49247.qiye.163.com (mail-m49247.qiye.163.com [45.254.49.247])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2645606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2645606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=easystack.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=easystack.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=easystack.cn header.i=@easystack.cn header.a=rsa-sha256 header.s=default header.b=WH2rbHIU
Received: from littetime.. (unknown [218.94.118.90])
	by smtp.qiye.163.com (Hmail) with ESMTP id 26b8d41d2;
	Fri, 11 Dec 2026 16:11:53 +0800 (GMT+08:00)
From: "jingtao.liang" <jingtao.liang@easystack.cn>
To: linux-nvme@lists.infradead.org
Cc: hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	stable@vger.kernel.org,
	jingtao.liang@easystack.cn
Subject: [PATCH] nvmet-rdma: avoid use-after-free in discovery address lookup
Date: Fri, 11 Dec 2026 16:11:48 +0800
Message-ID: <20261211081148.1726460-1-jingtao.liang@easystack.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa264289f4f022ekunm68dd103edd22a
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFJQjdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQ0MfVk1LHh0aH08dSkpCT1YVFA
	kWGhdVGRETFhoSFyQUDg9ZV1kYEgtZQVlJSkNVQk9VSkpDVUJLWVdZFhoPEhUdFFlBWUtVVkpVS1
	VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=WH2rbHIUf9V3rBglIiRWV5foEF9qTbNldPTjDNa14/1YvhQDotGdQk+A9TPOUy//0FRRZ/kwYtKjtoibb/KpFDERuktXTZzI7LfWX0dC5YFiK4FI4/po2JsHyYyN4t6C8FR+EYywB8XP9exdD6PVn1MR3HcQYHNdDqpA+q5WB4w=; s=default; c=relaxed/relaxed; d=easystack.cn; v=1;
	bh=+goFobJ6Njcitl2U02wpeAc6xOIFjg6swJ0aWl8oSi8=;
	h=date:mime-version:subject:message-id:from;

Removing a listening RDMA port disconnects its queues asynchronously and
frees the transport-private port without waiting for outstanding
requests. A Discovery Get Log Page request can still be executing on one
of those queues after nport->priv has been freed.

nvmet_rdma_disc_port_addr() dereferences that private port and its
listening CM ID to check whether the listener uses a wildcard address.
This can access freed memory or a cleared CM ID while building the
discovery log.

An OFED 25.10 deployment on a 6.6-based arm64 kernel hit a NULL pointer
dereference at address 0x20 with the following trace (timestamps omitted):

  Workqueue: ib-comp-wq ib_cq_poll_work [ib_core]
  pc : inet_addr_is_any+0x28/0xd8
  lr : nvmet_rdma_disc_port_addr+0x38/0x98 [nvmet_rdma]
  Call trace:
   inet_addr_is_any+0x28/0xd8
   nvmet_rdma_disc_port_addr+0x38/0x98 [nvmet_rdma]
   nvmet_execute_disc_get_log_page+0x1b4/0x368 [nvmet]
   nvmet_rdma_execute_command+0x80/0x168 [nvmet_rdma]
   nvmet_rdma_handle_command+0x1dc/0x330 [nvmet_rdma]
   nvmet_rdma_recv_done+0x98/0x178 [nvmet_rdma]
   __ib_process_cq+0xa4/0x188 [ib_core]
   ib_cq_poll_work+0x38/0xb8 [ib_core]
   process_one_work+0x180/0x3e0
   worker_thread+0x240/0x3b8
   kthread+0xf0/0x108
   ret_from_fork+0x10/0x20

Cache the wildcard-address flag in the queue when it is allocated, while
the listening port is still valid. Use the flag and the request queue's
connection CM ID in discovery address lookup, so the callback no longer
needs the transport-private listening port. Queue teardown waits in
nvmet_sq_destroy() for outstanding requests before destroying that CM
ID. Keep returning the configured traddr for explicit listening
addresses.

Fixes: 4c6526858810 ("nvmet: don't return "any" ip address in discovery log page")
Cc: stable@vger.kernel.org
Signed-off-by: jingtao.liang <jingtao.liang@easystack.cn>
---
 drivers/nvme/target/rdma.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
index f386c38..c104368 100644
--- a/drivers/nvme/target/rdma.c
+++ b/drivers/nvme/target/rdma.c
@@ -114,6 +114,7 @@ struct nvmet_rdma_queue {
 	int			send_queue_size;
 
 	struct list_head	queue_list;
+	bool			listen_any;
 };
 
 struct nvmet_rdma_port {
@@ -1495,6 +1496,8 @@ nvmet_rdma_alloc_queue(struct nvmet_rdma_device *ndev,
 	queue->dev = ndev;
 	queue->cm_id = cm_id;
 	queue->port = port->nport;
+	/* Discovery requests can outlive the listening RDMA port. */
+	queue->listen_any = inet_addr_is_any(&port->addr);
 
 	spin_lock_init(&queue->state_lock);
 	queue->state = NVMET_RDMA_Q_CONNECTING;
@@ -2050,14 +2053,13 @@ static void nvmet_rdma_remove_port(struct nvmet_port *nport)
 static void nvmet_rdma_disc_port_addr(struct nvmet_req *req,
 		struct nvmet_port *nport, char *traddr)
 {
-	struct nvmet_rdma_port *port = nport->priv;
-	struct rdma_cm_id *cm_id = port->cm_id;
+	struct nvmet_rdma_rsp *rsp =
+		container_of(req, struct nvmet_rdma_rsp, req);
+	struct nvmet_rdma_queue *queue = rsp->queue;
 
-	if (inet_addr_is_any(&cm_id->route.addr.src_addr)) {
-		struct nvmet_rdma_rsp *rsp =
-			container_of(req, struct nvmet_rdma_rsp, req);
-		struct rdma_cm_id *req_cm_id = rsp->queue->cm_id;
-		struct sockaddr *addr = (void *)&req_cm_id->route.addr.src_addr;
+	if (queue->listen_any) {
+		struct sockaddr *addr =
+			(void *)&queue->cm_id->route.addr.src_addr;
 
 		sprintf(traddr, "%pISc", addr);
 	} else {

base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
-- 
2.43.0


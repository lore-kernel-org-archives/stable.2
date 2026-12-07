Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655308;
	b=Vo6tQ9Iqp+lIJV5M9PcShG1otyflYfmMaW3G3//NMcnNjudq8/lnFYmKOQ4pJWqxTJNx
	 C3DDf3kTFZ5N8xUAdCdTBJZbkCDJ5n1rlAkv3AYr0g2kkzP5230zy2Z3zMW2JBWVwP7Nl
	 6gebRdNWLWi2iSgHx0BRH54HsX9/A/fJBfOhsFrSuHyeEVwRl8sCzvILnhik0zMAIY6ny
	 bP8jOWfpnokHQnSsf5pa+lkzHdcV+P8BInrr4qITVN+cWn/eAWWiUhnevY++YwzvaeDQs
	 NGQwAWHy/MlyF8hU0Gzq29PUMRUsv6hAwH/gPWVnrMF1GgPESSMawB3daI2GXiN/8/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655308;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8H1iJkZMCMSz9njT/Z/OwBLJg05rvvaaX6FH8HARD0s=;
	b=UqoZTQkMizXWA8YHkVhDQuWPxvdPXttRpGk8R5qlM4oSK1F85f0n9TSHaJg8N5qvghYD
	 iNr0wnU83UohYaoNpRm93AWANnMIkg+U/jEda/XDAusp5eIbDliGTTIjfFBL4xBuf5t6N
	 ycd8JPKQZVUKskgQJkpztdHV6dvs1d/mHqlDTFrBQ3Sx+K410Qv9kjYBJUnnkyXSVNK+9
	 Y/r63SlcTprJzntK7FVaL72/RceRlWFJK7AYI1CC7M2gJQOKKAV/1u1Y69Jx+TEsfhjM3
	 Z4pNQ/0ZQopAkleI8FNwf6K8UJYzp8ZNsJQ/wZATqjeS4Y27V40nFnARop8++x14/sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eXP8Co6z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D898B606A6A7;
	Mon,  7 Dec 2026 14:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eXP8Co6z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB0281F00A13;
	Mon,  7 Dec 2026 14:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655308;
	bh=8H1iJkZMCMSz9njT/Z/OwBLJg05rvvaaX6FH8HARD0s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eXP8Co6z5rrbo3rp7ULsAwF4mr42h3Yk0/R3ue7kPKpH7ZjnfQX6tgBfWdADaYNsA
	 fyM8BOLzqdcRUXyR6a3Wxvb83pmF9RLKMjbIyclLQwE8rq9U2U2UkY4enYtHvpsVsP
	 +/tMFcUWW+D8yVmVMtAa2C2QgwiM0DXehHzb94rtK9TwVD2WDzEeglltU1PLvpb+bJ
	 ieBzkfBECpv+lrrGRMbF1QnpGAKZT4/xvtPLZ7MVlLrTzd9dXVdjeiX14c8rnzdJe0
	 O0m4/5+/f+6bRGuc1iFznK2OyevMqJk/vPEsxrL86KmFcy//CYkUdF1WmgG2E18Kl5
	 nEyHgf0i7+htA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Logan Gunthorpe <logang@deltatee.com>,
	Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 07/10] nvmet-passthru: Free request and run effects before completing
Date: Mon,  7 Dec 2026 14:53:27 +0000
Message-ID: <20261207145416.3697979-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207145416.3697979-1-lee@kernel.org>
References: <20261207145416.3697979-1-lee@kernel.org>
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

nvmet_passthru_execute_cmd_work() calls nvmet_req_complete() before
blk_mq_free_request() and nvme_passthru_end(), and
nvmet_passthru_req_done() calls nvmet_req_complete() before
blk_mq_free_request().  Once nvmet_req_complete() runs, the transport
can immediately free or reuse req (and req->cmd) and drop passthru->ref,
causing use-after-free in nvme_passthru_end() and blk_mq_free_request().

Free rq and run nvme_passthru_end() before calling nvmet_req_complete().

Fixes: c1fef73f793b ("nvmet: add passthru code to process commands")
Closes: https://sashiko.dev/#/bug/linux-edfb937b-2137-43a5-8064-6ec6c3085e5a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvme/target/passthru.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthru.c
index 6b67880c7bb2..438b536eef88 100644
--- a/drivers/nvme/target/passthru.c
+++ b/drivers/nvme/target/passthru.c
@@ -248,11 +248,12 @@ static void nvmet_passthru_execute_cmd_work(struct work_struct *w)
 		status = NVME_SC_INTERNAL;
 
 	req->cqe->result = nvme_req(rq)->result;
-	nvmet_req_complete(req, status);
 	blk_mq_free_request(rq);
 
 	if (effects)
 		nvme_passthru_end(ctrl, ns, effects, req->cmd, status);
+
+	nvmet_req_complete(req, status);
 }
 
 static enum rq_end_io_ret nvmet_passthru_req_done(struct request *rq,
@@ -260,10 +261,11 @@ static enum rq_end_io_ret nvmet_passthru_req_done(struct request *rq,
 						  const struct io_comp_batch *iob)
 {
 	struct nvmet_req *req = rq->end_io_data;
+	u16 status = nvme_req(rq)->status;
 
 	req->cqe->result = nvme_req(rq)->result;
-	nvmet_req_complete(req, nvme_req(rq)->status);
 	blk_mq_free_request(rq);
+	nvmet_req_complete(req, status);
 	return RQ_END_IO_NONE;
 }
 
-- 
2.56.1.915.g69d5ec7298-goog


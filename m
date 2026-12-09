Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812007;
	b=ZurF+ROHzoPOg2biobtytoipBNVks87bVFkMA5BQPDWIbyK/LcIpG7zZxA64Di0NDnuQ
	 kNMkt7BCzVPnVbhYUdR2FS+4aJQxQrNKojQKP63arWYzXddQ/GlnrApMc84XqSwasww/3
	 DQVrmi32pCUwIAMqCIy4I92PlsJrC2CnMcdEIP1XH5DyDTw3BmbwjClL6tfsyPCfsNpfB
	 sWVnfhn/kqRta69row79VDh4/nTEUoR1BVAjR1r/EvKDZA6wvl22XuVPB0ioV1xAHsu9u
	 dWOrVG1+80DratKC1aOkZcVWEfL2uc4nC+qdpm+tz9i2gaeIeQ56PBTZ+GNxfNwPToQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812007;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=dDDjxki0JgnNH/0cfvcDHXQwAHT8u7H1G0hTOuTaC/o=;
	b=mpIF13xMMwJxbIDOFbLnqj/zMHfO9PfbgWiu5SUkLvEUn77j1UPfA/b0cK6KeteyZRgY
	 u2dlTDloZvM0vkczL4+EWYrBczi9l0ovEkW1a9MnO3XMZgy90TjY7NY5wb0Ss+3Bo06hz
	 RKicZRjA2jtCLCv8HPpvL9x+EWrkY0ONlbbAfuohSnCaAKFHGkMXAmwkrTEsFJu1/KYCy
	 YykaNc7DVm5IN+lRuCISyXCgL1chzvipy/sF393oA0CIlJyWt+R8FWHf85QoJjYRB01oO
	 f/oyEbK3dezYfnwA6gyBRxTOKj0Wt+TBf27GOzNKAaGDh4r7aihYkAniXHDZloS8TSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=Ez1VC9Dq;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B5ED606A682;
	Wed,  9 Dec 2026 10:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B5ED606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=Ez1VC9Dq
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jksSl2q6pz5B7RY;
	Wed, 09 Dec 2026 18:26:31 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796811991;
	bh=Ve+PjhoM2dR5gEzyDF54B0lU1+zH64tfeJRY2fV829E=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=Ez1VC9DqcacShubOJfyJf/d44CvM+GR+zJht3mwyKMIKjWcYX3gKk0W0OxLZ8P8mf
	 ryX6mqniW9cA6cUjojPz46zW+gSFLHZ0Tsq2vVtBzK7qGyzekXCFGwlUL2ivJ12CgH
	 x0sV5TVo371D4XRtthNczDeCrEE6LgkuDzqWDROlpjBQ61yMJkmn+5IPwicW1Q3de5
	 o9FOn8VRpW2fWpdTP1AUsDuQOp42j8fJ2Oh/DPnYH6oJpk1K5/splorh6v8zQBTPuY
	 5NlKDmEVUbulN7h+RLmRZu/zsPSf6CI/WnQxoBsoDTHlIybeJ/OpHPvBUDv2rRXVgh
	 Sm1LgTdSaQBcQ==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl2.zte.com.cn with SMTP id 6B9AQLIT039921;
	Wed, 9 Dec 2026 18:26:21 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 9 Dec 2026 18:26:23 +0800 (CST)
X-Zmail-TransId: 2afc6b192ccfb4c-9e1c6
X-Mailer: Zmail v1.0
Message-ID: <20261209182623878bdgDtznfPAdyJ8C2MUHQt@zte.com.cn>
In-Reply-To: <20261209182622332_Wn2AQ2xdI76otVWY4ieY@zte.com.cn>
References: 20261209182622332_Wn2AQ2xdI76otVWY4ieY@zte.com.cn
Date: Wed, 9 Dec 2026 18:26:23 +0800 (CST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIDEvMl0gbnZtZXQ6IHJlamVjdCBhIHNob3J0IFBSIGxvZyBwYWdlIHJlYWQgd2l0aG91dCBjb25zdW1pbmcgdGhlIGVudHJ5?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6B9AQLIT039921
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 09 Dec 2026 18:26:31 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B192CD7.000/4jksSl2q6pz5B7RY

From: Shao Mingyin <shao.mingyin@zte.com.cn>

nvmet_execute_get_log_page_resv() pops the oldest persistent reservation
log entry with kfifo_get() before it copies the fixed-size log page into
the host buffer.  A host that asks for fewer bytes still passes
nvmet_check_transfer_len(), which only compares the command's own NUMD
with the transfer length, and the copy then fails in nvmet_copy_to_sgl().
The request returns NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR, but the
entry has already left the queue and log_mgr->lost_count has been
adjusted, so the notification is lost for that controller.

Check the transfer length against sizeof(struct nvme_pr_log) before
taking the entry and return the same status the failing copy would have
returned.  A short read keeps failing, but the queue and the lost
counter stay intact.

Fixes: 5a47c2080a73 ("nvmet: support reservation feature")
Cc: stable@vger.kernel.org # 6.13+
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-rc5-next-20261130 (QEMU/TCG guest) with two nvme-loop
controllers sharing a reservation-enabled namespace.  One host registers and
releases a write-exclusive reservation so the other receives a
RESERVATION_RELEASED entry, which is then read with a 4-byte Get Log Page
followed by a full 64-byte read.  The short read is rejected by both kernels;
the difference is whether it consumes the queued entry:

  unpatched                            patched
  short 0x600f; full count=0           short 0x600f; full count=2, type=2

Only nvme-loop was exercised; tcp/rdma and the zero-length NUMD path were not.

 drivers/nvme/target/pr.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/nvme/target/pr.c b/drivers/nvme/target/pr.c
index 8c818f24815b..4205224ee568 100644
--- a/drivers/nvme/target/pr.c
+++ b/drivers/nvme/target/pr.c
@@ -105,6 +105,12 @@ void nvmet_execute_get_log_page_resv(struct nvmet_req *req)
 		return;
 	}
 
+	if (req->transfer_len < sizeof(log)) {
+		req->error_loc = offsetof(struct nvme_common_command, dptr);
+		nvmet_req_complete(req, NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR);
+		return;
+	}
+
 	mutex_lock(&log_mgr->lock);
 	if (!kfifo_get(&log_mgr->log_queue, &log))
 		goto out;
-- 
2.43.0

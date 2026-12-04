Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353933;
	b=IPkPIjdxrPTvYTJWAwfFOxLq3pD23EGJpqhJ2ksMP0JHhqEqbw8lIWPzWWvZxBcYBNYC
	 2staQcXi3oHTpJArUrgVQJLs7bdFAFACI6seIfJZK/0WHpp049eFJqC9Cl6nl5NVND77j
	 1II4+RzJo4OdnPGaxKGC1XQEqRf5sRWhz9BFG0ANqCjQmZRtEctaW3kqdsE4TTnu2QRFc
	 itCqfr4s3nkly1cAtM8stv37Yl+6CiEfmrvWJQIW6gM1VgbQurKzngZSwwDlQRnXR3vBc
	 oi1rm2Ccemnzx4sPl9kzkVz3HVqrsxmg5mvAs/VUPO4TIE0u9Iydp7ACGvjeDXgzRcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353933;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=XFzuFMZZAIzAs4hFLQR8RrQg3rFKslw/l4MmDUZMQWc=;
	b=vAQKkUigF9nw2Jg2BFfqPLmLnKJPGxoew5HZw0nLRmIPUyWR+BHGXldVzT05XCk7x26r
	 RtXWcd4vBmobLGY7TebpV81A6QJ2HZQyFa7j5aRq4TFyk7xnxR5qmg3FwqDOGW0d0S/QN
	 MH7cylZoYGXROqPImr2aV1vxzj22eh4nCA1DsgPCRJl+EpO5Qs02PxLn3mWphW5Mcquyl
	 tw8NAzaFux9tvcXkJQAx8htMBDRadd+OwGVDQKIF2WpTf60PjnY4wbRCwXLjR6cqQLu4B
	 Qcng+H+mj+Sd/JInwh8XZLR59Z7/EoNnrnk1qzzGYqt3HwzzVMJd0/zhbEqqOo+o1lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ibI48fgl;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA5B606A322;
	Fri,  4 Dec 2026 03:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA5B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ibI48fgl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=XF
	zuFMZZAIzAs4hFLQR8RrQg3rFKslw/l4MmDUZMQWc=; b=ibI48fglNdLUx3aGnO
	uYkwBpxxO2kNLBrX8zSdwFFDpDzA0NxGji9ka3ww7XtVPhfnGtpzB818PSehcYeA
	wNf3W5iDlphYDcXv0NbPIHFV276qmQB8OdXjxLDsfcw++3tFGDl4fO6Q2aKrPEZm
	opKv4O16X49EYIAPxCnR2gkRU=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAXIYd9LxJrXipEJw--.65515S2;
	Fri, 04 Dec 2026 11:11:58 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] rpmsg: glink: hold idr_lock across channel use in qcom_glink_handle_rx_done()
Date: Fri,  4 Dec 2026 11:11:57 +0800
Message-ID: <20261204031157.1758607-1-zihengw03@163.com>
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
X-CM-TRANSID:PygvCgAXIYd9LxJrXipEJw--.65515S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJF1UXrWrArW5WrW3CFyxuFg_yoW5Jr4fpF
	WUGFZI9F45Za45XFWUAFW8XFnIv3WvgwsrK34vgas3AF1ag34DWryYka43KFyY9FZ7AFsr
	ZF1Yqw1rCF4DAFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jZF4iUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7h5KmmsSL36A9QAA39

qcom_glink_handle_rx_done() looks up channel in glink->rcids under
glink->idr_lock and immediately drops idr_lock before tracing
channel->name, locking channel->intent_lock, and waking intent_req_wq.
A concurrent channel teardown can remove the rcid under idr_lock and
free channel via qcom_glink_channel_release(), causing a use-after-free.

Keep glink->idr_lock held until qcom_glink_handle_rx_done() finishes
using channel.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 88c6060f5a7f ("rpmsg: glink: Handle remote rx done command")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/rpmsg/qcom_glink_native.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/rpmsg/qcom_glink_native.c b/drivers/rpmsg/qcom_glink_native.c
index f848ab461..18c29da74 100644
--- a/drivers/rpmsg/qcom_glink_native.c
+++ b/drivers/rpmsg/qcom_glink_native.c
@@ -795,20 +795,21 @@ static void qcom_glink_handle_rx_done(struct qcom_glink *glink,
 
 	spin_lock_irqsave(&glink->idr_lock, flags);
 	channel = idr_find(&glink->rcids, cid);
-	spin_unlock_irqrestore(&glink->idr_lock, flags);
 
 	trace_qcom_glink_cmd_rx_done_rx(glink->label, channel ? channel->name : NULL,
 					channel ? channel->lcid : 0, cid, iid, reuse);
 	if (!channel) {
+		spin_unlock_irqrestore(&glink->idr_lock, flags);
 		dev_err(glink->dev, "invalid channel id received\n");
 		return;
 	}
 
-	spin_lock_irqsave(&channel->intent_lock, flags);
+	spin_lock(&channel->intent_lock);
 	intent = idr_find(&channel->riids, iid);
 
 	if (!intent) {
-		spin_unlock_irqrestore(&channel->intent_lock, flags);
+		spin_unlock(&channel->intent_lock);
+		spin_unlock_irqrestore(&glink->idr_lock, flags);
 		dev_err(glink->dev, "invalid intent id received\n");
 		return;
 	}
@@ -819,12 +820,13 @@ static void qcom_glink_handle_rx_done(struct qcom_glink *glink,
 		idr_remove(&channel->riids, intent->id);
 		kfree(intent);
 	}
-	spin_unlock_irqrestore(&channel->intent_lock, flags);
+	spin_unlock(&channel->intent_lock);
 
 	if (reuse) {
 		WRITE_ONCE(channel->intent_received, true);
 		wake_up_all(&channel->intent_req_wq);
 	}
+	spin_unlock_irqrestore(&glink->idr_lock, flags);
 }
 
 /**

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0


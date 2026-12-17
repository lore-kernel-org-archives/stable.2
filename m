Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519049;
	b=A37urSD7+HxVyOuzeNWsISRKDsdg5ZuaGOJkqJZUuR3uZ4gdRaf0TeWJ3thqHe2oYqPp
	 7gEmgGf8/NSQhpKrRolk7Sm//lFq+lXVLEFbcoRMXFthFgduBugD5iTFBnyCSRloL9dfS
	 eU3VPXiscG/1+1CoAq2qiMEhy6D0eEGKpzsh1fW3q0M6N+5hJGL8x+M+15BzhDI8eKzDK
	 RQUxPtrtoSdkZH1CaprNs7G6W/pF9x/RLrBhTmAVd2ru9Ye2CgR5tT7q8NZuhOqbn5+PQ
	 ZuQkjhXfUoLXTXHiIXIwnuwftAvV8MYSmgBc5oLO3wpECFpOcBSZlRwEF+crYGk4ZfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519049;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=g0tqJ9by81w25p7188UoaF2pC3WSSaLEE7Sx9D9c4Mw=;
	b=ARCppDXlt6SxG6hHbWZNa0AaobgWpwziOa0qSVlqXg24cngvlbvo2QV3wWR4gWHPAwul
	 2/CXpI8h5LNAwTlp1pehdJF83EG3JnNIuMgQ7dvnxS9S5Fiv93MQr2nRA2H/pybSm9JpK
	 0qY3e0DB3IOq1dv90bNDmFYq5rOfjv5YqP+qrxVgIMpHO0Uxrzd/GnoBeb+5mbw0QyMSY
	 Sqvf+HYY4XoYrZOBOixJkhoAlh/gWb3RAXBp+LUtFt+Ankre8Rh6xHvxFpII3YQOdK9S2
	 tLwV1lf9hWPMMW0G+h/cdjLityOQCuKyGgSbVR3P+aSZAf0qMQfoOs0XscvQy/JXEbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfWXnqzm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294E8606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfWXnqzm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C2521F00936;
	Thu, 17 Dec 2026 14:50:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519049;
	bh=g0tqJ9by81w25p7188UoaF2pC3WSSaLEE7Sx9D9c4Mw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VfWXnqzma2WbtrakORq/kJhRMFVDWXVzfq7XGnGq/T9DO79gqjvMU6ymZSiJOlyUZ
	 p+xobxSUo/b7ZHD8ROkCnYUytKWrxOVKs1gbRji8wrRQfx7XKEuxntBKDY8MXUEOSu
	 ZLmYlWdmv/6a+ajP/twR/tsap/j6/sy0Tge5JUNfEbZL/QZu3fUn3r5FYwB+uPJePx
	 K86ddmbBkXSd/cI6TsbISeAa5AL2Zkg9EY4+j7S3l8Rz2wGiNl7rsbw70B0ASZmH08
	 jxeNtHycVsN0VvqdMM73kpd9Cks8WFigED1RD4OThfJUp6HbwaBu/ZJ5WXpie14X9X
	 z/5X4qbAycJGw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] nvme-fcloop: initialize port structures before publishing them
Date: Thu, 17 Dec 2026 09:50:47 -0500
Message-ID: <20261217144455.2995890-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121639-automaker-jitters-9792@gregkh>
References: <2026121639-automaker-jitters-9792@gregkh>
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

From: Guixin Liu <kanie@linux.alibaba.com>

[ Upstream commit d2590da0412eef1b0d625651303bfbc117d06a3c ]

fcloop_create_remote_port() and fcloop_create_target_port() publish the
new port in nport before initializing its flags, lock, LS work and LS
list, and do so without fcloop_lock. A concurrent del_remote_port or
del_target_port write can pick up the half-initialized port and call
flush_work() on an uninitialized work_struct and list_empty() on an
uninitialized list head. The private area comes from kmalloc(), so
these fields contain heap garbage.

Initialize everything before publishing, and publish under fcloop_lock
so the unlink side sees either NULL or a fully initialized port.

Fixes: 38803fcffb5b ("nvme-fcloop: fix deallocation of working context")
Fixes: 437c0b824dbd ("nvme-fcloop: add target to host LS request support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
[ sashal: Adjusted context for missing rport->flags and tport->flags initialization. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/fcloop.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/drivers/nvme/target/fcloop.c b/drivers/nvme/target/fcloop.c
index aeeb7455fc2e7..0deb8fb534f75 100644
--- a/drivers/nvme/target/fcloop.c
+++ b/drivers/nvme/target/fcloop.c
@@ -1311,6 +1311,7 @@ fcloop_create_remote_port(struct device *dev, struct device_attribute *attr,
 	struct fcloop_nport *nport;
 	struct fcloop_rport *rport;
 	struct nvme_fc_port_info pinfo;
+	unsigned long flags;
 	int ret;
 
 	nport = fcloop_alloc_nport(buf, count, true);
@@ -1333,17 +1334,20 @@ fcloop_create_remote_port(struct device *dev, struct device_attribute *attr,
 	/* success */
 	rport = remoteport->private;
 	rport->remoteport = remoteport;
+	rport->nport = nport;
+	rport->lport = nport->lport;
+	spin_lock_init(&rport->lock);
+	INIT_WORK(&rport->ls_work, fcloop_rport_lsrqst_work);
+	INIT_LIST_HEAD(&rport->ls_list);
+
+	spin_lock_irqsave(&fcloop_lock, flags);
 	rport->targetport = (nport->tport) ?  nport->tport->targetport : NULL;
 	if (nport->tport) {
 		nport->tport->remoteport = remoteport;
 		nport->tport->lport = nport->lport;
 	}
-	rport->nport = nport;
-	rport->lport = nport->lport;
 	nport->rport = rport;
-	spin_lock_init(&rport->lock);
-	INIT_WORK(&rport->ls_work, fcloop_rport_lsrqst_work);
-	INIT_LIST_HEAD(&rport->ls_list);
+	spin_unlock_irqrestore(&fcloop_lock, flags);
 
 	return count;
 }
@@ -1413,6 +1417,7 @@ fcloop_create_target_port(struct device *dev, struct device_attribute *attr,
 	struct fcloop_nport *nport;
 	struct fcloop_tport *tport;
 	struct nvmet_fc_port_info tinfo;
+	unsigned long flags;
 	int ret;
 
 	nport = fcloop_alloc_nport(buf, count, false);
@@ -1433,16 +1438,19 @@ fcloop_create_target_port(struct device *dev, struct device_attribute *attr,
 	/* success */
 	tport = targetport->private;
 	tport->targetport = targetport;
-	tport->remoteport = (nport->rport) ?  nport->rport->remoteport : NULL;
-	if (nport->rport)
-		nport->rport->targetport = targetport;
 	tport->nport = nport;
 	tport->lport = nport->lport;
-	nport->tport = tport;
 	spin_lock_init(&tport->lock);
 	INIT_WORK(&tport->ls_work, fcloop_tport_lsrqst_work);
 	INIT_LIST_HEAD(&tport->ls_list);
 
+	spin_lock_irqsave(&fcloop_lock, flags);
+	tport->remoteport = (nport->rport) ?  nport->rport->remoteport : NULL;
+	if (nport->rport)
+		nport->rport->targetport = targetport;
+	nport->tport = tport;
+	spin_unlock_irqrestore(&fcloop_lock, flags);
+
 	return count;
 }
 
-- 
2.53.0


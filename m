Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519339;
	b=vtGB/88aO0UZ5JvtAd5vHlbzZ0K8tvdHJDWqm5XtFs0wtr8FUPgTjyO14U3fN1bAvkaI
	 zEkW4FhnNdwsknudJbVmxQODskrtmkazI59EXddoF9T+qXu09zwWFDyVc2FlWlTRQ/5/J
	 /mw3ob63YXjRsskpbYsNEm1x/zbMPKUqt9xbFSHP0LA/CpKtUisIfCqtL7KaLPgmWXNk1
	 vDFj3Uvr/ruMC7BrP44L7jOZAS/y5UtEw3auc9fYnmLhklT7DP+PRECN6s6blJDv7eE1B
	 8GFwXhXcNrWV5QUdUyIXjlK1mybeAxGd9bjuFLR6cNcI8qOMfEpffza/hVJiL56CITA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519339;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TL5BkBnkNUuHAhmgO2/67Bmb8Pk3B4zXvkcz4TD4lvc=;
	b=Ut3tEINq2/TPykofMpASjpcj2LNoV4dOOA2QD4njtDR3nblU+YRE3RLKzXGg+UznZkzr
	 pexeR9ezbsxSsjfVP1nwZYq4A3IlZYBCPmsUQVvNd00t5FMmxVRctPQ0268rL3lLgLHuz
	 1zNjycncIkcK2UHP4MJntszGo9gJyztGo9Vd9n9DxEThrRFyQNXYAMp39oyARy8Shp6PY
	 4ZQOuTdLuA9e1DSrqWpxC+sinroREyubzPfftr3iVJdJ171eZoKXL8t2/OQK7rqVlkhEU
	 xzc32eGuKoBWo7Xger0VtKR+tWBsKGkQu1d9Z+E+rqqlaDCaeu0DEaOXlhvbzIeSq6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UxIh5cL7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54232606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UxIh5cL7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 527D91F00936;
	Thu, 17 Dec 2026 14:55:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519338;
	bh=TL5BkBnkNUuHAhmgO2/67Bmb8Pk3B4zXvkcz4TD4lvc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UxIh5cL7ALZSNLZSourxgAwBKfsLJ0Ybf3kcMzTqrWgJ72iOHOIhD7r9PZR5FkDvq
	 L1KvspUvlKoVID9WaLF4C7GruOCG+oGVsQBio9g6uHBNUPlSMf22whne3p5Wijs6L3
	 cZY0qpQOFcli+g/F9gAqiBn32SeL2QfimyfdOvzj5LcAgV0UoSfy5xG3SvC6tUZW3f
	 +ASnRZch4HxYc3aRpUr7CHKwH0eX/+Yy0MVzlDtR4vXzUb/Gwrb15uKQYWkyxEdJuu
	 F7iJ92Ji+9Qw617xn10lFG6gsiTwzxUR+G5/PzZsTfkkm0ekr2GsYdmI9kbUfbcnb8
	 X48VvH7WjXlgA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] nvme-fcloop: initialize port structures before publishing them
Date: Thu, 17 Dec 2026 09:55:37 -0500
Message-ID: <20261217145504.3018216-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121640-steep-phobia-7b02@gregkh>
References: <2026121640-steep-phobia-7b02@gregkh>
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
[ sashal: Adjusted context for missing flags initialization in both port creation functions. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/fcloop.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/drivers/nvme/target/fcloop.c b/drivers/nvme/target/fcloop.c
index 74fffcab88155..7c02345038715 100644
--- a/drivers/nvme/target/fcloop.c
+++ b/drivers/nvme/target/fcloop.c
@@ -1312,6 +1312,7 @@ fcloop_create_remote_port(struct device *dev, struct device_attribute *attr,
 	struct fcloop_nport *nport;
 	struct fcloop_rport *rport;
 	struct nvme_fc_port_info pinfo;
+	unsigned long flags;
 	int ret;
 
 	nport = fcloop_alloc_nport(buf, count, true);
@@ -1334,17 +1335,20 @@ fcloop_create_remote_port(struct device *dev, struct device_attribute *attr,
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
@@ -1414,6 +1418,7 @@ fcloop_create_target_port(struct device *dev, struct device_attribute *attr,
 	struct fcloop_nport *nport;
 	struct fcloop_tport *tport;
 	struct nvmet_fc_port_info tinfo;
+	unsigned long flags;
 	int ret;
 
 	nport = fcloop_alloc_nport(buf, count, false);
@@ -1434,16 +1439,19 @@ fcloop_create_target_port(struct device *dev, struct device_attribute *attr,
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


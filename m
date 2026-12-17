Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518533;
	b=nz+gLFxFO7P+vqGvt//0iVvMH4gU7gTRzODG6le7m77vUsV2b1eVyZ+jxVrD2RiEhNYK
	 gSC3y/iKXCDhoxZadrJTV+PWE8sBQwLSnE+J//aHY0AUltXHcE4AgjyqSVmlzlxFDfHa8
	 AMUJZEkEAU7ObEf+eQzvinDvk6BwbXy9AcgRyPC18IA5WwRxeTW8KzWcYqsWzDg5vR2+8
	 GRf1Q98z/iq4sAOCdlSQtIjmo5xfhvubc8rs6WrEd6ZG/m+RFT1S7rzkRPLbiQexl1EN/
	 6l23NHfBsWXg7V0zr8ZKuPO8/CZZYJHKP0SCzPyTmoU/jDCInBLVGaK51I/RExjF1fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518533;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=D7jqHM5igN/g0qSUa+p8M3qhD1iKhK/V5PtypZjs3sw=;
	b=wNYafHxlDZSxg/kg4gMfkIdormKyYysKEcCk1VsVtTfYpS13jmO5fEAcsthD/DC5bJpV
	 Cdr5usoRYhzAFuZ8/nhbAmJ1eVaLu7xxqI4QxGeytPl9GyeZz4OTT2pHouTIlLSpHk1yo
	 cozgsY7Fm06yxrn+g6xxhpJdvaSOmqV6Rfsq9JRKyOkJ9Zvgv/oE5rTZtMGrlSjbxOVTQ
	 OHcnW09/Cr0/lcC62yN88CGE49noiJTkHG7GlL20pnG+cZuJ1j6ZTpWTfTMiXg6XhA++W
	 J+Xd3xA574l2t7MUxF/qdILrisTsEhmrfyStjS+35f+VzQeSzchXH4PJibTPtrHH3Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pf8Vz5EK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82554606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pf8Vz5EK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F0A01F00936;
	Thu, 17 Dec 2026 14:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518533;
	bh=D7jqHM5igN/g0qSUa+p8M3qhD1iKhK/V5PtypZjs3sw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pf8Vz5EK8JGxNvOeTWXSfuV7+5aSUKW47PH1qIERfG8qmN8SMCwzjZTbzeOO2uEMi
	 4wmdRq3U9lk924kdbUPPNJ1ik43fABHQtPWrOYfxC6UmXT9CHQt99Pm0321i7/FavJ
	 JhyCrLJkO+3wuFjG5D2O8mVYrfCO31dn+NGEGyLRK6HNTpjqH4i9Ugoyq54KgslW1J
	 /qZ5l3Bgen8u0x87xkBiDXaKZUClujlgRZlWxwzaZkcc69QRYuldWou0L1OZ38OEsd
	 hSGx6BRi/MyMTWrxRVHVrUzus942AyDc9gedtx10giXtki7hfgohE5T1dXfIjxJUKO
	 R7Hyrwr6owZ6g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] nvme-fcloop: initialize port structures before publishing them
Date: Thu, 17 Dec 2026 09:42:11 -0500
Message-ID: <20261217144135.2958367-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121639-uptown-copied-2639@gregkh>
References: <2026121639-uptown-copied-2639@gregkh>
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
[ sashal: Omitted the flags initializers because neither port structure has a flags field. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/fcloop.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/drivers/nvme/target/fcloop.c b/drivers/nvme/target/fcloop.c
index f1b5ffc00ce88..7f641060f65c6 100644
--- a/drivers/nvme/target/fcloop.c
+++ b/drivers/nvme/target/fcloop.c
@@ -1317,6 +1317,7 @@ fcloop_create_remote_port(struct device *dev, struct device_attribute *attr,
 	struct fcloop_nport *nport;
 	struct fcloop_rport *rport;
 	struct nvme_fc_port_info pinfo;
+	unsigned long flags;
 	int ret;
 
 	nport = fcloop_alloc_nport(buf, count, true);
@@ -1339,17 +1340,20 @@ fcloop_create_remote_port(struct device *dev, struct device_attribute *attr,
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
@@ -1421,6 +1425,7 @@ fcloop_create_target_port(struct device *dev, struct device_attribute *attr,
 	struct fcloop_nport *nport;
 	struct fcloop_tport *tport;
 	struct nvmet_fc_port_info tinfo;
+	unsigned long flags;
 	int ret;
 
 	nport = fcloop_alloc_nport(buf, count, false);
@@ -1441,16 +1446,19 @@ fcloop_create_target_port(struct device *dev, struct device_attribute *attr,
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


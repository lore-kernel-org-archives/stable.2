Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774176;
	b=KyVfFRh90k1SIP71XETTODn4hopMlj2TWefJWq62X2XnNtSFWTx5xZ6H4nvA8okExE2s
	 O/jypJpndlI9jV5zzhF4ProN2oU4PTmQoNzo4iF2USdjDXuAVCn7V8EhMgNeQJiPQthcw
	 Q4kBvSPr5cF6CKD43Q0ZYSObSltH0Le5W84S2KCO10FJCG0qO3WDNVGADFBFhwuPk7CU2
	 GKT2rJJXk2vP2mvmV2ER1cVIl3RTUwooJ75GPL/ZUt1Cfm7ZNOqjhP4b/Ma/9nOokyDQS
	 IG1HvAzn8erUvIMQSubOj15cDBKhY1P3DSsZXgL419bMoI3824z0KAmGnJ/cbuLzm9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774176;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=IOpNB0Yj8NY10b7RYD0Ga9CxTQBGc4Difjx+s18/MBE=;
	b=dDmMaKaOfgDvsKeWPF6fIVOoiKg7o+vOJJOi7DOeciP8/jNkrKyk84ciX+DvAr/GOjRV
	 y+EPYlb4bTA/hh4jRj58MUv2vBgJmS0yC5oz7kR+ZrjRC7oty5VuHXA6UP4MVQ7BOYRh9
	 9cTWgLWUGdccCkt1A/9Q2gH5ae6k/Eu2bPsyrGaT3zgn1AG97Jn0QHC43zlmPaOYyV/hQ
	 z+p4zBOjEgADjDBE8nez2bZiu2lQFm43JxGUeFRKqQ+f59GMC6elrO94jjY3cQDm+RXtf
	 Wf6tE0LZqH7HO2WPhVVRkTRVMldvgZdHlzbFeHfhXLvYI0nJHZus4clQJJiEWGkIitQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=dyhgYtgP;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93480606A339;
	Sun, 20 Dec 2026 13:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93480606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=dyhgYtgP
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71925bc16;
	Sun, 20 Dec 2026 21:42:52 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Andy Walls <awalls@md.metrocast.net>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] media: cx18: Serialize s->vb_capture with spin_lock_bh() in timeout and mailbox paths
Date: Sun, 20 Dec 2026 22:42:52 +0900
Message-Id: <20261220134252.4173678-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa293b0e2d603a1kunm73dfe248b4dca
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSEsfVktMSx9OHh9MSRhKS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=dyhgYtgPh8aJVHi9SjKTj73VzV0EvF5cYB1EivXmuklMNmbVshpwuCySqy2mTVkUyfva60uhNtRoqzSlPpeOwbBmWUZiTKIXxFNMn/tcLo2QsHk8wuh9p34uQijdAlIbe13PXXEqsdty78NoUxERLO56oXnrSCxTOpWvTTDiOro=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=IOpNB0Yj8NY10b7RYD0Ga9CxTQBGc4Difjx+s18/MBE=;
	h=date:mime-version:subject:message-id:from;

cx18_buf_queue(), cx18_start_streaming(), cx18_stop_streaming(), and
cx18_mdl_send_to_vb2() all protect s->vb_capture with s->vb_lock.
However, the timer callback cx18_vb_timeout() calls cx18_clear_queue()
without acquiring s->vb_lock, racing against concurrent buffer queuing
and delivery on s->vb_capture.

Furthermore, because cx18_vb_timeout() runs in timer softirq context
while cx18_mdl_send_to_vb2() runs in workqueue context and acquires
s->vb_lock with plain spin_lock(), simply locking s->vb_lock in
cx18_vb_timeout() would risk a softirq self-deadlock if the timer fires
while cx18_mdl_send_to_vb2() holds s->vb_lock.

s->vb_lock is never acquired in hardirq context. Use spin_lock_bh() and
spin_unlock_bh() around cx18_clear_queue() in cx18_vb_timeout() and in
cx18_mdl_send_to_vb2().

This issue was found by a static analysis tool and validated by manual
code inspection (not reproduced at runtime; no cx18 PCI hardware was
available). An LLM assisted with this patch.

Compile-tested only (x86_64 allmodconfig W=1 build of
drivers/media/pci/cx18/cx18-fileops.o and cx18-mailbox.o with GCC
15.2.0, zero warnings).

Fixes: 643e83501461 ("media: cx18: convert to vb2")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/media/pci/cx18/cx18-fileops.c | 2 ++
 drivers/media/pci/cx18/cx18-mailbox.c | 4 ++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/media/pci/cx18/cx18-fileops.c b/drivers/media/pci/cx18/cx18-fileops.c
index 445afcd3092b6..0668dad394f92 100644
--- a/drivers/media/pci/cx18/cx18-fileops.c
+++ b/drivers/media/pci/cx18/cx18-fileops.c
@@ -634,7 +634,9 @@ void cx18_vb_timeout(struct timer_list *t)
 	 * Return all of the buffers in error state, so the vbi/vid inode
 	 * can return from blocking.
 	 */
+	spin_lock_bh(&s->vb_lock);
 	cx18_clear_queue(s, VB2_BUF_STATE_ERROR);
+	spin_unlock_bh(&s->vb_lock);
 }
 
 void cx18_stop_capture(struct cx18_stream *s, int gop_end)
diff --git a/drivers/media/pci/cx18/cx18-mailbox.c b/drivers/media/pci/cx18/cx18-mailbox.c
index 8c70b638a40ca..41e82203ef00d 100644
--- a/drivers/media/pci/cx18/cx18-mailbox.c
+++ b/drivers/media/pci/cx18/cx18-mailbox.c
@@ -158,7 +158,7 @@ static void cx18_mdl_send_to_vb2(struct cx18_stream *s, struct cx18_mdl *mdl)
 		return;
 
 	/* Acquire a vb2 buffer, clone to and release it */
-	spin_lock(&s->vb_lock);
+	spin_lock_bh(&s->vb_lock);
 	if (list_empty(&s->vb_capture))
 		goto out;
 
@@ -198,7 +198,7 @@ static void cx18_mdl_send_to_vb2(struct cx18_stream *s, struct cx18_mdl *mdl)
 	mod_timer(&s->vb_timeout, msecs_to_jiffies(2000) + jiffies);
 
 out:
-	spin_unlock(&s->vb_lock);
+	spin_unlock_bh(&s->vb_lock);
 }
 
 static void cx18_mdl_send_to_alsa(struct cx18 *cx, struct cx18_stream *s,
-- 
2.34.1


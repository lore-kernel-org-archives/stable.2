Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204279;
	b=Fmx2eDDxbUROj0zpQaTTipEDGMWjPPefLm189RVi2r3eguwBMelagUDQxABoE6uNfU43
	 iVYyqKgsKZKAPTQqnw6QZkQeKhzg2vrVMwiYIChteuErRDjqzGvnY00ak86Ln/EqmoGzN
	 GW8/aQ4hYfDZaOvjhwntId5vI/LDD8YaQMK5EQXXbx7jRddkgd02CIc6GvJat8sJXrdsz
	 8wz6YudXo5SIhPEKRKqlJEjclBHVk1HpdkkSXiS8ccp6YlmESuMGU4AZOGGURVEIpPhwM
	 h5O8pSIzU/IxlfXI2bee5dwo6+oXKOtKvZVgJx0hvjdBC+Q+zfotWSzAI+PWgrPZP0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204279;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Y//mom4iacnBJjIicDSb5wvdcsxL5nMLR7TGPilQ7IE=;
	b=BWfxlfJKTheNXZgwX3l2DlObbqKyO8J+UUacc0y9zerqPEOV3zP6bZITTZCok5LvbtyV
	 7N8zrAz3PXe71tIHkBP/yLln9k7+QdbEGzYwLRSV/khFnCdHrMuFCH7qAKO1AMTjAIdVO
	 jcAF6y+7aeH/K18KgvNfbz/MzZ9oDaCTyRibY6hhr3MlCCmp8w22i/HBG9kFcvCSyPVY0
	 T0kzepsDFBmncFhQMp/oi5i9tulNk/tAdsNdjNqlKEggduMD9mhaJOSOibVAE3yzeBbGD
	 AkwtxY5fyS+SrispHkD7t1Qep06rnCdwdkZA8r/k7BnfXtlwtexqbFl2DFLZvihAI3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYVI56m9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9948606A327;
	Wed,  2 Dec 2026 09:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYVI56m9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620921F00897;
	Wed,  2 Dec 2026 09:37:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204279;
	bh=Y//mom4iacnBJjIicDSb5wvdcsxL5nMLR7TGPilQ7IE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WYVI56m9bZH71T7uIEqLrlSfMfxl+nShBJYX/b0zU+NvRyFd0D//KP74wsirTCbqC
	 niZPZQlDJJUvvav8QHzOZbeF02033e8RtoStMBsZK7RlUisPm47eSwDvV+5BBa/aYI
	 Z80kcfC01m+qimb+nu9EQ1OcaSDk3UhwJRmqbYjt0x0qoXDbZ8vV2LeqsOTXvYacwL
	 jmzEXsPHTvOnNyT77TvI6HAFzgncQrtGL1URqGHrcaHNcujIA7uN46a0ft2WAG6IRd
	 Q20BeYEWgy/xovp+TtgBqHU40p7B5JKCrSYis+B/JhWakb3xb0PRa85UF0xBIqtozE
	 QK0eQeUlNYE0A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Evgeniy Polyakov <zbr@ioremap.net>,
	David Fries <David@Fries.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 2/6] w1: Synchronise thread teardown with netlink callbacks
Date: Wed,  2 Dec 2026 09:36:44 +0000
Message-ID: <40c82de262ee4eaf8609b99520fc6861206f37d4.1796204137.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796204137.git.lee@kernel.org>
References: <cover.1796204137.git.lee@kernel.org>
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

When __w1_remove_master_device() stops dev->thread via kthread_stop(),
a concurrent w1_cn_callback() that already holds a reference on dev can
still call wake_up_process(dev->thread) after the kthread task_struct
has been freed, causing a use-after-free.  In addition, draining queued
netlink commands via w1_process_cb() during teardown can execute
W1_CMD_SLAVE_ADD or W1_CMD_SEARCH after the master has already detached
all slaves, re-attaching a slave and leaving dev->refcnt permanently
non-zero.

Clear dev->thread under dev->list_mutex before calling kthread_stop(),
only call wake_up_process(dev->thread) in w1_cn_callback() when
dev->thread is non-NULL, and fail queued commands with -ENODEV in
w1_process_cb() once W1_ABORT_SEARCH is set.

Fixes: 9fcbbac5ded4 ("w1: process w1 netlink commands in w1_process thread")
Closes: https://sashiko.dev/#/bug/linux-9bfa25b6-f273-41d6-9b56-ad4779ba6dd2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/w1/w1_int.c     | 8 +++++++-
 drivers/w1/w1_netlink.c | 9 +++++++--
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/w1/w1_int.c b/drivers/w1/w1_int.c
index 3fcc9ee56727..c5bc7e662294 100644
--- a/drivers/w1/w1_int.c
+++ b/drivers/w1/w1_int.c
@@ -168,6 +168,7 @@ EXPORT_SYMBOL(w1_add_master_device);
 
 void __w1_remove_master_device(struct w1_master *dev)
 {
+	struct task_struct *thread;
 	struct w1_netlink_msg msg;
 	struct w1_slave *sl, *sln;
 
@@ -183,7 +184,12 @@ void __w1_remove_master_device(struct w1_master *dev)
 	 */
 	w1_destroy_master_attributes(dev);
 
-	kthread_stop(dev->thread);
+	mutex_lock(&dev->list_mutex);
+	thread = dev->thread;
+	dev->thread = NULL;
+	mutex_unlock(&dev->list_mutex);
+
+	kthread_stop(thread);
 
 	mutex_lock(&dev->mutex);
 	mutex_lock(&dev->list_mutex);
diff --git a/drivers/w1/w1_netlink.c b/drivers/w1/w1_netlink.c
index 40fbb96a793e..c1104886d707 100644
--- a/drivers/w1/w1_netlink.c
+++ b/drivers/w1/w1_netlink.c
@@ -451,8 +451,12 @@ static void w1_process_cb(struct w1_master *dev, struct w1_async_cmd *async_cmd)
 
 	mutex_lock(&dev->bus_mutex);
 	dev->priv = node->block;
-	if (sl && w1_reset_select_slave(sl))
+	if (test_bit(W1_ABORT_SEARCH, &dev->flags)) {
 		err = -ENODEV;
+		cmd = NULL;
+	} else if (sl && w1_reset_select_slave(sl)) {
+		err = -ENODEV;
+	}
 	node->block->cur_msg = node->msg;
 
 	while (mlen && !err) {
@@ -688,7 +692,8 @@ static void w1_cn_callback(struct cn_msg *cn, struct netlink_skb_parms *nsp)
 
 		mutex_lock(&dev->list_mutex);
 		list_add_tail(&node->async.async_entry, &dev->async_list);
-		wake_up_process(dev->thread);
+		if (dev->thread)
+			wake_up_process(dev->thread);
 		mutex_unlock(&dev->list_mutex);
 		++node;
 
-- 
2.56.1.911.g883d8bcb20-goog


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536353;
	b=ihBpfeZEB1UZpnF+cNm0ScIqeG3eWio+rOmeFEzzc6H52+SQgUCc9/bJVOyJcdq8KQh2
	 b4wqvA4fX6nfpnV0FajQQAuDc47LsGLL1hzcWIscKWohVdBAsUJSDu4NdxdfVPbmHmv5E
	 rJ7ltGhJHvqr5soHOvLZ0rlAE39oPOJ7ERPv4xoTK6puBsDNaWPgIcWNpjJzJ2lM+ygq0
	 +jLsXh+/oLKZpr1s7j05Q4XlNn0xoy2MBc/ukiCKrj5u0hOH7FfycDUPbg1ydO+U4nm8M
	 e4eXlcEyMULMOEKOloHZyuhBKmIqn8CN3wkNGOZnkCe1iH3iVUvJTXTK2dJZ9jqVGOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536353;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CpO80wCaY0YTfXgfjlgfsSE0Pq7HVbpOkBTR0scOlUU=;
	b=1Ip1ndYfBSQo4RUzqiDjSPdRo0GwZ644LYF+ynADMiT9WgJ18hpwClUNYxBtAuUjCUfK
	 Q/xGdDcfTmPZk7PMCqkwKJuVkAhJ2MwNyExTU16/XKeo2mtsLJTDUP6qPV1VbuXaqoqPm
	 Or1GqCI0eq2zYMVYZVkOyDa74+FwRPf9UAvJ6/8xO0jss/ZKQ+DigYtTF2cLk66qxZKw9
	 xrC3YziZb0wQBRZ2RfciJ/vvbNwP1+z6VRdfVTrJaBdjxWE6XjThPQT9vuO5smjZUj24Q
	 Fo0znQGaixsS6ckmMxLCWeiNuVUka4dMqnCCpSMEtJxrWYiFRy+17lhjdfGxRGOiyUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPhHZzy+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9552C606A32E;
	Thu, 17 Dec 2026 19:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPhHZzy+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC1BC1F000D9;
	Thu, 17 Dec 2026 19:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536353;
	bh=CpO80wCaY0YTfXgfjlgfsSE0Pq7HVbpOkBTR0scOlUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SPhHZzy+G/SOjZp7v+uuoeGtpeeqLWA464fciQSJ7EokLpIMN4iDh2FWpNN3H1Z62
	 eUVgFqGDO4onzgbjJAwvU/JnhGBme7cfvn056UidThf1IqvPGT2owBjC6NmCS7D4HY
	 nvaq833Tk21iaP+JRJpEUjdhnlwJQZf7Pved6AYF57laZnR/SEZ9wpS67gGq23J0rD
	 N4CxLV8fMGyYrbFx0ZCUBPL42q1sjeKOTQTIF6pPzcrdtd24hij8Pv5J4pRDLkNU4+
	 eXBGZ46v02MI0HClxjKI3xzJ9/xj8xwX8sJcOSao7cC76P4qZOk5BdAda+fq7BlPbC
	 k3n1XU69Ltu5Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Josef Bacik <josef@bacik.io>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Evgeniy Polyakov <zbr@ioremap.net>,
	David Fries <David@Fries.net>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [RESEND 2/6] w1: Synchronise thread teardown with netlink callbacks
Date: Thu, 17 Dec 2026 19:37:43 +0000
Message-ID: <20261217193849.3686613-3-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <20261217193849.3686613-1-lee@kernel.org>
References: <20261217193849.3686613-1-lee@kernel.org>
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
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

Resent rebased onto latest linux-next with Krzysztof Kozlowski's
Reviewed-by tag folded (no functional change).

 drivers/w1/w1_int.c     | 8 +++++++-
 drivers/w1/w1_netlink.c | 9 +++++++--
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/w1/w1_int.c b/drivers/w1/w1_int.c
index c140a3e92bca..f5d0f67e1001 100644
--- a/drivers/w1/w1_int.c
+++ b/drivers/w1/w1_int.c
@@ -171,6 +171,7 @@ EXPORT_SYMBOL(w1_add_master_device);
 
 void __w1_remove_master_device(struct w1_master *dev)
 {
+	struct task_struct *thread;
 	struct w1_netlink_msg msg;
 	struct w1_slave *sl, *sln;
 
@@ -186,7 +187,12 @@ void __w1_remove_master_device(struct w1_master *dev)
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
2.98.0.rc1.278.g4ba0cf19fe-goog


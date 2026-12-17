Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536391;
	b=0qBWx+C+eSG+GQ2xLR2Lsw4eANse7P8YZlNiCs52pBoDpW2U43OgSRgIdd9/Xd848rYP
	 gHFfVkFrzmikhT9wgZh1QS2yQuVN+NK0N+vNUtONFCXyI4ziJyKyfxSHAXo/Tv4EyBJwE
	 d0uGbR33IA94mWxpJe1ASn5cfVg3cNZqnyTY9WyuWPqsR7noMcy4AfM9IrTuTC95+yegG
	 8fJ/39rH1qJWQ2NYvifR6NrKmr6nZAimEHLolZSBfT6RvDZrWRw5m31RYig4c+NkFDpsS
	 YtlCDKmB7F8ZpohlEa5IBlOli6557n5OqRd9h7n0yU4gWYsEzViLZUKhwVs4n6tldzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536391;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jGznyj/nA+/1VS7QoPWQlbHTPc0ANIWj3YtJapvAwcE=;
	b=Vnhmt2bX+CROcDe9v1TE23pGu3rP4w6nTsYm7rEz2djQjzPRh9a+xfAbZ/XPJ1YLD/sz
	 BQjUEr28bpf6YlD1jjnTOq79C4gy7faLATywcyajlMK89JYcVVamXOaotBkIN5SObo8Y9
	 L188zVHrShew6SGHOsUwIoBOswY+0h8XpK3XHE+os3uBaalSfFKZt5dxxhb2bsH2GIlg9
	 v7TbZiu3xNLgQAYYRXE/+Q0BH939WT2/7MuizmG0MUn27jyLg6Y48THGZSzWglmQ7AyKq
	 CUZhtQIaHLmVusXii7koftXSr3tv/DU3dmJ34wNCJNylMVkDgKLu/oErwd7kTdECXJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W8JfG/RW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114D3606A334;
	Thu, 17 Dec 2026 19:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W8JfG/RW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55E5E1F000D9;
	Thu, 17 Dec 2026 19:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536390;
	bh=jGznyj/nA+/1VS7QoPWQlbHTPc0ANIWj3YtJapvAwcE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W8JfG/RWNi8znc58poYQ8NvSDkVsKqiKHqYME9mStrUV3xoXfTf3CytADAM/ukQuO
	 leBc2zNS2IIAyYXiIzhJ2lpS+wyShQf3vD6dut/YKbxrtWsgqvPgaXd2EDYWSro2wn
	 MkDHpZi02yz5LKUrshF8obGOfO9X9YssuDROG6adMeSLJ8GNSc1EwWFp2/kzxVPxBJ
	 X5Mei/85LTEKPV7Fbd1dKYCMmunEfwz5ZMpb0VVfpE7/ZVVfJYHqGQO5PEytlvb6cQ
	 z5tpmYGumok1UTehbelMEb1C/VNLiCU5iszA9q8tkRtSnc3UxfakJnjtvj4UCD2x/W
	 MhfU0HE/nTqaw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Josef Bacik <josef@bacik.io>,
	Evgeniy Polyakov <zbr@ioremap.net>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [RESEND 4/6] w1: Protect w1_masters traversal with w1_mlock during removal
Date: Thu, 17 Dec 2026 19:37:45 +0000
Message-ID: <20261217193849.3686613-5-lee@kernel.org>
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

w1_remove_master_device() and w1_fini() iterate over the global
w1_masters list without holding w1_mlock, racing with concurrent
w1_add_master_device() and w1_remove_master_device() calls that mutate
the list.  In addition, leaving list_del() to
__w1_remove_master_device() creates a window in which two concurrent
removals can find and tear down the same master device.

Hold w1_mlock across lookup and list_del() in both
w1_remove_master_device() and w1_fini(), and remove the now-redundant
locking and list_del() from __w1_remove_master_device().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://sashiko.dev/#/bug/linux-568be2be-e67b-4b92-8416-512e4968f535
Cc: stable@vger.kernel.org
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

Resent rebased onto latest linux-next with Krzysztof Kozlowski's
Reviewed-by tag folded (no functional change).

 drivers/w1/w1.c     | 12 ++++++++++--
 drivers/w1/w1_int.c |  8 ++++----
 2 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/w1/w1.c b/drivers/w1/w1.c
index 0f6bef2718f6..1c68675309d3 100644
--- a/drivers/w1/w1.c
+++ b/drivers/w1/w1.c
@@ -1266,11 +1266,19 @@ static int __init w1_init(void)
 
 static void __exit w1_fini(void)
 {
-	struct w1_master *dev, *n;
+	struct w1_master *dev;
 
 	/* Set netlink removal messages and some cleanup */
-	list_for_each_entry_safe(dev, n, &w1_masters, w1_master_entry)
+	mutex_lock(&w1_mlock);
+	while (!list_empty(&w1_masters)) {
+		dev = list_first_entry(&w1_masters, struct w1_master,
+				       w1_master_entry);
+		list_del(&dev->w1_master_entry);
+		mutex_unlock(&w1_mlock);
 		__w1_remove_master_device(dev);
+		mutex_lock(&w1_mlock);
+	}
+	mutex_unlock(&w1_mlock);
 
 	w1_fini_netlink();
 
diff --git a/drivers/w1/w1_int.c b/drivers/w1/w1_int.c
index f5d0f67e1001..892444b7e77c 100644
--- a/drivers/w1/w1_int.c
+++ b/drivers/w1/w1_int.c
@@ -169,16 +169,13 @@ int w1_add_master_device(struct w1_bus_master *master)
 }
 EXPORT_SYMBOL(w1_add_master_device);
 
+/* Caller must have removed @dev from w1_masters under w1_mlock. */
 void __w1_remove_master_device(struct w1_master *dev)
 {
 	struct task_struct *thread;
 	struct w1_netlink_msg msg;
 	struct w1_slave *sl, *sln;
 
-	mutex_lock(&w1_mlock);
-	list_del(&dev->w1_master_entry);
-	mutex_unlock(&w1_mlock);
-
 	set_bit(W1_ABORT_SEARCH, &dev->flags);
 
 	/*
@@ -235,15 +232,18 @@ void w1_remove_master_device(struct w1_bus_master *bm)
 {
 	struct w1_master *dev, *found = NULL;
 
+	mutex_lock(&w1_mlock);
 	list_for_each_entry(dev, &w1_masters, w1_master_entry) {
 		if (!dev->initialized)
 			continue;
 
 		if (dev->bus_master->data == bm->data) {
 			found = dev;
+			list_del(&dev->w1_master_entry);
 			break;
 		}
 	}
+	mutex_unlock(&w1_mlock);
 
 	if (!found) {
 		pr_err("Device doesn't exist.\n");
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


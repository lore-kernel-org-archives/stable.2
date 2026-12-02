Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204311;
	b=dMXKAAwZ2K8NblXrS0evOLPFceQ9G/SKgw3cNuXV2SPae0uVsfI14dzanjvg3ELmpYvY
	 B2ex8C2KWCd3BV+8T3B1Hpbhyk5FY5dwbvEtz6hsISKdeqoeJtIQuSwTM2htTh0DvgQGE
	 mQYVXKdpNrLqirA7yoqvAldq16ff9WC+C7RyuNiQnuzj/JkcrlLIIdcxQ9IBUsJN0Ixkl
	 PSWoe+69UapFbtKbtpo4czoHp4D/2oR03UVniP5ka8ypEBcFZvRIpvJV0w8QwW1LQrkui
	 3fMeQQfRYEJpob8jPB43kQc2KAcBFGkpybwRn8AoPldCK5cyWcjil8NnMxKlSFvNkng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204311;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4jx6vN29t86L0/SCakKr+elCcguH1ShKjMZSERBJkeo=;
	b=lLIzIR0fUBtZ1aqDBYcyfUbgb9FcXXWKHprRD+v8qQNjsmaPfaJ2uyZwRGmc4Fiq/6Xp
	 mftcubSpnPCODz4SsAfP+0qq+0nm28W+nFPsXmiPl9KM+wXVsDNOjo3f31khBgLs6xwlS
	 fBJjuIKmYe724Mzx6eKUfWBe1l4p66iKQGRNPUNMYX0r/Oz9jf/nbjGo/k36ra64MtSRr
	 OFsTJW1N/d9ouvS00ePqD56gog7cm7H+N08j9nljQVOuLi8X8bNp+KncV1uEHZEg3JbIu
	 faLlin0B2ceIPsc2aOiXkUAy8pVKlIYgm2PB/ko09fasZAmB3pkGHT459AgrVdosWFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZC1wqzU0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B5CE606A31A;
	Wed,  2 Dec 2026 09:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZC1wqzU0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5777A1F00899;
	Wed,  2 Dec 2026 09:38:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204310;
	bh=4jx6vN29t86L0/SCakKr+elCcguH1ShKjMZSERBJkeo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZC1wqzU0Dvx9toKdpm25OtNWoJ50nlTjxzjfh7iBerfalNYmy5o8cHAuujVZN6MXR
	 c9y+XgQ4o6oEG/mFKlwq1fCo3i82W1Dz5BFR+FRB+6ULjrDFwaqY5EkbRafI34eusk
	 5LXHQ9+fb6HMbbJV2yo8GdJ4RW/BwtMmJz6/xkNJN5yKFAy6u1v74Om0PfSS/yk8i1
	 WI2+y1C7/itWzlm3FVB7vrydhj2A02yXsyuZCRWpOH55CszKfdWqcXx0ITmLiGrqRM
	 8+LeixRMrMCifNjklNTMSO3+bhWOHQS5vBidW2WwW9YdeHJ/rbDWAAHSvtT1bco9C3
	 j2UvA7dsASWfQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Evgeniy Polyakov <zbr@ioremap.net>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 4/6] w1: Protect w1_masters traversal with w1_mlock during removal
Date: Wed,  2 Dec 2026 09:36:46 +0000
Message-ID: <ee419fefcfc27e4a0bd4dc28793fea0003b72192.1796204137.git.lee@kernel.org>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/w1/w1.c     | 12 ++++++++++--
 drivers/w1/w1_int.c |  8 ++++----
 2 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/w1/w1.c b/drivers/w1/w1.c
index 7ed2a01c8571..73505cf53572 100644
--- a/drivers/w1/w1.c
+++ b/drivers/w1/w1.c
@@ -1263,11 +1263,19 @@ static int __init w1_init(void)
 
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
index c5bc7e662294..c76f22bfd394 100644
--- a/drivers/w1/w1_int.c
+++ b/drivers/w1/w1_int.c
@@ -166,16 +166,13 @@ int w1_add_master_device(struct w1_bus_master *master)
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
@@ -232,15 +229,18 @@ void w1_remove_master_device(struct w1_bus_master *bm)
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
2.56.1.911.g883d8bcb20-goog


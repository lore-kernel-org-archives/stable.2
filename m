Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983099;
	b=umui/iVm1IB/nmqVoVf9jHEylfHwsN3CelCMx97gQs5l5sfG501gKRbkMvuXS89tUIZe
	 XA7vixIsnLSebILJ6uq3LIcK9ofAsvvlFZa9Ut91CYtjWD/zL9lQdkmYUaiQi7i018jDR
	 nxTrSS1JR4bJj3UbVOtsVGZRRNW2XCj+5CzKjcoC09wxcMUWacvEsOJYEn0H2WbBjuR+o
	 cmajQdRud+v1tfbIT0AyrD4BNgANarr9IZ6WRePxY5PwLjSS+UN2CHFdO1C/sBm7xqcz0
	 PH0ZG8ja7XtoYvAi8VFttywxXj3ochgoiTA5WIwspPO+JnvbEVRdOnEfET9NnJAq5Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983099;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/87/dTWKTSLA44jTxLG4SC9pqwPLR00nsDzat7Bi1GA=;
	b=TGj5K9mVu5VjQ/sjSBR5NusvnOf4KifQBVzOxB8pn6r8XY2MURyxuuRGHzU0DeF5oirQ
	 VomEwRnuO28NX4c+miauunnKXCrth9RizDlCq4HauwTdFt5W0S3jLdWurANuBjzqFP9L1
	 x8v/TyR06VuJA/S8xTPoiMXO+7nJE7kjrHLM3DZCW2ry4KSl7FA3UBT86L8h5hffeBFkt
	 6HmoucEAG1t7pHBB7Wc8IzR/RMYbLgjz9+6dQa6rW7KwaGpNbkr1EWzDpNvEpvlMCr+ru
	 rCCkujEICcnYbhSwRh0Qz7urmAXUU+QW13s+gb+/op6FO8j8WY3oLXFPPaG1oJ4jXZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SlSxkWpF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03DF2606A685;
	Fri, 11 Dec 2026 09:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SlSxkWpF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFAE41F0092B;
	Fri, 11 Dec 2026 09:58:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983098;
	bh=/87/dTWKTSLA44jTxLG4SC9pqwPLR00nsDzat7Bi1GA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SlSxkWpFzi3RKc4qkAHKKznC/42MfWejofnf2mPb4GxB4kcnjRyD2wFi4vJkXqN7B
	 59pJQFV0W/cZr0kNCIaLGu0eboQ7BTQ2fS9Aqc+zu/HfmHTmtk3S8VSF9Ag/zJPs2h
	 MGT+B5D1xjFAj2q6zOSXJhey9yfH5+e3uuiXgjclPl/y+5Xpb1hs6547gvjK4HjDEj
	 HiopjSTbN+sFadLB57CCSqbi91iOFTYV2OF+f+OQThkaPcPdvKbpKRuJYoomeXEnE5
	 ck1U/KAmM4xrZIp8kgKhb7E+0mZCAnFHZpheDutSt2lyDHZm3eYRvzyELgXD7ArQD8
	 BLW2ckk+BCr1A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kristian Hoegsberg <krh@bitplanet.net>,
	James Goodwin <jamesg@filanet.com>,
	Ben Collins <bcollins@debian.org>,
	Stefan Richter <stefanr@s5r6.in-berlin.de>,
	Please notify <linux1394-devel@lists.sf.net>,
	linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 10/10] firewire: sbp2: Fix list corruption and UAF in sbp2_cancel_orbs()
Date: Fri, 11 Dec 2026 09:55:43 +0000
Message-ID: <20261211095650.3293141-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211095650.3293141-1-lee@kernel.org>
References: <20261211095650.3293141-1-lee@kernel.org>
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

sbp2_cancel_orbs() splices lu->orb_list onto a stack-local list and
walks it without holding lu->tgt->lock.  A concurrent
complete_transaction() can call list_del(&orb->link) on that stack
list and drop both references to free orb before
fw_cancel_transaction() runs, causing list corruption and a
use-after-free.

Pop one ORB at a time under lu->tgt->lock with list_del_init(), set
orb->rcode = RCODE_CANCELLED, take a temporary kref across
fw_cancel_transaction() and orb->callback(), and guard
complete_transaction()'s cleanup with !list_empty(&orb->link).

Fixes: 6c74340bce25 ("firewire: sbp2: fix memory leak in sbp2_cancel_orbs or at send error")
Closes: https://sashiko.dev/#/bug/linux-abfba100-249b-4868-b3a2-c3f116e93063
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/firewire/sbp2.c | 30 ++++++++++++++++--------------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/drivers/firewire/sbp2.c b/drivers/firewire/sbp2.c
index 31ee94ecb892..463b4c4abc2d 100644
--- a/drivers/firewire/sbp2.c
+++ b/drivers/firewire/sbp2.c
@@ -437,7 +437,7 @@ static void sbp2_status_write(struct fw_card *card, struct fw_request *request,
 		if (STATUS_GET_ORB_HIGH(status) == 0 &&
 		    STATUS_GET_ORB_LOW(status) == iter->request_bus) {
 			iter->rcode = RCODE_COMPLETE;
-			list_del(&iter->link);
+			list_del_init(&iter->link);
 			orb = iter;
 			break;
 		}
@@ -473,8 +473,8 @@ static void complete_transaction(struct fw_card *card, int rcode,
 
 	if (orb->rcode == -1)
 		orb->rcode = rcode;
-	if (orb->rcode != RCODE_COMPLETE) {
-		list_del(&orb->link);
+	if (orb->rcode != RCODE_COMPLETE && !list_empty(&orb->link)) {
+		list_del_init(&orb->link);
 		spin_unlock_irqrestore(&orb->lu->tgt->lock, flags);
 
 		orb->callback(orb, NULL);
@@ -512,24 +512,26 @@ static void sbp2_send_orb(struct sbp2_orb *orb, struct sbp2_logical_unit *lu,
 static int sbp2_cancel_orbs(struct sbp2_logical_unit *lu)
 {
 	struct fw_device *device = target_parent_device(lu->tgt);
-	struct sbp2_orb *orb, *next;
-	struct list_head list;
+	struct sbp2_orb *orb;
 	int retval = -ENOENT;
 
-	INIT_LIST_HEAD(&list);
 	spin_lock_irq(&lu->tgt->lock);
-	list_splice_init(&lu->orb_list, &list);
-	spin_unlock_irq(&lu->tgt->lock);
-
-	list_for_each_entry_safe(orb, next, &list, link) {
-		retval = 0;
-		if (fw_cancel_transaction(device->card, &orb->t) == 0)
-			continue;
-
+	while ((orb = list_first_entry_or_null(&lu->orb_list,
+					       struct sbp2_orb, link))) {
+		list_del_init(&orb->link);
 		orb->rcode = RCODE_CANCELLED;
+		kref_get(&orb->kref);
+		spin_unlock_irq(&lu->tgt->lock);
+
+		retval = 0;
+		fw_cancel_transaction(device->card, &orb->t);
 		orb->callback(orb, NULL);
 		kref_put(&orb->kref, free_orb); /* orb callback reference */
+		kref_put(&orb->kref, free_orb); /* temporary reference */
+
+		spin_lock_irq(&lu->tgt->lock);
 	}
+	spin_unlock_irq(&lu->tgt->lock);
 
 	return retval;
 }
-- 
2.56.1.987.g2ec0ab4260-goog


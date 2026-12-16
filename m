Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429050;
	b=Wv2i/A1v2FDo9Y56B2NY6ar46td/UJWn8z3b+hUYzynfE+kWyk0bEFnYALwxgSKTmhMk
	 5LknntVKUJNbSdIu5fgS1licKFzT5etHCWLxN7E0BAzzQ0eUzy5ja0nPvgn/dsfr/XwSB
	 VuTtotR/HCeWtdU19jYLxL4PmJA0yVqyT3rBBJ1GeuW10/oAK6iYOx+kNR9pZ9KronX2w
	 QCYVUAYipL/LFX1+u4r1Gje8J5BEPcrIQ9g+HeLrY1WdpXpXWE2NrRBI5gRBCHAkaCb+b
	 tQWDF/RefP80sDfhKnRzEDJh/Yr17kLQnt4gE0wV099djIaMeY43JMINrJbjAcRRfYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429050;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BqNTn8gLci27WkOvf1OZbxVLg1RPFCQvmc0r2IETa4E=;
	b=4LRIHPjLZCqedJXgdA8Y4NCFdqbnD7kEJBiYeWs6aBScRBBFG4B4TQ+L1KKU2eCPujvL
	 AUZEItyVBxF6C1n8nYhYGok88EMvVrup+SF0y8Vmx8tQHdJYsL4HxlsVBnLARIQAnPckb
	 aXVIBUePtciGiD2Zgkf7rYx+khXOnyMrHHQ2wPOBUWlxwa38QEtULq4jVpjg9WYY5LgzY
	 Hax+uszbFnWma9pajGKzBNxRVr4BJg1upjHHXm4evRRkhaB9cmg9OQxTtRc80Ear30ywN
	 FDP4AVUZLk7tiSBlA3jZhIcPg5PNUZgJMLS8ng4WrfGaSKUkTUm9dLIpuoEZ9DVJCMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hmAOmJ5a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC4E606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hmAOmJ5a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 355471F00936;
	Wed, 16 Dec 2026 13:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797429049;
	bh=BqNTn8gLci27WkOvf1OZbxVLg1RPFCQvmc0r2IETa4E=;
	h=Subject:To:Cc:From:Date;
	b=hmAOmJ5agXYSwceTg4Z6nN3biDQJo+rz+iYULd+gma9FEnAdWfPY4MRCVwW3SdAN0
	 4wHKJBSnn+Wgc+k82QgUSSym/sxjLP1FENpDh5s7mlLL7iFV5i8IpgCMP5ZXC2OfaK
	 CMrCBfHqbLjQCF9N9R5TkMeC/OQQx7NVHt2FkKR0=
Subject: FAILED: patch "[PATCH] memstick: mspro_block: wait for running dispatches in" failed to apply to 6.1-stable tree
To: hjf3108@gmail.com,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 14:49:35 +0100
Message-ID: <2026121635-unsmooth-fondling-7e0e@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x b2500658fed1be1b79bee3a819164e5f05ae3e26
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121635-unsmooth-fondling-7e0e@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From b2500658fed1be1b79bee3a819164e5f05ae3e26 Mon Sep 17 00:00:00 2001
From: Ho Jie Feng <hjf3108@gmail.com>
Date: Mon, 9 Nov 2026 23:38:01 +0800
Subject: [PATCH] memstick: mspro_block: wait for running dispatches in
 mspro_block_stop()

mspro_block_stop() only calls blk_mq_stop_hw_queues() once it sees that
msb->block_req is NULL. That marks the queues stopped so that no new
dispatch starts, but does not wait for dispatches that are already
running. In this case, a request can start just after
mspro_block_stop() has returned, causing a race condition.

Stop the queues before checking msb->block_req, and use
blk_mq_wait_quiesce_done() to wait for running ->queue_rq() calls to
return. The existing loop then waits for the current request to finish
before mspro_block_stop() returns.

Fixes: d0be12274dad ("mspro_block: convert to blk-mq")
Cc: stable@vger.kernel.org
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>

diff --git a/drivers/memstick/core/mspro_block.c b/drivers/memstick/core/mspro_block.c
index fe38b4243121..215f4c3759c4 100644
--- a/drivers/memstick/core/mspro_block.c
+++ b/drivers/memstick/core/mspro_block.c
@@ -727,12 +727,13 @@ static void mspro_block_stop(struct memstick_dev *card)
 	int rc = 0;
 	unsigned long flags;
 
+	blk_mq_stop_hw_queues(msb->queue);
+	blk_mq_wait_quiesce_done(&msb->tag_set);
+
 	while (1) {
 		spin_lock_irqsave(&msb->q_lock, flags);
-		if (!msb->block_req) {
-			blk_mq_stop_hw_queues(msb->queue);
+		if (!msb->block_req)
 			rc = 1;
-		}
 		spin_unlock_irqrestore(&msb->q_lock, flags);
 
 		if (rc)


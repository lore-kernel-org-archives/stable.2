Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628019;
	b=IfpkYjsNTfpEXHcQJgtSYgaMUYDgK7HRN1Cv4gD/PTRpaT652H5A+9/3wZSVVQGw/dxx
	 lyCDcPfSdtNVjJVQYkOryrXH2nLnWjOiDeSCLjKyfS3de6tST3jNZI2U9kc/JaLBd2sI6
	 A6atF/z+Rk55S9hGl71OBOdLqQSB91X1vBknvo0B9z0KaZgaiwWifmigzCYeAqf1z3IP1
	 Suek2+l2tDHOoJFmsgspSPlB8dHrHJm2gCwwGQ5xz9QNc+wCwL3jdr7WqBMfNyrwk/jak
	 Gw5XSepjH4tsBVry25bFuggDz3Hhs0wI98vABLQb9mw8pVccHr6sK76E8e6vkuAhsZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628019;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EySGuDHKaIPmYdrQR9q/ib/iqgYcZgzKbT0zMmSb4Og=;
	b=AYIzN6IO+i1t8kTfZuS1a0xYBcAPJY9flbWQGA9MXt/nbAR3zHquiUoJUTiGsA4IU5oK
	 cb2TQX7UBA7qSTcTQ8N2UyeVE37dEQS6lzFvD1xaMQfum9uFyWmdM2g6xWgo3G4HbvHps
	 vJ5H0GfOj0Q/NFzkGu9PLLMub6tNxLID5EqkXOGwyCfA/NkagBhDw9UxnHg13Wbb8qwzx
	 RDCe4pBLc98Ltf72+6N6m1yQFu1Sm/nuoE6wPVGBRyUpOczTnxee6uPt6tz0qAI0Z3GQY
	 DNSwl1B+Ps5nXJBKedDB89a0M8DRy4DHC5GAfvQauBraqxJ1yMOw6Sw+u9HtlZdkSxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7UDfuLd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C00606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 21:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7UDfuLd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D5201F000D9;
	Fri, 18 Dec 2026 21:06:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797628018;
	bh=EySGuDHKaIPmYdrQR9q/ib/iqgYcZgzKbT0zMmSb4Og=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g7UDfuLdDHZy3xofYpt4khZqGtwBm/3JtFFUWW9mpeXD5LeRivsXMf2iZZYUygwVe
	 StAG7vOql+ytG+GHzfG+frfuB1raxq2gAHwOmApSeXO8HXJJ1jegdyoGJz0EuFSx6A
	 dyl8OKHzRemOFY9uF4jShnPZuAPuRLmUejgowgTTbf/Si9R/zgCe+4IVRR87sQlwmF
	 BZJoWVoY/CU9TDKvvdEotik5RPeJ+j54rC0ORfsBClmr6UYiUt52N3tl51BX8Rl1Mr
	 dufPIJkf+uWNiOof6FXL8Hml7j7XkD0Y+3iT1XWEvOrXjxaFt7R+iC8xAimsyrTJ4c
	 5wYf0JLvf7Syg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] memstick: mspro_block: wait for running dispatches in mspro_block_stop()
Date: Fri, 18 Dec 2026 16:06:56 -0500
Message-ID: <20261218154449.2997415-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121635-unsmooth-fondling-7e0e@gregkh>
References: <2026121635-unsmooth-fondling-7e0e@gregkh>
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

From: Ho Jie Feng <hjf3108@gmail.com>

[ Upstream commit b2500658fed1be1b79bee3a819164e5f05ae3e26 ]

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
[ sashal: Changed blk_mq_wait_quiesce_done() to take msb->queue instead of &msb->tag_set. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/memstick/core/mspro_block.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/memstick/core/mspro_block.c b/drivers/memstick/core/mspro_block.c
index 8df5a1dba5ef8..76656d720b619 100644
--- a/drivers/memstick/core/mspro_block.c
+++ b/drivers/memstick/core/mspro_block.c
@@ -763,12 +763,13 @@ static void mspro_block_stop(struct memstick_dev *card)
 	int rc = 0;
 	unsigned long flags;
 
+	blk_mq_stop_hw_queues(msb->queue);
+	blk_mq_wait_quiesce_done(msb->queue);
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
-- 
2.53.0


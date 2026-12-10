Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912515;
	b=XxeFyPfX182yQF6bMsrmpKu8g4IjOU8ZxQAwlB4hm7uBcUZT/cOuafcedc2i/HE/wCzq
	 mDrFVdV8kCbOvq8muzmy9TlIFCtSzaramtSrXUvtPcwlVkNTPUu1rhXpUwBLosKZ7uook
	 6/6Nei7tqL7h2JbEUqN7fT45QIK5V73ctPk2SS8949+6Qen9clasoDOv+hNpRX3KL26Xt
	 Vi3fR+rdY19smyB0rXmdndwp+SL6PXMXWNpe5R1jiVkQRf7Gil1oWlUsNHHUVx3KaXTSF
	 rjVaawgN4k7H3yKh/+T8JEbZF0mK+hOvDAGzt3eamoA2IzyWJRtLHxD8zMmmVsQe3yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912515;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=p2xPUMjdH2RknwJczCtNdz5/F2wr6c1FDK15gGyGO8k=;
	b=P6f/0U94khPo/SX6nLkslWM9gyMFCabqY/t4yAOLGXVgsI/w/cfYINM5CS8QtH3n0Mpm
	 0zLHdq97Pzy2iYI2+WlxPFt7mHh3fMQug/6EDocFfhklvdYTtqYgvLtyrV9lLbYUJXzbq
	 qVdfMBQvWRx0+QLt2Qja6LsE6oSK/91QCQDEhn+diaiPmC4Fx2DywrZJebvohReARD1y/
	 C9ubQ2nG1zRLGfX5MAgkDQ43db4ZV3+mrDx4vop59tVW54WYa1iWhddlCrX0bLC0DpSSb
	 Jq0pY8PKAKNRWGh6x4LWP80A7TTKbQnF5jAzWGfnn4Y/dR2Bfw3uMCy9ae8yV8WXI1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQD7g95N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1989F60A2601;
	Thu, 10 Dec 2026 14:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQD7g95N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D70D91F00936;
	Thu, 10 Dec 2026 14:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912515;
	bh=p2xPUMjdH2RknwJczCtNdz5/F2wr6c1FDK15gGyGO8k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IQD7g95NyOiXu3kAbUR7pzfXp5hzmwXnwwHVelXor/r/3+Ad/quO/Mxx49QlFvZfU
	 +syBtJTrgks+P7qvj9Dt1KUXEdXp3KEPNC1k9OrAI+GjmXS2i/rHNWuIvABA269bnC
	 BauXkvwWLc6TsIbhuBVMOD4i/YSrHhNAkOlsq5dQpPaRdZSEehBqLoWUTH90LNrQ7X
	 k6DEIFQx8JLjXqKc27v84aTFamdHI1Pob6xBy0cF2aCg4xTGHFerULgkQ0rgUlxNhJ
	 0G+A6bsx044JkXiMw4gUs4v3WMaEhSWigHHcTJPpdX2Q3DnsIKqbAoTaWTz3fhUzJH
	 SBG7upAJnHgeQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Beleswar Padhi <b-padhi@ti.com>,
	Nishanth Menon <nm@ti.com>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 9/9] mailbox: ti-msgmgr: Return -EIO on queue error in ti_msgmgr_send_data()
Date: Thu, 10 Dec 2026 14:20:31 +0000
Message-ID: <20261210142101.2525555-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210142101.2525555-1-lee@kernel.org>
References: <20261210142101.2525555-1-lee@kernel.org>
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

ti_msgmgr_send_data() returns int, yet on a queue error it executes
return false, which evaluates to 0.  The mailbox core therefore treats
the failed submission as successful, marks the message active, and
stalls the channel.

Return -EIO when ti_msgmgr_queue_is_error() reports a queue error.

Fixes: a2b79838b891 ("mailbox: ti-msgmgr: Add support for Secure Proxy")
Closes: https://sashiko.dev/#/bug/linux-3733bc16-e5d3-42b3-b348-59454a5c7caf
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/mailbox/ti-msgmgr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mailbox/ti-msgmgr.c b/drivers/mailbox/ti-msgmgr.c
index d2d917b53c94..531c027edcf7 100644
--- a/drivers/mailbox/ti-msgmgr.c
+++ b/drivers/mailbox/ti-msgmgr.c
@@ -408,7 +408,7 @@ static int ti_msgmgr_send_data(struct mbox_chan *chan, void *data)
 
 	if (ti_msgmgr_queue_is_error(desc, qinst)) {
 		dev_err(dev, "Error on channel %s\n", qinst->name);
-		return false;
+		return -EIO;
 	}
 
 	if (desc->max_message_size < message->len) {
-- 
2.56.1.987.g2ec0ab4260-goog


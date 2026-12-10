Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912479;
	b=BA5kSyhslfjChVYOlruI8cs64oQU/ysYxGEAiNhWZfu19lnnkhOM6isCFrJSBZvU0ZfZ
	 uZ3bWgJMcxpAlbgKg0RovZbN3qwH03uw/Al/xRvt8bezUizV7loz9nO/L1SaE2/ilZPTA
	 5DSQSaDCP2c7LqSv41APN37hFTe2eyI2uSZ9rmQWH0Gi4HAS4aMBqMncg1XZIyssoZWT2
	 4pgVF82Zk621E0/5CSCDgZicNOfc4QxnkobXsp+UVktcqRdVzaTJMxa7l42qoTBLusDt+
	 ipsm+asulj/rLQSAu4PAPFc0AJGhiYRCYsFP5HzUmwusHc/wbGy3NkNhXOru9CkHBwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912479;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8/PY2PtkNn+7s6CTtaO8Xse86qZxsgl0XP3kNxN3ixI=;
	b=WLZSWFipnu+7nu/g9l28uiDcKIo6TbG8rlSTwzRR/jK/iR1Q/BemAEt9v3WIE25jEASw
	 iO4yI2tgL+VMu4Lt3M2tPj9k0TFEM9EvdFra0N50bfPL6K65mM/Lj5KJ3oO6KLQe5zpcl
	 L4RXxnOe+9gxoYRP3r5LUFhqrF3pmw/CNnNQeONuhxILwGuHfFcEZOPIJ3Qs2P0023Rbm
	 7lRSLDE0Tei5fE7iKrli4a2SE7BAwITqeqSvxuamHWFRH2TBkdg3wvrz97tF3rKdIXpzw
	 oF3A0kfg5NI/f4JBV/NsSfeDl81vUHt/MIcV0Syzoi2YGbtGCvgTs3kOdQKVTDWX5GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XrqXUiq2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EBF7606A327;
	Thu, 10 Dec 2026 14:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XrqXUiq2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8E351F00A15;
	Thu, 10 Dec 2026 14:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912478;
	bh=8/PY2PtkNn+7s6CTtaO8Xse86qZxsgl0XP3kNxN3ixI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XrqXUiq2p6xnnqIRCkf0oimpiCMUpK+q7IkuaKVhl/1/vfFt/71r8aWha8V0FP6DY
	 S+ntWmg27WDft/jW9A7kicfQ5gO911/o3VHVC0/QZGYopDvQCPbqlpaw4Q81ZgJY/W
	 YAaia8rdZ17UbSrT7Jo7cEKoCstmb/hGUAuU73LFRe4Gug83GKhDMhfmLdMcVDq7b/
	 nhRB/ORzRepS+Q6WHig84U0sQXBL1IH+ogWHrazDbtCFXdx5/xUkGpVYUbSIWUl5kN
	 JvycCOzvwZpMy2K/ES+CU1hgsN0bIngFhsQbj+E82mMaQgE5mkoLoJcBawFXtgfKLF
	 xAq3x/Qq+M10g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Beleswar Padhi <b-padhi@ti.com>,
	Nishanth Menon <nm@ti.com>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 2/9] mailbox: ti-msgmgr: Use unsigned IDs in ti_msgmgr_of_xlate()
Date: Thu, 10 Dec 2026 14:20:24 +0000
Message-ID: <20261210142101.2525555-3-lee@kernel.org>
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

ti_msgmgr_of_xlate() stores u32 Device Tree phandle arguments in signed
int variables req_qid and req_pid.  On Secure Proxy instances, a
malformed DT argument greater than INT_MAX becomes negative, bypasses
the upper-bound check, and indexes inst->qinsts[req_pid] out of bounds
before the start of the array.

Use u32 for req_qid and req_pid, validate req_pid against
inst->num_valid_queues, and update the error format specifiers to %u.

Fixes: a2b79838b891 ("mailbox: ti-msgmgr: Add support for Secure Proxy")
Closes: https://sashiko.dev/#/bug/linux-bc6deda6-efad-4f90-b213-85bb3fd21eca
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/mailbox/ti-msgmgr.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/mailbox/ti-msgmgr.c b/drivers/mailbox/ti-msgmgr.c
index 2079996092f5..d2d917b53c94 100644
--- a/drivers/mailbox/ti-msgmgr.c
+++ b/drivers/mailbox/ti-msgmgr.c
@@ -596,7 +596,7 @@ static struct mbox_chan *ti_msgmgr_of_xlate(struct mbox_controller *mbox,
 					    const struct of_phandle_args *p)
 {
 	struct ti_msgmgr_inst *inst;
-	int req_qid, req_pid;
+	u32 req_qid, req_pid;
 	struct ti_queue_inst *qinst;
 	const struct ti_msgmgr_desc *d;
 	int i, ncells;
@@ -625,7 +625,7 @@ static struct mbox_chan *ti_msgmgr_of_xlate(struct mbox_controller *mbox,
 	}
 
 	if (d->is_sproxy) {
-		if (req_pid >= d->num_valid_queues)
+		if (req_pid >= inst->num_valid_queues)
 			goto err;
 		qinst = &inst->qinsts[req_pid];
 		return qinst->chan;
@@ -638,7 +638,7 @@ static struct mbox_chan *ti_msgmgr_of_xlate(struct mbox_controller *mbox,
 	}
 
 err:
-	dev_err(inst->dev, "Queue ID %d, Proxy ID %d is wrong on %pOFn\n",
+	dev_err(inst->dev, "Queue ID %u, Proxy ID %u is wrong on %pOFn\n",
 		req_qid, req_pid, p->np);
 	return ERR_PTR(-ENOENT);
 }
-- 
2.56.1.987.g2ec0ab4260-goog


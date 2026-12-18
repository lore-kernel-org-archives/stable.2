Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589248;
	b=BlDcWT22DcAJNo/o6XAlfS0hwgbhXlWwmYPSMKYe7OK1rkjFfMkV+1ulb+eHjUL6KcwE
	 Dbqk0cJuyfO14lILePq7XdA3sx4xTVOyzsstjnRIbkwqb3aREk1kR+zGTfYhQLjC7Z+LU
	 SpJZWobrST4Ow7EwRx4x3ggn5I159MxHiAu5HzYOakoyxRGnzDbaIIzLNwuvKb1ytifKc
	 9ns4FBWixwjEA8wUHAy7euw51H+KokWDk20pwdhJ4bLBr/XE8bkPlpIEmtXiN3aJ7aKoV
	 Bm1piNAIVZleMaceIGnRl8v+Y6g6FgYhnQEFBu03m9XBU6qoyru/lyTizvi2FwBn79g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589248;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6G+/AuoMi7sn+vQXqcaOUcrwvr1jRSmQH82PqRnpUv0=;
	b=ppKKrG1rwckdmOj16Ilt27qd3s6Qpogrg5EgsN6wQrw5ty4O/uQZ0og4jQgz7LgyLM27
	 /R0+VJnEc/OWQimuabWuK4WqSIcl6aIEO+UYaFOGTHXjd3MCwRDu38fUz7t+utnb1wAVI
	 IbU4LIlydzNHBgOtkjR2Fv4Azpsi9mA97YUrzslPhpAjMZgvKxJ8S1BtlTKcAD6MzFp4p
	 KCdfn8s+bwt7Vlf8Bzs+0XgPxUN66zaJNFZRFFu3YOhyaVv5yj169FkCPgTNeAkKkgITI
	 YvaFfPObtUxGZTbpAqTPZR628k1BwM3TWWfZ2Jm6lt9eEAGOoeA9ZbXF5XKyXUwzxag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MwCTNnB+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBAA606A6B9;
	Fri, 18 Dec 2026 10:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CBAA606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MwCTNnB+
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 91D50205C5C;
	Fri, 18 Dec 2026 11:20:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589241;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6G+/AuoMi7sn+vQXqcaOUcrwvr1jRSmQH82PqRnpUv0=;
	b=MwCTNnB+x4aNubkVd6cBsFjm0FCUMmm51zrbiMm0qnU2In8aFg6vHbvYDkzxS3iwMN4sfL
	Xbjsi1S73y80yffdfd1yLfyOYynXw0x+XM78+8IIAIQLQcEnqeNpkQ/YmhsFtjnuk8npnZ
	XNcqodv57xDxk1Iz3XrtD9xLh+P3vUN6YIkCB1Nwfm4hLkWPd7bU44tZXZtREVYDrxHiD9
	qjkVrMG0+D7/Ug2zSdN8xxs5Kb7+7z54Du8H+8LCM9bEZCy/wqfTb3UHqRw/hoobU5Vrp4
	VxKN0AmuthjtmnQyIbr5MuJGWgZmVOF9Wv/brkTlmITQ7fV2R9Pm5UsRXKbZpA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797589241; a=rsa-sha256;
	cv=none;
	b=UYqPSjDfiZj7uDCPOCUib7MKeg1ZPmEzitvYQSoFuI/sZJfUeOHkpHz7dVKfQU65RuKmyv
	OzkdansJiJ60c+ltsCL5ikFQiM0o9CcB5yKVKtOGqsfgSiXqmt1N9yUJYaraYQmarfT6Zc
	ZxoVlngfMxz+ar5heg4UwhQ7626rLolHh72rd82vupdL9RtQIiQCg27I2FIOICRN6E73PK
	MHlxlykQgJERt69isqsA/0vj+zMns/zNFbQWpVY5UrFReXzGEavbbvfxPbcvfXmm9XUNFn
	D+LUFYBMRU3x3zioO6jxHCNtT7t9iZXmWcsBzCm1gx9T7qw/2WZ184Q5DwlIfg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589241;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6G+/AuoMi7sn+vQXqcaOUcrwvr1jRSmQH82PqRnpUv0=;
	b=FV5GDgaMbeQHkZLfjSUXIHionQY30Jf+Dmioxn5/jDGpd2VHli2032nt4kS1gveHeNyDss
	x1igCFUQTVR3e/KPpBh3o//j+FUcA84J8+jWnQf5irvq7GBboKoyg7vA/itFlvh+hbJ5fm
	aEs92Pn7yQTT9fgWM6gvZp2fXIgcMvg82EprKQFmarO0IxGBFXbu85C4vF16oqVx4fPmeh
	BDqwgnDH9+KXuuHNXvbJoydxjMc+BzLCaDvnDGi74ESLK+06zsfEcJ9GbxQpRWK2TFNNf/
	QzAYthkL4kLFjMCLpdJlyBMAMAq3i1WiXTk/honegcOGTXBbjIGEQHHGnR+TvA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	stable@vger.kernel.org
Subject: [PATCH net-next 13/16] can: esd: acc_start_xmit(): avoid use-after-free of skb after can_put_echo_skb()
Date: Fri, 18 Dec 2026 11:02:25 +0100
Message-ID: <20261218102036.781628-14-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218102036.781628-1-mkl@pengutronix.de>
References: <20261218102036.781628-1-mkl@pengutronix.de>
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

After the call to can_put_echo_skb() in acc_start_xmit() the skb is invalid
and not accessed anymore, but acc_txq_put() will access the skb's data.

So far acc_txq_put() first loads the CAN data into the controller then
starts the TX. Move the start-TX functionality into the acc_txq_start()
function.

In acc_start_xmit(), first load the data into the controller using
acc_txq_put(), then can_put_echo_skb() and finally start the TX with
acc_txq_start().

Link: https://patch.msgid.link/20260929-esd-fix-skb-deref-v2-1-542e3e19fb25@pengutronix.de
Fixes: 9721866f07e1 ("can: esd: add support for esd GmbH PCIe/402 CAN interface family")
Cc: stable@vger.kernel.org
[mkl: update subject + commit message]
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/esd/esdacc.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/net/can/esd/esdacc.c b/drivers/net/can/esd/esdacc.c
index 73e66f9a3781..05d41ed34a02 100644
--- a/drivers/net/can/esd/esdacc.c
+++ b/drivers/net/can/esd/esdacc.c
@@ -62,14 +62,17 @@ static void acc_resetmode_leave(struct acc_core *core)
 	acc_resetmode_entered(core);
 }
 
-static void acc_txq_put(struct acc_core *core, u32 acc_id, u32 acc_dlc,
-			const void *data)
+static void acc_txq_put(struct acc_core *core, u32 acc_dlc, const void *data)
 {
 	acc_write32_noswap(core, ACC_CORE_OF_TXFIFO_DATA_1,
 			   *((const u32 *)(data + 4)));
 	acc_write32_noswap(core, ACC_CORE_OF_TXFIFO_DATA_0,
 			   *((const u32 *)data));
 	acc_write32(core, ACC_CORE_OF_TXFIFO_DLC, acc_dlc);
+}
+
+static void acc_txq_start(struct acc_core *core, u32 acc_id)
+{
 	/* CAN id must be written at last. This write starts TX. */
 	acc_write32(core, ACC_CORE_OF_TXFIFO_ID, acc_id);
 }
@@ -287,11 +290,12 @@ netdev_tx_t acc_start_xmit(struct sk_buff *skb, struct net_device *netdev)
 		acc_id = cf->can_id & CAN_SFF_MASK;
 	}
 
-	can_put_echo_skb(skb, netdev, core->tx_fifo_head, 0);
+	acc_txq_put(core, acc_dlc, cf->data);
 
+	can_put_echo_skb(skb, netdev, core->tx_fifo_head, 0);
 	core->tx_fifo_head = acc_tx_fifo_next(core, tx_fifo_head);
 
-	acc_txq_put(core, acc_id, acc_dlc, cf->data);
+	acc_txq_start(core, acc_id);
 
 	return NETDEV_TX_OK;
 }
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358795;
	b=sRe8ih0yO+PSe69RQOhLKIOvaKad1LEeIM0rx3uZTZr/oFHZiXvvkXlfgy77aq8Ua8BA
	 ray19dCKV3QA+YhGPNSk1F5/CvzodFgdQ4jzbIybiE5twANb5zhBOK7S8vraSMyyuuXGh
	 T+9TeY0JaXoWmJQY1L5Qccc3+0wtfYAFVps9OyRqzMuArCBex4s0SQ6OtTYAaVPL4eLT5
	 UpomS0yDnhPEt3qc/ODvdYDV5Z9I/QV4lCDEqq3AGUgO+nfGzOwxotvCJtEBljyF+TxwG
	 UsFB/GU4vJB+TAssqcY8tMHOyawhc4F9YMeB46FWEP5+IS9ChyncAwpcig2UK1TvHQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358795;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KOTNbBBb4mUQDRgi4kJ/cTJj6+6ZUp9EMTeTDJ1zgl0=;
	b=xujK7Q/HY/IcWd4B9c68ETK1SPgrBxW5mXkabIcXj1Dezag4AvxwVrfBXTwbie1fg/wL
	 DibWlgSiVEgNf410l5ijHTlxecFjPxFKCnMi3L/+Gp9SJvzFEe1SNDi2UdlKHJRfmhWLw
	 hzpU1dDy/wf0WEv7syVPer9vx63rumcSIIClOBdVeb0c9ym8VoUGy3nP9213byTNdt8MZ
	 JrzsrezNaYbpnTEyE4PqRnPbSyo3JSZInc2Ie2JgkVKsILTXgxDOCDVuzTYtaJoYIn1Xk
	 fCdL77a+XUymuelbh8UjML3fTxfYNEQicP4kj4qZ0lJLzn1q7ZBSA3bVRmsh2rWA3og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nma8tWi6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C640606A326
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nma8tWi6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84D1E1F01566;
	Tue, 15 Dec 2026 18:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358795;
	bh=KOTNbBBb4mUQDRgi4kJ/cTJj6+6ZUp9EMTeTDJ1zgl0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nma8tWi6xYklhSqYXOk5EGJOpiusqpGXFvMDblHb8yhblfC9nX2j6Z7CG7LrkTtfm
	 ORB2E6MeDTHzdbr7qxkrnWavebVtgWlduppZjUnKUTAlWZMjbFrEWVHzm5/Fq6qjrh
	 yZNBsegj9qcabyVCRcFBi++mrD64vAgHiHtze2CTBqQssQ2kkxORkTRfuo9no3xa8/
	 c+Jp0LganIXWMuf5lLWdHPE5dpQnq/aOfvUKS0wcKKHqwVyIwusuvxnTSokXjx7Vr4
	 TvitmXjxEBcHZxb0CW0y2o/ReWhROheXLdBYHmI0QuaOUWTkEzPSDD/OBS9to3EDPK
	 /7Xlu7zfDKrxQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhao Li <enderaoelyther@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/3] Bluetooth: hci_serdev: serialize flush with transmit work
Date: Tue, 15 Dec 2026 13:19:51 -0500
Message-ID: <20261215181944.1326780-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215181944.1326780-1-sashal@kernel.org>
References: <2026121534-snitch-landline-110b@gregkh>
 <20261215181944.1326780-1-sashal@kernel.org>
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

From: Zhao Li <enderaoelyther@gmail.com>

[ Upstream commit ee43bade37c4578b52a76cf0cdb199d3c0019506 ]

hci_uart_flush() runs on HCI close and reset and frees hu->tx_skb while
write_work may still be sending the same partial frame. The worker can
then resume with a freed skb, or both paths can free the frame.

The tty flush has stopped write_work before freeing the partial frame
since commit 1b0d946d6f08 ("Bluetooth: hci_uart: clear HCI_UART_SENDING
when write_work is canceled"). Do the same in the serdev flush: disable
and drain write_work before releasing the frame, and hold
HCI_UART_SENDING meanwhile so that hci_uart_tx_wakeup() only records
HCI_UART_TX_WAKEUP. Then re-enable the work, release SENDING and replay
a wakeup that arrived in between.

AI assistance was used.

Fixes: 82f5169bf3d3 ("Bluetooth: hci_uart: add serdev driver support library")
Cc: stable@vger.kernel.org # needs adjustments for <= 7.4
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Stable-dep-of: 62fd917f6d2d ("Bluetooth: hci_serdev: stop write_work before closing the port")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/bluetooth/hci_serdev.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/bluetooth/hci_serdev.c b/drivers/bluetooth/hci_serdev.c
index d2c48df341996..194f11251cc5e 100644
--- a/drivers/bluetooth/hci_serdev.c
+++ b/drivers/bluetooth/hci_serdev.c
@@ -97,17 +97,26 @@ static int hci_uart_flush(struct hci_dev *hdev)
 
 	BT_DBG("hdev %p serdev %p", hdev, hu->serdev);
 
+	/* Stop write_work and hold SENDING so wakeups only set TX_WAKEUP. */
+	disable_work_sync(&hu->write_work);
+	set_bit(HCI_UART_SENDING, &hu->tx_state);
+
 	if (hu->tx_skb) {
 		kfree_skb(hu->tx_skb); hu->tx_skb = NULL;
 	}
 
-	if (!test_bit(HCI_UART_PROTO_READY, &hu->flags))
-		return 0;
+	if (test_bit(HCI_UART_PROTO_READY, &hu->flags)) {
+		/* Flush any pending characters in the driver and discipline. */
+		serdev_device_write_flush(hu->serdev);
 
-	/* Flush any pending characters in the driver and discipline. */
-	serdev_device_write_flush(hu->serdev);
+		hu->proto->flush(hu);
+	}
 
-	hu->proto->flush(hu);
+	/* Resume TX and replay a wakeup recorded while it was stopped. */
+	enable_work(&hu->write_work);
+	clear_bit(HCI_UART_SENDING, &hu->tx_state);
+	if (test_bit(HCI_UART_TX_WAKEUP, &hu->tx_state))
+		hci_uart_tx_wakeup(hu);
 
 	return 0;
 }
-- 
2.53.0


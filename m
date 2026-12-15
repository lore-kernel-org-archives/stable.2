Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359054;
	b=HUbvHf9jyWUWbAAJN1zExtzXjE8DDjNOVlMSqlqws12hMu1roIXWPDzOue7ukTCXHW+/
	 tzXgtpzCR1Vu4A3rHGAxxzGDe56cOXoVTf7RZqb1j92WxabG48NGkjgd2iNnu2iQCMjDp
	 YBpSyXXPZfxL1EgVL8I+GNetAxIMOg0jfgh9A1AhM2NSpZW6cuBZCSQmTNoZtAiSI9Eik
	 sId1Teq5o9VgMVUQ/ICdbgNH1zD5KwmwsDXU4bK9XonFlfh3mh8m1750BHPuLooEmd1Vd
	 3JipnJ/UN8qdgwK3xjNZxmTFQZVq1YweipoxSkf3CDKQxdAhb++uNT/4oRNm7I8d01w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359054;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=E89cxMLDXiLXhnFTQ5TznG+hevkESlYxmLA1HIgYaWI=;
	b=VbsEDPOovzcXl8ifIfih70aSQUtDMEToU4LuAfWXljZhHleORNa1AmHHWikElebPWlyV
	 bO6+BXlgToUZZdsgBcpeP5Vmy/0liMI7PFgFk3pZAgIYBY3OZ7uzCydfrFjbgItcPKldP
	 ZO/FKjhR6faTqtSZfMjYfDEx1fbJLSWJHwSwi9orfm4edo3ryJ6aqt0zvX1opgAQP9tRe
	 07tsjisdMBa8GXX7do8yZloavBFg1va9z2+fPbaFPc+qZOeO+ID+xr3Vugz1bi+TIWy1o
	 +JcoVziMgDccgRdQM0wDVE5DLVXcWY7OL0IHY65dKepY6JRHBds+mqdQXsKEWWpDKBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B7Gujv/C";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C087F606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7Gujv/C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DC981F00936;
	Tue, 15 Dec 2026 18:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359054;
	bh=E89cxMLDXiLXhnFTQ5TznG+hevkESlYxmLA1HIgYaWI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B7Gujv/CohDL7LC5QqVJIzma3xDNcANAoisAccK/lcXSxNF0Jc9FV+o3Dvkipezmm
	 6PxsDZUGfI2+68FZUYz9evVmFMWJmMq2H3Jga9wqpFG+dJXyPBvLq46XI4p2VjEmyf
	 HFAq6Yah7p+Te0RokFkVEMDzlN2TqtuED7Jg/v0hNmO+3aeukihhprybXMAehWXr+X
	 ubPBRAaVck1djxYeGGdL59RKmyAQJMCadrRMkmi2Fo4rOH/rn+LKccMTwLlm6m18B0
	 1afzH7Ijbf6rcTBsvBTBc9lv5/Tr3lhFRT+nKBDvI1P3mwmQcyc1A5jJY2rHBriODu
	 47Kj0KC5S+ddA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhao Li <enderaoelyther@gmail.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 3/3] Bluetooth: hci_serdev: stop write_work before closing the port
Date: Tue, 15 Dec 2026 13:24:11 -0500
Message-ID: <20261215182401.1344582-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215182401.1344582-1-sashal@kernel.org>
References: <2026121535-tried-overtone-02d4@gregkh>
 <20261215182401.1344582-1-sashal@kernel.org>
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

[ Upstream commit 62fd917f6d2df1a399a453138c2b7cbd563f8f95 ]

With HCI_QUIRK_NON_PERSISTENT_SETUP, hci_uart_close() closes the serdev
port without keeping write_work off. The hci_uart_flush() call right
before closing re-enables write_work and may replay a recorded wakeup,
and hci_uart_tx_wakeup() queues it from any caller that passed the
HCI_UART_PROTO_READY test, such as the serdev write_wakeup callback.
write_work can then call ttyport_write_buf() while ttyport_close()
releases the tty, so it writes through a released tty.

Move the flush into __hci_uart_flush() with a resume_tx argument.
hci_uart_close() passes false when it is about to close the port, so
write_work stays disabled and HCI_UART_SENDING stays set after the
flush. It then clears HCI_UART_PROTO_READY under percpu_down_write(),
which waits for any hci_uart_tx_wakeup() already past its
HCI_UART_PROTO_READY test, and closes the port. Only then does it clear
HCI_UART_TX_WAKEUP, re-enable write_work and clear HCI_UART_SENDING: the
next open reuses hu and does not reset tx_state, and a stale SENDING
would stop every later wakeup from queuing write_work.

Found by code review. Compile-tested with W=1.

Fixes: de8892df72be ("Bluetooth: hci_serdev: Close UART port if NON_PERSISTENT_SETUP is set")
Suggested-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/bluetooth/hci_serdev.c | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/drivers/bluetooth/hci_serdev.c b/drivers/bluetooth/hci_serdev.c
index 194f11251cc5e..9f038ab65a73d 100644
--- a/drivers/bluetooth/hci_serdev.c
+++ b/drivers/bluetooth/hci_serdev.c
@@ -91,7 +91,7 @@ static void hci_uart_write_work(struct work_struct *work)
 /* ------- Interface to HCI layer ------ */
 
 /* Reset device */
-static int hci_uart_flush(struct hci_dev *hdev)
+static void __hci_uart_flush(struct hci_dev *hdev, bool resume_tx)
 {
 	struct hci_uart *hu  = hci_get_drvdata(hdev);
 
@@ -112,11 +112,19 @@ static int hci_uart_flush(struct hci_dev *hdev)
 		hu->proto->flush(hu);
 	}
 
+	if (!resume_tx)
+		return;
+
 	/* Resume TX and replay a wakeup recorded while it was stopped. */
 	enable_work(&hu->write_work);
 	clear_bit(HCI_UART_SENDING, &hu->tx_state);
 	if (test_bit(HCI_UART_TX_WAKEUP, &hu->tx_state))
 		hci_uart_tx_wakeup(hu);
+}
+
+static int hci_uart_flush(struct hci_dev *hdev)
+{
+	__hci_uart_flush(hdev, true);
 
 	return 0;
 }
@@ -150,22 +158,34 @@ static int hci_uart_open(struct hci_dev *hdev)
 static int hci_uart_close(struct hci_dev *hdev)
 {
 	struct hci_uart *hu = hci_get_drvdata(hdev);
+	bool close_port;
 
 	BT_DBG("hdev %p", hdev);
 
 	if (!test_bit(HCI_UART_PROTO_READY, &hu->flags))
 		return 0;
 
-	hci_uart_flush(hdev);
+	close_port = hci_test_quirk(hdev, HCI_QUIRK_NON_PERSISTENT_SETUP);
+
+	/* Keep write_work disabled until the port is closed. */
+	__hci_uart_flush(hdev, !close_port);
 	hdev->flush = NULL;
 
 	/* When QUIRK HCI_QUIRK_NON_PERSISTENT_SETUP is set by driver,
 	 * BT SOC is completely powered OFF during BT OFF, holding port
 	 * open may drain the battery.
 	 */
-	if (hci_test_quirk(hdev, HCI_QUIRK_NON_PERSISTENT_SETUP)) {
+	if (close_port) {
+		/* Drain wakeups that passed the PROTO_READY test. */
+		percpu_down_write(&hu->proto_lock);
 		clear_bit(HCI_UART_PROTO_READY, &hu->flags);
+		percpu_up_write(&hu->proto_lock);
+
 		serdev_device_close(hu->serdev);
+
+		clear_bit(HCI_UART_TX_WAKEUP, &hu->tx_state);
+		enable_work(&hu->write_work);
+		clear_bit(HCI_UART_SENDING, &hu->tx_state);
 	}
 
 	return 0;
-- 
2.53.0


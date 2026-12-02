Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220962;
	b=QQmUamnqRrByY6D4jHmpYRCZKbRCdjBTGctNEI9G9v6FZZU14FQJIyGYHetgVfPk7ZJK
	 B0pLq7BFweQsjRf3nOLAgiG/rMK1EnXk21uquGbYLMB4MCG9q7BnwfR7OMDRUBsjxqrD/
	 3FKrxRaolVzKrAWMNqUmCGv22Sjxv4Vfxy5TxuVB4hfRu5e+aC0Jr33inCbBD9xzkbIDR
	 kDHPrQYp5ZP+Y8yz/zXbVi6W9FeXxyX53KKjcVfgbaFY+8yaO6cCo3XbwWF+rMWkJsY/R
	 4mvfU+k8f4rhrY7TO9uL1oQlrnPeQmpHHZLFdEeeOhqZG/vXuGod7mIh+Em0Pv1oW4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220962;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0qOedcihmby4pl6wY/Xp8VOSPkZDsndY5I5aN2CQkak=;
	b=gNF6MLCVWqf2YtcScI4vU9AS1n4G19ShnnhxD6GhV61ya2/hRUxYRRHssWtwLfZyabct
	 VbQ2vRapeUGZAg39Vk6Ifg+elfpdUi+XtDsnvXRrZnnquv8xXDjnp0XyboiV/ERfkiVDt
	 2tdpUgzUobM9VPrgWzoZ7451KdLIpjK6S84dvTpu62nZvmOk7KspXDguf96FpY+bh8WmM
	 eP/WIsWbCiCWNBSlioo7Wb1Q79264Ha8BEqIBjm3eCNYDUDkAwoPNK+6pZYoWh/2YoGRW
	 b3Xr6aORDOnRevp+Zwpry4OKmeK450WvjCWSShIxxaF+55flMPKTl3KZN5aVCjdwvtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bZk9kQl5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83AAD606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bZk9kQl5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65E4B1F000C1;
	Wed,  2 Dec 2026 14:16:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796220962;
	bh=0qOedcihmby4pl6wY/Xp8VOSPkZDsndY5I5aN2CQkak=;
	h=Subject:To:Cc:From:Date;
	b=bZk9kQl5FUfReTgB/SS3LKd8C9H39sGRRSG8v2sEoY4WU3+Y8fI1PHen4It4Vc1Qh
	 tqoHJOu0hFOoWnSQi4HDbVbts3P2PRZtker/7meLrJFOy4RD00/U16vs4nvRNDEKXv
	 qVhtuwdMB8GVGcuGrgcm4saD2ZaP7RWSwgbXK+J4=
Subject: FAILED: patch "[PATCH] Bluetooth: hci_serdev: serialize flush with transmit work" failed to apply to 7.3-stable tree
To: enderaoelyther@gmail.com,luiz.von.dentz@intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 13:59:02 +0100
Message-ID: <2026120202-underpaid-reproach-ab06@gregkh>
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


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x ee43bade37c4578b52a76cf0cdb199d3c0019506
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120202-underpaid-reproach-ab06@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From ee43bade37c4578b52a76cf0cdb199d3c0019506 Mon Sep 17 00:00:00 2001
From: Zhao Li <enderaoelyther@gmail.com>
Date: Mon, 16 Nov 2026 16:05:38 +0800
Subject: [PATCH] Bluetooth: hci_serdev: serialize flush with transmit work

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

diff --git a/drivers/bluetooth/hci_serdev.c b/drivers/bluetooth/hci_serdev.c
index d2c48df34199..194f11251cc5 100644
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


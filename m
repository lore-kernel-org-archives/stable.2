Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220972;
	b=mK4pE/WswPRHkpj0vBXK1KeP6DWnLJ8R/Cy2tAceNphBWGrYRE8nF4sKWCtlyz7fCLBk
	 951/6kPzZ4sca/6JrJId39cstKmlOfGQaPMCNToiI+CZEH4oFLyZZnTNk96QNZIK9hPfw
	 aNsIqQ2pEUh+a/qR+RzexxDTSXwVlgt/rrecYd/xEV+iHtvrUo6jbbOJSxLh3lPvrzUbc
	 PvcxwI6OkWvXJywXYoyclwa4f4PKsNwp8DWEbuEUAeruVuu9Z51WPz2/yS4zh0emCkkxM
	 qk+mZUxOeEpLw3JNURUTxUHPv1UhzdZ5nKa29beXspQ/pv3O7NwT6sk8H+U+Txn+UYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220972;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dn6uXAOa910ksgco08ktv5D4NDpGrhoR0Tkd+zDwR/s=;
	b=tr5P5WZFSW5A8FgyGGM5KFO5O/5KOf31cGBbUBEXwqGepZJbrD5lJ4dtFnK535mVtZ4x
	 8Xnb/1gRh42hFENLLaaFK9eIVWBOxhI5QnX3LmBR9kEZ7roptQ5MG0TWkvCgu3tlo3gpo
	 sSCRDaHM9HcLyJWVjgsN9Xg15Itahtxl5XA6N62Jod0Fn6J/nQZCW1wkaMB/XT2ILDmh4
	 yf+2It23sRDHPPVM1P4CjavnIp3eJ/pkDZ875UOHqOSEHI285VrSdO1phg/pzKmeUW1OV
	 Wrkg2HMdNEgqDWic1DpHfcSpsdFFBDcxR+G8F0DRRMTBjkv0n+Vp4wRo9pkHax0X5vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XjAIym5u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBC2606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XjAIym5u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F17CE1F000C1;
	Wed,  2 Dec 2026 14:16:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796220972;
	bh=dn6uXAOa910ksgco08ktv5D4NDpGrhoR0Tkd+zDwR/s=;
	h=Subject:To:Cc:From:Date;
	b=XjAIym5uYWiyhxZErifQ/+OXdRfG0PfyFWVy3pvAfjZ93x8064+zsNRT5jklSr1RJ
	 L1W+nS8MKB3xjSxpZwqMlDlbMqCODTlRCMMk3l7rOuQkCV8egDhcPjaTDynQ1PYdFE
	 5RrjxI4C2+hfHwysjm+AKy0R7c6mL+YjFhG5779s=
Subject: FAILED: patch "[PATCH] Bluetooth: hci_serdev: serialize flush with transmit work" failed to apply to 6.12-stable tree
To: enderaoelyther@gmail.com,luiz.von.dentz@intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 13:59:04 +0100
Message-ID: <2026120203-unsuited-simmering-7e39@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x ee43bade37c4578b52a76cf0cdb199d3c0019506
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120203-unsuited-simmering-7e39@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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


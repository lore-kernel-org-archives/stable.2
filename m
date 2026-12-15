Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359053;
	b=OpkefCExaKLW342vI0tKm6dgGPGCMBUL96gYH+xUWC/19zajLseWYQbZfjcFMDCn9Bs4
	 OsJw7MnqTXQq5uOKmNV6xvDkqeadC2D/9TCH2LXy2XcV3Ns0Grtp0w3XybGzJ+5vFALGF
	 lborZqOVLwlp75SEMxSKq7BuOjnAR4IM4QoT/PUtFJb6cUHRbXMYogL3LkyRV5I/HzPah
	 v5j7anCQOxouFwD1Rk9EMW3BOoczbHiR7uMQ8q5COoBi6dLho1hdTdxLiH934I8BAm83i
	 wRl1xCPBauz7sEh2CHDPPSnJ6M8fvETAI+rlIbhF0ju9bhFvvJpgrWna5q16Ky29oWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359053;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uxLsRRgG0QXxAtsJHgSzzqagp2RqtAeBGqNTgL8xDtA=;
	b=bdYI54yZxmm+MHcrWsY4kfeIzQOXDZInMBAEGoisy9jBkJoB/fQNhFT9kQuVk/u5KUS4
	 PvOBSSeDrzo8Z2Qn8qWbdV+gEPLGm9b5W4drEuP97CDe9eKVQjGnBOwfH+PKy5S08OpWu
	 kMZWK42l7fSAFLkvwOTbHBfj4R+/eRdwa0XjmlHIfHyr7MesRuTuUaoW+JVSn9QGzmmyl
	 6COWPpBL+GgyZFiWDgEAli7R4M5QEAUmSqtv5MYgKwfwEgxDDsBY8QzolQQtUsL0WgURg
	 BqfqAuuFhcsHWd7zYSEo+zznQ1ZBrAMbq9OeFXh9WkLEtP0ecs9G6dZAzAucPAfa7Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+4Pi7nk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70123606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+4Pi7nk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A6CD1F00936;
	Tue, 15 Dec 2026 18:24:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359053;
	bh=uxLsRRgG0QXxAtsJHgSzzqagp2RqtAeBGqNTgL8xDtA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c+4Pi7nkDDtlsYP4CIUgyuxqNUhVYUW2w+Z1kURWsaxISxL4OLJIjWD5HJ+j3JKSl
	 PzGo7rJDFaZpmmwNYlzlB7qB/bo94FoMvHKHRwuRu15WebcI0O8wAiAMH9dCHVrXFv
	 t80l0r6+CIxW0T8Z0EaTlCqiQaKs6VHXIytaw3k3dNU4MXMbU733p5VCqO1m4twoBr
	 sp1gMkTMQSDbPeDdkkF+cWqgdJtDzlg+Nh7p920Re0vNxavBUzQg+Zeh6OGSGeTbB9
	 Z0zZ3BYI/4jKQESf9Hsx1fHjN42rjGcIDDY/gtMh0t5KbO+/sLyUvYq6ZSFx43auF0
	 B6v8ul7uwgqDQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Shuai Zhang <shuai.zhang@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/3] Bluetooth: hci_qca: Don't use the serdev port after a failed reopen
Date: Tue, 15 Dec 2026 13:24:09 -0500
Message-ID: <20261215182401.1344582-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121535-tried-overtone-02d4@gregkh>
References: <2026121535-tried-overtone-02d4@gregkh>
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

From: Shuai Zhang <shuai.zhang@oss.qualcomm.com>

[ Upstream commit 45e28b01e4d06282d03f08888f09722709d4b552 ]

If serdev_device_open() fails in qca_port_reopen(), qca_regulator_init()
or the qca_setup() retry path, the port is left closed but
HCI_UART_PROTO_READY stays set. The error reaches qca_setup(), whose
retry loop calls serdev_device_close() again, and hci_uart_close() or
hci_uart_unregister_device() close it once more later. The HCI core
also calls hci_uart_flush() from hci_dev_close_sync() before
hdev->close(), which writes to the closed port.

serdev_device_close() and serdev_device_write_flush() have no "not open"
check. ttyport_open() clears serport->tty when it fails, so both end up
passing NULL to the tty layer, and the runtime PM usage count is dropped
once too often.

Keep HCI_UART_PROTO_READY in sync with the port state in hci_qca: clear
it when the port is closed, set it only after a successful open, and
only call serdev_device_close() when it was set. hci_uart_open() already
treats the flag as "port is open" and reopens the port when it is
clear, so the next power on recovers. Make hci_uart_flush() skip the
port flush when the flag is clear, as it already does for the proto
flush.

Signed-off-by: Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Stable-dep-of: 62fd917f6d2d ("Bluetooth: hci_serdev: stop write_work before closing the port")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/bluetooth/hci_qca.c    | 33 +++++++++++++++++++++++++++------
 drivers/bluetooth/hci_serdev.c |  6 ++++--
 2 files changed, 31 insertions(+), 8 deletions(-)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index d977d995c0a1c..5116dfaace04d 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -1749,6 +1749,27 @@ static bool qca_wakeup(struct hci_dev *hdev)
 	return wakeup;
 }
 
+static void qca_port_close(struct hci_uart *hu)
+{
+	/* HCI_UART_PROTO_READY tracks whether the port is open, so a port
+	 * left closed by a failed qca_port_open() is not closed again by
+	 * hci_uart_close() or hci_uart_unregister_device().
+	 */
+	if (test_and_clear_bit(HCI_UART_PROTO_READY, &hu->flags))
+		serdev_device_close(hu->serdev);
+}
+
+static int qca_port_open(struct hci_uart *hu)
+{
+	int ret;
+
+	ret = serdev_device_open(hu->serdev);
+	if (!ret)
+		set_bit(HCI_UART_PROTO_READY, &hu->flags);
+
+	return ret;
+}
+
 static int qca_port_reopen(struct hci_uart *hu)
 {
 	int ret;
@@ -1758,8 +1779,8 @@ static int qca_port_reopen(struct hci_uart *hu)
 	 * Without this, we will have RTS and CTS synchronization
 	 * issues.
 	 */
-	serdev_device_close(hu->serdev);
-	ret = serdev_device_open(hu->serdev);
+	qca_port_close(hu);
+	ret = qca_port_open(hu);
 	if (ret) {
 		bt_dev_err(hu->hdev, "failed to open port");
 		return ret;
@@ -1783,12 +1804,12 @@ static int qca_regulator_init(struct hci_uart *hu)
 	qcadev = serdev_device_get_drvdata(hu->serdev);
 
 	if (!qcadev->bt_power->vregs_on) {
-		serdev_device_close(hu->serdev);
+		qca_port_close(hu);
 		ret = qca_regulator_enable(qcadev);
 		if (ret)
 			return ret;
 
-		ret = serdev_device_open(hu->serdev);
+		ret = qca_port_open(hu);
 		if (ret) {
 			bt_dev_err(hu->hdev, "failed to open port");
 			return ret;
@@ -2064,8 +2085,8 @@ static int qca_setup(struct hci_uart *hu)
 		if (retries < MAX_INIT_RETRIES) {
 			bt_dev_warn(hdev, "Retry BT power ON:%d", retries);
 			if (hu->serdev) {
-				serdev_device_close(hu->serdev);
-				ret = serdev_device_open(hu->serdev);
+				qca_port_close(hu);
+				ret = qca_port_open(hu);
 				if (ret) {
 					bt_dev_err(hdev, "failed to open port");
 					return ret;
diff --git a/drivers/bluetooth/hci_serdev.c b/drivers/bluetooth/hci_serdev.c
index 48ba017e219bc..d2c48df341996 100644
--- a/drivers/bluetooth/hci_serdev.c
+++ b/drivers/bluetooth/hci_serdev.c
@@ -101,11 +101,13 @@ static int hci_uart_flush(struct hci_dev *hdev)
 		kfree_skb(hu->tx_skb); hu->tx_skb = NULL;
 	}
 
+	if (!test_bit(HCI_UART_PROTO_READY, &hu->flags))
+		return 0;
+
 	/* Flush any pending characters in the driver and discipline. */
 	serdev_device_write_flush(hu->serdev);
 
-	if (test_bit(HCI_UART_PROTO_READY, &hu->flags))
-		hu->proto->flush(hu);
+	hu->proto->flush(hu);
 
 	return 0;
 }
-- 
2.53.0


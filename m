Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358794;
	b=XVEuC1QNsHVobbwMzoTGLSw5XZj4VXKxd8wzqu6qMwBEyewophFEvWuVEHH3Z12GCGWp
	 NHfSCBLsGIdWC+3/de3knl61lEBB9rlB0Gf6j1dITJ2mbtAk+RbdBVQDuGO82lYUjB6L1
	 dfBH65a8zynZcldvDmZ0GzvPQWVKnqyRRmcg2NHCQhiaZW3tV1f/rEMRWKmabEsSKg1JK
	 qGt5stg6WS3we7gJlELM+LJZoMttDvlhZ19mOjBabF32kGmt0WxKC9IqIbTXgsQtELswM
	 avjiKcV+wPbFdwEAd8/+M/YMwoG+DXqNpQnnNQHpm588qBztfcE6CEbJREFWGxpC35g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358794;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OAFGZ9xwkYPdBCqYudItrDQvw7OwkMncGgjLBgO6wsE=;
	b=EsvpYP0VlZn1lxFBoU8Zif7PllkwEQ8dxPpV2lmz+m8RQyu5A912YpWxHYrniNBHfz9a
	 mgS8g9W/0Gw2Wu3wiEuPV06kqDxi4V2XPhXh66+VTbXZXNvnz98U2TddgwAV6wvuwKGel
	 JJmGWwh9kkBxx5MiVbayAxPTyENV2zTEX7rDBkoq+9ScjM4GnP7izJOraxsHWJ1HnjYrY
	 m3GRvUA+EC3N4Wf6qkR15Ss5a9uB4uyCWOERbJUdrbDD8x9pp3FuO70Oppc+0ZRbaf9qt
	 a2cTqgVGV/6MLtxSO4G3xFQL/7lBlhKSII6xG52luM3OHsdYw6XID8G/F4SNtfB6Fhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mquCcrjZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E18606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mquCcrjZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A70671F01564;
	Tue, 15 Dec 2026 18:19:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358794;
	bh=OAFGZ9xwkYPdBCqYudItrDQvw7OwkMncGgjLBgO6wsE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mquCcrjZe9d2hzgj/0A1+XoBaZhpEGLtFNAPw9QpcRDJuRE3wdGg153rF0x9JXQaR
	 /tiuIa1ip6F7LiVy3lR/KMWTaqJehHl8xFk0AmPyipT1JaWoFN9IARnxn+aH9syRpW
	 mYnUNsxq5qsfmci/QZiEXdDdzi4ZlQdtkXgbpzGcllxpAvDAM527tU4q9Sm+xZgdfs
	 QzNfFKzJuOPK+1IsSPMiSrHAGxlf/T7W8QrDLr0Xfb8i/0C7qf+Vav+a78rMl8SOmQ
	 9Wj1WvWS+vtJFU0KDLuewWu+1qYH59zhrPHKPuldIkg9E5ghn3+/8JuQ8zhVHkzPIj
	 suZWwYnj6LS4A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Shuai Zhang <shuai.zhang@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/3] Bluetooth: hci_qca: Don't use the serdev port after a failed reopen
Date: Tue, 15 Dec 2026 13:19:50 -0500
Message-ID: <20261215181944.1326780-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121534-snitch-landline-110b@gregkh>
References: <2026121534-snitch-landline-110b@gregkh>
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
index dfaf4861f4983..fda05b0403b0c 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -1751,6 +1751,27 @@ static bool qca_wakeup(struct hci_dev *hdev)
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
@@ -1760,8 +1781,8 @@ static int qca_port_reopen(struct hci_uart *hu)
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
@@ -1785,12 +1806,12 @@ static int qca_regulator_init(struct hci_uart *hu)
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
@@ -2066,8 +2087,8 @@ static int qca_setup(struct hci_uart *hu)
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236977;
	b=AdTSDIUWfWCCISVMgPa/6tbKEZi3au5MIjmhs4DeL3n1st/QPvf6I/O3Oqg8+1sDJ4qq
	 /AOiROtHx0jZNWpwuQPhyOkYfJElBHZRpNf5H4YrB0Cb+5a6rQj9ZREtzs4wBpY0DC9je
	 gNzsQE0VFY7vmZppr3Rk3D0cVYSX1Z0Tzt9Hh7ocoCseh7eKSYFYH9RJ1ttiyc3biGwS3
	 0CeW9m6vv6Q3PyW1sqwKxwdZYxLEqiesOSWvXoMZx2oH544L96ct8TXJAl8o72r6MkEXy
	 tvnR6A81twyS3R1ZzIQ7BfMyVgrgdMqZKfe/Rz1dWqBNovS/XCC+66R+1BXh/73HX9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236977;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=GsXQTKcLt2scQRJQWu782mCo0ngABcvm3Zx2FBjsO28=;
	b=PvOmD0WDrlBOIZMzTrxIuqcTBFw3yjA6MrMNQXVGa2+OVXYOg2aRaz6iL0+Mmz5GeqSG
	 sXB4/N7pSbmheZw4k0aU734u2l5HeAHIsP0DPHMNdnBd/T6lcHJyMKob/Wgwh5JyOagJ3
	 EpZGFc+SieoqbFszpJQ1OHwMlEQ4cc7uexuV3pNI5jExt81J3k/T+Rx1S5AnBdwubg2pH
	 2nYa9XuJQn9A8Ea5wL2+amTnndR7FTlnCaMTfzg7TcatXw1Pj6P31f8E+ayIDsnbT+qC/
	 ro0Fda/IYwSm8Uo2V80d3HjIdoPd2b7QOKluuAsq13uBNODtfRdtUwoiYj2WnQYgkAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=aCmr6L7r;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B2860A2601;
	Mon, 14 Dec 2026 08:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33B2860A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=aCmr6L7r
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d3880e3;
	Mon, 14 Dec 2026 16:29:33 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] qede: publish ptp only after its state is initialized
Date: Mon, 14 Dec 2026 16:29:32 +0800
Message-ID: <20261214082932.2497450-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa273abdea903a1kunma7d230ae1902bb
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTE9JVhoZGR0fHRgeShofSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=aCmr6L7rh7ZrXXzlZrOkdX+bNkYBGocvac8h7GM1k/HTO8KH3K9o8Gmy0YfXHTYqoYPYHcku2z8JaNLuoS8ufazxhn/oLzFVE32QMcUQo87/WPjyjeGAmGXRPik4AC7qYy0yMT7bhUewetlarYW/G/BGK0Nt54cRKVKbRfdxd4U=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=GsXQTKcLt2scQRJQWu782mCo0ngABcvm3Zx2FBjsO28=;
	h=date:mime-version:subject:message-id:from;

qede_ptp_enable() assigns edev->ptp before qede_ptp_init()
initializes the spinlock and the TX-timestamp work, and __qede_probe()
calls it after register_netdev().  A timestamp ioctl or a timestamping
transmit in that window passes the NULL check and either takes the
zeroed lock or schedules the zeroed work, which invokes a NULL
function pointer.

Split clock registration from qede_ptp_enable().  Initialize the PTP
state and publish edev->ptp before register_netdev(), then register
the clock after the netdevice name is finalized.  Disable PTP again
when register_netdev() fails.

Found by code inspection.

Fixes: 035744975aec ("qede: Add support for PTP resource locking.")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Compile-tested (default and W=1) with the patch on v7.3
(c03c1a14507d) using an out-of-tree qed/qede build; no new warnings.
The patch applies to v7.4-rc6 (292ac9b693fa) and to the master
snapshot b3b75d4f18c4.  Runtime testing was not possible: the probe
stops in qed_init_pci() because QEMU has no FastLinQ device, and the
driver needs the qed firmware.  checkpatch --strict is clean.

 drivers/net/ethernet/qlogic/qede/qede_main.c |  8 ++++-
 drivers/net/ethernet/qlogic/qede/qede_ptp.c  | 39 ++++++++++----------
 drivers/net/ethernet/qlogic/qede/qede_ptp.h  |  1 +
 3 files changed, 26 insertions(+), 22 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/qede/qede_main.c b/drivers/net/ethernet/qlogic/qede/qede_main.c
index 7ed17faced54..0e7ffc4db8d7 100644
--- a/drivers/net/ethernet/qlogic/qede/qede_main.c
+++ b/drivers/net/ethernet/qlogic/qede/qede_main.c
@@ -1272,6 +1272,10 @@ static int __qede_probe(struct pci_dev *pdev, u32 dp_module, u8 dp_level,
 	if (rc)
 		goto err3;
 
+	/* PTP not supported on VFs */
+	if (!is_vf)
+		qede_ptp_enable(edev);
+
 	if (mode != QEDE_PROBE_RECOVERY) {
 		/* Prepare the lock prior to the registration of the netdev,
 		 * as once it's registered we might reach flows requiring it
@@ -1291,9 +1295,8 @@ static int __qede_probe(struct pci_dev *pdev, u32 dp_module, u8 dp_level,
 
 	edev->ops->common->set_name(cdev, edev->ndev->name);
 
-	/* PTP not supported on VFs */
 	if (!is_vf)
-		qede_ptp_enable(edev);
+		qede_ptp_register_clock(edev);
 
 	edev->ops->register_ops(cdev, &qede_ll_ops, edev);
 
@@ -1313,6 +1316,7 @@ static int __qede_probe(struct pci_dev *pdev, u32 dp_module, u8 dp_level,
 	return 0;
 
 err4:
+	qede_ptp_disable(edev);
 	qede_rdma_dev_remove(edev, (mode == QEDE_PROBE_RECOVERY));
 err3:
 	if (mode != QEDE_PROBE_RECOVERY)
diff --git a/drivers/net/ethernet/qlogic/qede/qede_ptp.c b/drivers/net/ethernet/qlogic/qede/qede_ptp.c
index e3fe6306a85c..e7fc353da6ba 100644
--- a/drivers/net/ethernet/qlogic/qede/qede_ptp.c
+++ b/drivers/net/ethernet/qlogic/qede/qede_ptp.c
@@ -408,15 +408,10 @@ void qede_ptp_disable(struct qede_dev *edev)
 	edev->ptp = NULL;
 }
 
-static int qede_ptp_init(struct qede_dev *edev)
+static int qede_ptp_init(struct qede_dev *edev, struct qede_ptp *ptp)
 {
-	struct qede_ptp *ptp;
 	int rc;
 
-	ptp = edev->ptp;
-	if (!ptp)
-		return -EINVAL;
-
 	spin_lock_init(&ptp->lock);
 
 	/* Configure PTP in HW */
@@ -460,14 +455,28 @@ int qede_ptp_enable(struct qede_dev *edev)
 		goto err1;
 	}
 
-	edev->ptp = ptp;
-
-	rc = qede_ptp_init(edev);
+	rc = qede_ptp_init(edev, ptp);
 	if (rc)
 		goto err1;
 
+	edev->ptp = ptp;
+
 	qede_ptp_cfg_filters(edev);
 
+	return 0;
+
+err1:
+	kfree(ptp);
+	return rc;
+}
+
+void qede_ptp_register_clock(struct qede_dev *edev)
+{
+	struct qede_ptp *ptp = edev->ptp;
+
+	if (!ptp)
+		return;
+
 	/* Fill the ptp_clock_info struct and register PTP clock */
 	ptp->clock_info.owner = THIS_MODULE;
 	snprintf(ptp->clock_info.name, 16, "%s", edev->ndev->name);
@@ -485,19 +494,9 @@ int qede_ptp_enable(struct qede_dev *edev)
 	ptp->clock = ptp_clock_register(&ptp->clock_info, &edev->pdev->dev);
 	if (IS_ERR(ptp->clock)) {
 		DP_ERR(edev, "PTP clock registration failed\n");
+		ptp->clock = NULL;
 		qede_ptp_disable(edev);
-		rc = -EINVAL;
-		goto err2;
 	}
-
-	return 0;
-
-err1:
-	kfree(ptp);
-err2:
-	edev->ptp = NULL;
-
-	return rc;
 }
 
 void qede_ptp_tx_ts(struct qede_dev *edev, struct sk_buff *skb)
diff --git a/drivers/net/ethernet/qlogic/qede/qede_ptp.h b/drivers/net/ethernet/qlogic/qede/qede_ptp.h
index 88f168395812..e9a658e52578 100644
--- a/drivers/net/ethernet/qlogic/qede/qede_ptp.h
+++ b/drivers/net/ethernet/qlogic/qede/qede_ptp.h
@@ -21,6 +21,7 @@ int qede_hwtstamp_set(struct net_device *netdev,
 		      struct netlink_ext_ack *extack);
 void qede_ptp_disable(struct qede_dev *edev);
 int qede_ptp_enable(struct qede_dev *edev);
+void qede_ptp_register_clock(struct qede_dev *edev);
 int qede_ptp_get_ts_info(struct qede_dev *edev, struct kernel_ethtool_ts_info *ts);
 
 static inline void qede_ptp_record_rx_ts(struct qede_dev *edev,
-- 
2.43.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344960;
	b=yYGspsg/TvNuBbxMnqhVWqM2Jks2emDQf5KV/AUI+fS+dHbuXvq3DYyNNmfioA+npEYZ
	 A8tSPxf7RHdpaR9k/MCdpQeZwLxeKdMCn+osNvtTpv3lokOIK4VF4+M3mA5qtc/YIKU/h
	 nY8bEZTVS3DjPYHjU41s9OXud09lgwZThL7H53HvPO0IXg1AMhCiEbrngDJAW4mH/fURb
	 U70AWPPBQzGA+EPtJpQA9HIqpvsDM6znLrbzSUt8+P8iVXkSn8VcQ74aRnqM3vovE4Pve
	 2BEV7hOl3Njmq6ksIzrmM4gykPBrqbxNrITBhWIUfZsVzuHG0oAlv6T2FausRnST7tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344960;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=oN64vXqq1LR2BZSaFBlpidbXqveEoiVc5KMfcI5WuuA=;
	b=tyVf57pW2TdK6CZPaZbOLa+Y/23nvFjnT703oWdqPXMM/1j4Bl8RxqU831iggXRElL9S
	 6Iot0e1XyU3Il2GSj2pmk6dVhYFQJOwItb4TryY5LbOEpDq5NAyMd3tG2tejfI8UwwpoN
	 U9Lteq94dQ10DlyyGdih7k/LCqN5TIGic61DVrfdS3z2xZIXoWIRF6JWASVwTUsWymv0j
	 3Nn+OHjr/xFX2L9CSKL5kHaafcMQOgvXT5zqOI/ccQP+V2RYFc1KbPCcrCswDqyn0gv0k
	 R4hDUkUO/0qBPdvng6uaJTz7XZGNStdLrhlryohkKt9hCiH4U6qFs0oNkFrRorM/kuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g2H6C2FP;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EFD3606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EFD3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g2H6C2FP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797344959;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oN64vXqq1LR2BZSaFBlpidbXqveEoiVc5KMfcI5WuuA=;
	b=g2H6C2FPycLU9TFCXy/0XYWPSdnn6YiHHMsmj20bfISKnt8jaqx3HGbRnt1m4NLOJjzHO3
	bcb3X4vHDRhKtHQ1kKdTqpQlVhMs8d00dVKXA2ZcUI6+H3kjElr5xfz2AqX/Ts3upK+GJh
	Y0dBUig/xVcJdzWbN+7rUus0/FWcEYs=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-609-gUDslC5sPZexig7u21CZYQ-1; Tue,
 15 Dec 2026 14:29:14 +0000
X-MC-Unique: gUDslC5sPZexig7u21CZYQ-1
X-Mimecast-MFC-AGG-ID: gUDslC5sPZexig7u21CZYQ_1797344952
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 01A1E1945CB6;
	Tue, 15 Dec 2026 14:29:12 +0000 (UTC)
Received: from loberman-thinkpadp16gen3.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2EE64436;
	Tue, 15 Dec 2026 14:29:11 +0000 (UTC)
From: Laurence Oberman <loberman@redhat.com>
To: stable@vger.kernel.org
Cc: njavali@marvell.com,
	mkp@kernel.org,
	Sashiko <sashiko-dev@google.com>
Subject: [PATCH 6.18.y] scsi: qla2xxx: Take the port from ISP control/status
Date: Tue, 15 Dec 2026 09:29:07 -0500
Message-ID: <20261215142907.2570489-1-loberman@redhat.com>
In-Reply-To: <2026121546-emotion-facsimile-00b5@gregkh>
References: <2026121546-emotion-facsimile-00b5@gregkh>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

From: Nilesh Javali <njavali@marvell.com>

[ Upstream commit 71aad41ffe4e439baa2be47244f8f1be77e8a048 ]

Hyper-V DDA forces PCI_INTERRUPT_PIN to 0 and every function to 0, so every
port picked port 0 NVRAM; pci-hyperv clears the pin at any width.

Read physical port from passed-through ctrl_status after iospace_config:
27/28/29 use bits 15:12; 25xx and other FWI2 use bit 15. Skip the read when
ctrl_status is ISP_REG_DISCONNECT (0xffffffff). Override port_no from csr
when INTx pin is 0; vfio multi-function and ISP8031 FCoE use csr for NVRAM
while bare metal keeps the valid pin path from
set_isp_flags(). port_no_from_csrx updates port_no only; portnum stays
PCI_FUNC() from probe for QLA83xx IDC. Port csr probe logs use
0x019a/0x019b.

Cc: stable@vger.kernel.org
Fixes: 7268e509b43a ("scsi: qla2xxx: Handle INTx not connected while passing through")
Reported-by: Laurence Oberman <loberman@redhat.com>
Reported-by: Sashiko <sashiko-dev@google.com>
Signed-off-by: Nilesh Javali <njavali@marvell.com>
Tested-by: Laurence Oberman <loberman@redhat.com>
Reviewed-by: Laurence Oberman <loberman@redhat.com>
Link: https://patch.msgid.link/20261204050540.738413-1-njavali@marvell.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
[ loberman: 6.18.y has no ISP29xx support; dropped the IS_QLA29XX() check
  and the 29xx portnum hunk. ]
Signed-off-by: Laurence Oberman <loberman@redhat.com>
---
Backport notes: stable trees before 7.3 have no ISP29xx support, so the
IS_QLA29XX() check and the 29xx portnum hunk are dropped; the rest is
unchanged.

Testing: compile-tested on 6.18.y. The same change, backported to a
5.14-based RHEL kernel, was tested on an ISP2281 (28xx) on bare metal
and with Hyper-V DDA simulated (PCI_INTERRUPT_PIN and PCI_FUNC() forced
to 0): ctrl_status restores ports 0/1 and the correct WWPNs.

 drivers/scsi/qla2xxx/qla_dbg.c |  2 +-
 drivers/scsi/qla2xxx/qla_fw.h  |  5 ++-
 drivers/scsi/qla2xxx/qla_os.c  | 74 ++++++++++++++++++++++++++++++++--
 3 files changed, 76 insertions(+), 5 deletions(-)

diff --git a/drivers/scsi/qla2xxx/qla_dbg.c b/drivers/scsi/qla2xxx/qla_dbg.c
index 37a308c..a7f415d 100644
--- a/drivers/scsi/qla2xxx/qla_dbg.c
+++ b/drivers/scsi/qla2xxx/qla_dbg.c
@@ -10,7 +10,7 @@
  * ----------------------------------------------------------------------
  * |             Level            |   Last Value Used  |     Holes	|
  * ----------------------------------------------------------------------
- * | Module Init and Probe        |       0x0199       |                |
+ * | Module Init and Probe        |       0x019b       |                |
  * | Mailbox commands             |       0x1206       | 0x11a5-0x11ff	|
  * | Device Discovery             |       0x2134       | 0x2112-0x2115  |
  * |                              |                    | 0x2127-0x2128  |
diff --git a/drivers/scsi/qla2xxx/qla_fw.h b/drivers/scsi/qla2xxx/qla_fw.h
index e7ded95..cb342da 100644
--- a/drivers/scsi/qla2xxx/qla_fw.h
+++ b/drivers/scsi/qla2xxx/qla_fw.h
@@ -1173,7 +1173,10 @@ struct device_reg_24xx {
 #define CSRX_FLASH_ACCESS_ERROR	BIT_18	/* Flash/NVRAM Access Error. */
 #define CSRX_DMA_ACTIVE		BIT_17	/* DMA Active status. */
 #define CSRX_DMA_SHUTDOWN	BIT_16	/* DMA Shutdown control status. */
-#define CSRX_FUNCTION		BIT_15	/* Function number. */
+#define CSRX_FUNCTION		BIT_15	/* 24xx function 0 or 1. */
+/* Physical port 0-3 on 27xx/28xx/29xx. */
+#define CSRX_PORT_MASK		(BIT_15 | BIT_14 | BIT_13 | BIT_12)
+#define CSRX_PORT_SHIFT		12
 					/* PCI-X Bus Mode. */
 #define CSRX_PCIX_BUS_MODE_MASK	(BIT_11|BIT_10|BIT_9|BIT_8)
 #define PBM_PCI_33MHZ		(0 << 8)
diff --git a/drivers/scsi/qla2xxx/qla_os.c b/drivers/scsi/qla2xxx/qla_os.c
index d343bda..25d32fc 100644
--- a/drivers/scsi/qla2xxx/qla_os.c
+++ b/drivers/scsi/qla2xxx/qla_os.c
@@ -2648,6 +2648,68 @@ static struct isp_operations qla27xx_isp_ops = {
 	.initialize_adapter	= qla2x00_initialize_adapter,
 };
 
+/*
+ * Physical port from the ISP control/status register.
+ *
+ * The register is in the MMIO block mapped by iospace_config (BAR0 on
+ * 27xx/28xx/29xx, BAR1 on 25xx). Hyper-V does not emulate it, so it
+ * still names the port when DDA presents every function as function 0
+ * and forces PCI_INTERRUPT_PIN to 0.
+ *
+ * When PCI_INTERRUPT_PIN reads 0 (vfio, Hyper-V DDA), read the physical
+ * port: 27xx/28xx/29xx use ctrl_status[15:12] for port 0-3; the bit-15
+ * path sets port_no for 25xx and other FWI2; bits 14:12 are not a port
+ * number on 25xx. When the pin is valid, keep port_no from set_isp_flags().
+ * portnum stays PCI_FUNC() from probe for IS_QLA83XX IDC.
+ * Read this after
+ * iospace_config() and before qla24xx_reset_risc() writes
+ * ctrl_status. Do not decrement.
+ */
+static void
+qla2x00_port_no_from_csrx(struct qla_hw_data *ha)
+{
+	struct device_reg_24xx __iomem *reg;
+	u32 csr, port;
+	u8 pin = 0;
+
+	if (!IS_FWI2_CAPABLE(ha) || IS_P3P_TYPE(ha) || !ha->iobase)
+		return;
+
+	pci_read_config_byte(ha->pdev, PCI_INTERRUPT_PIN, &pin);
+	if (pin)
+		return;
+
+	reg = &ha->iobase->isp24;
+	csr = rd_reg_dword(&reg->ctrl_status);
+	if (csr == ISP_REG_DISCONNECT)
+		return;
+
+	if (IS_QLA27XX(ha) || IS_QLA28XX(ha)) {
+		port = (csr & CSRX_PORT_MASK) >> CSRX_PORT_SHIFT;
+		if (port > 3) {
+			ql_log_pci(ql_log_warn, ha->pdev, 0x019a,
+			    "port %u from ctrl_status=0x%x is out of range.\n",
+			    port, csr);
+			return;
+		}
+		ha->port_no = port;
+		ql_log_pci(ql_log_info, ha->pdev, 0x019b,
+		    "port %u ctrl_status=0x%x replaces the INTx pin.\n",
+		    port, csr);
+		return;
+	}
+
+	ha->port_no = (csr & CSRX_FUNCTION) ? 1 : 0;
+	if (IS_QLA25XX(ha))
+		ql_log_pci(ql_log_info, ha->pdev, 0x019b,
+		    "25xx port %u ctrl_status=0x%x replaces the INTx pin.\n",
+		    ha->port_no, csr);
+	else
+		ql_log_pci(ql_log_info, ha->pdev, 0x019b,
+		    "INTx pin is 0; ctrl_status=0x%x port=%u.\n",
+		    csr, ha->port_no);
+}
+
 static inline void
 qla2x00_set_isp_flags(struct qla_hw_data *ha)
 {
@@ -2819,7 +2881,13 @@ qla2x00_set_isp_flags(struct qla_hw_data *ha)
 		/* Get adapter physical port no from interrupt pin register. */
 		pci_read_config_byte(ha->pdev, PCI_INTERRUPT_PIN, &ha->port_no);
 		if (ha->port_no == 0) {
-			/* None of INT[A|B|C|D] may be virtualized by vfio */
+			/*
+			 * vfio and Hyper-V DDA clear or force the pin to 0;
+			 * PCI_FUNC() is not the physical port on quad adapters.
+			 * 25xx/27xx/28xx/29xx replace port_no from
+			 * ctrl_status in qla2x00_port_no_from_csrx() when
+			 * the INTx pin reads 0.
+			 */
 			ha->port_no = PCI_FUNC(ha->pdev->devfn);
 		} else {
 			if (IS_QLA25XX(ha) || IS_QLA2031(ha) ||
@@ -3182,7 +3250,6 @@ qla2x00_probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 		ha->mr.host_info_resend = false;
 		ha->mr.hinfo_resend_timer_tick = QLAFX00_HINFO_RESEND_INTERVAL;
 	} else if (IS_QLA27XX(ha)) {
-		ha->portnum = PCI_FUNC(ha->pdev->devfn);
 		ha->max_fibre_devices = MAX_FIBRE_DEVICES_2400;
 		ha->mbx_count = MAILBOX_REGISTER_COUNT;
 		req_length = REQUEST_ENTRY_CNT_83XX;
@@ -3199,7 +3266,6 @@ qla2x00_probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 		ha->nvram_conf_off = ~0;
 		ha->nvram_data_off = ~0;
 	} else if (IS_QLA28XX(ha)) {
-		ha->portnum = PCI_FUNC(ha->pdev->devfn);
 		ha->max_fibre_devices = MAX_FIBRE_DEVICES_2400;
 		ha->mbx_count = MAILBOX_REGISTER_COUNT;
 		req_length = REQUEST_ENTRY_CNT_83XX;
@@ -3236,6 +3302,8 @@ qla2x00_probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 	if (ret)
 		goto iospace_config_failed;
 
+	qla2x00_port_no_from_csrx(ha);
+
 	ql_log_pci(ql_log_info, pdev, 0x001d,
 	    "Found an ISP%04X irq %d iobase 0x%p.\n",
 	    pdev->device, pdev->irq, ha->iobase);
-- 
2.43.0


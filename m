Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797277831;
	b=IBpXcOdIboFSPFzxc67T+JGrsMcp0HVAw4dvzrhpJ6MfbH69FGh/qBKBU6Pe8MLPHn1p
	 PI71wXXrhYoVhxx3nA+eGGZ5wovrggZ8Vp2+EJ1yMAep+mHqVHGDZ0lNTMIjI1HG9fyJs
	 k7Q6oxnGnTT53KTDHs7AHFZeMwHpqCAoaCTT8kS0zCsz0MhcNNWuunLLJDPkdVVtVESnn
	 VcKng8aYy2zGh0gUcBz9VwLTxcfppfDXsY+DYnGTIgdk/ezLY//hef9rxLdPFD6WyCMqk
	 c2e+mWFigTVW5k20KEU0qbCQ5QmK9o9n88D/GIQuZj77HP1iKNiEDK7jzRmoE/EBIGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277831;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=QGWkgGJ4GNKMVu9P0BecJFD/kuuZ4htrjQgE/Ng4XQM=;
	b=PBYYSucT/eQSkZBok5YPMgUz8y4546lgClmi0vqVuFlswh3IrpFBv39TUXNgNdZxck7x
	 knXMYUjouoeQJijNac6f1D2TIHNspTWAC+OljYgWjviHe0QFAaRAJlYmOGXTti50tYpHC
	 dObW2LKGf3V0HKykn6HT9fC/qsq2oxCuzmmf7DPNQJYF6Q1U0+MIMVoVcPGD0+YRJiciY
	 mVutPKx5veWOILHHU6hXZI00nmWeESzhQJrqMdRXqj1j6tvSvzCPjr3TWaOiQBLfk1Htf
	 jRdbk34ZOyl08GGJiEcS1YQF2mloOgiBcTKD7UjqsZQfLPUhjSl0XQlxmo2feF1GRzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=q29tbcg4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.67
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011067.outbound.protection.outlook.com [40.107.208.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B69A0606A334;
	Mon, 14 Dec 2026 19:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B69A0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=q29tbcg4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uExZJn6X7XAMz6ykh/Vokgs9FTn8BncAW27g5wXGdenyR+MAAoOgyZzwxQWIUQflZn8rzqsA4b8DNTYVlPSGrlBW9tXJWuy6Tt0xecAPFBPpirW/4ljsvaNfvCihh9+b8j7doGYHjtcR+etdTWdQenrp19KvC7Tg8Mj6a9llyvW5IzkLbY5cBBSucvjIYdnjGp6HcMV6zyoMlMAsj8wKjElp1I2IpgtqYfFaS8FMWhT0JpfToG7vOliyYLvDmpUcNvFYhZ6cNPCYdpAFkCBCxAkAoOcClxodFAddM8KijPFII+14fJIrVyV2cEFp73kcRRydNwu7ZbV57wXBOcS3Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QGWkgGJ4GNKMVu9P0BecJFD/kuuZ4htrjQgE/Ng4XQM=;
 b=WWMBhq0+M9L/n6yo604dC9+AVttIo2GHN61dE1QdOVbq2E8GiKJYa47Xpu70uVQ4HX+w8cE044JRi4BRCuMoSJi5ytQbPJgGG7rRK+7176q3b3vuLzVN1ERSkjk7Hngs9+Wu4eU8I1Dwol4z/lm6aFQTbAzTZGsZwIxm6LIf+QjwthFrGws1oATXxbojP/2pEvJSBrsk4Zr8regKqdEqn+Vzyxfa6het9qikOagx23NdO347bWbuSBk/cRZs7vZdzigiDCdPQLOX5WmhY0oqsrWnjWrRSKft0b7a7xH3Zh4lq61Uem7jpNNL4VPiLfh3g5apS70ELxnTpvZhFJXLBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=davemloft.net smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QGWkgGJ4GNKMVu9P0BecJFD/kuuZ4htrjQgE/Ng4XQM=;
 b=q29tbcg4KNcd0npKGQmu2H5Qe4u95I8yi/2nDqtgWKsq8CmwDTsphXKoGAQxeF6y4MK7WJUXeI2wFDFw2pKM3KS15+jsXbQkT0Gzd/gye5S8vwYphxMhGPHhHvAmxok16OLq4r9ErDPSaq0y+bHy1js2GIWCs1pBtbuYFqvzN74=
Received: from BN0PR08CA0008.namprd08.prod.outlook.com (2603:10b6:408:142::30)
 by SJ0PR12MB7065.namprd12.prod.outlook.com (2603:10b6:a03:4ae::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 19:50:17 +0000
Received: from MN1PEPF000793FF.namprd05.prod.outlook.com
 (2603:10b6:408:142:cafe::8c) by BN0PR08CA0008.outlook.office365.com
 (2603:10b6:408:142::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 14
 Dec 2026 19:50:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MN1PEPF000793FF.mail.protection.outlook.com (10.167.249.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 19:50:15 +0000
Received: from [10.11.96.223] (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 13:50:10 -0600
From: "Nikhil P. Rao" <nikhil.rao@amd.com>
Date: Mon, 14 Dec 2026 19:49:31 +0000
Subject: [PATCH net v3 4/4] ionic: fix ethtool coalesce updates racing a
 reset
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261214-b4-pr60-v3-4-2dacf1c4d348@amd.com>
References: <20261214-b4-pr60-v3-0-2dacf1c4d348@amd.com>
In-Reply-To: <20261214-b4-pr60-v3-0-2dacf1c4d348@amd.com>
To: Brett Creeley <brett.creeley@amd.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Eric Joyner
	<eric.joyner@amd.com>, Abhijit Gangurde <abhijit.gangurde@amd.com>, "Allen
 Hubbe" <allen.hubbe@amd.com>, "Nikhil P. Rao" <nikhil.rao@amd.com>,
	<stable@vger.kernel.org>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FF:EE_|SJ0PR12MB7065:EE_
X-MS-Office365-Filtering-Correlation-Id: 790a0b82-7ae8-4311-ab0c-08df5a1b795b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|376014|23010399003|1800799024|5023799004|11063799006|56012099006|18002099003|22082099003|3023799007|10067099003|261021135927099003|261009223027099003|261021123027099003|261022075727099003|261022105027099003|261026140227099003|261021121427099003|261028144727099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	C1vOruC+8OsFa+TmnHH1W7lSqjosakylkuVXxEUB+z87EC4shme+JT8yKnSPk29w+rOHb68uPCoU4ZXIaujQsidNW86uVLh4T83ifX11H0pOJjKs29VA2NroW3BjQ4Fo1rgxB9EsyTZyL3F0xyYyziHRWBRCspYq8W9sNW2pPADJuTQwH2AAez1ydEP6SuuONxJmvbop9cU7lk+mw4fs8+KcMMFjFQwGpDcnEz17Ji6H0GEzbWFMhi54Il7D2hJIOu1IxUnDiPLQCw1ENT3yO010bIQ0n1aPIA5T9trRHRaqeskaEzTHnTisLPrI9SKZkcolhvLnX2elZmdRh8/Zp1tXHHLCjRe1+K0KQRkK1Kvi/uRuAbvWZEKvTUnooHR/el6hsEK5cVoEMmH6u9MV7NvfkJdRzTZIkLHoirjpXTNMyPQZxXdGKb9FMTHeHqfYbi8V7uuaJVTO1d6uv2YlKHZ6IbSiOliMYqF0j0/qoQCMyfqYAZR0gODmr/C4wfBBvK+ItrcrpFmbRHdlDgpfUgo4SIeJg79aQVAYSrEsKe+0a7AULv9R9C6EUZChJOS3pKK7rJv8LXS/1wMOhfJghwKRHCsZySZtVhEs6j0mjEyuqT+1AEECQHZZDtuwMiHiIgTbJqcI3+dVYSYxiY/K1mj3ZzDDHrR5bpFYZleP9c17e5arK6M5YDxgmePlUcO20pEx2I2+WyhUozhhxiWFmA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(376014)(23010399003)(1800799024)(5023799004)(11063799006)(56012099006)(18002099003)(22082099003)(3023799007)(10067099003)(261021135927099003)(261009223027099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	boNan1usGs0ZQm6WSPjJyuN61jrS1BCCqaLbarSKx0wtBaWTYoG9oJhYKsTYvFqQYx9TSciIlRrlV2saoGGU7o6lB6hN0Y7BMNruub/7AcL/Z1mEBOEGIvsSX82MYhikNFOiM3S6jWb5NMGmbShw469lGV8aFSFRDg9xx/LMj/A4hzeEEOgDkibOvRcEHxKp8p0O/LNlINYXtFwfV+DBhlxaSfu2oOYztbIWsRHDUpVaTtuvGefdSR78XBEO+zda6Izn5Rz+e5O+eOwX6A4mYRNoR4Rd7FeqiUC2qrL0hRWkIITKcdGpbXIfAQH19u0DoL8gmeiTp0pwhqQmsDY5wIRqYhlxeaNqt64BbTVkoftd0FRaKhBT8aOeHOSAXWNGlKPj8mqIHma6BU4zGKFG8O6QWzGp0nwrPpkYx6tX3fzQRr31e/qwA6axAeEf8F7/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 19:50:15.6136
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 790a0b82-7ae8-4311-ab0c-08df5a1b795b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN1PEPF000793FF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB7065

ionic_set_coalesce() runs under rtnl only. A PCI reset or a firmware
reset frees the queues without rtnl, and the PCI reset also unmaps BAR0,
so an update that saw LIF_F_UP just before the reset writes the
interrupt control registers of freed queues and can write the unmapped
BAR. Recovery also rewrites the device identity and programs the new
queues from the saved coalesce settings without rtnl, so an update can
convert its values with a half-rewritten identity or be picked up
half-written.

Both resets set FW_RESET before tearing the queues down and clear it
after recovery has rebuilt them under queue_lock. Take queue_lock for
the whole update and fail with -EBUSY while FW_RESET is set. Also check
it before taking the lock, as ethtool's ring and channel changes do, so
the update does not wait under rtnl for a reset to finish; the lock
order matches theirs.

Found by an AI code review of this series and confirmed by reading the
code. Not reproduced, as there is no call between the LIF_F_UP test and
the register write where a test module could hold the update. Tested on
an AMD Pensando NIC, on a kernel with KASAN and lockdep, with ethtool -C
running during 30 PCI resets.

Fixes: c672412f6172 ("ionic: remove lifs on fw reset")
Fixes: a79b559e99be ("ionic: add FLR recovery support")
Cc: <stable@vger.kernel.org> # 5.10.x: 2624d95972db: ionic: widen queue_lock use around lif init and deinit
Cc: <stable@vger.kernel.org> # 5.10.x
Reviewed-by: Brett Creeley <brett.creeley@amd.com>
Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
---
 .../net/ethernet/pensando/ionic/ionic_ethtool.c    | 28 ++++++++++++++++++----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
index 1360a3dfb7c6..bed2b58b51ce 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
@@ -525,12 +525,24 @@ static int ionic_set_coalesce(struct net_device *netdev,
 	u32 rx_coal, rx_dim;
 	u32 tx_coal, tx_dim;
 	unsigned int i;
+	int err = 0;
+
+	if (test_bit(IONIC_LIF_F_FW_RESET, lif->state))
+		return -EBUSY;
+
+	mutex_lock(&lif->queue_lock);
+
+	if (test_bit(IONIC_LIF_F_FW_RESET, lif->state)) {
+		err = -EBUSY;
+		goto out_unlock;
+	}
 
 	ident = &lif->ionic->ident;
 	if (ident->dev.intr_coal_div == 0) {
 		netdev_warn(netdev, "bad HW value in dev.intr_coal_div = %d\n",
 			    ident->dev.intr_coal_div);
-		return -EIO;
+		err = -EIO;
+		goto out_unlock;
 	}
 
 	/* Tx normally shares Rx interrupt, so only change Rx if not split */
@@ -538,7 +550,8 @@ static int ionic_set_coalesce(struct net_device *netdev,
 	    (coalesce->tx_coalesce_usecs != lif->rx_coalesce_usecs ||
 	     coalesce->use_adaptive_tx_coalesce)) {
 		netdev_warn(netdev, "only rx parameters can be changed\n");
-		return -EINVAL;
+		err = -EINVAL;
+		goto out_unlock;
 	}
 
 	/* Convert the usec request to a HW usable value.  If they asked
@@ -552,8 +565,10 @@ static int ionic_set_coalesce(struct net_device *netdev,
 		tx_coal = 1;
 
 	if (rx_coal > IONIC_INTR_CTRL_COAL_MAX ||
-	    tx_coal > IONIC_INTR_CTRL_COAL_MAX)
-		return -ERANGE;
+	    tx_coal > IONIC_INTR_CTRL_COAL_MAX) {
+		err = -ERANGE;
+		goto out_unlock;
+	}
 
 	/* Save the new values */
 	lif->rx_coalesce_usecs = coalesce->rx_coalesce_usecs;
@@ -599,7 +614,10 @@ static int ionic_set_coalesce(struct net_device *netdev,
 		}
 	}
 
-	return 0;
+out_unlock:
+	mutex_unlock(&lif->queue_lock);
+
+	return err;
 }
 
 static int ionic_validate_cmb_config(struct ionic_lif *lif,

-- 
2.43.0


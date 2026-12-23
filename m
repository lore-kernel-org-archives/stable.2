Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798024220;
	b=RP/+evwydqrTmpdaiPL5xKkec8UiF8G7JgDv9MiknX5KRiFX0vzQnATtZkYGIN75vyjc
	 BNAcoH2f1zLAhPhMBjv0bZ5PW03/kN16WF1gSoFf8GAU5j0vQVPwqqTunUNzLEIVpk01u
	 zOp0CgAnagwnIyekzLa+C0VIL4fELGaa883AxXX8zCu1ikDVMcHiqSWsCkxEyxlJOeRh5
	 El/xhPzRfMGHGMOC6hrb2vWZOLI58eVx+vr8SYfjXlJoNwXVQvDoWT/OUlaXV+BzxeUm4
	 n24iWRGyI9BXW+TFQ9wfXy5UJOzgYdqvSlBVdGAxwkAwdH13gBIvcefVv3zQgKQkiyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024220;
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
	bh=K40c39WscKHjp5qe9pyZoHq3F3rlAywP+ifCARc5R5Y=;
	b=H4gOFtRi4w34eQtFW4Xz2dbgrXV7Gunsgf/e3MmnIHoAAHwzYbft9RIra/LfNVlbyYr0
	 qxdb8yg1J3JN811RZiugwMFmltjRqm4u67/FimSXMDoOZ4TvujhJHlIoCVdyDmZazju7B
	 SDAQQrz+BSeqa8rAyGezI8tKyADeGt9ko348+Zbgp7w4TN/9JGuhFgHMfXmO1J9KV3Fmo
	 pjASV9Qh2E6tdvERjG2ZO3VWpr0OM/EB5a+bzsN52mhPxVEo1jFjEusuVqwXF8DabhuAY
	 EPfr2BqjkCtEfdGbwq4z2t/oAB3JOScjlt7DaV2gm9LGHJWgQoOAGLV+rtc9N6LzN3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lDIwQ6Df;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.12
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010012.outbound.protection.outlook.com [40.93.198.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9ABC606A685;
	Wed, 23 Dec 2026 11:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9ABC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lDIwQ6Df
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hfC2lNuzHbx1Esxgg7WMGResmBgyYKOvTeJkbJqhlbel8VwEhacgwGuz81ZLtnSh194xdDl39GtNJV4cDx1Qv/EjkfbUIQLKawdlaJcPYGpyEBV9EWB+Hs4qsiU8M/3w8TVRTIjGG8rrK0ObE5psHvh1qBSESmSOX5wWMGtRU4ted/Rc9Y9N2z2aCrtzOmEcW2tGP4aquMzqmBuiqcon3grIlZBfRCaRhX+/bahMspn4Lk0VUHZJjwUc5Y06OeA+583MoYfTXfeUSzfS7XZg4aCU0qd5K2Ogwjh0dLzqlHgxUbj3y5JL08htc/PvRfmuOD317Pk+trMkavxjD/RbgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K40c39WscKHjp5qe9pyZoHq3F3rlAywP+ifCARc5R5Y=;
 b=teNB6YW2HTxAJ5ii2J4g3A3pJRbaFmtrBKzk3912LR/4BFVLeiTujJtIi69nYkNgtN53zS3BCutHjbOgmvLS5sBXgjTJIlEOhbX20vy55gpfSRzFf35qq7Xhh5+eUhVjo9IYxR3qbvJ3j6Ndtf9F3DwvSL2qqDj2SclUBXO4GISucrH1gdRGNJImZCkrO7ryivONoznhV4h/x+59G3eeZp025E684qTjsyF6co/93TRE+DjQpl2I0lJKJfu056Nbw7s4qhe2odjzAp3CZzwOddk/Gy5sX2p/bS+L0TGOaw7zUk3KxtZqUhfgc063GlWWTzgfxTRRQxOgeYobdVswkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K40c39WscKHjp5qe9pyZoHq3F3rlAywP+ifCARc5R5Y=;
 b=lDIwQ6DfZAIUF81ad09bWOHEys8IcjbZ1G2D1w2El6ikyhvE63V/UWWG4rthkZkDmTIJweJ4VqyYBnDnTF2gZgj35ZY9tKdXZMed8Vu6PgRcWIXaQkXaUEL5uaBOTO6/dx4os4cL0mi7UpOCRp8DrPqfOV+734GhYhe8rSzD5Bw=
Received: from DSSP220CA0009.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:3d3::17) by
 LV1PR12MB863539.namprd12.prod.outlook.com (2603:10b6:408:515::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 11:10:15 +0000
Received: from DS8PEPF000000E2.namprd05.prod.outlook.com
 (2603:10b6:8:3d3:cafe::6c) by DSSP220CA0009.outlook.office365.com
 (2603:10b6:8:3d3::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 23 Dec 2026 11:10:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS8PEPF000000E2.mail.protection.outlook.com (10.167.23.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 11:10:15 +0000
Received: from [10.11.96.223] (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 05:10:14 -0600
From: "Nikhil P. Rao" <nikhil.rao@amd.com>
Date: Wed, 23 Dec 2026 11:09:28 +0000
Subject: [PATCH net v4 4/4] ionic: fix ethtool coalesce updates racing a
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
Message-ID: <20261223-b4-pr60-v4-4-63aac19e6326@amd.com>
References: <20261223-b4-pr60-v4-0-63aac19e6326@amd.com>
In-Reply-To: <20261223-b4-pr60-v4-0-63aac19e6326@amd.com>
To: Brett Creeley <brett.creeley@amd.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Eric Joyner
	<eric.joyner@amd.com>, Abhijit Gangurde <abhijit.gangurde@amd.com>, "Allen
 Hubbe" <allen.hubbe@amd.com>, Breno Leitao <leitao@debian.org>, "Nikhil P.
 Rao" <nikhil.rao@amd.com>, <stable@vger.kernel.org>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E2:EE_|LV1PR12MB863539:EE_
X-MS-Office365-Filtering-Correlation-Id: 3b34c9a8-6189-4a69-0621-08df60e55271
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|56012099006|11063799006|5023799004|3023799007|18002099003|22082099003|261021135927099003|261021123027099003|261022075727099003|261021121427099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261009223027099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	6r5uKZjA2VdD/Xov1bZKDlaE7ga3syOMYJBQez0TEuaD27StQ6uUnWnEuvBs3bP1viAKaFBeWZGVURugDhkLt7PNTqYIaX30m0FvKe7zNwU8Hz9R2O8+BlXfcfocAGKrQ6wFjBDdiVzLs6nqnrCQsTZTXv9XlK8urtX8OYl5i6XcGbFjfDr8f6VuyX/m9+aRcaG/YDnzIdvnqYFA0ewbBQabkSD3AYZ1DqT9PYb0u4fbX07kiomtiz/NmTcBVRz4DMUu+FjcRpWNe8D7t9OvS52Aj7VdxeLlQJ/USml9CDp3zYPoJ+BwjDTwWy+fFj6umpAn/LTTbVCqdOgy5O5dzv90wEZj4MJ7Nzj4KkFRf+xekERxN7uWjwAhWPjIkPNbkkT8J88x1TLq0MO6Uq3h2HI4+MfnKuUTHDopt8cKalgClIfmR8x35VE9ufJ0fpqC1e9tPzcIUy8nUDn3a5oDNZC5e7HJIBEt8yAGtQcrwQOEKtgNKR7t31BtipzFJZlsRnLi3z2E+GRi+5XCklJE+Rg3dKVHgettx3BF43AdX4Mylb/91nqGiOnH9YHRSz4xnW4bhkYYqEbTFfY26vC5me+8DzhVYe5Pv5mAfM6/wyVWxJ4bBXTUo35LaQISLca5hrGpvaqpV6VwxheHj0lBc9Jj8I8PErApj3439GvNfxS5ympwzPuatel0jRt3q+V1Ls/9XTz4XWw5FONveUeGYQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(56012099006)(11063799006)(5023799004)(3023799007)(18002099003)(22082099003)(261021135927099003)(261021123027099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261009223027099003)(10067099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9MCyjyvA/E0pShE3hyYwLhzXvdj4NrgMzVukw9HMhCLpIJtB57WLcwPG4CEotfnpe0kyDVVsf2p0h21XlQCWxi8yFXh0siUK85Nf5jO4XfJtO6++21TjHpzLOjvSyjx//8wBKMdqOmHR89MTAkjBfzJkSAB2JRXJHP1vhaQxIR2GVY3tcvJgEigmrrBvCBBy3x9hc5liB4FcPgCEFa9oBV1MSL/lv8naXq9ifLwC/Y49oPiUGsUi9B2/68vVydo/mrq0Xs02cj5e+Qa4N25A1pre1xutJu+z40L44S8XDLgjRCGiFL9S7pvepgp6JiXx6NO3mLSOFagQU8zextbxI0rodHc/OPC4t9rE3jTr4k8CyRRCEr5Hty6j3U+kE0h5W9cHM3+fwJaMTskHg2dwNfKZV9wyTgccPPArqrtrgaSw8x9zKcbZ3x7YbY8+DwcL
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 11:10:15.6208
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b34c9a8-6189-4a69-0621-08df60e55271
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000E2.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB863539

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
Cc: <stable@vger.kernel.org> # 6.6.x: 45b84188a0a4: ionic: keep filters across FLR
Cc: <stable@vger.kernel.org> # 5.10.x
Reviewed-by: Brett Creeley <brett.creeley@amd.com>
Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
---
 .../net/ethernet/pensando/ionic/ionic_ethtool.c    | 28 ++++++++++++++++++----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
index 2e14343df52b..aaefa72708bb 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
@@ -634,12 +634,24 @@ static int ionic_set_coalesce(struct net_device *netdev,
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
@@ -647,7 +659,8 @@ static int ionic_set_coalesce(struct net_device *netdev,
 	    (coalesce->tx_coalesce_usecs != lif->rx_coalesce_usecs ||
 	     coalesce->use_adaptive_tx_coalesce)) {
 		netdev_warn(netdev, "only rx parameters can be changed\n");
-		return -EINVAL;
+		err = -EINVAL;
+		goto out_unlock;
 	}
 
 	/* Convert the usec request to a HW usable value.  If they asked
@@ -661,8 +674,10 @@ static int ionic_set_coalesce(struct net_device *netdev,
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
@@ -708,7 +723,10 @@ static int ionic_set_coalesce(struct net_device *netdev,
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


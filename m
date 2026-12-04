Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796421900;
	b=a5Fpwt1k1tyRCk5t60oKb6J0L3cU/znSQHSAIUKsBogaGOsTjhyQ8JX7ZsfhG/q8Ihxz
	 weabvBsqFCAOZO6Px8n1i2dVNm/X0AEpEb1NkfYFGZ0E6i80NwETa/K7lOqed54Ov6tYc
	 etYr6pV+M07wZVsMkNNXuxqUzLNwzciuKSdT+62Rx85XPPa0K78WuKi5hmHSvvbAyr4eR
	 v8BjtvWBHVBH4gLWCGcOxr4vZyzeZET1sf1MrZf+ev27QDaGkOmc++2jRqHIdxK0DZVZ9
	 L+WfWrf8jSurF7TMgbwfd5p30eptrXdmuKGEau9//LAq1bJ05WvvyBwNctJTRJvOJcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421900;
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
	bh=1I3rqkjplEDp4pmsfVo5F8gHle44FAOgEMId46Cl5Uw=;
	b=NlSPg+NxB7AULTG6A3rIts5ldvPjHs97tnknhbID6rZTpb5TdZCqAUvjjyd6u6TYM1qn
	 xkqFeDg0Hf70s6N2V2NFV9jyXSKuCs+KOq2spLq41AcpKpkTV97dYgiI6ZwZUVstatZZD
	 6tWzly8KGRfysXBZCHDXKoMMmKUxXL5c/xd7LGF5PhD10qTVheUwSAH9jh/5QKNEVpUPX
	 VLJIHfoK6zBI4CI0SA5EKr3w1dCAy7w6tMaSi+Sxc6k9mxmDAHzr7PL+/meO34pkVHUlh
	 Hq6iUdyIUoQvUw6FowCZRpMBw0rvYYgOFJJd5vqiKHm0GNOEmUqnjnYMfcEyAzp+lng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=buUD39Ok;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.3
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013003.outbound.protection.outlook.com [40.107.201.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE9F606A333;
	Fri,  4 Dec 2026 22:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE9F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=buUD39Ok
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EUm6j6WeszS9sXnAfRHaWsKg27ZOswHwuKdx+h4ajskcIyqrqMIKXAG0cCobGKf4B0aMkNauGNivRj794NMLkvIjObly0p/c0L/wQDw3w73IGE4cPqgv3MG9niuYN6J0E6kGF/e5rKvReZ0cr4vequN9iq5enBAD52ZWZQ9cBqQXriYxgPY1DpYRzL7nbMS+a2ViYszJ8ud3zsaDX8kmUqB+JjwqhaPFSCjt/PqIVE39H2fayDRwFvflppUjP/auBA/m3Oox8ohP/Otd4Lm6dtOA+nTNolgWjICkDZzxXweZuVwIrZxuQTnYmI6VWMaLdRWzhlpAUOcIkaKEb+snGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1I3rqkjplEDp4pmsfVo5F8gHle44FAOgEMId46Cl5Uw=;
 b=l73zLbejrPf9eGIblJrHnrppsFIXicQalcu6R/tOD7OzG0Iry+/HNMvdyKIWL21kUxWSGO2RSm8TAhH4sxY0752FOmx7Hrb76o6fct6KICY63MlpmDnhK2yERhhnx5gxjODCa6BxFXLFTrVGfvbyOfPoiYNN9g+zdIZtZQlPcP0miK9yuaG2bp72swp+VB7fJmTo4fPlFfiPNtRxBMhErRBz5TsYap/isLQ8tx9maXOg3qIKQ6aiNWE4FMmh9TsDOHZmkPoKQebPrHxI04Ya8JdtBNFYO1yt0LKSqBH+AmZLsvjDpBXt3QHaow+Z5hAW6Mk49mrufF6/AonEztiqGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1I3rqkjplEDp4pmsfVo5F8gHle44FAOgEMId46Cl5Uw=;
 b=buUD39OkLg+SIX15Gbr9OPK2uRq/Iij/mtsvffDeYU/vxUuHDDR4IPkMiwznyXFCQguGihG6A6GBA1aegxT1JRT05Dvgp80WPPXP89m7hBEcqzhzuYseidpdxUtUn9OfIpEGgTlTBwIgKo4lyWwsgItTfrg2Jr9V3Fxv/eB+gV0=
Received: from MN2PR10CA0012.namprd10.prod.outlook.com (2603:10b6:208:120::27)
 by IA0PR12MB8648.namprd12.prod.outlook.com (2603:10b6:208:486::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 22:04:54 +0000
Received: from BL4PEPF000003F1.namprd04.prod.outlook.com
 (2603:10b6:208:120::4) by MN2PR10CA0012.outlook.office365.com
 (2603:10b6:208:120::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 22:04:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL4PEPF000003F1.mail.protection.outlook.com (10.167.249.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 22:04:53 +0000
Received: from [10.11.96.223] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 16:04:52 -0600
From: "Nikhil P. Rao" <nikhil.rao@amd.com>
Date: Fri, 4 Dec 2026 22:04:23 +0000
Subject: [PATCH net v2 4/5] ionic: fix ethtool coalesce updates racing a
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
Message-ID: <20261204-b4-pr60-v2-4-9e0b5408a68e@amd.com>
References: <20261204-b4-pr60-v2-0-9e0b5408a68e@amd.com>
In-Reply-To: <20261204-b4-pr60-v2-0-9e0b5408a68e@amd.com>
To: Brett Creeley <brett.creeley@amd.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Richard Cochran <richardcochran@gmail.com>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Eric Joyner
	<eric.joyner@amd.com>, Abhijit Gangurde <abhijit.gangurde@amd.com>, "Allen
 Hubbe" <allen.hubbe@amd.com>, "Nikhil P. Rao" <nikhil.rao@amd.com>,
	<stable@vger.kernel.org>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F1:EE_|IA0PR12MB8648:EE_
X-MS-Office365-Filtering-Correlation-Id: ea9b6313-ac97-4ab5-8d0d-08df5252a00a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|36860700016|82310400026|1800799024|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261021121427099003|261022105027099003|261026140227099003|261022075727099003|261021135927099003|261009223027099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	0ezulzh+MCoZukijUA+FlVp83GXK7NkWF/ZI/MiWqVtMtKQk6cJgFzX/SpXsu/glDorW/4v2EKOLTxEbU37Re896e+IBu8ZGr7e1XxSNh2jO0lr/FAgXudRetY7eg0SGlQyZK0ZQQXRLLwLnNxI4NFm7snpYkH4i0UssNwtTHPfSi8/3qvmKT5Z1a2/0D1mtIixDhn2wl5dJygdBPtwAcuy2X/VBCkNJU7NA6Pw9DmgN0/dRIQF2M7xKkSiuaXHpp8CyR204gPXSCzr+NaQMyekCEfpobZklblo6HfIr7i99chRgDmhrJGE6lP/oovJCTgzcVA0efBI7dSo8uJDnI3Vn6jCclOs6/6426BhtYvYb3UA0Erf5+Hhk5Y/KLblfNoUUpXA87BkIHAsYuxjTA61lPlKJm/cfYchKXgx8BTXU6yWRWc9UqrZJUFhsFfBhJwTBMPkmBtAeEw6mIBAQuLIkx0MQrvO5I5ImjkJJRMLB121KwCusm/BW0pcVGw5EazB3EZGZgcf+hh3t+nrQ7T/Gj932WR86PJqjYbENO3DwLVaolmxvF/QeSZltWbOI3dGqR/ggOQbyLFhUsqIPnzt+ohAKo8ro8WVwWJmfp+LRoPXiRGCjSG9DkQ3b/MRMhGiSlcAq9i0bwX7PjC8uOKwubq+F9hsfYdXoz7wQ7Pt5bbV80CN3Ho0W3Bhjn5R3l2vTjlFOzHgGbbBswKpkZg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(376014)(36860700016)(82310400026)(1800799024)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261026140227099003)(261022075727099003)(261021135927099003)(261009223027099003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	jxr0vxFAKz2CVbGboK5mWAkMn3oAgGQj98Fr4pHTl4pfKJlVGL6RGmD2mLrBW86F7G8lLF0fkn+3Yo9UewMCrgteQxVfvkKKp/ru1/zGkXfIu0N/VWyBAM3pcNtURjQGsQc3tmBXKPCWg//zpelrP/CwAZ5ZoNi7zJ5Jwmj4OAdMl18rprtRRpEfGKyLUpOUy2sfQdHcNNBvn/4GBqRMTyjbqWrFHtrLMgr1EsQ9XcSSLGYdWPExmdmK3rMmASu7Q1VIermR9vsEjO8YDfylVyeJBl5xFHD9XU5nhRKZ7Fl5EKEXccFO14ejm9ixgBDBBOKIhHhafeTCyEnoA2PmQ4bhtPjmhH//V6+0CoYlQAs9xBPGWMOvi2SvEoDgJCmsnMV5curwY5urm1ujyZxT/pbI8HArpjy5odgoG6k5gP+bY4PUcwVSrCqrblJdtkNW
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 22:04:53.5306
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ea9b6313-ac97-4ab5-8d0d-08df5252a00a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003F1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8648

ionic_set_coalesce() runs under rtnl only. It saves the new settings,
tests LIF_F_UP and writes each queue's interrupt control register in
BAR0. A PCI reset or a firmware reset clears LIF_F_UP and frees the
queues without rtnl, and the PCI reset also unmaps BAR0, so an update
that passed the test just before the reset reads freed queues and can
write the unmapped BAR. The restart after either reset also programs
the new queues from the saved settings without rtnl, so it can pick up
a half-written update.

The teardown and the restart of both resets run under queue_lock, so
take it for the whole update. ethtool's ring and channel changes
already take queue_lock under rtnl.

Found by an AI code review of this series and confirmed by reading the
code. Not reproduced, as there is no call between the test and the
register write where a test module could hold the update. Tested on an
AMD Pensando NIC, on a kernel with KASAN and lockdep, with ethtool -C
running during 30 PCI resets.

Fixes: c672412f6172 ("ionic: remove lifs on fw reset")
Fixes: a79b559e99be ("ionic: add FLR recovery support")
Cc: <stable@vger.kernel.org> # 5.10.x: 2624d95972db: ionic: widen queue_lock use around lif init and deinit
Cc: <stable@vger.kernel.org> # 5.10.x
Reviewed-by: Brett Creeley <brett.creeley@amd.com>
Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
---
 drivers/net/ethernet/pensando/ionic/ionic_ethtool.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
index 1360a3dfb7c6..bc0601dbcf63 100644
--- a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
@@ -555,6 +555,8 @@ static int ionic_set_coalesce(struct net_device *netdev,
 	    tx_coal > IONIC_INTR_CTRL_COAL_MAX)
 		return -ERANGE;
 
+	mutex_lock(&lif->queue_lock);
+
 	/* Save the new values */
 	lif->rx_coalesce_usecs = coalesce->rx_coalesce_usecs;
 	lif->rx_coalesce_hw = rx_coal;
@@ -598,6 +600,7 @@ static int ionic_set_coalesce(struct net_device *netdev,
 			}
 		}
 	}
+	mutex_unlock(&lif->queue_lock);
 
 	return 0;
 }

-- 
2.43.0


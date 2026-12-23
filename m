Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798024217;
	b=j2RJ4u9f5GyXOT5uIYxqDdJ0SrZOw+dvzANGVPLX35v+QYI17o0sWGqlKPM1+6OvklYn
	 e0kSqMW4EF6Py6RhcLklne+c4iQs5apIc99eRfOTQ075wiG5B1o/AaAVc92BU/qKZdvYn
	 Ryw71E6WmUqsZkeNl0QYyQAg6S1Vuxu5dwf/5DcIZA3PoOaK3QpmVo6gynY9g6+bCxrKZ
	 q4d4F4qAaD1HzumhOfbr4h1/xpvSN8vxg9uEvjuAUrgnGgWxS7rkdmLCvkTvdErdS/uay
	 Za60v8jWvvNASX1HDs7Mqf0jtP6GJM/a96j2lptUCJI9iwVJXzCqRosedN8KQTU9zDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024217;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=N7uhNUumIkWRuQnGSgGetATrPX3zXZTtkf2T94qcPok=;
	b=ao62KSWD5InNgtdHTPTpKzZiVZPleZ8eDy1empJmaRlMblJMWtJ6RA141lL6vZTLVgTW
	 R8565Ok6FwJQ+GgMwDTidhYvE4Ck48i4Iv+7YxtbGhHLG+rgPUtGsPEtsfuo/InSSKNmh
	 yWY8whwc3RlopzrCovnCUXWGB2go7F9+8stgmjCuaC2s0WAmaOIGScRTwzL4dg7LdBw7z
	 R7IWmk3Z4eQDS7/3xPFUkFiHE3+nFiAEbiBGo6iByo43HgTNCkVrpq7C/pVT/te7PP43N
	 bJhM2amFLSRO4DU51hXfSxRsU3g/85wmcEA65s7MSDO8aj7yQy3AEPoTYwOIjzMHkpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zJsyI+Rt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.5
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010005.outbound.protection.outlook.com [52.101.56.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB524606A333;
	Wed, 23 Dec 2026 11:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB524606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zJsyI+Rt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZRQ8IN7hcvjob2WcYMub7R/xysrMmKsF4j8FkphTAuy5ujSNa92yyWOTnpPfGt//fzpGhWW5VwpTLAXwkjpjxiyD5iyn0TwM8yHIq/F1BKoi+O2DQxbL+xjunFwh/RHrF7SzGlYDQTsJ/oCJ5WKjpkQLcHLAmh6Jr2eV7yWPTDaqvbRz4vCX6Ry7CENtw+LTFXUQ+foqaCZUqqo19+WF7vv3my5r6Y1zxflVmL6RYfWjrPvUogDHCJ/0RpRXbFXnN8E3IOkR0gEZPDwBcLtgQ8xFnK7jvDW4pNyCtwOm1m9ZNpPLKM5X+ciL0XYJYVR8DXY5DmMXT4IqK5YTeu6hfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N7uhNUumIkWRuQnGSgGetATrPX3zXZTtkf2T94qcPok=;
 b=VRuwnWXTOyCvijYXVq6lURtSJ7YYrirMONcMxUp3MVdlO61AnxbME3J2gekGRgQuzJJJtyWS1qnrLO9gjrsCE1xXY5ON00vCAAJuf9KQYFlnw4DgtsqygKe9i5UQ7IlATbHCo6jxpakyYYhY1yvxKVy0Oq2aMIMXm9O/b2FbUr+BmhdBPLN5TBuOGon+u2ewgEv0E8CBsugRZMh+IlPWnrpuJyal9ZIcX2sCOPDOabvoDSfj1rWP/Wls5ssicVByD1+V4KnJXCwRC7ukKVuie3ChSdUu40rMi+j4vn7efLm+ujSWLlc4aZfBb00Cy1E0TQsKoDLUD/0/q/uRWZ8pnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N7uhNUumIkWRuQnGSgGetATrPX3zXZTtkf2T94qcPok=;
 b=zJsyI+RtIagSI8qpg24sPjlNLZ+QnsjmUhnTzbiCnonphE7gVKGtAzhT4bsE1YPiQcYOMGRmMpU3l22h4cKvTmHPJHSmC/59QuJYB61pYlwlFghzMr27X6F0oOS6l8LS4BgaA0wQrTEmv3G97ud/GprNR6GhYprUJUVxERGD42M=
Received: from CH01EPF000C6C35.namprd02.prod.outlook.com
 (2603:10b6:61f:fc00::b54) by CH3PR12MB8281.namprd12.prod.outlook.com
 (2603:10b6:610:128::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 23 Dec
 2026 11:10:11 +0000
Received: from DS8PEPF000000E0.namprd05.prod.outlook.com
 (2603:10b6:f:fc00::2db) by CH01EPF000C6C35.outlook.office365.com
 (2603:10b6:61f:fc00::b54) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 11:10:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS8PEPF000000E0.mail.protection.outlook.com (10.167.23.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 11:10:11 +0000
Received: from [10.11.96.223] (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 05:10:10 -0600
From: "Nikhil P. Rao" <nikhil.rao@amd.com>
Subject: [PATCH net v4 0/4] ionic: fix register reads racing the BAR unmap
 on PCI reset
Date: Wed, 23 Dec 2026 11:09:24 +0000
Message-ID: <20261223-b4-pr60-v4-0-63aac19e6326@amd.com>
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
X-B4-Tracking: v=1; b=H4sIAOSrK2sC/1WNyw7CIBBFf8WwFgOUUurK/zAueEwtJn0EKtE0/
 XcpJrZuJrk395yZUQDvIKDzYUYeogtu6FPgxwMyrervgJ1NGTHCBKVUYs3x6AXBZWNlYWohoFI
 orUcPjXtl0xX1MKHbtwxP/QAzrY511rowDf6d/0Wax1mdzk8dKSZY00ZURAARpb6ozp7M0GVnZ
 HuKbxRLVA1El5xIJST8U8WOojuqSBSzyjTUcFtwuVHLsnwAfLAhuh8BAAA=
X-Change-ID: 20261118-b4-pr60-5fd83c966e7a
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
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E0:EE_|CH3PR12MB8281:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d703794-188c-449d-b9af-08df60e55010
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|1800799024|82310400026|23010399003|11063799006|56012099006|18002099003|6133799003|10067099003|3023799007|13003099007|261009223027099003|261021135927099003|261022075727099003|261009221227099003|261009220027099003|261021123027099003|261009221727099003|261009223327099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	WT3DOzwjyv70o+Ho4dizQdvJrdCdpeJfwMrEKYD/4F6ZunqEUaTcHYtWwZLnsWXZDtna7riA7IQo7Ah0Z3HPS7lxdKEjkeb+TlsNQeTRFUiIczTDVqn5s9fjsVlfk+n+kmzRk2gppZ+15kUkdZnnFG2/YtowbFVm/dNr1XF8rbCSZLUMr+7xZIIW8SRLSoVOxk8XkmEfi025s9fAzM4rX5VgjU9Hh7cfZtKdxOtmWYESxaM2qHHRp7SoyTYlgPW1T6rLTL1VhhNT3O9Sc2B0MQ0Nr7Dy21verNBzmFHeeYnBrloHsc4OPQd8NJsy/fuc4UjVUAdUb7zQC+49CqSlXV9tRqrpogqsvAnND9HBW0JCmT5Ll5bqiZFmaZ+uCPL+Hx2NbmZWSDgCnKsQbpHhpDiNdu3STkWy1UiXJWGZEmMnH1uRGCLCHBWNPNVdzdgZP2yB0aCvW89rd14SVEyIGksGKwnP8dIA4U56SFPogUlmMJiCpL+wlIkYTHTtaqDw0uJ6+gqCWGzRLymDOf/b8WnbzV8LoLbTHD0GAoQkC6k1dqYrATMz+6o4jN9w3F3yF6Iz6OFeXamSx8J5AZITP3ko1J+x1np+NVD8tYs/sFmdmN4ksHDMl1XRkYxzn+1ysCMcF/ALeEQqYBM2/Pe4Eg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(1800799024)(82310400026)(23010399003)(11063799006)(56012099006)(18002099003)(6133799003)(10067099003)(3023799007)(13003099007)(261009223027099003)(261021135927099003)(261022075727099003)(261009221227099003)(261009220027099003)(261021123027099003)(261009221727099003)(261009223327099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZrhcDEC2gNGk7bealc3pfA1MYzJQ7Pk7ZNfp6bXCW3fx6ifxzTs7DWuq1Ou0680uzW7+YdrQLggqHGkcNHidwjybjRfACF2beULSVQY3M6XjCCZm/aTrj4rJl3Zgr/uyb/8ztUlCDkUK0rK9ENcivAMEx/fwvH4TA4hK2OjliLhIfOsQY6nh71rN7Zv7XbRSC6ccbzXFhfxEWHVW9Zo5dEN7mspf4q0L+o190sY3CQ5vszJO4kl++Fan6vwyuu+PLwqP1Pe0YtEMmZvrp/b7Np37RWDb0F0oOjdjT/6v950o7kqSqFA/Siz93yUh2+ZCMi1zwWdsh2HMpFG0pfvU8R8UtDkUcn9BpCJ69XL/z5SQr4qSLWYD+mw4h6gTGJPYX6ktReapTqfrbhVvMfVwFIBWathKYRCebcWonpyBoqRqyB9QiBUc/t9VQ4lAICLo
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 11:10:11.6540
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d703794-188c-449d-b9af-08df60e55010
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000E0.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8281

A PCI reset of an ionic device runs ionic_reset_prepare(), which ends in
ionic_clear_pci(): it clears the driver's pointers into BAR0 and unmaps
it. Several readers test one of those pointers and then read through it
without synchronizing with that teardown, so a reset that lands between
the test and the read makes them access the unmapped BAR. Patches 1-3
close those windows, and patch 4 fixes ethtool -C updates that race the
queue teardown and BAR unmap of a reset in the same way.

Patch 1 clears and sets the device command registers under
dev_cmd_lock and takes the lock in the two readers that did not.

Patch 2 turns the lockless device info readers (firmware status,
heartbeat and the ethtool register dump) into RCU readers and has the
teardown wait for them.

Patch 3 clears the PHC counter registers under phc->lock when the
reset starts and has the PHC operations check them under that lock.

Patch 4 holds queue_lock for the whole ethtool -C update and fails it
while a reset is in progress, so the update races neither the queue
teardown nor the identity rewrite of either reset.

The firmware up handler, run from deferred work, also reads the device
info registers. A reset's own admin commands can queue that work after
the reset has cancelled it; a separate series keeps the deferred work
stopped across a reset. A queue's DIM work can likewise write its
interrupt control register after the queue is freed and BAR0 unmapped;
its fix also keeps DIM from getting stuck after a link flap, so it is
posted on its own.

The races in patches 1-3 were reproduced on an AMD Pensando NIC, on a
kernel with KASAN and lockdep, by holding the reader between its check
and its access with a test-only kprobe module while a PCI reset ran:
without the series the access faults on the unmapped BAR, with it the
reset waits for the reader or the reader backs off. The race in patch 4
was not reproduced. The series was also run through 30 PCI resets per
test under concurrent ethtool, devlink and PHC load with lockdep
enabled, without regressions.

The races in patches 1-3 were found by Sashiko and the one in patch 4 by
a Claude Code review; Claude Code was also used in developing and
testing the fixes.

Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
---
Changes in v4:
- Rebase on net c7e9456f54e0, which now has 243b74542587 ("ionic: make
  the command timeout per device"); resolve the conflict in patch 1.
- Patch 4: add 45b84188a0a4 as a 6.6.x stable prerequisite; FW_RESET
  is set on PCI reset only since that commit (Sashiko).
- Link to v3: https://patch.msgid.link/20261214-b4-pr60-v3-0-2dacf1c4d348@amd.com

Changes in v3:
- Patch 1: say that ionic_vf_start() ran its devcmd without the lock and
  add Fixes: f43a96d91df1; correct where the identify and port setup
  devcmds run (Sashiko).
- Patch 4: take queue_lock before reading the device identity and fail
  with -EBUSY while a reset is in progress (Sashiko).
- Drop patch 5 ("ionic: fix DIM work racing the queue teardown").
  Flushing the DIM work after netif_napi_del() instead of cancelling it
  on disable also keeps DIM from getting stuck after a link flap, so the
  patch will be posted on its own, covering both bugs.
- Rebase on net 6902a2bb708c.
- Link to v2: https://patch.msgid.link/20261204-b4-pr60-v2-0-9e0b5408a68e@amd.com

Changes in v2:
- Patch 1: note in dev_cmd_lock's comment that it protects
  idev.dev_cmd_regs (Sashiko).
- Patch 2: note that dev_info_regs is RCU protected (Sashiko).
- Patch 4: cover the firmware reset path too, retitle, add
  Fixes: c672412f6172 (Sashiko).
- New patch 5: cancel the DIM work after napi_disable() and reset its
  state (Sashiko).
- Link to v1: https://patch.msgid.link/20261202-b4-pr60-v1-0-b1f6706e065b@amd.com

---
Nikhil P. Rao (4):
      ionic: fix devcmds racing the BAR unmap on PCI reset
      ionic: fix device info register reads racing the BAR unmap on PCI reset
      ionic: fix PHC reads racing the BAR unmap on PCI reset
      ionic: fix ethtool coalesce updates racing a reset

 drivers/net/ethernet/pensando/ionic/ionic.h        |  3 +-
 .../net/ethernet/pensando/ionic/ionic_bus_pci.c    | 21 ++++++++++-
 drivers/net/ethernet/pensando/ionic/ionic_dev.c    | 34 ++++++++++-------
 drivers/net/ethernet/pensando/ionic/ionic_dev.h    |  1 +
 .../net/ethernet/pensando/ionic/ionic_ethtool.c    | 43 ++++++++++++++++++----
 drivers/net/ethernet/pensando/ionic/ionic_fw.c     |  6 +++
 drivers/net/ethernet/pensando/ionic/ionic_lif.h    |  2 +-
 drivers/net/ethernet/pensando/ionic/ionic_phc.c    | 20 ++++++++--
 8 files changed, 103 insertions(+), 27 deletions(-)
---
base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
change-id: 20261118-b4-pr60-5fd83c966e7a

Best regards,
--  
Nikhil P. Rao <nikhil.rao@amd.com>


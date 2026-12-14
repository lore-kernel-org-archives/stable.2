Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797277816;
	b=aBT46mJq+HauDLz2Y+QXZHuq7XAr/yZdEe5kZbqK4k3n6ChJj++6kF7v9xUL1AzMqhIL
	 lor2trJk1NR8y/5Rd6qtDiGjSizWsADf22lfoBaxzpUXl54Y166cSrtwP6nMtCjIGmOtN
	 vKN/rSuCEgWP/kV1ooXlUzSSv5Rggt+ZWqfgpmO09Wu0dNsdtthj6choqaru3fkVniTZ6
	 UEzhHd/jjHbXxocKf1IKiRMxTCVv0eMIIk/WhQ6eh4P4mYe2LyfJya6HolI+BPwy4wWx4
	 5sGT3Fuw+51oRJvkmeT/VBXMQ9ssqPca7bvdnrcxvry6ytlqwzn+8BS2lH1m5dPYYFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277816;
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
	bh=8bvSt32d6xYuTSfP8ZNrsX2rJmAgM7tbp6jUE3MSpcs=;
	b=K84vX7kywKyJWNR/LYz9aQZRDGNdYVeqpHS5OA99a4R5LVYM9XcB6KfKFlOmUJ7X59mx
	 vyB+yLL+H1PKVOK3Y07ttMJ/y3XLunzYRbu24zakM9HKk44vVMZGcI43P5FW45yDkTK+Y
	 QksBmW9HOBYLXENV96wKUO9S8hx7XYedfmd77RfL4TSyrFBXl/aSQND8BOsPjfKUydJJl
	 twCVNKDJRGW74is6ycF9VEfZuh4NxLbN34m/qYsFSZU09yWYQz96GxeAqeZ7L8zZq7xOi
	 c/TS97yRH10BvFZl5Ga2p9LrtKHtj2GAplnQhsFC2F0y9266TqVEipfkDNIlCn4zbPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="fmgP/kGD";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.56
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012056.outbound.protection.outlook.com [52.101.48.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC3A1606A31D;
	Mon, 14 Dec 2026 19:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC3A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fmgP/kGD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qV6jFggZJKH6GOYcmESRNLjlSdDZ1cS/LKESZ98KDuoTAB/d0kUqzXgrLQ+XZ9gQzrvfDzV1fabht3WNSV2wJ8op+ll0Sanm1O+SjVGNvqTCtAvFb11NI5jnsSUbhCd+kj54ORkjaNbHbby/RRj7I/JQ96zvV0HCxL/dYmI2T8g37D5H+MHtpMUolbjFULdGUsNJtOnZ3GxKvZ4088ure1JVyq/D6u1z24dErvNYkJg7C4TphLrYXwi/0a6yOa1NSJbX2IwY0qxNv8S19GWtHGtaZ3y9J1BSf0TPF8eg0gRsRN9xQG6vsLGsR++xdteo9gWDmCpmJTmdY7Nl1JZdWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8bvSt32d6xYuTSfP8ZNrsX2rJmAgM7tbp6jUE3MSpcs=;
 b=DfuXv8ju93FNyld67XJmp6+5u09iglvBkHuNiQpKvyjqpadZNJOh4NZY4DvyiFtzm1OX5x1i6UP3rym9ItFf61lHwR6fx1/G5AoHWvCskxyeJUst6JL25rjqohC/tQhI7818U+QQWB8wVfuTQ56QxZGjpWaudWkC2s4bIMzwWF+/1jbglfvjhnjVFS6HazFtfkqlRVsKVL/ROoYK/ia5UU9LEixHyR1m6OnBSQZWuLFaVHprCnihj33svxP0pk0Y4cqHZq7f350WOPBqFpErKbRFBYIY14mcRKC1E4URTaRIq8eqRpzl1FxykwbbMOq+CZXi4HiUk3OP8fKEKjlvCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=davemloft.net smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8bvSt32d6xYuTSfP8ZNrsX2rJmAgM7tbp6jUE3MSpcs=;
 b=fmgP/kGDHcyHFOCl96z8Hkcf1adRyswp8p8GCVftGK7XlJ+TlQcoylDKeFoEQ/Le15t3e88Cp/QS2XTajA3E2/2JWBF+A4VjMoguAEe1CdEkxp4rB/puPUQkI2j72uTwPTIQ8MkOYwz2vaWzny35tAzEOH5gjL17zm3SAK2LITA=
Received: from BN0PR08CA0010.namprd08.prod.outlook.com (2603:10b6:408:142::11)
 by LV2PR12MB999097.namprd12.prod.outlook.com (2603:10b6:408:353::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 19:50:10 +0000
Received: from MN1PEPF000793FF.namprd05.prod.outlook.com
 (2603:10b6:408:142:cafe::60) by BN0PR08CA0010.outlook.office365.com
 (2603:10b6:408:142::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 19:50:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MN1PEPF000793FF.mail.protection.outlook.com (10.167.249.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 19:50:09 +0000
Received: from [10.11.96.223] (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 13:50:06 -0600
From: "Nikhil P. Rao" <nikhil.rao@amd.com>
Subject: [PATCH net v3 0/4] ionic: fix register reads racing the BAR unmap
 on PCI reset
Date: Mon, 14 Dec 2026 19:49:27 +0000
Message-ID: <20261214-b4-pr60-v3-0-2dacf1c4d348@amd.com>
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
X-B4-Tracking: v=1; b=H4sIAEdIIGsC/02Nyw6CMBBFf8XM2pq2wACu/A/joi2D1IRHWmw0h
 H+31ETcTHJv7jmzgCdnycP5sICjYL0dhxiy4wFMp4Y7MdvEDJJLFEJUTOdscshZ0TZVZmpEKhX
 E9eSota9kusJAM9y+pX/qB5l5c2yzzvp5dO/0L4g0Tup4fuogGGdatFhyJI6Fvqi+OZmxT84g/
 6l8p2SkauK6yHmlsKKdWtf1AwZThkjpAAAA
X-Change-ID: 20261118-b4-pr60-5fd83c966e7a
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
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FF:EE_|LV2PR12MB999097:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c0dd5bc-fbb2-4764-6293-08df5a1b75f2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|82310400026|23010399003|36860700016|10067099003|3023799007|6133799003|261022105027099003|261021135927099003|261102123227099003|261028144727099003|261022075727099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|261026121527099003|11063799006|56012099006|18002099003;
X-Microsoft-Antispam-Message-Info:
	QRlejR6r62+dRHAXYgSE5gvuwrGTQVOCG9dv1zESHbsDTV96yeDKwCg9JZ79Yr5PAvDQ628Xy7dszCYWvRvZRW8fO7agG1BE1R/3o1uNs7zE6wwPqGt0f1cJ970vNNqLlCYDBWx24IIHyJLLi/bcyo4PqTiIzkHK3SNgd1MmttNyUWkcV/77LFmxuvi6QGTKODDdl+O2HDI5GODuNDCyf8iakpcUmYSdQY1ebRmTlj5SX6c1wQ1vy/CFawGbZ5AnUgUuo1tUShmsCU618sD1+MGNFcqmi/ESKZusAZx2ODHgKZ88TzLTkTLWVjTgclqrgdiR8pLTMNxZCs/4LyhXSNpOYIoN6tTimnCTDwxV6efFeW3Q73Ai5TCwgz8Gp6KmyLAyNwoNQGHWxIrdWmg21NUpCFIFePsDiRm42MGdqIkhRZTKImEkqmwp7GO1opmaXQZD3QpIW5QVMWm4gt8+RuAgNP/EBQWHe9DUkpmC2nprNQCHdJ4603ovBv9rkCwj4ujEvOpYv+4xNcoK0ZaB6gWD5rQQCcV4cs4dPGK3VxJW4q1R1N+ahupEbEYk4ZJw82brEU9QxrU3KfLPnp/otZVctTqZwbyoNunlc+n3IgRb8ZOrM4jCCPB+naOCulbw8ZDJo2YQa2JsyVHGcQxZ5fx7gTL6O3JspCbBxCDWbPA=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(82310400026)(23010399003)(36860700016)(10067099003)(3023799007)(6133799003)(261022105027099003)(261021135927099003)(261102123227099003)(261028144727099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261026121527099003)(11063799006)(56012099006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	gh2RMRVdxLAqRGEblU9gOYPzVJSxjLtCMrOzS+bUNo8tWcX5g2MCU1/JyO6h+49OmYqWEwvGOhoAzRqzu+3+lI7mdQz3GHg8N2uJ4G7weVIYcgnMJQZ1JIbEyxxd3zW4GXZjUoWsEWYAniUWBkRQSIksXeNVAfG/CHyrC3h3ow6YyAJELlC1BhuSk0sVk04UQfU2ujVfo4JlCZucb/mTaOQy6J3GizQM8B059nUvntjYLcc9vhWJCZFHIVQAhsPqab+3ZxnkUo5+/wlPfKc0gwSEcdYWh9ic2ejm69mhCUxcb9FHRikkRyT11SeVthQkPS6XsXiy1NQeZj93xcdq6Jw/b1AfxJenQE0/+pm+DEaUk82icWZlcekNr2/eomFK6LAMbArQ7L1bPs2tFOpLuU1qUNwkWdZ6hR12YMQW5ATMcFVWAb8I7gsAVCaIyQPM
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 19:50:09.8898
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c0dd5bc-fbb2-4764-6293-08df5a1b75f2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN1PEPF000793FF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB999097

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
base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
change-id: 20261118-b4-pr60-5fd83c966e7a

Best regards,
--  
Nikhil P. Rao <nikhil.rao@amd.com>


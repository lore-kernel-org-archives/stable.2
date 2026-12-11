Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797167398;
	b=B8+dHVQhgtBe4NeoTnwrfl7cAL3siErfhEN+hF1SEa0LLLKeOsRzAqeQtQxM+0ju7cFB
	 7a9+w4xffQ9CPbr1qGMhGjyIVhWLjZGzjDzFEwt33P0XWOsbYhN239Kx+HSlOMoar8f4L
	 Xa65oJ5LHlbDVo8Qm1bBe7OKxjOR+YL7LVY2GjfaIUl/2sIm7Gj3pEC8TZpXOAplxRDdN
	 rF5wRAfEiWXNyH8gqx9DVQeYKOau4D8ZBeQaT9GtuqLy4NBaa0YAXFjH4Xwvvz2p0rwEA
	 wfpmgr3p4hNcKjx0gUip2Vq7AbR8JfAn0orvgIu0r4Jlp1WnTi5IjW2fUzAQE5XwOMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167398;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=KLyzt+Dqt/bUxH+f7kgCtIWohm7+G9TxUf5OsOjQSmU=;
	b=MVJoukCni058fnDu7dDBULxCh9/T1QwBAXZIaYdNWHWy1bN0G+/BbwRuMcdduI8QxJ4J
	 0E4JxJrUrOQ6/syE95W9/nLDBRj8M5NEnU5tInA2jJib9S7aIjziDyOqYTbQnCxr93OVT
	 hvE0wMwWHmH5Ef28DybVWgEyQAwTQx5HC5EIrCsZQm5JBUmSn0TrCOAtdjZ58lezINB1Q
	 fJIk6QtXo/fqG2O2EPrs6/yfVlCrDEVbyxJ9YxwzN6H6MICuIlmCl0b5WqDonU3/Oq7dV
	 0gT+2+WSuA1CjBWHoCjQsRs1etouDpoYYwluWJ1At1A26hLE/FBpTkZkuG3KB0OSJvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ypg7VyMf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.29
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010029.outbound.protection.outlook.com [52.101.46.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE526606A31D;
	Sun, 13 Dec 2026 13:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE526606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ypg7VyMf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c1oHiovWLxLoOSp9rIfQhavrYoY6ANROTn0GUTSoxbC/N0sWgN8DKEWPU3oWBxH0g0cXsQNj6WoO2x51wamNxuQdmRX2+/m1WGmlqmZ44z7G2xPPBKN6covWtEVXZHAWctuZ6OtRhR6kD7k6d53e+7pis97lIqpBBhxVzTCFNhPPJeM4HsBoU83BaGJJ+eBAzcXai37HXmbrLp7kzFoj8NK/5O46ORr0a3p9I3pfk3siJ6oz8dtGq3cWULU6/orPV5Fy4oUqsc6/OllfsmkSNN2cD4vxa8l2OpBTKJ6hFcdJWQmrB5jpwUTt2Br4jexcERK9Q92vYf2w6Z1kn2UYdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KLyzt+Dqt/bUxH+f7kgCtIWohm7+G9TxUf5OsOjQSmU=;
 b=jMX5rA2dRAiaigNPm01Bap60vvpNPzkmhPja0iOq6TDq/lzTW2fK1rbMJUniqeJQRRpD6njo/fkuVpFms8ULePepI2RuBYj+l1IF4uOzLWsGqLf2mz86C5sCf9zcdTNCj+2+tXP2J/5zW6lx9wyz/fzkuX4vr/Mi8lcguAoj5mHm5MKXmeMiFLEGCaicViXOU2qWQJC4TNhLL8E6MsOuPbOVGM67B6jOawYjgLX/eWPQOhijS7/1tmt7OS3HkoNxnUXrBEic/IYSYJ5R8LPndokpAJQ0RSmsIR3/wm9ItkKxwPunJTtS+XLW/Qw2KzDSzYAniJ/g4uTFfe3xwSfA0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KLyzt+Dqt/bUxH+f7kgCtIWohm7+G9TxUf5OsOjQSmU=;
 b=ypg7VyMfaIk4EsaCmsGP0Pppgt+SG7TYXCX9YYAJQGfoBflLIHlfC61oUUcC0wZm9gogPvBOcvsPRC3EuYd4d16jiKTssPXiedNLBBto+2tq6slxOjtWrJQM+kCk53jQVF4r+n//MtjKeYGAJmJUzoZgdonKuNa04+qHte8EYQ0=
Received: from CH0P220CA0014.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:ef::29)
 by LV2PR12MB5920.namprd12.prod.outlook.com (2603:10b6:408:172::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Sun, 13 Dec
 2026 13:09:52 +0000
Received: from CH2PEPF00016D4C.namprd02.prod.outlook.com
 (2603:10b6:610:ef:cafe::46) by CH0P220CA0014.outlook.office365.com
 (2603:10b6:610:ef::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.10 via Frontend Transport; Sun,
 13 Dec 2026 13:09:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF00016D4C.mail.protection.outlook.com (10.167.244.121) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:09:52 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 12:36:26 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <andreas.noever@gmail.com>, <westeri@kernel.org>, <YehezkelShB@gmail.com>
CC: <Sanath.S@amd.com>, <mario.limonciello@amd.com>,
	<linux-usb@vger.kernel.org>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	<stable@vger.kernel.org>
Subject: [PATCH 1/3] thunderbolt: Fix HopID leak in tb_path_alloc() error path
Date: Sat, 12 Dec 2026 00:05:53 +0530
Message-ID: <20261211183555.3905904-2-Basavaraj.Natikar@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211183555.3905904-1-Basavaraj.Natikar@amd.com>
References: <20261211183555.3905904-1-Basavaraj.Natikar@amd.com>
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
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4C:EE_|LV2PR12MB5920:EE_
X-MS-Office365-Filtering-Correlation-Id: 885c41b6-a9cb-4285-e1ae-08df591a6011
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|376014|23010399003|1800799024|11063799006|56012099006|22082099003|18002099003|3023799007|10067099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	cEZ9oWnDYuNd/2v2tUhsp0qsTKWpA2lQjmQZRMyrMz1prWKdanR1P3A/cyl6Z/9bWmI3BA3zngoMOWmNJKbmgvpmcMA0mKiKm2qg8DFm8GkqMZ99oG055y9RhMWgnDsB6+V5u/h02liCBioXLIji7plV310ChVD4ZbxwcVkqguLw2jTi/ZRdyzPdQ2/IREyjAq1w0+BYUvkNFGNWVEndX7kchTLvbriVXjcnRsjE61cLf86I0vAPQOzf3agSFB5AtDgdeJNbuaoFzdGHUQ5bLWAwJBY+5vQ1+O7oab95peilk8U5meX2fSbcnlKIKAFCp8Tp08B08gubgl13Y2HCDtoyjMyKsKhuePAsh0xHB6fNnv0fLjO/b6Dvk9MogLojJd2p39JBpw5HXT6udu14eKJaBOsDyLbvABUw21D7LgQNJn2pPn5uSrA7uSkABPseecQw9+SJUumnf5hzKRvtXB5mf2dVUD33BEQpSbBMQWCA53sB9z6C9vKgVuFHmTMtlIkX7fIoUuyOT69k7LX2CYQMJCHeQziAh03FTbkNhJ/GdfK5nHspk9TVo/osdROZQuliyNR9caRknKSYLcRr2rj7CY5uxG/RPguHLnwIMMZYhS/po/GuUsE8sZfQyz4BGX5UYYzvhWt834Ld8I+jG+/r0nC52kt80VkRJuG+hrrRkg0XWUQbZdb5qcPuLVYf7sxSDNAWRHVTJxInAKbw9A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(376014)(23010399003)(1800799024)(11063799006)(56012099006)(22082099003)(18002099003)(3023799007)(10067099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mv7ZGzlO6xas2L4lLiIHd9wUL8oJ1ZEcYhWlqYV1ufFK6Q6L87SJ1V19Tu4SOwTzxEiQcahZ07cLbk6mLFB0BKo2BZ9BtWlApwkbAOEg1Dxr3q1ky9MkOwGYwXacKYnSCkQaEd4Ku1EsBqg1VbKrZBn9ilwW2iQ+X9rYucin5FH3v+ZQ7WO8yYOrDpcD6MbZGMcOj/66Nj3JBtiMXTyzag4q+kD4qNy9a/AwG0GFsRtPhQbqGBrlsvNz56tEk4ShrMtfXUau8bTSUFKBNpS3AUuNXaOnOwqTWFRPn+K6agEAXMaebVLz77RaMdhP4NmDItXXphMpM7ieTNHg9anRpOgvh6fXm+pgCM6gPEkCweuaujZwlHW6GTz57vNT7KrRDXHOKkPrF3nkw/ig+hf4cJ3uFy+geSFkiyaQPySX9JIUkxkV3CnSEQydLW7bNdDz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:09:52.5142
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 885c41b6-a9cb-4285-e1ae-08df591a6011
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5920

tb_path_alloc() allocates the input HopID of a hop first and stores it
to path->hops[] only after the output HopID of the same hop has been
allocated too. If that fails tb_path_free() does not know about the
input HopID so it is leaked along with the router reference taken for
it.

This can happen when DPRX negotiation of a DisplayPort tunnel fails and
tb_dp_resource_unavailable() pairs the DP OUT with another DP IN while
the existing tunnel still has the HopIDs of the DP OUT reserved. After
that the leaked HopID of the lane adapter is the one the host router
picks for the next path over the same link, so creating a second
DisplayPort tunnel to that router always fails:

  thunderbolt 0000:c6:00.2: 0:6 <-> 2:10 (DP): not active, tearing down
  thunderbolt 0000:c6:00.2: 2:10: could not allocate DP tunnel
  ...
  thunderbolt 0000:c6:00.2: 2:11: DP OUT resource available after hotplug
  thunderbolt 0000:c6:00.2: 2:11: could not allocate DP tunnel

Commit 9e291fb1ad0d ("thunderbolt: Delay re-pairing DP IN/OUT if DPRX
negotiation fails") avoids the failing allocation in this particular
case but the leak is still there for any caller that asks for a HopID
that is in use.

Fix this by filling in the input side of the hop right after its HopID
has been allocated so that tb_path_free() releases it.

Fixes: 8c7acaaf020f ("thunderbolt: Extend tunnel creation to more than 2 adjacent switches")
Cc: stable@vger.kernel.org
Co-developed-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
---
 drivers/thunderbolt/path.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/thunderbolt/path.c b/drivers/thunderbolt/path.c
index 89d3046498ce..c795597ec8a2 100644
--- a/drivers/thunderbolt/path.c
+++ b/drivers/thunderbolt/path.c
@@ -276,6 +276,11 @@ struct tb_path *tb_path_alloc(struct tb *tb, struct tb_port *src, int src_hopid,
 			goto err;
 		in_hopid = ret;
 
+		/* Record it now so that tb_path_free() releases it on error */
+		path->hops[i].in_hop_index = in_hopid;
+		path->hops[i].in_port = in_port;
+		path->hops[i].in_counter_index = -1;
+
 		out_port = tb_next_port_on_path(src, dst, in_port);
 		if (!out_port)
 			goto err;
@@ -312,9 +317,6 @@ struct tb_path *tb_path_alloc(struct tb *tb, struct tb_port *src, int src_hopid,
 			goto err;
 		out_hopid = ret;
 
-		path->hops[i].in_hop_index = in_hopid;
-		path->hops[i].in_port = in_port;
-		path->hops[i].in_counter_index = -1;
 		path->hops[i].out_port = out_port;
 		path->hops[i].next_hop_index = out_hopid;
 
-- 
2.34.1


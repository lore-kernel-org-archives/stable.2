Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796295325;
	b=3zoIL5SM8QrPGZxNKnUhK62FjmSf7pNnnav4JpcD0WFHj8UQnws2JP5h2I4WreNWALCB
	 OpcvhG1bnWGOHuEW37PdK9DHYsjycZL/pw5gMEblLbQ+4plk2Mj18OpElLXaPhnuXxOHh
	 AtHhfDvbqq9TvHYQsj4+HIxbijB6ydIk7ksyUuPvW+VOwqcPmhbF5BmjhDJu56H3NBeGM
	 Zp3FhYC8Lvak+e/ojndHIh8i9ic8Sufh4/hozw5rwiLtYFL+pV5bmd4cd44YWdC2AOALM
	 Vm4n2y2xBJVGO18TJkNlcjsAhawOE5aPDWn8v+0IaDmWr1axM7vLVhAHpbr0qd/+UZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295325;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=ru4w0MvEwgf2ly10K8e5spwOaASW+ewFboWfRcTLjBE=;
	b=p9e8Z0RnUdNO77arpH/1U31L2a1eO0binBKAW/4HUbmpYaHydQBdkaVUk5AE/SsET/Nu
	 RzCF8qj0aAwkqQKeZlVCEEELifNSBmFAR4zTnYyDX0BsfxySJyFxD8qfqml1dGoR7kkZY
	 sLoGENavu79/OxXcrWy45WKYm/6Zhl4IzhxfptsfX3dzde58uzAZSqBWL6yRvYok14VEo
	 8S7ampcaboKHirjhDeJSkWEaT3umo06f/7NWSBAcWR01HoaDOjrQ+HjprNEJeDbaVNHHu
	 fdus9MDQ+SkXYA3VAob4f9bdjiKR/5OsLXqNcp1K+iyFQC+Bd4F71trCISrpNo1f3gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=FGRiVcBD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.68
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011068.outbound.protection.outlook.com [40.107.74.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A9E606A322;
	Thu,  3 Dec 2026 10:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32A9E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=FGRiVcBD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NwOiCRgrVZqSAG6iz0dMCJTj7W1U/4KHk5Kz+hrORJvu/hI3GtVqVSzCwoyKPweGeGVHIJy9Cgs3n4Jdaxcfd9uMXZbaeCsJ7p/uJTC7A7U9muZeITH7k0kXIpVEj7RQopYlRT/9daMPDB3xR8FXDCZlf4t5MRhqdb9m+Dq5qZbxsL4QTv+a8An1e+EX6SHi2GrpJfWLU3wo+XBvXoxWYsW6SRtHxzGvAoAU5kvKNzbUeYpBmQwWYGkUOtrRpx0Mf+xB8BLwzK6sPfjTkWS3BUZ9JNUtCSHaVTBLpBTZFmcwngDs3dgpJWK+ZSsrASgbH3XdGIQ3ndhU35WlrIYvmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ru4w0MvEwgf2ly10K8e5spwOaASW+ewFboWfRcTLjBE=;
 b=iNFMfreG9zCYtQKzbeygm4H9EqsToDlDclTzFtriF8GU0Bjuq1UKXPMJbD+10er5Km7igdIh6rG+1P3yxH9iMvpqPfrdcB4/9SH+xAU/6a13BpUZ2zZ7OWiir14UewV0L5xcSNqV36IgY2HNSbdnkzvthZPBjJbyvPEVh96xlNLNPXGcnDAdVYC4MbzEuOXXFmOG0nsV50uj+HAFtQ9Y3jEfnzWIBbhUr3WOgWVLvhgMBPD/RADtVDBQDPqP7WQrsfGZ6wK3KHrrMMLtfyyUVj0q9XPUSYRu1O2y+F7KhxuWIGbfp5fQwfqj6nTl3WLfRdnVrCTwN5zV+0O9iXTJaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bootlin.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ru4w0MvEwgf2ly10K8e5spwOaASW+ewFboWfRcTLjBE=;
 b=FGRiVcBDwZXnqzqfilrTyqipRf0IlXglVEl7Ip5fsQDLa1nCPYVJnptVtWrk28NwH6FgexnGKbOzznXz3yrmxIo3WlVfTvFQTjIIh/4xwmpyOl1kMiU60Usxc3GGh4uNeLVxte9bwSmGrVWWqQxCeLkDaWgd4PrXaOkQnT3bcfg=
Received: from OS7PR01CA0213.jpnprd01.prod.outlook.com (2603:1096:604:252::14)
 by OSZPR01MB9548.jpnprd01.prod.outlook.com (2603:1096:604:1d5::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 10:55:16 +0000
Received: from OS1PEPF0000D20F.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:252:cafe::44) by OS7PR01CA0213.outlook.office365.com
 (2603:1096:604:252::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 10:55:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D20F.mail.protection.outlook.com (10.167.240.38) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 3 Dec 2026 10:55:15 +0000
Received: from [192.168.1.82] (DEU-5CG4161SZR.adwin.renesas.com [10.226.92.194])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id F0222300064F;
	Thu,  3 Dec 2026 19:55:10 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Thu, 03 Dec 2026 10:54:36 +0000
Subject: [PATCH v2] i3c: renesas: Fix MDYAD(x) field length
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
Message-Id: <20261203-divo-ssgrlpcsrc-2966-i3c_mdyad-v2-1-04fc63ce9863@renesas.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OQQ6CMBBFr0K6dkxbYw2uvAchprQjjBFKOthIC
 He34AVc/MVLft7/i2CMhCyuxSIiJmIKQwZ9KITr7NAikM8stNRGSanAUwrA3MbX6Dg60KUxQCd
 37/1sPcjGXqRypfW+FFkyRnzQZx+o6h/zu3mimzbr1uiIpxDn/UFSW+/vsaRAgdZnmYPGa3mLO
 CBbPrrQi3pd1y9Zk6pu4AAAAA==
X-Change-ID: 20261001-divo-ssgrlpcsrc-2966-i3c_mdyad-0ba701c9add9
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>, 
 Diogo Ivo <diogo.ivo.sx@renesas.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796295309; l=1580;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=CGijNipb909LLi4NlgqRmDT6bNJazj8bG902oYPc4J4=;
 b=Kd+k85UL+LGM6uXGXjcjsHR1PYudnPQt53l+EYjEK1g6jjr3qAjNWuQwClh6jZLjm5bRUDJWD
 6NpNOQqLx/wBT73X+91Ho3S/z+K5UwLm75T7CemSDD7xzgODl34zwQO
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D20F:EE_|OSZPR01MB9548:EE_
X-MS-Office365-Filtering-Correlation-Id: 5be05169-3ce5-490a-e57d-08df512be9b6
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261021121427099003|261102123227099003|261026121527099003|261021123027099003|261009223027099003|261009221227099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	SUJZpHjdnJjJ3SJ03yRraLEvk40CgQ0rg/e4hk34nA7tj9abL7OiniZDrZRew4xhBEThHS9HLsYX5wt9LbzeO0/hyO1v1DAYfbf//JaHubLBhdkK13YwK2ZiHpyZSqriE173JsEtrvcte4XETfvZY5DDnqxrODKAT3X0pgKCajW5DxroaTWl46ZukXvzpK5I21Zp6wVROVV5+fD5RIp00IWMsx+adkKqG6IeBz+sPu+ptnRsEHxUJwH5y3J1mxL6A9KeJtItt8UoWG5m8oiG7iE95QXxIwnmE1XkgcJUPJ4rD7R8KmBabUo9EY/mg8upGEpVxMHoSUIpv67LVXgRmGAoEmws+hqvOnhRIB09UEmsfoZIYUmMbbdSZg5awWfYg2oJe/t6Y6kPrGkJONVqojth8sQytsODVkNEjj3xtabV4pBMHP3inYssZT610Bhhm11OQ3pk55EdQ3Ll0eLPUazHuPzGbelofKtD94Ut9Gi8qYlKiH1UILrHuL3wMf9TSCl+v6EdnUqEMWbWHxPMNmqWLh2PgJxy6SKQbYe33qG7OFTwyK7S9+EuPmleEvatx7L9hBzKrRX9aDlNp+WsZRB2Ll8gSWhe4oXFB86vCy7UHoaJn8vDfMLrLqidAx+Tc0seDn0Ses88x/cW5uDNBw==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261026121527099003)(261021123027099003)(261009223027099003)(261009221227099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	AWKT4kah7sk2ST0ZgK7czvdAKzJRG/SMY1k2cJDId8SD7MLpH49x8totedN8imtWSWcs5wIZWT0pWl0PCKGSEuEmEoH4dIQbDv1mGKmaJSOdDUNq1VLBy8P4fqGZJmvKNCrWa/ifYt8gu1wKYZZCtBG+U8zQ8U3vi5kN+NXMUb8/ZCnzw648D+aiMra7kqC5aXUb66nRxE4ASxEwZOt6qpDhfyoYxlYeVyY5O/xeH1i7VgUGYIzavKNIOfEZ6o1FCT6LgBHEGcdtce4HRELSDYEKxa63jFP+vOu5DIaYv6/GUEgY11PSOi49idypSJ61RV5U9SbCQ9CC5nhDtL9O8cLE86211HXkuhmZtUTXs0uV/6CgiT2i01UKFB/AiMuX8pZFOerxK+5uhoJ0AiCa0h+WHzT9HtLZGV1PqMSnqiG6DUxLvlpIClf1w284/Ew/
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:55:15.5779
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5be05169-3ce5-490a-e57d-08df512be9b6
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D20F.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSZPR01MB9548

Fix the length of the MDYAD(x) macro to be 7 bits as it represents an
I3C address, which is 7 bits. The length of this field was confirmed on
the documentation of the RZ/G3{E,L,S} SoCs.

Fixes: d028219a9f148 ("i3c: master: Add basic driver for the Renesas I3C controller")
Cc: stable@vger.kernel.org
Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
Changes in v2:
- Rebased on top of i3c/fixes
- Collected R-b from Wolfram Sang, Claudiu Beznea and Frank Li,
  T-b from Wolfram Sang
- Link to v1: https://patch.msgid.link/20261001-divo-ssgrlpcsrc-2966-i3c_mdyad-v1-1-2250225e6d20@renesas.com
---
 drivers/i3c/master/renesas-i3c.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/i3c/master/renesas-i3c.c b/drivers/i3c/master/renesas-i3c.c
index 28c0927a0179..8b264f72e55c 100644
--- a/drivers/i3c/master/renesas-i3c.c
+++ b/drivers/i3c/master/renesas-i3c.c
@@ -37,7 +37,7 @@
 #define  BCTL_BUSE		BIT(31)
 
 #define MSDVAD			0x18
-#define  MSDVAD_MDYAD(x)	FIELD_PREP(GENMASK(21, 16), x)
+#define  MSDVAD_MDYAD(x)	FIELD_PREP(GENMASK(22, 16), x)
 #define  MSDVAD_MDYADV		BIT(31)
 
 #define RSTCTL			0x20

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261001-divo-ssgrlpcsrc-2966-i3c_mdyad-0ba701c9add9

Best regards,
--  
Diogo Ivo <diogo.ivo.sx@renesas.com>


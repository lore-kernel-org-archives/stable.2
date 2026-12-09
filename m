Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830164;
	b=MAB2QVohn9blxKjJ9J5PSZqMhWyOFoUwUdzQpoIqv8oWvehYdLiLuyUAQ6dnnRBYsCSZ
	 H4ZU4lLaGGH2nt3PCmKuTD4UMX9dNb8bAqYxTFR+EZ5O9ry50RAUszdllD2lPs6XzK/oV
	 rJ4vA4w6wJK7uoPaLbObJHH8bhbDv8di0ONgq3e5RQ8xfK/HrLbP923qtDWYwigWjEsuJ
	 yNxH4ca8g8+XaBqGzzRCDEq/80O26IHvvE7Nni6wjfbmAoa1bAGTBEBoIG4WN9+lvmrPt
	 1MFHFZ4k8qaaBdOHDFCWTHxRssH0o4HEACQWOmcMF3/QzJ/xpbB+lUYo4EeP2AcSGmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830164;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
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
	bh=6ZW3CahFnmheo/u9qJ9FEQdEBffTtmBszZxQ+01UNN8=;
	b=eEpm080nSgAsnyK/jZ45zt7gB0VWPpvqMjIk9w5EDBOiJztSyBlX1yTqm9NjhOG6sfAF
	 JkBZ3uvGU5LM7BqXp9pV4hiKZRNSsIoxKe7NNx62GIs81nn6fDTqhy+lWcoYHEN1MeE69
	 0zJ+kbi9n4eH4LY9pOrgxXsjz1LRg/KBb2n7Ebb8ljP8iuybn+bdNI1jvSG1qhElRMvpY
	 OoLgDcA6rh1JJ5/qMvUJQHYUqTeZ3CLsMVVcusGTDi1zuFgGljutUEPK7w/ZErgy+KAcm
	 5zBSdvMaxFTaGTG77cPMhd+O1GuR7nCEdaauoWrrU/cpn2b5DmaB1xLWiOl5N+ufJUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=oW1wreK1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.17
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011017.outbound.protection.outlook.com [52.101.65.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DDD5606A689;
	Wed,  9 Dec 2026 15:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DDD5606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=oW1wreK1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uKc4OrNclxoWvClzeWhi5bwM50C3dp6J2FRR/WkL/4GuubBzhDw/LaANmcr5rjJVs79cgNRBwHk81FvZGeP6zNWGqLfJaEXQnm7TzSEVDAi578UIpLRtT+dSdoJlVhtoz0zfuFXVqLxeQR9lUv6H1llcbyHzpzlPtwacfrwZg9rnXoMLFAp8wBYK/QNnnXc6WLOsfXPagbs1l92sTJZTTkdIJtF+OicZOtWBR13Bd//Xl1q+vFPjrMx32Ck4U20UdllKHhsKiCFsfbmvQJgaGxJyXinZKtxbQeg6Of2dmedcfaZBvS3uNR9uRtS5aAD8QlxE/TFw6cq8aJN6jtsdbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6ZW3CahFnmheo/u9qJ9FEQdEBffTtmBszZxQ+01UNN8=;
 b=h92XJ/mP/vOxIKfA3BOR3JERf5BNaN83zi9l36t8cU992+7TCnhwMcKmE/RzidVSQ/EKVjMK5KjjdOaxF3ss2turcVqQZxPgrFmaGljU9j5iACNhaGrda51n7c8kgJY3/RzLRrRRPDS57xcMWxmPpEdxFE67F4xwe7l6dk0Cy6QDOvSyFJQ4GuYq69YxZWvslgaqeZ6QmQu7cd8J0d8kZjEnAfljnJSQc2NdrC/DtPOOPBzZNKBPTRccKc7w6z6lhLgl0L7209zpRZOmGHdpp4zN+/nZSUZE/jY7J9XTfInqwV6DucMzVzookKcer16qtG2CNwiJLYEprd6swuuVew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=synopsys.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6ZW3CahFnmheo/u9qJ9FEQdEBffTtmBszZxQ+01UNN8=;
 b=oW1wreK1cTfUdxETo5FJl6q2kefivuzbewnycniHH2pwasSMcC/Ey4EdALx3REdCfe+KLNNn/CJadIhwzcP9pmgiLV+0UDqKawS4ZYfPExQhzg7SGOI1JkeSN/CRz9zlPKLLbcmxt5KTZpKA4xIih8hL9S9uce8R3QBjtBoAhov6/Ggt+39aKxg+lFRv074dYsbwpzmxurHExZdFFWHyjARCYW+LOdvGuuj/KHtr9lYL8u9edHpma9Yyi9LZQ+uL1S74vhvsp9nQDZnnPaKu/ff9S6HvkWhf+USzkHe3M5q2FtVEvlvVpmjJk0Z7leKm4Noqcry0uJLRms5Rye1lkg==
Received: from AS9PR06CA0755.eurprd06.prod.outlook.com (2603:10a6:20b:484::11)
 by DU0PR10MB7589.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:402::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 15:29:17 +0000
Received: from AM1PEPF000C1ADA.eurprd02.prod.outlook.com
 (2603:10a6:20b:484:cafe::4) by AS9PR06CA0755.outlook.office365.com
 (2603:10a6:20b:484::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 15:29:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM1PEPF000C1ADA.mail.protection.outlook.com (10.167.242.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:29:17 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:30:25 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:29:14 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Wed, 9 Dec 2026 16:27:00 +0100
Subject: [PATCH v8 05/14] usb: dwc2: hcd: fix possible successive vbus
 supply enables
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
Message-ID: <20261209-dwc2-low-power-fixes-stm32-v8-5-d8faa41e00f2@foss.st.com>
References: <20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com>
In-Reply-To: <20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Douglas Anderson <dianders@chromium.org>,
	Stefan Wahren <wahrenst@gmx.net>, Artur Petrosyan
	<Arthur.Petrosyan@synopsys.com>, Amelie Delaunay
	<amelie.delaunay@foss.st.com>, Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	Jisheng Zhang <jszhang@kernel.org>, Felipe Balbi <balbi@kernel.org>
CC: <linux-usb@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>, <stable@vger.kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1ADA:EE_|DU0PR10MB7589:EE_
X-MS-Office365-Filtering-Correlation-Id: f6e49c9c-cb8c-44d7-4653-08df56093028
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|7416014|82310400026|18002099003|22082099003|10067099003|56012099006|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261009223027099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	Xu7UEqyySe/GMGcckTeUD6EeeKu8VxLPHksIYhKZLkPx0qDJ/zs3MEReivIjlpBb4BxtJsUk7uY6xhXhlO+Q1NB49xVa5NmNJi7SOR3OVHoorEWaIlY70VkBB20XKjZ1aOWJBaWOCGyfq3ceUyIkBlDIaY8ahAiK9L9jf0ixINlhMrpihLTbUrz+gVI7sQtxqHsBkcCcd2ZAcXYUjSprBriqjKI15ih/3JTZfgZhCHUEzLB9UJqcVJ92v4pkdULrVWfaWTpcDvkVJgx6KYjxRgNqDbDwCs/wt+Gf23qPMssE4q5FFDHvxj9VSj4f3v3eYIHHVMEyNYQ+Trr+Qm2VPypFtwkz4J3fDL4RGmo4QXlb1fFSHx8NtguKyR+leO9HDpL4N4zlw3q1pOTzMBggLax5bxtYg4zWFZzrjrSyfU/Oil9eR6Gn/CyDTZvOEBn5/6CIivK5kdxHrqpth+JS9XWuTtoUwVMOH4QkRaj+KP0rDIO4Fk7LypyySWxa9TEFq1Oi3zhlZ/jZcR933DId2C/dcuEqpkFhl8RC7xK77f3727/4DThxmufhi1b2UTbAr363r13cS11e5sMLDRSDoSlUnxmTu3sbpoVzSIEtwJPKZXTf90rB8Tc+RTIjb3GhWKMrs+e3oP4Ziqp/p2sJeGurzPdV7xj4xBYsgK+6wYqwF/VuuOLvC+nBHjIddnzKtVfBCKJ6MULI1kvCt8AroQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(7416014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cOvMQIFB1vgsfY8uq0U8B8ktzLNPhA+Xwswq5a21Y+bFPmK06tM5vHO+OtymLYl+qLoFr8eG6XGqeL+mnk/Xd2fomR3NnzCXGMywmRvzF1JFPupJvf3XOAiHdxWdoG8NUR2MUlmJf/gs5YcgfFGeggACJlpWEplEKXMqAqvnkM9d3G1FL1UMIuYZVu3sKiF87zEMoXnFIgCXwMycJOfZxXFduA7NZhEbTSa7dIz7Nd6i4sS7cTeou2mRpRX9/bBSBhhUao6s8DaxX1PvJikuUCOfI5fS1I7OSL2VSmFhx4Fi6db7YRpdJ5C8BIpnas/Pkt9L92PAGjTS/jtg3djyCCQv7OD1MghCSlA+ANj3D3S2rniBlvQqCAIMBHvqofO4Zl1LuDLW2xgrFYHXq0GFxo6XClRK0z4vDsrIEmEgCC+AgKn0kZG4rUr0KZChOS4X
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:29:17.1723
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f6e49c9c-cb8c-44d7-4653-08df56093028
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM1PEPF000C1ADA.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB7589

Relying on HPRT0_PWR value to call dwc2_vbus_supply_init() shows some
corner case resulting in vbus enable count to increase.
As consequence, dwc2_vbus_supply_exit call done when clearing
PWR bit won't disable vbus (for example upon suspend request).

Address two case that has been seen:
- In _dwc2_hcd_start(), external VBUS supply may have already been enabled,
  before entering dwc2_hcd_reinit (e.g. the controller is in host mode,
  without any device plugged).
- Upon resume from low power in case registers have been lost. In clock
  gating mode PM suspend flow doesn't disable vbus while in host mode:
  - dwc2_port_suspend() enters clock gating (it sets lx_state to DWC2_L2)
  - _dwc2_hcd_suspend() nothing more to do as already in L2.
  - _dwc2_hcd_resume() - checks HPRT0_CONNSTS. If it's not set (register
    loss) it sets HPRT0_PWR and call dwc2_vbus_supply_init().

Track VBUS enable state with a mutex-protected flag to keep regulator
calls balanced. Retain the HPRT0_PWR checks on hub POWER and RESET requests
to avoid introducing VBUS enables racing with role changes.

Fixes: cd7cd0e6cedf ("usb: dwc2: fix unbalanced use of external vbus-supply")
Cc: stable@vger.kernel.org
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v8:
- Retain HPRT0_PWR guards on hub POWER and RESET enables to avoid adding
  a VBUS re-enable race with role-change work, as reported by Sashiko.

Changes in v4:
- drop previous vbus_was_off boolean. Introduce vbus_supply_enabled flag
  instead and vbus_supply_lock.
- remove checks on pwr when possible as now replaced by this flag to keep
  balanced calls.

Changes in v2:
- Add a vbus_was_off boolean to check explicitly an off-on transition
  on port power, to enable vbus supply, instead of relying an XOR check
  that would be symmetric, e.g. wrongly enable it in case it gets switched
  off (1 to 0) as reported by Sashiko.
---
 drivers/usb/dwc2/core.h     |  6 ++++++
 drivers/usb/dwc2/hcd.c      | 36 ++++++++++++++++++++++--------------
 drivers/usb/dwc2/platform.c |  1 +
 3 files changed, 29 insertions(+), 14 deletions(-)

diff --git a/drivers/usb/dwc2/core.h b/drivers/usb/dwc2/core.h
index 54c040da0cae..fd0d3c865619 100644
--- a/drivers/usb/dwc2/core.h
+++ b/drivers/usb/dwc2/core.h
@@ -10,6 +10,7 @@
 
 #include <linux/acpi.h>
 #include <linux/device-id/pci.h>
+#include <linux/mutex.h>
 #include <linux/phy/phy.h>
 #include <linux/regulator/consumer.h>
 #include <linux/usb/gadget.h>
@@ -888,6 +889,9 @@ struct dwc2_hregs_backup {
  *                      removed once all SoCs support usb transceiver.
  * @supplies:           Definition of USB power supplies
  * @vbus_supply:        Regulator supplying vbus.
+ * @vbus_supply_lock:	Protects vbus_supply state and regulator operations.
+ * @vbus_supply_enabled: True if this driver holds an enable reference to
+ *			vbus_supply.
  * @usb33d:		Optional 3.3v regulator used on some stm32 devices to
  *			supply ID and VBUS detection hardware.
  * @lock:		Spinlock that protects all the driver data structures
@@ -1081,6 +1085,8 @@ struct dwc2_hsotg {
 	struct dwc2_hsotg_plat *plat;
 	struct regulator_bulk_data supplies[DWC2_NUM_SUPPLIES];
 	struct regulator *vbus_supply;
+	struct mutex vbus_supply_lock;
+	bool vbus_supply_enabled;
 	struct regulator *usb33d;
 
 	spinlock_t lock;
diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
index fc5eaff5b6eb..1d4990fc2b53 100644
--- a/drivers/usb/dwc2/hcd.c
+++ b/drivers/usb/dwc2/hcd.c
@@ -133,18 +133,32 @@ static void dwc2_gusbcfg_init(struct dwc2_hsotg *hsotg)
 
 static int dwc2_vbus_supply_init(struct dwc2_hsotg *hsotg)
 {
-	if (hsotg->vbus_supply)
-		return regulator_enable(hsotg->vbus_supply);
+	int ret = 0;
 
-	return 0;
+	scoped_guard(mutex, &hsotg->vbus_supply_lock) {
+		if (hsotg->vbus_supply && !hsotg->vbus_supply_enabled) {
+			ret = regulator_enable(hsotg->vbus_supply);
+			if (!ret)
+				hsotg->vbus_supply_enabled = true;
+		}
+	}
+
+	return ret;
 }
 
 static int dwc2_vbus_supply_exit(struct dwc2_hsotg *hsotg)
 {
-	if (hsotg->vbus_supply)
-		return regulator_disable(hsotg->vbus_supply);
+	int ret = 0;
 
-	return 0;
+	scoped_guard(mutex, &hsotg->vbus_supply_lock) {
+		if (hsotg->vbus_supply && hsotg->vbus_supply_enabled) {
+			ret = regulator_disable(hsotg->vbus_supply);
+			if (!ret)
+				hsotg->vbus_supply_enabled = false;
+		}
+	}
+
+	return ret;
 }
 
 /**
@@ -3448,11 +3462,9 @@ static int dwc2_hcd_hub_control(struct dwc2_hsotg *hsotg, u16 typereq,
 			dev_dbg(hsotg->dev,
 				"ClearPortFeature USB_PORT_FEAT_POWER\n");
 			hprt0 = dwc2_read_hprt0(hsotg);
-			pwr = hprt0 & HPRT0_PWR;
 			hprt0 &= ~HPRT0_PWR;
 			dwc2_writel(hsotg, hprt0, HPRT0);
-			if (pwr)
-				dwc2_vbus_supply_exit(hsotg);
+			dwc2_vbus_supply_exit(hsotg);
 			break;
 
 		case USB_PORT_FEAT_INDICATOR:
@@ -4312,7 +4324,6 @@ static void _dwc2_hcd_stop(struct usb_hcd *hcd)
 {
 	struct dwc2_hsotg *hsotg = dwc2_hcd_to_hsotg(hcd);
 	unsigned long flags;
-	u32 hprt0;
 
 	/* Turn off all host-specific interrupts */
 	dwc2_disable_host_interrupts(hsotg);
@@ -4321,7 +4332,6 @@ static void _dwc2_hcd_stop(struct usb_hcd *hcd)
 	synchronize_irq(hcd->irq);
 
 	spin_lock_irqsave(&hsotg->lock, flags);
-	hprt0 = dwc2_read_hprt0(hsotg);
 	/* Ensure hcd is disconnected */
 	dwc2_hcd_disconnect(hsotg, true);
 	dwc2_hcd_stop(hsotg);
@@ -4330,9 +4340,7 @@ static void _dwc2_hcd_stop(struct usb_hcd *hcd)
 	clear_bit(HCD_FLAG_HW_ACCESSIBLE, &hcd->flags);
 	spin_unlock_irqrestore(&hsotg->lock, flags);
 
-	/* keep balanced supply init/exit by checking HPRT0_PWR */
-	if (hprt0 & HPRT0_PWR)
-		dwc2_vbus_supply_exit(hsotg);
+	dwc2_vbus_supply_exit(hsotg);
 
 	usleep_range(1000, 3000);
 }
diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
index 3df9b198d1b2..1476dcdf259d 100644
--- a/drivers/usb/dwc2/platform.c
+++ b/drivers/usb/dwc2/platform.c
@@ -471,6 +471,7 @@ static int dwc2_driver_probe(struct platform_device *dev)
 		return retval;
 
 	spin_lock_init(&hsotg->lock);
+	mutex_init(&hsotg->vbus_supply_lock);
 
 	hsotg->vbus_supply = devm_regulator_get_optional(hsotg->dev, "vbus");
 	if (IS_ERR(hsotg->vbus_supply)) {

-- 
2.43.0


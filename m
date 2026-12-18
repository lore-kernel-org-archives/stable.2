Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591933;
	b=pdNcDZ6fQX8dRB7tnLfqRJjXMgiZ1L5IgZ3+d+VgtPYrbohRQWO2nyPDthlEgWLG9ui3
	 9L5x/8PetxsAcruLKlx95DvPmzNKQB3ET6cH6HmksFtvidnLvLAz8+ySrftNZIQ1DxaSZ
	 0v9EwjLJJZ5dWkga0fiv6ZLQWpMFju2HjpEYoruN5p9hUiXJ9RkHwgQ4sra/Ag8g0YEv0
	 BXc/vT+LLLUuO8XmYwgbVybEDYCm/2x0ovkH1lsgBzxltdVD0VpHovcdTBSAMricYhyxI
	 NfTPxEFKxENjBoJtZYkft+yhwQT1p90c/qRmS60uddpG5+QuuAGdHHNbqAuRnjNT+zA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591933;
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
	bh=ZAGdGp3Si7iqeS4tGGUhv7Mu88Hr03KchgXFJOdWBlM=;
	b=m2xxwWnJEW1G/wH3gzHux27SM1F6ZLgtkJfmBY8Q9QwaafVtgI0haczSJdrreEfrANQz
	 bt9gbqSaPiRTNVBkyclErjmbd45tXh6FdB+L9reGUeLfmG3elSrtIIHCuKNtDDhw+DDBL
	 71xCZO8V4Us+hOPDaQ2V9CeGa+8AWAFTcJxHlfSYd2OmbgyRsx5wvjUWj/0LplbV/J7AE
	 kYzmdWHoT0t2sK98XQ9MdpvcDUIJM86TtgUtlFsF4lIZMBr0Urvw3RGoCjEJgoA7UWJxF
	 K8thr0UwN2shLOOy5d0iohTnTuWjn0nLtrWZOm6llrlDK1XIdbQY5Gn2VJaM/ALpOGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=VSeWTgRb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.49
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010049.outbound.protection.outlook.com [52.101.69.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AA4606A339;
	Fri, 18 Dec 2026 11:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63AA4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=VSeWTgRb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OqRfuc10kP59T+4ktokJE1g9Q/1WmEa3RV7VJxKV5pquOY74DTUeJOevZb4XakAI15frb42FdAklRwO/ZfPt3qyHIbgzWsrnYlRL41QfFQj3yCvg1GgsoHKG/EcQsBERfpMSk7jSXZoaYj8iu45hqgo1EL+PUwiVe6XuafAvYTAoK/7tRfRPgqLFwlNTdXb5wbzpvQ+k6ARr+uvDhF03CF5VC7WklZI/IFW5bgZS0AhkLq8aJ/Tu3B4L4ckOlbQ5HXUhuHOz9XFLWbbpjduefAj1C5oCj7zHs3+cVAsM9glQQauGbNLBjwir8tpMgoGwQ6Dhu9OqSJuvuJhMEdEF9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZAGdGp3Si7iqeS4tGGUhv7Mu88Hr03KchgXFJOdWBlM=;
 b=XQo7R/68u6ET8LH06Amn1Grf/+QRYBA2wleQfv17VZ3zCxORfj10koOrMbhhNEZ5MLYJMaIeaE7GdT4sV/Nv6D7+17oylaiRDURI3nXCinAsg47qY136HudP1x7QKGShm7VIdB37y16Sp1V8jnEzOo429EfaHPf78R53dtY3T53RPuIxIWScO1Ha+KLLYsCPxKWJ3QAegAf0ee+3fvTmXtRwIDaNClb24TMoyXEK+XQ3juLlVsxTmd+ZVZ0RGnNwHEdiTSXtZfvzT1m0FVG5ci7K3tsAyHBaZDerlb2BRSXzc+jN+qmMQFDt6mmwxn7clGSRl3l3HSanSX+hgw11+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZAGdGp3Si7iqeS4tGGUhv7Mu88Hr03KchgXFJOdWBlM=;
 b=VSeWTgRb5Ucps7HEGHsifJYyE8rGRRhcJJhV6NIR8vTN6ap17rDlp3RK9F0OtxUKw5tabkMYfcZat6oUpXTGLXs6+TKcYYDUaf8B4HQAHBQX3etcJdE9mlrGWHSAx/5qf7+KPMMaOfaoVLTMPys1x0JSN4W0Hqbho8DCpOet39EmYVojqjsqyi8nxzGc+veMyyyp87hoJsl6bLTdYQ5Cm/Cd+nGz8r0LZlTPAtqgxxghPcn4ocbaUzmqJv/i+Jj0t8oOtXuLjsinpuBmKAcEr+FezCfxXOaMOeJ31fSNLqHhKYbkXKE6t2/TS345NYicIz0bRtS5eGuduhOQ+wZTmw==
Received: from AM9P192CA0019.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:21d::24)
 by AS4PR10MB6038.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:575::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Fri, 18 Dec
 2026 11:05:25 +0000
Received: from DB1PEPF000509F6.eurprd02.prod.outlook.com
 (2603:10a6:20b:21d:cafe::54) by AM9P192CA0019.outlook.office365.com
 (2603:10a6:20b:21d::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 11:05:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB1PEPF000509F6.mail.protection.outlook.com (10.167.242.152) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 11:05:25 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:06:49 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:05:24 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Fri, 18 Dec 2026 12:05:18 +0100
Subject: [PATCH v9 03/14] usb: dwc2: hcd: fix possible successive vbus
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
Message-ID: <20261218-dwc2-low-power-fixes-stm32-v9-3-3569e5ea52a0@foss.st.com>
References: <20261218-dwc2-low-power-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com>
In-Reply-To: <20261218-dwc2-low-power-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F6:EE_|AS4PR10MB6038:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c28e0d1-fd01-4ecc-74ff-08df5cf6d18e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|82310400026|7416014|376014|18002099003|22082099003|261021121427099003|10067099003|261022105027099003|261102123227099003|56012099006|261028144727099003|261026140227099003|261022075727099003|261021123027099003|261026121527099003|5023799004|11063799006|13003099007|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	v4IwPeaYXTMTZv3ius850Cfs1Bq27r+oYFXCYw9/tsHWvhn8DicSqOjR2el2wfk0fwfbrGV12HodQ/DdXOZO/zUQl2kDEzb8ZyAXFS9nCvys15qv1IaDshBa0i/2ZIkWWipxPZfgOn3fyu9H9ExeU8xpJSuFofesqAHCunt5i9C0PfgWkxXPe6ALAyL+sOyS1GRaJPxJV6f5mOWqaAwUI7kWEe+IgwpCJfSmV7wFxN61RFm8DiK8dTxj20EcbiclhGdODa4hMBC6I70g5CzMn0naG+fbvSqBXvUxCzDzJKMUKmWWyuqIiCI4nn1IlZL8CAbhRzTal7QTwlWUGwFCUIzzbRVfWXYZJR9/9Bsa4PZCoJ44KjPrb4Kl4XtyPbhvJwX2xpJU8OFabZUj0DB8tI+hPvmLvcf+AMmU8qFsAx9ng7Z0Br13c3ZUhgu6GnB5ZpTjn/vOfndmBJeK7pONWyWeT+GwLcCB07Q5pxGYzzJmELPLXnbO6bUpkJLl/q+9BtDPCOMauL0VnCgC9fRvc22piX7NCFiG3/PBURYNMyxvUN6TGoMIZriK7vAaxc9J+mFCHZG88rgd8Lwr3RxINlTyVsSDLDK1ZfrrK6FTRPR7fhMAV2a5AExFykgeTTHMVyKuwvcn8Sk5PWfUex7DYA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(7416014)(376014)(18002099003)(22082099003)(261021121427099003)(10067099003)(261022105027099003)(261102123227099003)(56012099006)(261028144727099003)(261026140227099003)(261022075727099003)(261021123027099003)(261026121527099003)(5023799004)(11063799006)(13003099007)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vo6kJddYZw3IDgW6DkQ/dIr5fSeEfS2uHsCXmER7FuZ0k0FoM65tF8JQ3f0vu0RFpXO8NORn5ziPsTo825qZBBIvd32gni53mG5gQ0o2wguHey2v2wyVFDZMXIgfZhRMPuDnXDR6sW/2unGUBj4sndi/aOumuR0WE7+581yX+cnlA/L6jocuOaD9fX6sIX/OE59hvvRGVh2wMe3TTW2Lhf6yoeipMtee5bF90+tZ+X8dwXJpll+1Yku4UdyZXcoweNHvZNQDxGSxfwkP75Cz4HDnsjP4gSQ1nl/WlFl8gETHI3p39KQxDRQg9iIXHop/KIr5HuQrusbQ79sZ9YsHMJufa6mLluH8Mdf/RYtpKeYI821k83C1p/5LbuEGCsqUAYVT00jTzRAmn6AHa1dWESVW1omVgmL8eci7IpJD3BncbuJDVBopwLxI79SbZYoE
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:05:25.6144
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c28e0d1-fd01-4ecc-74ff-08df5cf6d18e
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F6.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB6038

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
calls balanced. Hold the mutex across HPRT0_PWR updates and the related
VBUS supply calls, so they can't race and leave HPRT0_PWR and VBUS out of
sync. Retain the HPRT0_PWR checks on hub POWER and RESET requests
to avoid introducing VBUS enables racing with role changes.

Fixes: cd7cd0e6cedf ("usb: dwc2: fix unbalanced use of external vbus-supply")
Cc: stable@vger.kernel.org
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v9:
- Hold vbus_supply_lock across HPRT0_PWR updates and VBUS supply calls,
  addressing Sashiko's HPRT0_PWR/VBUS desync finding.
  https://sashiko.dev/#/patchset/20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com?part=5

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
 drivers/usb/dwc2/core.h     |  7 +++++
 drivers/usb/dwc2/hcd.c      | 74 +++++++++++++++++++++++++++++++--------------
 drivers/usb/dwc2/platform.c |  1 +
 3 files changed, 59 insertions(+), 23 deletions(-)

diff --git a/drivers/usb/dwc2/core.h b/drivers/usb/dwc2/core.h
index 1495bc75447d..4efe67148871 100644
--- a/drivers/usb/dwc2/core.h
+++ b/drivers/usb/dwc2/core.h
@@ -10,6 +10,7 @@
 
 #include <linux/acpi.h>
 #include <linux/device-id/pci.h>
+#include <linux/mutex.h>
 #include <linux/phy/phy.h>
 #include <linux/regulator/consumer.h>
 #include <linux/usb/gadget.h>
@@ -894,6 +895,10 @@ struct dwc2_hregs_backup {
  *                      removed once all SoCs support usb transceiver.
  * @supplies:           Definition of USB power supplies
  * @vbus_supply:        Regulator supplying vbus.
+ * @vbus_supply_lock:	Serializes HPRT0_PWR updates with vbus_supply state
+ *			and regulator operations.
+ * @vbus_supply_enabled: True if this driver holds an enable reference to
+ *			vbus_supply.
  * @usb33d:		Optional 3.3v regulator used on some stm32 devices to
  *			supply ID and VBUS detection hardware.
  * @lock:		Spinlock that protects all the driver data structures
@@ -1087,6 +1092,8 @@ struct dwc2_hsotg {
 	struct dwc2_hsotg_plat *plat;
 	struct regulator_bulk_data supplies[DWC2_NUM_SUPPLIES];
 	struct regulator *vbus_supply;
+	struct mutex vbus_supply_lock;
+	bool vbus_supply_enabled;
 	struct regulator *usb33d;
 
 	spinlock_t lock;
diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
index e01011c17275..9c30f1462083 100644
--- a/drivers/usb/dwc2/hcd.c
+++ b/drivers/usb/dwc2/hcd.c
@@ -131,20 +131,38 @@ static void dwc2_gusbcfg_init(struct dwc2_hsotg *hsotg)
 	dwc2_writel(hsotg, usbcfg, GUSBCFG);
 }
 
+/* Caller must hold vbus_supply_lock, also across the related HPRT0_PWR update. */
 static int dwc2_vbus_supply_init(struct dwc2_hsotg *hsotg)
 {
-	if (hsotg->vbus_supply)
-		return regulator_enable(hsotg->vbus_supply);
+	int ret;
 
-	return 0;
+	lockdep_assert_held(&hsotg->vbus_supply_lock);
+
+	if (!hsotg->vbus_supply || hsotg->vbus_supply_enabled)
+		return 0;
+
+	ret = regulator_enable(hsotg->vbus_supply);
+	if (!ret)
+		hsotg->vbus_supply_enabled = true;
+
+	return ret;
 }
 
+/* Caller must hold vbus_supply_lock, also across the related HPRT0_PWR update. */
 static int dwc2_vbus_supply_exit(struct dwc2_hsotg *hsotg)
 {
-	if (hsotg->vbus_supply)
-		return regulator_disable(hsotg->vbus_supply);
+	int ret;
 
-	return 0;
+	lockdep_assert_held(&hsotg->vbus_supply_lock);
+
+	if (!hsotg->vbus_supply || !hsotg->vbus_supply_enabled)
+		return 0;
+
+	ret = regulator_disable(hsotg->vbus_supply);
+	if (!ret)
+		hsotg->vbus_supply_enabled = false;
+
+	return ret;
 }
 
 /**
@@ -3166,7 +3184,8 @@ static void dwc2_conn_id_status_change(struct work_struct *work)
 
 	/* B-Device connector (Device Mode) */
 	if (gotgctl & GOTGCTL_CONID_B) {
-		dwc2_vbus_supply_exit(hsotg);
+		scoped_guard(mutex, &hsotg->vbus_supply_lock)
+			dwc2_vbus_supply_exit(hsotg);
 		/* Wait for switch to device mode */
 		dev_dbg(hsotg->dev, "connId B\n");
 		if (hsotg->bus_suspended) {
@@ -3447,12 +3466,12 @@ static int dwc2_hcd_hub_control(struct dwc2_hsotg *hsotg, u16 typereq,
 		case USB_PORT_FEAT_POWER:
 			dev_dbg(hsotg->dev,
 				"ClearPortFeature USB_PORT_FEAT_POWER\n");
-			hprt0 = dwc2_read_hprt0(hsotg);
-			pwr = hprt0 & HPRT0_PWR;
-			hprt0 &= ~HPRT0_PWR;
-			dwc2_writel(hsotg, hprt0, HPRT0);
-			if (pwr)
+			scoped_guard(mutex, &hsotg->vbus_supply_lock) {
+				hprt0 = dwc2_read_hprt0(hsotg);
+				hprt0 &= ~HPRT0_PWR;
+				dwc2_writel(hsotg, hprt0, HPRT0);
 				dwc2_vbus_supply_exit(hsotg);
+			}
 			break;
 
 		case USB_PORT_FEAT_INDICATOR:
@@ -3655,12 +3674,14 @@ static int dwc2_hcd_hub_control(struct dwc2_hsotg *hsotg, u16 typereq,
 		case USB_PORT_FEAT_POWER:
 			dev_dbg(hsotg->dev,
 				"SetPortFeature - USB_PORT_FEAT_POWER\n");
-			hprt0 = dwc2_read_hprt0(hsotg);
-			pwr = hprt0 & HPRT0_PWR;
-			hprt0 |= HPRT0_PWR;
-			dwc2_writel(hsotg, hprt0, HPRT0);
-			if (!pwr)
-				dwc2_vbus_supply_init(hsotg);
+			scoped_guard(mutex, &hsotg->vbus_supply_lock) {
+				hprt0 = dwc2_read_hprt0(hsotg);
+				pwr = hprt0 & HPRT0_PWR;
+				hprt0 |= HPRT0_PWR;
+				dwc2_writel(hsotg, hprt0, HPRT0);
+				if (!pwr)
+					dwc2_vbus_supply_init(hsotg);
+			}
 			break;
 
 		case USB_PORT_FEAT_RESET:
@@ -3694,6 +3715,7 @@ static int dwc2_hcd_hub_control(struct dwc2_hsotg *hsotg, u16 typereq,
 			/* ??? Original driver does this */
 			dwc2_writel(hsotg, 0, PCGCTL);
 
+			mutex_lock(&hsotg->vbus_supply_lock);
 			hprt0 = dwc2_read_hprt0(hsotg);
 			pwr = hprt0 & HPRT0_PWR;
 			/* Clear suspend bit if resetting from suspend state */
@@ -3712,6 +3734,7 @@ static int dwc2_hcd_hub_control(struct dwc2_hsotg *hsotg, u16 typereq,
 				if (!pwr)
 					dwc2_vbus_supply_init(hsotg);
 			}
+			mutex_unlock(&hsotg->vbus_supply_lock);
 
 			/* Clear reset bit in 10ms (FS/LS) or 50ms (HS) */
 			msleep(50);
@@ -4269,6 +4292,9 @@ static int _dwc2_hcd_start(struct usb_hcd *hcd)
 
 	dev_dbg(hsotg->dev, "DWC OTG HCD START\n");
 
+	/* Keep HPRT0_PWR set by dwc2_hcd_reinit() in sync with VBUS. */
+	guard(mutex)(&hsotg->vbus_supply_lock);
+
 	spin_lock_irqsave(&hsotg->lock, flags);
 	hsotg->lx_state = DWC2_L0;
 	hcd->state = HC_STATE_RUNNING;
@@ -4312,7 +4338,6 @@ static void _dwc2_hcd_stop(struct usb_hcd *hcd)
 {
 	struct dwc2_hsotg *hsotg = dwc2_hcd_to_hsotg(hcd);
 	unsigned long flags;
-	u32 hprt0;
 
 	/* Turn off all host-specific interrupts */
 	dwc2_disable_host_interrupts(hsotg);
@@ -4320,8 +4345,10 @@ static void _dwc2_hcd_stop(struct usb_hcd *hcd)
 	/* Wait for interrupt processing to finish */
 	synchronize_irq(hcd->irq);
 
+	/* Keep HPRT0_PWR cleared by dwc2_hcd_stop() in sync with VBUS. */
+	guard(mutex)(&hsotg->vbus_supply_lock);
+
 	spin_lock_irqsave(&hsotg->lock, flags);
-	hprt0 = dwc2_read_hprt0(hsotg);
 	/* Ensure hcd is disconnected */
 	dwc2_hcd_disconnect(hsotg, true);
 	dwc2_hcd_stop(hsotg);
@@ -4330,9 +4357,7 @@ static void _dwc2_hcd_stop(struct usb_hcd *hcd)
 	clear_bit(HCD_FLAG_HW_ACCESSIBLE, &hcd->flags);
 	spin_unlock_irqrestore(&hsotg->lock, flags);
 
-	/* keep balanced supply init/exit by checking HPRT0_PWR */
-	if (hprt0 & HPRT0_PWR)
-		dwc2_vbus_supply_exit(hsotg);
+	dwc2_vbus_supply_exit(hsotg);
 
 	usleep_range(1000, 3000);
 }
@@ -4422,6 +4447,9 @@ static int _dwc2_hcd_resume(struct usb_hcd *hcd)
 	u32 hprt0;
 	int ret = 0;
 
+	/* Keep the HPRT0_PWR update below in sync with VBUS. */
+	guard(mutex)(&hsotg->vbus_supply_lock);
+
 	spin_lock_irqsave(&hsotg->lock, flags);
 
 	if (dwc2_is_device_mode(hsotg))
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


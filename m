Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796640638;
	b=fwiy+UfueIf3ODOHfrHWKZciPTIPcbvd+UbVG7SaHSYicWRkh2TC17zmd6csJDqiSMY5
	 g+YKU8YnW5RZsz02hTisEl3oLP5BwJeSl7HYQ02k/hIWQsyVGujgRVcbe+v8M50RAL7Z4
	 qPwVNx5kzP8W4SRjX093GI0CsrRXekyKJSl2YaltmatqL6yhs9UoLTgBhC8rT3Ltg7LUM
	 nMYLD3pzvl/G9UzxPEVi8abq8AAMy72kQHW/kpcf5136j1mvP2KKC/YOXfiqIWTiaala4
	 PFDW++LwrQmNZxTpimmVwTkEOwoOYQcQyXnJixNTrFDxwjctCIn+vJR/3SPRJJeGXaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640638;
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
	bh=w22fhzVlwELTR0T/1wNOrMVcQvFv1vKcJ720jbmas34=;
	b=xIgrE/VV+4vB83d65IP3i2e60mUxzQjsUxRHxah7hyH/yHZhoc3WYbewGbpfKZGECyqK
	 Q0ijo70vdN1qZdaqyNelgT3CsKTnqD7UJEmN2Ao82p+hdwcMoWdW/4AMwCxFoKYUfVNQm
	 9noMBKBsf6aOXzTkoFfVaQjaWkGguXR4sbfTNz8EZrNHQMrgb0o2ObU5gL4Yrgn/26Y/A
	 BZXXFinf8d4N1b7RB+O8ORzjkpiIRsiXypC08USiQ8tGqypucUlyUCA309wTnFI5+PQTQ
	 cuiacUPjAFKfosV4vENF4IB3aJx1JEZdT8hUqaLcIrKuqJDOzV8zP7qqlLT5aavK7SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gzC29CL1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.46
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010046.outbound.protection.outlook.com [52.101.69.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA46A606A330;
	Mon,  7 Dec 2026 10:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA46A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gzC29CL1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ieH/Zu3oeiIlAsS4Bj1u15nixOC58o76VJTb4tSNQIAQ9zJ3uhsm9dSe+L7AseRKkTQEATjpgGL1kB6plHfvaJpZzLu8QseIqp9J4UDOmoTO6YBW3JpQL41Ydn3tDd7yWbcwalQVu3pm0KFiYJETDgd0qBiT02brgPR7+LU7DV5v/NRjlUV74zh+vHlvFbzTB97LyaiDw7/qz9h81cIDk5GGRV7acw+aWHK8kb4VEXa9oYT6ql9rCNVxm/pfnHZsvSCDv6cUptxQDjm6EHTTLGPp2lXwU+mAolKOA6AaNrgE6DZoBNX7c14aF/RG6KcaTyI38y9mStwmSVt2X8ynLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w22fhzVlwELTR0T/1wNOrMVcQvFv1vKcJ720jbmas34=;
 b=nX7EWTQK6fr3gZ9YDZG2vvp78Rmut6fjhgOcTJsnQv4MwF6lid7gXhrgPlaxZmYXCusM2jzlxop7zTWzbivx/zXTLK5XVmNbJnR+neP6UlCgpBkMYW6oZq8JgPjUZAVlS9a9EtS+r/+byp+aS523Sap5j2I5WUgLc6kzhq2b25qHRSkSGNNydxQYIIGtvk4Er49AHF/tAcZybAoR00BY1bJqsORlARFltvwMwHIGAPowkCTIC4f7dTNpX+KrI5lgoJmYBLTdqe/hKqUNEaZIwOyvXY1VjMy7yZ8RP4ft9Qcxij9XJRdKPq9wrmgqL8aPs7puT1P69LU7Y3rBoWZNWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w22fhzVlwELTR0T/1wNOrMVcQvFv1vKcJ720jbmas34=;
 b=gzC29CL1lh1bNmBCXrTG+VUeeMadKVopmTIP++CyH8Iajr0zVyudkRIpuwEaacx0en7pIEf4H+82DmDrH2j+pjblpelC2S2FphzqMxTkp0oPnZEtJfmyRKWSR30QvdUGuJT/xSBUTyNlhqU6NZBgXNW7+Pb1msVPjGLI+LywYSW2OCC5CpOnDq1NFJysa2HAgPZVtccCxXJId2LV7mwAVg1keuewUJOKEVr9HG5acf+djXaLTIPZSlUYKOCUXIFLavmAMsJbPja0Cd7DSz7dn+yOFoj2hERJqGiWlHSWRm4/QN9wX5ECx6xxEsDyeqSPWmIkjwxCg8r2mvxlDbD5Lw==
Received: from FR4P281CA0168.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:b7::10)
 by AMBPR10MB9305.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:6a9::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 10:50:32 +0000
Received: from MI3PEPF00008485.eurprd02.prod.outlook.com
 (2603:10a6:d10:b7:cafe::3e) by FR4P281CA0168.outlook.office365.com
 (2603:10a6:d10:b7::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 7
 Dec 2026 10:50:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF00008485.mail.protection.outlook.com (10.167.240.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:50:31 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:51:37 +0100
Received: from localhost (10.252.7.104) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:50:11 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Mon, 7 Dec 2026 11:49:08 +0100
Subject: [PATCH v7 05/12] usb: dwc2: hcd: fix possible successive vbus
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
Message-ID: <20261207-dwc2-low-power-fixes-stm32-v7-5-fd6360a5950f@foss.st.com>
References: <20261207-dwc2-low-power-fixes-stm32-v7-0-fd6360a5950f@foss.st.com>
In-Reply-To: <20261207-dwc2-low-power-fixes-stm32-v7-0-fd6360a5950f@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF00008485:EE_|AMBPR10MB9305:EE_
X-MS-Office365-Filtering-Correlation-Id: 69a0ec78-0767-407b-9da5-08df544fea4b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|7416014|1800799024|376014|5023799004|11063799006|18002099003|22082099003|10067099003|56012099006|261026121527099003|261102123227099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	rk+pU58iBGTyUiK9D1P1VW1YO0waYry4oCLtMxrw4syeWm1EjTWSVx2iO3Fk8p9rtDnl5PTA/tCyBKXnpNSbA07uKURohADzsnJ+ybAvx1vY2UaXyH1YIhtGYS6YW2/bBRoJhxyCLcjGw2n3/2TsaR1lCc+EdnlSecP9pavoI8m4GnswQQYvmXQyOMhq2AwBQNzwL/3dya2inY8amQXzyQR4UsjG/agR1lVGXF5Jxr0mEe6fgHB5vXckfV4y0MdNXX1EWpbYVOfOi8p2YbFvtQslh5hT6/JZqe/PxAAgXIUzcGtCKeAs8Dq/6wCbLlzmh4QvBfewYdqdknPJWcVGJ3jjoFzL5gkL3MbvIoS7QBETOHfHXf8QiyPEtGVF9zLtnvmZriEhlx7KzjFRt6Fqfluhp0CTOZTTKoKtCfdt4GohqeLlFIwSeJvnpDFnQUur2jVZAou9mzMp0ZDCXgr5+IuscUiGBCLfNcj4Aw1wdc3NnmIr/iP0dWENsl+75Bf/vWmbECfMjJAqYnNRnzLh1h/rtWZ+c3Qp0gBbc7cO25yGX3w2xtq1j79NnwpWVx6p30tHpEIPx+zCpJlLU4+DJMFXqGTbFHpI/sll9gCMW9avo/VY6sbgWJAv91f00XjRbkHRLeQHJAsysjo9kteeDWYEReeJ9x2ZKfupF0Tz5nw8togNcj0C48htgKBPI2GcTgxmRoFx/ZFGqaDOqDM1SQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(7416014)(1800799024)(376014)(5023799004)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NO+wG+sgqpBQrVG97lN1GB+E2inMyD14eeOuMwRzCEgsLYpe3HcKbCr1R3e3mqu59QH/wKUqy1av6Rx6vSNnPp6Y57qbV+PyR0BId2HQebHRzeuo7Lu4g80D4lOahTCnXWJFTeLVwsLFTrgMbpNk+cmCMsSBJWXHd1U7pCSAxcvSOHxKS3VKkdJcrJA5wUYfsFBz4IUfLse7zkji/zSpFyZe9Ue7mg1r8k/NCJ9b7+MYLACsC1G9iA0dm/P+hKKVtxDG5teNSQcqOzTbsCrMkmDnKZQHjISY65kVzZ7FEqUYUlQp96RmRiTd3Xs6UO+MVl9HUpgmuzTdeMdBEj7aGaodXuawkYWr6CHLcJIshttcTsgeFgq+i3UCz/nlctrP9PWg+X2DUsLY6lRVqEnk1ylHY2+GMH/FuTKvPTbTYkhpElmcfxvW+DUMTsxGnbTX
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:50:31.9419
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 69a0ec78-0767-407b-9da5-08df544fea4b
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008485.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR10MB9305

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

Fix this by adding a boolean flag to balance vbus enable/disable calls
instead of relying on HPRT0_PWR value. Clean the existing checks on pwr
bit. A mutex is added as dwc2_vbus_supply_init/_exit calls can run
concurrently from hub_control and dwc2_conn_id_status_change.

Fixes: cd7cd0e6cedf ("usb: dwc2: fix unbalanced use of external vbus-supply")
Cc: stable@vger.kernel.org
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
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
 drivers/usb/dwc2/hcd.c      | 45 ++++++++++++++++++++++++---------------------
 drivers/usb/dwc2/platform.c |  1 +
 3 files changed, 31 insertions(+), 21 deletions(-)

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
index fc5eaff5b6eb..1820ffbd7c99 100644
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
@@ -3403,7 +3417,6 @@ static int dwc2_hcd_hub_control(struct dwc2_hsotg *hsotg, u16 typereq,
 	u32 port_status;
 	u32 speed;
 	u32 pcgctl;
-	u32 pwr;
 
 	switch (typereq) {
 	case ClearHubFeature:
@@ -3448,11 +3461,9 @@ static int dwc2_hcd_hub_control(struct dwc2_hsotg *hsotg, u16 typereq,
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
@@ -3656,11 +3667,9 @@ static int dwc2_hcd_hub_control(struct dwc2_hsotg *hsotg, u16 typereq,
 			dev_dbg(hsotg->dev,
 				"SetPortFeature - USB_PORT_FEAT_POWER\n");
 			hprt0 = dwc2_read_hprt0(hsotg);
-			pwr = hprt0 & HPRT0_PWR;
 			hprt0 |= HPRT0_PWR;
 			dwc2_writel(hsotg, hprt0, HPRT0);
-			if (!pwr)
-				dwc2_vbus_supply_init(hsotg);
+			dwc2_vbus_supply_init(hsotg);
 			break;
 
 		case USB_PORT_FEAT_RESET:
@@ -3695,7 +3704,6 @@ static int dwc2_hcd_hub_control(struct dwc2_hsotg *hsotg, u16 typereq,
 			dwc2_writel(hsotg, 0, PCGCTL);
 
 			hprt0 = dwc2_read_hprt0(hsotg);
-			pwr = hprt0 & HPRT0_PWR;
 			/* Clear suspend bit if resetting from suspend state */
 			hprt0 &= ~HPRT0_SUSP;
 
@@ -3709,8 +3717,7 @@ static int dwc2_hcd_hub_control(struct dwc2_hsotg *hsotg, u16 typereq,
 				dev_dbg(hsotg->dev,
 					"In host mode, hprt0=%08x\n", hprt0);
 				dwc2_writel(hsotg, hprt0, HPRT0);
-				if (!pwr)
-					dwc2_vbus_supply_init(hsotg);
+				dwc2_vbus_supply_init(hsotg);
 			}
 
 			/* Clear reset bit in 10ms (FS/LS) or 50ms (HS) */
@@ -4312,7 +4319,6 @@ static void _dwc2_hcd_stop(struct usb_hcd *hcd)
 {
 	struct dwc2_hsotg *hsotg = dwc2_hcd_to_hsotg(hcd);
 	unsigned long flags;
-	u32 hprt0;
 
 	/* Turn off all host-specific interrupts */
 	dwc2_disable_host_interrupts(hsotg);
@@ -4321,7 +4327,6 @@ static void _dwc2_hcd_stop(struct usb_hcd *hcd)
 	synchronize_irq(hcd->irq);
 
 	spin_lock_irqsave(&hsotg->lock, flags);
-	hprt0 = dwc2_read_hprt0(hsotg);
 	/* Ensure hcd is disconnected */
 	dwc2_hcd_disconnect(hsotg, true);
 	dwc2_hcd_stop(hsotg);
@@ -4330,9 +4335,7 @@ static void _dwc2_hcd_stop(struct usb_hcd *hcd)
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


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830243;
	b=LggbUafOia7HXhUBkhmx5Vr0oqYOzSYnm2svXRcCIOwJem/GTmVIx6DvA5dDjw4PZJE+
	 2sDItMZP9MCkzmdh6s5SLQOSBh33xmtzEXRMoGpMF9UN1XO1/11MwPiEOI453FGfIu/4O
	 /EIQtzV3vkIjQVdOsIfJNWlKmW6hhsN5vWD3XADtdHr1W/IuzZW2mNmU8kqQR6bNx+OQu
	 2wtx0D1IoUErOS4gg2ifCLUWC3MSH74QRzNNrMxDv+nvSrs7AHO+p23fYMycJrnJfuzSk
	 kvFEEfPuKi3OoHSjyQ2SAitLQk9FTZ192auliWXuQiGrh9vhbknxvBfHBQB2ey7wg5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830243;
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
	bh=meX6cJSO9EIcQLuE4iOPbXCZkU5XYXAQ1Y4FL5bvrMQ=;
	b=CZYC1FjKdPJXSuBTFxZGkiy96oJCyAvTM2q31Wy4e9WmgnbphU3U71QKbKHXu5hfN8yl
	 v8khwchQHPi2yr6R//CUnBv1VJtSXcQJt7eMpt57Chl7NkRsRxzzzhzXWgidVeX3G08ls
	 phhV2mP2GET5ZIx4PQovGC0PgJ1HcCsabtWdMUXgkOExTKSvPX6Y0K5ZV5F07SPNmboqT
	 JWhwpDTyanZzGZ4p7B52eXvAiBrwjqPkkU3AaAnPir4m6hBPSNTA65cJ9e+hOqN/lQt7s
	 PfdOfQ2pZ0w1TxS9CMccMeeHU6zZfQsolaP/W2+GL2cq+Ro7KFL5ata/Buml2giDy+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Ghe5A6Lc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.7
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013007.outbound.protection.outlook.com [52.101.83.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991ED606A32D;
	Wed,  9 Dec 2026 15:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 991ED606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Ghe5A6Lc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ci+BRL4D5pDCkUFwQ11BJTxiD3e7ewib3SBn/UgdETRUdmJaW6aM+hFh7mlmelbJY/vCxonle5KTghbxKypKClzzfCvPWSJeLJ3MoEtY5ew7lWnOGhYJDSNj0GsumEnQuZEz9bdrgEDnMbJlRrTrjQtFMb5WJ+BeMYEmZenzm86dpK+om7cCMHrTe9ipDBcowuE1TQ5+h1i/Sj3lCSPfTMTOYQyvXNWBkGyeLyDHYb9JUjkf4CZupNPfn6zcQRMy/uf9aAOdZccaBPJ52dm8/cHe0tIC06e2Trj6I6Zjs4QMcFp0uJdxFSokjLBKUaWfMDvaHB9a6xd7cEkZB9b+eA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=meX6cJSO9EIcQLuE4iOPbXCZkU5XYXAQ1Y4FL5bvrMQ=;
 b=U4Eu+HpWsIzew3GdVgfokkKyejm3nAAeXEPbv7MRODA0hZTI6UxQDqmhHkadlD5O+A8yWkSlmZFgj4Oo5lmNrK/Wqrq5fknhorXl2fU07e/kd/fMP1zt0wEm56PGs4bspofQHx5YNLE6j0Oqex5j9ArAzFv5UxM2HArWPKgMAVdOjW2bUeR5NepWins+t1W32sXPyfnFND0kP8aGSwfBodFWosCySI1ToodLvugUdq+QxaJThlwqI6aLtD3YkosWnJeahMPRoRUfYtFGF9RPDcGczCjSU+E6Nha1KSGuIFLE9TusWL2b3bbkEGaqxwiIQK+lzhKRVoxMA18UdlrxOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=synopsys.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=meX6cJSO9EIcQLuE4iOPbXCZkU5XYXAQ1Y4FL5bvrMQ=;
 b=Ghe5A6LckA09Arvh7Ej9qhx31rRBMffCYfVfw93LfML2fNyIGyCnXlzgrr4jqOzytTx5Ea/71LInlDoWB5M1pW8w/O09phjgmoieYlNA79JtfFepNi2xpfZ/5do5MCyriEzgRLRXpZSf1y8kp0wga/LiD0k9Aq4CcEqE5gN58Lz9zdi4PRJu09fhEewh8XVfEjP0GYzhW0D4tz9j4n1vRYAPiE1EZb9pW1WOfx/dHrd9zL2mIAL2aT+92VG7i3DmhT069qlfLX+Nb3zqPA+Vc7pMplr1jG6MjqY6mQ6q84N0pM8Fkof95iYdYuizOLWjz+uwMNQojxfWO7/2bxZIJg==
Received: from DUZPR01CA0278.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::23) by VI0PR10MB8645.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:800:23a::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 15:29:16 +0000
Received: from DU2PEPF00028D00.eurprd03.prod.outlook.com
 (2603:10a6:10:4b9:cafe::40) by DUZPR01CA0278.outlook.office365.com
 (2603:10a6:10:4b9::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 15:29:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DU2PEPF00028D00.mail.protection.outlook.com (10.167.242.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:29:14 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:30:37 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:29:14 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Wed, 9 Dec 2026 16:26:59 +0100
Subject: [PATCH v8 04/14] usb: dwc2: fix a possible interrupt storm on
 stm32mp1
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
Message-ID: <20261209-dwc2-low-power-fixes-stm32-v8-4-d8faa41e00f2@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D00:EE_|VI0PR10MB8645:EE_
X-MS-Office365-Filtering-Correlation-Id: 25feefdb-0247-4eec-0316-08df56092eb2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|7416014|22082099003|18002099003|10067099003|56012099006|261026140227099003|261026121527099003|261021121427099003|261028144727099003|261021123027099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|5023799004|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	UgmW3FiGQ7r5P8P5n8RaZXwPVxninNDLX3KVRbgmEbX2MvhGX5nI7Ro9B/SOJ+IBGMfqKhtRnoAHgGNsfzMaA9SiVh6KJWih4EZEQdh/rn0M4HiytJ8Uo0xZy/728DRrwxPpe00m8eF7WxwtJ12+/t/17QXvYYpGalbIGB0WsgxMEaSQY4xwrN2m0lT39wPd5E8kwUuoUHI4evXBXaOyS+tdxKwgatWfX9nQliTtF1DSgh2CwaRmObzCo5v+Tf53GHNtMhpVqF3f78/j8OAC6dsosG8edZXuDRvdXuYVPlICOBJVIW+yxPX5yB9XqTy3230T5cUGRT7gq6EzKfxhCPrsqAPQjRgF32WPylnU74t1STkqXEd04G3GeA0kmV4+YG99YXiFDajTj6kdJbDgnCSyhnhmBFjo2/uWC83KZPTj4ubLhDyY5mBy+KepqCb7WtFhQ17zyA0ppbfQMzcm3ouDs7PrKHha//Xdwnn3FxDiPPnss5KqMc+cK+zXPwVaHVz7lYvusC6xexrb8yF+BL4DuSp6OiVrTAGLSspGSNx/V9hawBqI+K7PLP8NnxTlYEQ/B2LHi39o5RKYV8w1luQOLzukJbB49Aj++s1umdKqOPyYbdSeXMZm6/tqDMdOJkNXKnEL7eHpa7nTnuegwc7RGWL2DgAtZZ/sO3jNnDs=
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261021123027099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(5023799004)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	saT089OubcKMWVlHDM5x54Q1IilswWpgoapywGIme9RoQunL4VtlUFF8cc4ZZsQuvkZLyJocSExoGvh57wGkRdE9tatzHwahmvoVY1pmcxkqxjXYNffG/45L5WRqutx0wFwNL6052jVymeOLxBQWtj8F8h+EloZPn534QGQ2I8W+7f0UZe926IzkGV02lZnQNRZauq+NNALywjxIwXp7sAaLI1e9Qlkfspg6CfrVJrOkS4Emfe+Laz+gp79hTZ3KbzHvqTA6sR81zsNtFVUoY4gKCH9pJdRht+bkCylEBVTUDsbO8QLLwU4xRiUI/L52xmAN9uZk93d36CEWs6xl3v1M+MMpzSlzQIxAXJ1wiQfFD0I1bXVY1emAF37WYIun7/MDlBWwjnyttaeOBlHxhO4gdf29vU7Gjh4YT3tQH8ydDAyX0M5WLvBkTEssok/x
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:29:14.6772
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 25feefdb-0247-4eec-0316-08df56092eb2
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D00.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB8645

On stm32mp1, upon resume from low power (stop) mode, in host mode, a
port interrupt storm may be seen before the hardware is accessible.

The core is able to generate interrupts during system resume in
platform.c when calling dwc2_resume()->__dwc2_lowlevel_hw_enable(). As
the PHY and clocks become available, a resume IRQ can be seen with a
Host Port Interrupt (PrtInt).

The wakeup interrupt handler make the controller to exit power down mode,
but the HCD handler returns IRQ_NONE, due to the HW accessible flag has
been cleared in _dwc2_hcd_suspend() earlier. It ends-up with the bad_irq
handler.

So set the HCD_FLAG_HW_ACCESSIBLE flag when the resume IRQ is handled to
exit from power down mode.

Fixes: b77b0d0021ec ("usb: dwc2: Add partial power down exit flow in wakeup intr.")
Fixes: 5d240efddc7f ("usb: dwc2: Add exit clock gating from wakeup interrupt")
Cc: stable@vger.kernel.org
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v8:
- Updated Fixes tag as proposed by sashiko in:
  https://lore.kernel.org/linux-usb/sashiko-outbox-253879@kernel.org/

Changes in v3:
- Set HCD_FLAG_HW_ACCESSIBLE only when dwc2_exit_partial_power_down()
  succeeds.

Changes in v2:
- Add check on hcd before setting HCD_FLAG_HW_ACCESSIBLE flag, to avoid a
  NULL pointer dereference on hcd in peripheral-only mode as raised by
  Sashiko.
- Add same handling in PPD mode as raised by Sashiko. Only handle clock
  gating and partial power down mode (PPD) as pre-existing wakeup handler
  manages these two modes. I don't have Hibernation capable hardware to
  cross-check this mode.
---
 drivers/usb/dwc2/core_intr.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc2/core_intr.c b/drivers/usb/dwc2/core_intr.c
index 9565e6a52725..df9f6b963fb8 100644
--- a/drivers/usb/dwc2/core_intr.c
+++ b/drivers/usb/dwc2/core_intr.c
@@ -453,18 +453,25 @@ static void dwc2_handle_wakeup_detected_intr(struct dwc2_hsotg *hsotg)
 		}
 	} else {
 		if (hsotg->lx_state == DWC2_L2) {
+			struct usb_hcd *hcd = hsotg->priv;
+
 			if (hsotg->in_ppd) {
 				ret = dwc2_exit_partial_power_down(hsotg, 1,
 								   true);
 				if (ret)
 					dev_err(hsotg->dev,
 						"exit partial_power_down failed\n");
+				else if (hcd)
+					set_bit(HCD_FLAG_HW_ACCESSIBLE, &hcd->flags);
 			}
 
 			if (hsotg->params.power_down ==
 			    DWC2_POWER_DOWN_PARAM_NONE && hsotg->bus_suspended &&
-			    !hsotg->params.no_clock_gating)
+			    !hsotg->params.no_clock_gating) {
 				dwc2_host_exit_clock_gating(hsotg, 1);
+				if (hcd)
+					set_bit(HCD_FLAG_HW_ACCESSIBLE, &hcd->flags);
+			}
 
 			/*
 			 * If we've got this quirk then the PHY is stuck upon

-- 
2.43.0


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591934;
	b=S6JNGlXL1uWS4yprM0JQ0M5wBvKxLPNgFdWzSVvmpvn7ZE4hb51uXOG+FrTN0DQn8gPN
	 kF5H4VeZUo1W32xQmQQzyQg4xv7TGrDS7lnRaAyrb2GZd/EYyOyJjpiqDsbH7hT+9N7nD
	 YsINwT0zfR/6vCVFU8CKIclDdN65sIMKJyjCjqqYpQdNJxXiVGpyHr0ss2lzWWOxZQkYF
	 e5F5YH2pV1WwC7p4DgFXM/TpKw6APg/1dkXV++YlFDMCg2Q+h6jDjdhX2efiE93vjKBXP
	 H+IW15Pp8c7IaXKBKwQ5yrnlmMlyYIJiDj1LL9ebHnA4fkddR44oai0+zHrpt5c73Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591934;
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
	bh=FFEGJyKyRgLYIHolCmgIkq0nwzzaIjXmhO7FOIgfO84=;
	b=l/ITWvNkNzTL4s6G0Y7D8/+yHpjf0se/sgm9fLnaJC7uqg26199XpdZ+46TLgZs2yea1
	 u9jJj9vjsTrIX5VfonWv2jzwxiVhhBV34lcrc/hfmzAZ0Pa/9WFejmLWkfCBAGGLyOAyO
	 qAGU65ZpExSsioHYCcoNvcEYrykmPkWaIVhEBO/3dGt26vspfT2Mjr4V98Oa8wtVAepGv
	 2W+hdcc75WsZVix0LetGbdyog1GtgUAoX/AqkfC6owK80zJZiYHiCder0Eiy6wShggydm
	 WqlL0HFzRxxfEWrqOGVEDZx+uuilzRfYwn5pjEPn5lgMmyNMExnQIbuKPOgH+4vrkmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fWwmY51A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.46
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011046.outbound.protection.outlook.com [52.101.65.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C9D9606A68C;
	Fri, 18 Dec 2026 11:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C9D9606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fWwmY51A
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lwmto6/xg48jH2zxJs/HSI3uH2Qgi/J9QaBsg7xz9TJnZePkJXhdyI9ClbM/3Sz9bdlj9Ojda8YiauOO0lndjEALr9nN5FmGjYUGNwLqCyap6IvaSXABjkccDDuad7BPbRTrxalHc7a2bnRO6f1dT9prizZt+3CBqLDGNBDC419dCPBbWHjf4+Nphui0O3lyfWOJ4WuLMG1WhNjx21QWX+EF5oQ5oUbpQEC5CzbMff+V0qFaHyJ4WleZbScCqnRFmzdxsxnSVWP8RARckDONAzYl6aTeB8hpPCv6MPVgErvMHwvJTgmyM7qCa9M0z/vLQIsT6wu2O60O8viw8sgmow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FFEGJyKyRgLYIHolCmgIkq0nwzzaIjXmhO7FOIgfO84=;
 b=IJZi03LLXgLf4APmx4ei453NdutDJBz5o9BOaJuALtTdQ4lcHw+qDGevpS3agVoMrwIkxxLEeNl7pkg2vr1Zlb2oqfMEDhurRQvJc1lFphvjMv/jLbUvQd7rPeJB82r7bCt7ydNqkbAO7WW25FwV+/4FtKEJ0e/89OojKWQC/EEHeDWkqbw5rhvuekKJcYEz8B7t3UgAM+ttpQDiRl4N2bLDVHFOGN0z+rRBSo0dG8GrMNk+Dr6TAGjA1vMrU8muIGoKuWmxm9+aIU2HncGjpRfuD8gdPP3nWa7EHqOdaKrbERpg/wvtwBPwcrpVsdz9gmtn+dMydj5CNedglWUJJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FFEGJyKyRgLYIHolCmgIkq0nwzzaIjXmhO7FOIgfO84=;
 b=fWwmY51Aijw3bov5Ban2LP1fKQF6IZOnGDjhlvd+7CeiRusa+J03EKy1bPC+NXSIS69pKLmZ28MFxfcnkeKl+M22DQiai2PFsXYttBu3lwbjB8TxSPKc2uCo8IlBLYna4TeTGESypXkrktV/rop8tNAVI4nhM1oYBpfP59SgSLCRt1y0okzvurZ5aNQM8KbsacW1bflUZfdg0Lppb2cjBsaqEzWcHHux1oy58D7SYwTeYFg1YfObF/sHhBoUInm82LMpcxZ8lhPMKgvH4aRdpXDWp4A13Af0JxeJKr1ryXHkM6+9F9Dmyl6BuxVDULk0WmEyC4zXVtx9IDVD6K/j6w==
Received: from AS4P189CA0016.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:5db::8)
 by GV2PR10MB8040.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:ba::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 11:05:25 +0000
Received: from DB1PEPF000509F7.eurprd02.prod.outlook.com
 (2603:10a6:20b:5db:cafe::55) by AS4P189CA0016.outlook.office365.com
 (2603:10a6:20b:5db::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 11:05:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB1PEPF000509F7.mail.protection.outlook.com (10.167.242.153) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 11:05:24 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:06:48 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:05:23 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Fri, 18 Dec 2026 12:05:16 +0100
Subject: [PATCH v9 01/14] usb: dwc2: avoid device FIFO access in host mode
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
Message-ID: <20261218-dwc2-low-power-fixes-stm32-v9-1-3569e5ea52a0@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F7:EE_|GV2PR10MB8040:EE_
X-MS-Office365-Filtering-Correlation-Id: adbde03b-8a3c-4fda-7084-08df5cf6d0c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|82310400026|7416014|376014|11063799006|56012099006|6133799003|18002099003|22082099003|261022105027099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	X/0WSQUruY2jz4rGKoVFGIawje+gpPlUQBo4bumB3ENHPi6soURrFC9sWKNvsu7LQBmMcy3SoB1BUlI3dywxkThGxX2UZtcXSqeGvwSfFWhF8dKkWLh1+HDp42I84JJqcTZZbVqJDye6cDD9L2JZEn9cGVQsi4QFHDkGL2NUuNWfo+Ahy0z6WbyQIryL7fU9nKNlI1Anbsxl/B9s4FgrOvLPKzVeOiNN1vKHgu5mxA+Q54W3HKNZarHzt5eP+VAoz1+UiQj8vFSHrmd+Hn3gld19bb8dfMtBlufqKM05uO/+ouf11dehM/3K39wQWHJbvPcwfbAc1CBqoOsI3RaDPJ/4JOl6yQ2adXn0ZUVT7I/2AwYsHrsQIsosVvgxst+JypOqrzSJMYHOPeY9S4vByq5Ga05Lpe8v8vBuwooLXOSUE54l6n7Id85m97Lr/HdpSbuM3NtYNiLuizK/cH8omLDg6VQUFnHoZLwpI6gHOV6xztujpe+rDdIvSkBH9LeYy5sXF5TEFjiUx0iFxvlBxgOniIHik56Tlj5n8rJH6wmI5hibfbAJgs7X+s+brehG5cbMcouSCaZzMMYUEHkbH7IwtFpoYYr6hw5lpUscQa8wOFlvs5lF8bGGoOBle+toRmSUpQBNA8vw/LlKPfUmNg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(7416014)(376014)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261022105027099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	dQjLRDhQQAVs5JUq1WTCS10kY+asGBV0hc6RERCeaGf7qHhF1KSfI06jAgzJgsvuPqfNI4frY3oV8AFFehCAtLCntwrsn67d2FltvSUdzHZuU6fv9izj8E5Xr4RDtT0rE8Ih/F5PRPy6eteCmtvEf129dExC1hvImf4Ckm5FNRyVk802ZyZfZ8eUqL30MuPrtxLZ4ikVbc/SO6pkXlPxD0GY6xba/N5QcOYEoOAdnKrqzXy//V4Zp19a1DyFzMleEy00NyqJUCEVvY7QBS4zij1mNWQbZHALs97xWp5fqAOzHSqcozCvXHRbMoHWynbzMeKk05hxBG4YT3fH54wre6vvi6vruxdf97Zr2VoQIZh6NaW1oXnN4403xdALR+oTwcCuRkBZGli2PJVvhd+OrX7ci3F8s0L7lMr9ygrNV2Oc5NhiJm6kNADRC9cCnA+G
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:05:24.2804
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: adbde03b-8a3c-4fda-7084-08df5cf6d0c1
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F7.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB8040

On a device-to-host role change, the deferred connector-ID work
disconnects the gadget after the core has entered host mode.
kill_all_requests() then reads device FIFO registers, which are not
available in host mode.

Skip the FIFO access outside device mode; host initialization flushes
the FIFOs.

Fixes: d2471d4a24df ("usb: dwc2: Improve gadget state disconnection handling")
Cc: stable@vger.kernel.org
Closes: https://lore.kernel.org/all/sashiko-outbox-233788@kernel.org/
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v7:
- new patch that fixes a pre-exiting issue raised by Sashiko, also visible
  in subsequent old role cleanup patch.
---
 drivers/usb/dwc2/gadget.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 0744dcf33165..91959346304f 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -3349,7 +3349,8 @@ static void kill_all_requests(struct dwc2_hsotg *hsotg,
 		dwc2_hsotg_complete_request(hsotg, ep, req, result);
 	}
 
-	if (!hsotg->dedicated_fifos)
+	/* Only flush dedicated FIFOs in device mode. */
+	if (!hsotg->dedicated_fifos || !dwc2_is_device_mode(hsotg))
 		return;
 	size = (dwc2_readl(hsotg, DTXFSTS(ep->fifo_index)) & 0xffff) * 4;
 	if (size < ep->fifo_size)

-- 
2.43.0


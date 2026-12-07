Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796640619;
	b=FpPevniFjy5s+lbXkDhcX4Nk36JPHvz71l4YWAaBK940Lgg4VNdQLv46cuh4QAZY1beL
	 6cIxVLPbqzTDgxqg2cL/HtDno1GYvabIW0NJ10vtwwbHj2DIPDvvmfgd/QPIDyYQFGe8x
	 xzf02fjzS1le8li+hTYLnAdeyqBNjxIIKuxcyFL8lajqQO5EoIHbvj/dhbpwgr4uKiZZ4
	 ZagxI9nqhqbMbseUS5Q6A5t1HziqC5YWpeqF8nR6Jg0HrBQXdomxKuhKJAyINrawUjgvR
	 +CsBjYIf6rye4m8Z0wEQyNXUdq+Tq4gSK+nDhJOzqPEwt2APtv9WW6/LanTYmlkMgOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640619;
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
	bh=GlHPyiN7CXCqZ5ujhi+E94CcKkAX5Von5DaCwpqeGGQ=;
	b=TINF6JE6twaTHrQaRz2lJSVVXksJDx94kOlaXFTBfHXYa8sqag+g6X9GZpDu0bPNilr4
	 tzrnDGBzTF3gsWPIDVKdOxU6xTOVBOTTdVCYpmbx0pj+Y+KHoohJWSacqda1JJV+tKqSh
	 JVqPFoIUHa+FYiT/R4FlPZhM9XrCORkKs55/yE3kaODAElysLLtzVi9FEihRZcvM0xdwF
	 HGAW9a44YZJEKuzR54AE3VAJDzkxnUUw5UdSYuRX0ERn1vyuj4ojRxTaJ44i2kz+NsJIb
	 krB+tEl8XimfF8zeg2Gpl8wPwkRCUBmOx1s+rphlIP7ICLJHVdpGGQYTVeBUoKOAOuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=OF4fBtKM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.55
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010055.outbound.protection.outlook.com [52.101.69.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9DCC606A324;
	Mon,  7 Dec 2026 10:50:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9DCC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=OF4fBtKM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hug9+RJqmvgKP2Es/VProuNj0noUKCjgM5Zu36EnVisdXhn6qJR3eQ2c4sb6+AGq530CxTd2lo4cpjEEfYRpfhIMBaOavYQ8YPwqh6Pu27slsSUKzErNpkWhbN03X23dFmy6zwHbz+Ui//3QxBrh33P0dEtq8lCX8OpZnKmBOMSC2Mk2sLkcm5tizv4e5hxXsYjMcS8+nVLmZQxtAOgQRddy/o4Mzj3yl7yQ18ZNeZP1bcIJF1Ob4JFKZO7q2B2vx24zV8RLbrHE3hRkJECCGld7DiV4ajIZFZrihsoGyneU9QTzpNURNg+5JCnvqlXJfAfs3YySSg6uWhTGkgW29g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GlHPyiN7CXCqZ5ujhi+E94CcKkAX5Von5DaCwpqeGGQ=;
 b=XiF1QBjzau7mzBMALaycsZiggM7rpst2Goob6jVtEd/vAWi4c1leq+M4tEGrvTp432KHBhtSsavFQjNIGq6xoCPQvKRWIV3qKwQgl5vPaNzjrykB36su7X7uLHP1HS30MJ5+wmlOo8KE3J6UbAAUqvst9RQFRbAXGk7ra6r+OxWflsxEdRUyAuM3VvbN/JuTMNalUS4A1Lo8AF7yOwWaP+BMvELH6T8KJqjoIBh/EydOvhGm595sJRkwduD6snpchzDTmk+r7NNxkeB6VAWIGgXKlCLj7Ap0YEIR4l7dGU/I8xCjaTwWn7j1dQMn3/48H3f/GHQVqCoVPPKt/aoWFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GlHPyiN7CXCqZ5ujhi+E94CcKkAX5Von5DaCwpqeGGQ=;
 b=OF4fBtKMz3GRxAyTlLHTA9qRSH3F6a7m+mZ7A5MrhKko4w4PQCxsOg0K3KtzWZ6cKV9KRLQ4QjHn+j8ezKM6ezP4iiXhrLilXYlnLjvWaiZXAWgdQPi8nhwVGkQ9AqFh1A/4wPA0w9SfFLiKJB+Fwpi/mc2hzt1W7aDo8rxC6/Ld35S6e5ufxHkjzDcLgk0RH+L4HXGFtz53szJz16FPd7lwwmBJ/PbK7G1/NfPmNXncuJE0ImiTW7G967YnThgXITJsJLSV8mKvPeMdW5l8dUROdnm1uzKMEhAv4XUS9KFvhX51Vl7CPaRhI71dXNdA6HsSqwcwdHsn0wzOJDqWOg==
Received: from AS9PR04CA0172.eurprd04.prod.outlook.com (2603:10a6:20b:530::18)
 by AS1PR10MB5579.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:477::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 10:50:10 +0000
Received: from DB3PEPF0000885A.eurprd02.prod.outlook.com
 (2603:10a6:20b:530:cafe::1d) by AS9PR04CA0172.outlook.office365.com
 (2603:10a6:20b:530::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:50:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB3PEPF0000885A.mail.protection.outlook.com (10.167.242.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:50:09 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:51:31 +0100
Received: from localhost (10.252.7.104) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:50:08 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Mon, 7 Dec 2026 11:49:05 +0100
Subject: [PATCH v7 02/12] usb: dwc2: drd: restore overrides when no role is
 set on resume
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
Message-ID: <20261207-dwc2-low-power-fixes-stm32-v7-2-fd6360a5950f@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB3PEPF0000885A:EE_|AS1PR10MB5579:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b0efa58-cad4-47e8-d881-08df544fdd05
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|36860700016|23010399003|1800799024|82310400026|376014|10067099003|261021121427099003|56012099006|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	Wrah2fq68XuLKVBry/pMpZlFV7IQ+KzgXZVpZ1mzNGo/ZzRPcWTLev6CkDShCBjUgQB8ULz6zerZ0ZWm3LHaFUWk0FCUFu3YnLGIMI2sRcomi7XrYO/ibOC2kN6Hwom3LrMVxzxw2UGSL+5lEUue8QfqX7GEd7ClEKH372DDc2BltAhSjXcASi2DEBKO6l9GFXPy2z8RNAARO6Dl0AH8UiW01yb9b7Dp19P130lAfTQp+vtFpX3yw3TzWWZDecZ3a/2y5DBgjMRUJYJLWc2m+z6/tqe6+oYxBm+/YpJwGdj2T5u2j53fOWD6qDo3d0Y3ZbTVVaCJVJOgnciGnDPUrJuQcDs+GAOeK3d0aynjir7eRVmbGpfduMe7wB24QxV36xw45TzblKWJOcjyZs3FpFA1rS4FIo/Ef9Iv5am77qIoJ074EFTzy/o3IeH48Avrm+gHcPDvxRjGfm7V5mG3y6O6jsXBhEA82MSg2cFWqIvfWRafYxCAjjbrmQLarcNkR2mrG8vMYh4pKj2qEGElnpnQV8BgxMH+cYEjgH7JIrwPzg2Pb9dvp/2IMgMzT6WuKkyEVMXXusotgMYsA5u3qb+SWr9fLuV4rxEkst2ndEHl9s+ul5H4aEDYMHI+juKEBBLGdCW6BpJdBdj63Pz7KNma0pB6gv8+Oz8UKcI49lY=
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(261021121427099003)(56012099006)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0USdFOnu+jfheExVMVSm5USKZPb5ypGJcMAhwCtgzyCLt5219sVpuKGY9JWbFF3mjfr6IdBfc9pY9z5OfMkoE1RxKsCRKzyKorQLtTE6i7t3lPXsC5pjHn5ZsGx8yHHddaxPtNLPKLVyxK6d4DANrb3/IOvPkgEte71YeHt4liGqW+M78Pgslli8DiSLMBpvjXxqQzHsTBvitVtttLXKF+VbwJJL3vNmU9Ek9ppRBBn5VXxCUDL1BYR59g3lTmJ93k2YhBgFHe2PT7KsPfx2zNKbZiwjDzBOVUnpy12bJPR9M4fczPQHLwxcGaATpa2SRv/7kk71d/k6GvSlvIFXpTv7/JJ4sH55A9yRGioHrOwdTufWvwIDUtL92ZknKrvNOWdAbB3DxbKCJw6ewJvW3VZeU/GBTH1ZnoiyGyNXa5jL78zUSR+v9YXBU4FMFOyz
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:50:09.6087
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b0efa58-cad4-47e8-d881-08df544fdd05
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB3PEPF0000885A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR10MB5579

With usb-role-switch, dwc2_ovr_init() enables the GOTGCTL overrides at
probe. After register loss, dwc2_drd_resume() restores them only for a
host or device role. With USB_ROLE_NONE and no default mode, they stay
disabled and the core reads the raw PHY session signals.

Re-enable the overrides with no valid session in that case, as at probe.

Fixes: 3ad02e0e5241 ("usb: dwc2: drd: restore role and overrides upon resume")
Cc: stable@vger.kernel.org
Closes: https://lore.kernel.org/all/sashiko-outbox-233807@kernel.org/
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v7:
- new patch that fixes a pre-exiting issue raised by Sashiko
---
 drivers/usb/dwc2/drd.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/usb/dwc2/drd.c b/drivers/usb/dwc2/drd.c
index 1ad8fa3f862a..4d53d70a2de9 100644
--- a/drivers/usb/dwc2/drd.c
+++ b/drivers/usb/dwc2/drd.c
@@ -39,6 +39,15 @@ static void dwc2_ovr_init(struct dwc2_hsotg *hsotg)
 				(hsotg->role_sw_default_mode == USB_DR_MODE_HOST));
 }
 
+static void dwc2_ovr_session_none(struct dwc2_hsotg *hsotg)
+{
+	u32 gotgctl = dwc2_readl(hsotg, GOTGCTL);
+
+	dwc2_ovr_gotgctl(gotgctl);
+	gotgctl &= ~(GOTGCTL_BVALOVAL | GOTGCTL_AVALOVAL | GOTGCTL_VBVALOVAL);
+	dwc2_writel(hsotg, gotgctl, GOTGCTL);
+}
+
 static int dwc2_ovr_avalid(struct dwc2_hsotg *hsotg, bool valid)
 {
 	u32 gotgctl = dwc2_readl(hsotg, GOTGCTL);
@@ -235,6 +244,8 @@ void dwc2_drd_resume(struct dwc2_hsotg *hsotg)
 			dwc2_ovr_avalid(hsotg, true);
 		else if (role == USB_ROLE_DEVICE)
 			dwc2_ovr_bvalid(hsotg, true);
+		else
+			dwc2_ovr_session_none(hsotg);
 
 		dwc2_force_mode(hsotg, role == USB_ROLE_HOST);
 

-- 
2.43.0


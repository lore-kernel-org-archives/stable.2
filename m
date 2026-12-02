Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186916;
	b=c0CUAPO0AEt4d5D/rHiFhhGayVWN7427Fs0JSeYwA7xjX2iKhPPw934FhBTuICXYJipC
	 lGXUJbXA3kz43Wd5JQl/EAqz5aVXvuj8zci+gXiPQ8m3YZ5Jh+iVxRzwv2j0Q5h8sshFp
	 TF3g+wA3Cs9HjDhRZ5WhTCASDV8az1XrOFBQLKzWQp0qxiZU/zqxfoGe+0e41MPKgBZFj
	 mtQ6KcZ482biwgflwF1YA2MEoFjgm7IMdOyWsI7SrSk9cXsXHfZxvf3ZpFRx+5yxweBAQ
	 Kj+QfuKPF7+Zvu9IGhrPQlS3FJ+Lv6zsX3zMBvaqJpRa/gDS7w/Jkgho6df8vXRysvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186916;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Rl5eRP3/gRvH8RCBy97f6M7gBdgqlqLO1nITyMjzD/E=;
	b=jgFimvij3sGyntf+o9l66aGFJlQ5TLNDWlwntdrSmgJ9sM2oBSRuspRLgI7bE8QXyx/J
	 KiY6I0Qcf/kcRB1ijWoZj4iYWKW+h4XPa99uLZ53DmCLkFiZw60guU6zfXPiH68Fa+go2
	 Xp2T1KWDysD7KXPVUsGdmDaOXuIVUBYAgP6qr0oC/6FSgSGCSDDoIb50lxC5cLlT5ymtY
	 +jpKc4KCy8cNfsa/O5P0laPYBCGVpBn5AnWT1BUOoKYEDsCVCMStEHfulh0/KE14OAm0V
	 O5lmkexesvFPRixeCfiJhAL36dNqThRuxlH9FJTBeFL9ar+acdOj4gEFUKFhngx2pWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AwyKZ9qr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mmv+4tTN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D83606A323
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 04:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4D83606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AwyKZ9qr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mmv+4tTN
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uIFb3302416
	for <stable@vger.kernel.org>; Wed, 2 Dec 2026 04:48:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Rl5eRP3/gRvH8RCBy97f6M7gBdgqlqLO1nI
	TyMjzD/E=; b=AwyKZ9qr6QOClqbHoeDvI8T4tLmpSCamTLx8g22TKqHXM8RIaFS
	2pbpnqBBKRNoQsaNHaSh1b7x8ADM3VgIYjvbP5MNjNuj0ZEp51Gk+u1PegtScVxF
	93hLpI25foRt2pP8PCm7StEuImkcB3xEg+xEpYdKISCOjpt5T9kSbk60tnMkKf+n
	ZeFBOJNcFdgerLxajkkrgYRHfDGesL5HuY1BwXUsiPyMrTV/iQVUFLwOjHElauLb
	Kkqmz/v9tELucdfAuxcqQ4RUpFbGtoMIyxLd+o9MRW9DUeFoQQ6A+yvDW7BqjTxk
	uTZUvFzApAVsocagwxGxbuEDC4WoDBVfbbg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9hpf6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 02 Dec 2026 04:48:34 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso14717036eec.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 20:48:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796186914; x=1796791714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rl5eRP3/gRvH8RCBy97f6M7gBdgqlqLO1nITyMjzD/E=;
        b=Mmv+4tTNQu3yWYsAv5w9JM/kSggXyYw3cmVt/PNRzwx68VS1KDIyIoGukdTovh06wf
         X93HgS3GdjFhZTES/pFVBpeLRP3WbJYY2A7JHkW5Ftww93qXhUDcn+QKMTAjGcFneo6J
         ES5n709iWbyD3VU0EI0thVzuWJxOfMWOhxsF3hzbwKca5GgZ6xF4TUG1A8mcPVcPZtfV
         SyxUivCb+RN22u2Y9xoxdl9EoJbxbqajBbZcWZ0fToSJKNvePcVldNggIJQzT4HZzG+J
         v7PjP2zfFs2EARg2vV0MTn0MzDsaHDHjbKO5nw7GzJsNuZrtVDqhZPK8J8xPTSxhRL6C
         xw1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796186914; x=1796791714;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rl5eRP3/gRvH8RCBy97f6M7gBdgqlqLO1nITyMjzD/E=;
        b=Ln84UXvNZsNLsjFKhw4fBglMFcq5OKQuzlVtvsdOEYEeCJFJVRK4bWR9NzcBW8fVTf
         trkavHBlQeGh1Lb+R7upcbxB7rbhWS9A3JEmk8y9A+h888aV3yHbU3ECmSeLjA1bnYzB
         I/NbCvqE8G1UL8vqlKFWHNkscg3Zg7nYUrfk0Sc/tHnx3IS/07tj3BnrMP97CWcSm1sq
         A3iwaUiEaLzALMI1qDJU6g0q8QkF+mEAPNbmRxi4VXwnet0uI/7JK2vGIJw/ye/ZIJp/
         vdMukpp5FmWGQll/YGSlAK2BsK33F9bIg+6y6RdTtJX8Lq8GO62WLqOZZYXdsSTCm59t
         BjOQ==
X-Forwarded-Encrypted: i=1; AL+hErHntXdgaFvLBoc8wsPchQZewnltyhCtXbR/ry+M27agiCCzj8Hd0I5OfNlkjx9IVnvlOpnFR0w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XtObx2/u0gOyh7HODmcEEnW+odkmVY3a2bQXGNHqVb9IJejoF
	BYAymHd2XW6xKaTe8YIl2pWP8fOZxqLDyaWUvpipCbUHBUVBbVG8T9d6hduPRujCEK3V/N6+5+N
	UF8vgSGd2en0/rD5gbHU2dTvu2qp10dWtAI9OInoJ6IqWU+qyCioS/skabKg=
X-Gm-Gg: AZFdTZdOQXmDcsVA26YCjuFX35F8Shv1lykBSmZe7KPpkhv5nu41dWdaAbvIaicmjyY
	tBWYk1NYS+XiN2zphz6rX/RfELggpvuYVZMnFWMHE/W8i1VRSH8GTd7RTjfm6tdNBcv4/JPHH+m
	PN7hOMFzE90YliNiqQC89WCADdRSocFr3DLF203IDE06r6z+gv7xMZcPJNcsM57DFLECGmGDKja
	VcCewv+7xaOMWQBrXlgUzyDyh0Mzbn8p3Jl2rT6MbXXkkTaVPTsChTSrdRpn4Jk+fp6ASR2mXlh
	se+UwuFUBVew/g+UR7AuPKwzASXo5/fIeXLhHRoD+q62PWUiU+p50jKh/8Zc0aESLaI4r5pEM67
	tcYx2L1ANkuZ/LDMTlH/ZLM5sa0ewrYkRqIDO/NHj0uNqu4r70ZmIPGGlLmjpLeMI25Eh4uEGAd
	RUXNbRN+7SDAz1VJWg+pL/nACBpJ0=
X-Received: by 2002:a05:7301:182d:b0:386:b801:cd06 with SMTP id 5a478bee46e88-386b801cd3bmr26770060eec.40.1796186913520;
        Tue, 01 Dec 2026 20:48:33 -0800 (PST)
X-Received: by 2002:a05:7301:182d:b0:386:b801:cd06 with SMTP id 5a478bee46e88-386b801cd3bmr26770037eec.40.1796186913021;
        Tue, 01 Dec 2026 20:48:33 -0800 (PST)
Received: from hu-eserrao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm140598726eec.10.2026.12.01.20.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:48:32 -0800 (PST)
From: Elson Serrao <elson.serrao@oss.qualcomm.com>
To: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org,
        abelvesa@kernel.org, konrad.dybcio@oss.qualcomm.com,
        dmitry.baryshkov@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] phy: qcom: qmp-combo: Fix AON toggle register presence check
Date: Tue,  1 Dec 2026 20:48:31 -0800
Message-Id: <20261202044831.3528405-1-elson.serrao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-GUID: NeVwJGKXX0X9Xjb4nVdCY_flTuVkyiUy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxOCBTYWx0ZWRfXzUcS8oXoNGe9
 i5ZnWBDyOwTknjJvY7UGlCfpM9eYcfEm/o5mQNzECBvN20Pus1pob4NMY1sWw6Os0Z07v20YnlQ
 KXFvI46HjT4uaEiwNRsEXhJKGCFXpEQ=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fa322 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=en5Wsr_ZPYP0Fusxmy4A:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: NeVwJGKXX0X9Xjb4nVdCY_flTuVkyiUy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxOCBTYWx0ZWRfX4BfJw8kuuHhy
 WzdAx5hQMpvtRGfeOPlaRRNQoqXx4HJjaxKwBVLpRW8qneZJbq+biQqDS04tWGIAr70xUuj5wt5
 nXfBBgCev5/N2/qm11dotUV9r0NA8dLgUlW28zh+sPHBSK59t+a0BlLlVKKCQxJeV02q2mmPCmt
 2o/wTBMsxu2UypyCoMQc9YNdVGaFYRI+geizWpplYDeQmE24Dry9k81vg0aKl/Hsw5r4E5VGDOY
 JwrOeyKWWfjUoPJUCQRgeXMkVUXDUBgW8I68JDjuUoj6rVfADbJSazGTjgOV694H96haH0mu/X8
 LNoIxYv+r4EZqrChn0930WbEG1h3C+CDRRX01Mm2OJnt/M6sjqJmQLFMd5Ux82FaWs8p+KdEU7S
 5nHIMK/goDaJScExANIjvj0SnjO+EUoTCRrxqO8cohVE6yQoJVaHKxbxuhDZwwRsnFjRGlhXmZB
 yYGbfPVeDc2XSh8O5xg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020018

The driver decides whether to clear the AON toggle enable bits by using
the USB AON toggle enable register offset as a presence indicator. On V10
PHYs, that register resides at offset 0x00 in the COM AON register space,
causing the check to evaluate false. As a result, the AON toggle bits are
never cleared.

Add a dedicated flag to indicate the presence of AON toggle registers and
use it to guard the corresponding register accesses. Also rename the
aon_toggle mapping and offsets to com_aon, as they represent the COM AON
register space rather than a single toggle register.

Fixes: eca0e717aab1 ("phy: qualcomm: qmp-combo: Add support for Hawi SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 27 +++++++++++++----------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 3acf28c7d7b2..35fcf8681c62 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2513,7 +2513,7 @@ struct qmp_combo_offsets {
 	u16 dp_txa;
 	u16 dp_txb;
 	u16 dp_dp_phy;
-	u16 aon_toggle;
+	u16 com_aon;
 	u16 usb4_serdes;
 	u16 usb4_pcs;
 };
@@ -2592,6 +2592,7 @@ struct qmp_phy_cfg {
 	unsigned int pcs_usb_offset;
 
 	bool invert_cc_polarity;
+	bool has_aon_toggle;
 };
 
 struct qmp_combo {
@@ -2600,7 +2601,7 @@ struct qmp_combo {
 	const struct qmp_phy_cfg *cfg;
 
 	void __iomem *com;
-	void __iomem *aon_toggle;
+	void __iomem *com_aon;
 
 	void __iomem *serdes;
 	void __iomem *tx;
@@ -2749,7 +2750,7 @@ static const struct qmp_combo_offsets qmp_combo_offsets_v8 = {
 
 static const struct qmp_combo_offsets qmp_combo_offsets_v10 = {
 	.com		= 0x0000,
-	.aon_toggle	= 0x0400,
+	.com_aon	= 0x0400,
 	.txa		= 0x1400,
 	.rxa		= 0x1600,
 	.txb		= 0x1800,
@@ -3065,6 +3066,7 @@ static const struct qmp_phy_cfg hawi_usb3dpphy_cfg = {
 	.pcs_usb_tbl_num	= ARRAY_SIZE(hawi_usb3_pcs_usb_tbl),
 
 	.regs			= qmp_v10_usb3phy_regs_layout,
+	.has_aon_toggle		= true,
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
 	.vreg_list		= qmp_phy_vreg_l,
@@ -3428,6 +3430,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.configure_dp_phy	= qmp_v8_configure_dp_phy,
 
 	.regs			= qmp_v8_n3_usb43dpphy_regs_layout,
+	.has_aon_toggle		= true,
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
 	.vreg_list		= qmp_phy_vreg_refgen,
@@ -4095,17 +4098,17 @@ static int qmp_combo_com_init(struct qmp_combo *qmp, bool force)
 	void __iomem *pcs_aon = qmp->pcs_aon;
 	void __iomem *pcs = qmp->pcs;
 	void __iomem *com = qmp->com;
-	void __iomem *aon_toggle;
+	void __iomem *aon_base;
 	int ret;
 	u32 val;
 
 	if (!force && qmp->init_count++)
 		return 0;
 
-	if (qmp->aon_toggle)
-		aon_toggle = qmp->aon_toggle;
+	if (qmp->com_aon)
+		aon_base = qmp->com_aon;
 	else
-		aon_toggle = qmp->pcs_aon;
+		aon_base = qmp->pcs_aon;
 
 	if (qmp->qmpphy_mode == QMPPHY_MODE_USB4) {
 		pcs = qmp->usb4_pcs;
@@ -4155,9 +4158,9 @@ static int qmp_combo_com_init(struct qmp_combo *qmp, bool force)
 			SW_USB4PHY_RESET_MUX | SW_USB4PHY_RESET);
 
 	/* override hardware control for reset of qmp phy */
-	if (aon_toggle && cfg->regs[QPHY_AON_TOGGLE_ENABLE]) {
-		qphy_clrbits(aon_toggle, cfg->regs[QPHY_AON_TOGGLE_ENABLE], 0x1);
-		qphy_clrbits(aon_toggle, cfg->regs[QPHY_DP_AON_TOGGLE_ENABLE], 0x1);
+	if (aon_base && cfg->has_aon_toggle) {
+		qphy_clrbits(aon_base, cfg->regs[QPHY_AON_TOGGLE_ENABLE], 0x1);
+		qphy_clrbits(aon_base, cfg->regs[QPHY_DP_AON_TOGGLE_ENABLE], 0x1);
 	}
 
 	/* Use software based port select and switch on typec orientation */
@@ -5386,8 +5389,8 @@ static int qmp_combo_parse_dt(struct qmp_combo *qmp)
 	}
 	qmp->dp_dp_phy = base + offs->dp_dp_phy;
 
-	if (offs->aon_toggle)
-		qmp->aon_toggle = base + offs->aon_toggle;
+	if (offs->com_aon)
+		qmp->com_aon = base + offs->com_aon;
 
 	qmp->usb4_serdes = base + offs->usb4_serdes;
 	qmp->usb4_pcs = base + offs->usb4_pcs;
-- 
2.34.1


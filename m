Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967069;
	b=FBINwGZ+Je5QChIR5lFHK/wNJ9LMT1Vf/34+Erlu8hZSRA0PxbrzkIqM9AjbjTUCw0x8
	 hlrHLOekjWBDoQ23aEnjM5CHw5znynWRIL4rvhnE12ya57KbkpWdUi7BwuqiIlyQUDoVT
	 s5Y9E6I5elKLUCFlrgRJSei0bqJ7k8HvhxVDqYwHTFOEpzlI9i7xjyadPUtWnZDrUG5aX
	 KnDVE1B8Smwh3ufAUjqkVxY6Jf1j/txkbauQe+7aJTxPHNpk7ZzS5THwOpI/IZdrJk+p4
	 f3y/BJwQuHkfmvxQsbEaEWiamWWxuvaXXxNf9WvEhVXdBTvQDkcm8kVpNQ4ChOhEZhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=y4EZ4DZURUSFnCQKOsU0d45GVnTvTo6rPervk4IRANY=;
	b=U/hvZ/L30DBTU/r9cEsGxj3eJsXbgFVlxmnXWKQoAOn4lDgDurAkAbzp890UzSGnfBvP
	 zvuWgGLgHgwQhtlxrDSFjn7SZ4um8SGzXRikFItXGuzdD3W8u0qLcCKZxBv7GTbxnjQh4
	 PEFQodrvH/7OudVxyBqf4s8iKfEhaq4dWdy7EKFRfCPeAibkBwx9qTG0mpU39ogOst/Cy
	 iLFr+Jzz50PxWXXBXFwUEIF0n/bnHLflF74LORrJTN4iUFpwIYdhkRKQlxfFYVSSV8sl5
	 xWUS7LkoPZblqXeLxrgZgMKyrQpI0v95lRy5kbkOxR2t7LV40RQ5mepw0APYTe6C5ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YPst2coT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aP1JcsAQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F635606A334
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F635606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YPst2coT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aP1JcsAQ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uSDU943612
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:31:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y4EZ4DZURUSFnCQKOsU0d45GVnTvTo6rPervk4IRANY=; b=YPst2coTvOnAt3LX
	3KfDTtYWn5MWhELrLA/kzifP5DGiVsV9iDpG4ziTBUByJlQ4SAxYDJlXbgnjf60q
	n4O0l4GtvWOZvWU/tUhiTmO2BzDNLv3wQ7RI66UsdoQ7eHYyquY6CB4UN4YxRPMW
	acbwBlhGfFQ4SiP1OS4G9BEUBXbOzfZM32OxZJXS5N7aiFqSRgpqQc984l2M+Fq+
	lEjZPqrM/+MUWPHLI1DOiy+TW1du0Ruh8u2oju/1BT1j9F1XS8bVQdFVrQa1V/fR
	v8atw7aEPmGhmBwJQ4Qf766D8SPkb9PTfsmFe21TYr48Vh/mMw7fIBcD+W3YXwy4
	+inXUw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s4gk4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:31:08 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0a0afb55dso1634465ad.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 21:31:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796967068; x=1797571868; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y4EZ4DZURUSFnCQKOsU0d45GVnTvTo6rPervk4IRANY=;
        b=aP1JcsAQXTkClXEFAuBC8s+w/TbLIJms1hmMMpfvDTYmzXMF2pRA3b7Dz/JyW61PDX
         wCEx6TRH2cZ92d6pGLR8LxlGIT/wSkfxPu5bXsuWfCy87PDdMF5iVINMW457u3ptb043
         j15hMW84LKYuJbRDlF//I2wvTXoviYSkUlRjZ5fr8xGcfh8vixJVbWwrm8SReWa/nwcI
         y/fUj2Wy2GwgYcWf78VrAoZmX0bXuYLK/9GJPxGDhijBYLh59EvLJytcyDcRuN7JWO0+
         uXCLzQEBuO3zH6XeOQY1tpX47G6yRO60XKjfM+4rfBJ4IHbjZwnW3Hjkwdpt50i1vhPg
         iJdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967068; x=1797571868;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y4EZ4DZURUSFnCQKOsU0d45GVnTvTo6rPervk4IRANY=;
        b=VO5HtyLMwuZ8L6EZRzy26V1RulqIUulb7Ki5lH2SRuiLS21K645oIFcaeLXSvAm6ad
         lzeUVsDOeKYdYCPYdy/YigF3zedcnkUVbQsWBMDq18akupEE3agjCDPKjZK0ct8NGioJ
         w/k7tI6sKW9nYC5U7SdypXE9QSxtlCsdgItHhSfzKOANcjKroqqHzlxxakyu5lE4PWZ8
         HK1YzZjCFl1I0DDcpk/9JX3OTaPHoeRhKbbsHrqC9IHEuQjWPfbJ9+LlT2RfvZj35cxZ
         h9B0Na3MBj/ErCDPYg2xkaYT9ka2HOOUrisdGTqfg5RjuB9Wtdpn49ZsvOWBCGAdb+km
         HNoQ==
X-Forwarded-Encrypted: i=1; AL+hErH4iRtt2Z/W+0UlfbU/fxO/d3arWW+Cc5bMS4Ki8pjXmQTrOf13WOt9MsaGoF7XBjBxGvBH+uY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4dDSlYnW9WjzMePM4d9/i5lpjChHv/SM8PBebpNpgWJ/EpvEy
	Hk/GuiNyWd+kT7EguY5HhfW/t9YfasfEzBi8P/g4fy0dTfOkyfMoUqrS08o6JqwtTKAXwZU4D9W
	6m7kxA2c1Rybc8+8PKf2D/yWmG/UxmXySZmmrc07hs7eW5S+S1HL8Jsw+UOfWoDEng3k=
X-Gm-Gg: AZFdTZcy5TDNmdNtUSmsUEPe3MpnyBTqh5E9I14m0fccdjcudG4RoyyOYPz6sTr7QVH
	z1hRaQ+TxxLhM6YxXLWOnnYXdd0BzZ+Bs2aPQz+KhkSTMaIK2qGAr2i3+0WpSLOtlYr5VRNfSCN
	1JBhiXvufmY7Ag/u+T0mdr/+fRFKhe1fq8rIzElpjZhAUCbZbcuYyq1lsEvwbzBDMZiVP+/3tyv
	g35/rwIzfppryQFCwK3XIoaL+fq9+fFhcjDdbYPf1QwMMbD57mXfEuNhqEuDdimEcHhClmIxadk
	YQwp44pJGCAepksyFAl0UMZNnRMHhlbWIZi6HxyZGpPpMEdxG6ioHUEEZG1O200nSpf5G9pJ/4r
	IB8IabiNOan4PdTvLB3pEeKrCMgkyec3HixAS8YV8YMa6OfwE+vqSXK391NcSq42dpqQ7hM8F1b
	Q9XC+ofkOIkc9n9wUBGUDY
X-Received: by 2002:a17:902:f647:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f47b593ce4mr26994165ad.1.1796967067997;
        Thu, 10 Dec 2026 21:31:07 -0800 (PST)
X-Received: by 2002:a17:902:f647:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f47b593ce4mr26993725ad.1.1796967067505;
        Thu, 10 Dec 2026 21:31:07 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9763basm7959925ad.13.2026.12.10.21.31.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:31:07 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 21:31:03 -0800
Subject: [PATCH 1/2] Bluetooth: hci_conn: Introduce
 HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE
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
Message-Id: <20261210-fix_hfp-v1-1-b1abf827d314@oss.qualcomm.com>
References: <20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com>
In-Reply-To: <20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com>
To: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>,
        Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zijun Hu <zijun.hu@oss.qualcomm.com>, stable@vger.kernel.org,
        regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX7byQE3h9DVTf
 8mxzapeZ7uV/nqlgJYs1mle/GmW7GyZrfP1f+IAGHckY1m3d+0pS/BulmhoHRKo/AsuTLoBwYCT
 2mucBfWy8oyCvxOKZTvj8eijE0vX/6z9KaJ8hY+7e2JhSaD+X2h4NnSbcB3Ga4Iu6i6XQhkTzUq
 ZN1ma5NvUeuqAy+Y5xxIyO7OZ8mX/5qMw5NWrHNYP5InE/j+rMovTtYAusHmHEVtU5XZkEqso1G
 KDOPmexWuS/V+mUqA3pHz+HqTCMo2CGw/iZy9yIKWcfU9/DOXgVYOdI/sJ+UeZ2cNTJC0/VWHgu
 L+KxdjJsQKTyIaiVw0N8XNGPM+hnwPdfPjG0qPjzMR0dWenCu4XdX6NFWTlclfLWVIAixyS8TCi
 YNcCESkTuN83VGpWmgP0JWHXz/lup5oTsJQliHMyuLRmMlhoIeg1Ai9zsIJJGVFrava300DZw1E
 AgY/Y95Q0ETtIDk+B2Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX71WBLINWYT6W
 owKQhdWSRuNsIYx85JFIl512a0lINZIxPxXk008O7DypsdzV02lOE0plJIqxVmIkwdvyFN8ln8I
 bFKxloszA0Odhjd47XuAIKPw4ZtAHNg=
X-Proofpoint-ORIG-GUID: fvMIay-pWkIZ47NpDIxwtBDyMpl7dPba
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1b8a9c cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=vW8Em88gJ0fmBBKWW4cA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: fvMIay-pWkIZ47NpDIxwtBDyMpl7dPba
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021

Core spec v4.1 introduced HCI_Enhanced_Setup_Synchronous_Connection,
and has had the requirement below for HCI data path since then:

  "The Host shall set the Input_Transport_Unit_Size and
   Output_Transport_Unit_Size to be equal. For HCI Host transport
   the Host shall set them to 0."

But some controllers violate the requirement and reject
HCI_Enhanced_Setup_Synchronous_Connection with "Invalid HCI Command
Parameters".

Introduce the quirk for such controllers. When it is set,
hci_enhanced_setup_sync() does not set [Input|Output]_Transport_Unit_Size
to 0 for HCI data path.

Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
Cc: stable@vger.kernel.org
Cc: regressions@lists.linux.dev
Cc: Kiran K <kiran.k@intel.com>
Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
 include/net/bluetooth/hci.h | 12 ++++++++++++
 net/bluetooth/hci_conn.c    | 10 +++++++---
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index ac64780274a5..50ba26f77b34 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -266,16 +266,28 @@ enum {
 	 * When this quirk is set, disables the use of
 	 * HCI_OP_ENHANCED_SETUP_SYNC_CONN command to setup SCO connections.
 	 *
 	 * This quirk can be set before hci_register_dev is called or
 	 * during the hdev->setup vendor callback.
 	 */
 	HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN,
 
+	/*
+	 * For HCI_Enhanced_Setup_Synchronous_Connection, its
+	 * [Input|Output]_Transport_Unit_Size shall be set to 0 for HCI data
+	 * path as required by Core spec. But some controllers reject 0 with
+	 * "Invalid HCI Command Parameters". When this quirk is set,
+	 * hci_enhanced_setup_sync() does not set them to 0.
+	 *
+	 * This quirk can be set before hci_register_dev is called or
+	 * during the hdev->setup vendor callback.
+	 */
+	HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE,
+
 	/*
 	 * When this quirk is set, the HCI_OP_LE_SET_EXT_SCAN_ENABLE command is
 	 * disabled. This is required for some Broadcom controllers which
 	 * erroneously claim to support extended scanning.
 	 *
 	 * This quirk can be set before hci_register_dev is called or
 	 * during the hdev->setup vendor callback.
 	 */
diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index efeeb78585c4..1556cc3a2cf9 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -277,29 +277,33 @@ static int configure_datapath_sync(struct hci_dev *hdev, struct bt_codec *codec)
 
 static int hci_enhanced_setup_sync(struct hci_dev *hdev, void *data)
 {
 	struct conn_handle_t *conn_handle = data;
 	struct hci_conn *conn = conn_handle->conn;
 	__u16 handle = conn_handle->handle;
 	struct hci_cp_enhanced_setup_sync_conn cp;
 	const struct sco_param *param;
+	bool broken_hci_tu_size;
 
 	if (!hci_conn_valid(hdev, conn))
 		return -ECANCELED;
 
 	bt_dev_dbg(hdev, "hcon %p", conn);
 
 	configure_datapath_sync(hdev, &conn->codec);
 
 	conn->state = BT_CONNECT;
 	conn->out = true;
 
 	conn->attempt++;
 
+	broken_hci_tu_size = hci_test_quirk(hdev,
+					    HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE);
+
 	memset(&cp, 0x00, sizeof(cp));
 
 	cp.handle   = cpu_to_le16(handle);
 
 	cp.tx_bandwidth   = cpu_to_le32(0x00001f40);
 	cp.rx_bandwidth   = cpu_to_le32(0x00001f40);
 
 	hci_dev_lock(hdev);
@@ -322,17 +326,17 @@ static int hci_enhanced_setup_sync(struct hci_dev *hdev, void *data)
 		cp.in_coded_data_size = __cpu_to_le16(16);
 		cp.out_coded_data_size = __cpu_to_le16(16);
 		cp.in_pcm_data_format = 2;
 		cp.out_pcm_data_format = 2;
 		cp.in_pcm_sample_payload_msb_pos = 0;
 		cp.out_pcm_sample_payload_msb_pos = 0;
 		cp.in_data_path = conn->codec.data_path;
 		cp.out_data_path = conn->codec.data_path;
-		if (conn->codec.data_path) {
+		if (conn->codec.data_path || broken_hci_tu_size) {
 			cp.in_transport_unit_size = 1;
 			cp.out_transport_unit_size = 1;
 		}
 		break;
 
 	case BT_CODEC_TRANSPARENT:
 		if (!find_next_esco_param(conn, esco_param_msbc,
 					  ARRAY_SIZE(esco_param_msbc)))
@@ -350,17 +354,17 @@ static int hci_enhanced_setup_sync(struct hci_dev *hdev, void *data)
 		cp.in_coded_data_size = __cpu_to_le16(16);
 		cp.out_coded_data_size = __cpu_to_le16(16);
 		cp.in_pcm_data_format = 2;
 		cp.out_pcm_data_format = 2;
 		cp.in_pcm_sample_payload_msb_pos = 0;
 		cp.out_pcm_sample_payload_msb_pos = 0;
 		cp.in_data_path = conn->codec.data_path;
 		cp.out_data_path = conn->codec.data_path;
-		if (conn->codec.data_path) {
+		if (conn->codec.data_path || broken_hci_tu_size) {
 			cp.in_transport_unit_size = 1;
 			cp.out_transport_unit_size = 1;
 		}
 		break;
 
 	case BT_CODEC_CVSD:
 		if (conn->parent && lmp_esco_capable(conn->parent)) {
 			if (!find_next_esco_param(conn, esco_param_cvsd,
@@ -383,17 +387,17 @@ static int hci_enhanced_setup_sync(struct hci_dev *hdev, void *data)
 		cp.in_coded_data_size = __cpu_to_le16(16);
 		cp.out_coded_data_size = __cpu_to_le16(16);
 		cp.in_pcm_data_format = 2;
 		cp.out_pcm_data_format = 2;
 		cp.in_pcm_sample_payload_msb_pos = 0;
 		cp.out_pcm_sample_payload_msb_pos = 0;
 		cp.in_data_path = conn->codec.data_path;
 		cp.out_data_path = conn->codec.data_path;
-		if (conn->codec.data_path) {
+		if (conn->codec.data_path || broken_hci_tu_size) {
 			cp.in_transport_unit_size = 16;
 			cp.out_transport_unit_size = 16;
 		}
 		break;
 	default:
 		goto unlock;
 	}
 

-- 
2.34.1


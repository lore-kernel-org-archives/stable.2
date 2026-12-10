Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897009;
	b=49dSw1L/PnF+I7/ORdgkPjzgF802663Gy2pnB7mT0RnfvP1744FJD4AQxGo9K3AS28mh
	 p/ZmvZpmfWkKxKgQeMGOvw4DbpPzuAVJSTAJWq8KVgUI8MPuo4lRvaoX8CQ5iFGkqBCfC
	 O0DA3Si+0Uq8xDY2gh2obuySAXKtpsrcHN8G609GLhdSmdOZYM4fCuMPxPZRvi6UKEniR
	 CgHlB+y3lUS0WRx30FcOxmojhy/vf/e/j7oCw/s1AVZfeX5uxnAH7aNMmXOE7BEU7JeVu
	 rSLjNgbJhndqa4pAvl9WOK24X2AZxdcNqQ3ygVarQ+twOGm68DfVLVcCUyiLNKM0AIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897009;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e/vFwidO22tIi65Goid7UaCoCHNsLlU+yA1BxxFAqXE=;
	b=HVH7X/c9/dXvwRtU7kXt+w2tkoyKAmfXfMrGDXX/Ti5G74eC4b2dyevfyykAHPIC6Z1S
	 EvWoEoIMSUNZ6aXmgu3ZTLeKX3iNHsugCH/j51i/sAjB4W/FcCPkMMshk81e8ad9mTJAo
	 uaTMjqOUae5v1DtloM5xQTOPAbBY2Lbir2lFWKyKb/cymn3Ke4nztr+iz5athFuydoonv
	 PMvhdYZVzIq+fslmoP8odfhKk+FJYTXpso6VyTd1I3Zt6dq2NAROb2NqesQ/1HiPK7Y73
	 qXg2+JiamU0ZA8QMiEHCrbEiY9F1JiVY90XSpoQ2fmJC4wxqYU6MFAsrxwNmE9x/fkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UCXMaxyL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hL9t4w4C;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A070360A2602
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A070360A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UCXMaxyL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hL9t4w4C
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6o6le2749067
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:03:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=e/vFwidO22tIi65Goid7Ua
	CoCHNsLlU+yA1BxxFAqXE=; b=UCXMaxyL5k6vQD8gEGRIVHfntXyIAVxv8Q/79M
	G3RmysnYeUqvDBJznEBDu74DkjBM8syJC5jzbPdeynsBVQBa6M9BrhOYt8Sq4vsd
	zeMbreAnEjSG4B+54N7QdNOazzioJufK5QqPiy67nVzSBMyiKbtTNCfHHXUXu23o
	EMQFq68PKY4+dvWodjrZvI4iq4hxXj9BcfpukPjYhav2XtenojRAbOVmcy+Ezaqs
	QDj9yJAoaHfa99rNfAkcQ/sp9AC1sw9JQ8r9faN5MxCd+Rs+O4igSqoUPvn/YIRh
	Oxfvsul9vQqsyJ3+kR7nQ4wQnmqKPaR9XIz3gWwR6eJ1Kq9Q==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bbnjq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:03:05 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d62b80650so42317101cf.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796896985; x=1797501785; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e/vFwidO22tIi65Goid7UaCoCHNsLlU+yA1BxxFAqXE=;
        b=hL9t4w4CYl4Czo5k90KVUMvW1kIlDbk+BWEFgt9V06rLMkGVEi8Dp/29dLtaou1+Si
         bFF0vzMQDa+HamGgNWBLoML9tdhHrfvRXy8HUk0ZI6N+FqHXkVPGX9hick/o3+JZLlNu
         KZn+RrCkpJrHnQHv/Gm9xRic/r59JDvwevXNykhu+h3cXN+N+DD5NuU08RPoKmjoJJBi
         ZxoJaMP54J48tC7ra3HbDaYsSJQIBZrhB4r8CsXa22vjsIoAuN0W78GyBGotzZeoTEmG
         MA5u5Tk9IQgMcPkrSutPAcM6ZcE2DgQt+MHkSs6fakxma/8vjh0TQBl5UE8T/WixyqV+
         V7Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896985; x=1797501785;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e/vFwidO22tIi65Goid7UaCoCHNsLlU+yA1BxxFAqXE=;
        b=RX8X51nSdIYumF8qkGVrCmfeHG2D/fkiPLb0cIalpcuIVzHu4MF3k2fiSs3UnDesTX
         gamWQ7C4bTeBowfbetjKGErUJY7zlP1RMJYrdCC5Vf59ODlgNJBu+5ARXl7jllARrs0j
         pDo6SXmjV6rwmSqNMBmvmIV+/t4Xe90/SmLXNGmWfWyt7jvB1aXRn6grEjGF6jB/fxVh
         ik5Sd0wD3Vi0EbcoSSD3BDqkHt/hf2ms51A3lAVKoywrift47tFB4U0RFcL5LqJ/WFU6
         03NmtH82QITlRHD2EGCULYRUVJC3YaXV/c4gLbVE8oFS8lhNAyz11wG2C65Azzs/m7uj
         n2AA==
X-Forwarded-Encrypted: i=1; AL+hErHBUa41mXhdlUqMfTb+o/sC2A/qdfUQ11lWBjYC+kJzSJe4Bln4c+7E/z1G7V+vS6FuTsWPKz4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/COoMogpaMmJfqGoxa/LKqaEy8y7CPl+YY1sQKSjX38TZ57KEO
	r5Hssxze8L/Au59WmaTD4TgcQWrhIwb8MAXepAglayvNRuevaFyG19YenyBk5bqgFJEGRVAkbhk
	nPGd1i5OTWZgTvSi0+LMK7XvzRpUSbflWi1cfCfQd/Gf84k8P5q2MyNQiwlY=
X-Gm-Gg: AZFdTZcKt24ZU7bVVdnukzbJU1EjkAFbtbJl8kJWHoe6YKl/AdQbockDAw7OibjC2iK
	UYbvulQquM6iZyrfLuABlo9mke81i0+UN5eWnGf4itrsm/BNZKLnkjbp7A/zjbDdZebejd2UUUY
	dZ5h3604gFkGsztyGE4oGBu9ZbkGE/XPOHF6JaCGv/GzRjkpLd949KprCRsp2EYbt5W2HWaP07d
	g0VdG23jBwyEDAKy/K+38wldIBWTA23eiiyc0lZow4OMNaj/C1tlT6an09jDHY2pN38FfCEqmk5
	+J7kBGPGQDwGsfjjdXsbSb482J5HXfFQqutNqgcflaxEXRvq236seufTwIK02ZqI8tSimEgQ0oc
	r3b2x5Mm65rjX3jAA4zmi0rp1FbMojA92bqNgbJ/BSEmxnrlokP/gCt0/zQGvfND4mZaBslxyrv
	jQfu3W+3lK9z8jf/e/ifg9Mi9tErOa3s9Ep1E=
X-Received: by 2002:a05:622a:2305:b0:55d:3350:d260 with SMTP id d75a77b69052e-55e7da21431mr81581621cf.22.1796896984822;
        Thu, 10 Dec 2026 02:03:04 -0800 (PST)
X-Received: by 2002:a05:622a:2305:b0:55d:3350:d260 with SMTP id d75a77b69052e-55e7da21431mr81581081cf.22.1796896984287;
        Thu, 10 Dec 2026 02:03:04 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c41e7f2sm44396981cf.8.2026.12.10.02.02.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:03:04 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 18:02:48 +0800
Subject: [PATCH] drm/msm/dp: don't change the plugged state from .detect()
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
Message-Id: <20261210-msm-dp-prebootfix-v1-1-e41513b19782@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMd4GmsC/yWNwQ6DIBBEf8XsuSSwgtX+SuNhkbXlgFiwTRPjv
 3dTj+9NZmaHyiVyhVuzQ+FPrDEvAubSwPSk5cEqBmFAjZ1Bo1WqSYVVrYV9ztscv2pmz4MbLHq
 NID2JRP837+PJhV9vmd5OCZ4qqymnFDe5coPu2VFrbGtDz1ab+aod6c5RcK2deuo8IsF4HD/8A
 pvtrwAAAA==
X-Change-ID: 20261210-msm-dp-prebootfix-febe95942b02
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, stable@vger.kernel.org,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796896979; l=3479;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=b8pvD/ljxolG/ngevfxGKDWOLYbDg0AsQXK6CrAPHdc=;
 b=hsQaAYYH0VScXRhazuSaD26qN9jIQIgHwDt8u2uzqDfCZ/yJx0eClRUFxR20f2kvnmOeF40xB
 0CsrpfcSbO1BWCsfBizSfVf5WJDb16e563X1JO1ECfbhoHiCVtVTlLa
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfXysqzfDY1z9qQ
 zTrezR3tj27xQHYSPbBTiEhBderF7+fEnAEwV/jn0NlVodihla0AN3Q3hs5Y97EapTi/YiaD8dX
 tNcWSc4G1uevjqUjusziMNwEYa4jPF0=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a78d9 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=XtaMisPU_QFAQ5yu0Z8A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: vvw8B3pVMWCFwPSgrn6rruaePpd72p1s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfX0SKHYI7ZPGf+
 IdziIIfW+AuGJPZ8+hcdL7mmyQncZCCJdpZaTQJeZoJX8F+kGms/GfHm73FrNrpSsnQEz++EOi6
 gRBSVL3vY+MKO094BLmBe20GjN/ASp7rx8hcUGIw8MI0CxvCRb4GpdXQNfJtDRBXaXBkgptz3R2
 wtH9IjUkKjEmGqN12HvUe2M8c3TXzoGmFfkgYOljtURC/j4G9918w1kuSjrQq9vUmw8DWeNLxre
 kN6tbOSvs5FeH87HawcsDatUFBVKt/H0sojmkMQnBnj9IetpOfvNWgxSVVqHG59dgWO5aOJh/io
 l13qDuIHg34IRz9t6qBjOKYJFxYqDMEiOg5C0oqH2HU4/L7Rc5CzMw/3NJudjz4VhewDDFEdTUs
 A9uuKY+VL+R0QGpb7q7AW/0AF48wn3ghOjyO0BAd+nowBRL7Wl4fSMzpFsGUZkvtDhCra1dzc5v
 QJ5+gM3edK81m2MBsEw==
X-Proofpoint-ORIG-GUID: vvw8B3pVMWCFwPSgrn6rruaePpd72p1s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100039

Since commit c354a5ff0cef ("drm/msm/dp: don't take extra references on
multiple plug events"), msm_dp_hpd_plug_handle() returns early when
dp->plugged is already set. msm_dp_bridge_detect() sets plugged when it
finds a DPRX, and drm_bridge_connector_detect_ctx() calls .hpd_notify()
right after .detect(). With a sink that is already connected at boot,
the first .detect() from the fbdev client runs before the first plug
event, so the plug handler then skips msm_dp_display_process_hpd_high():
neither the link capabilities nor the EDID are read, and the connector
has no modes until the sink is replugged.

plugged belongs to the HPD plug and unplug handlers, which set it while
holding a runtime PM reference and clear it when dropping that
reference. Make .detect() a pure query: leave plugged alone and drop the
runtime PM reference it takes on every exit. The plug handler, which
runs right after it from .hpd_notify() or from the HPD event, takes its
own reference.

This also fixes two runtime PM reference leaks present since commit
3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged"): every
.detect() while plugged took a reference that was never dropped, and a
failed DPCD read while plugged cleared plugged, so the unplug handler
returned early and leaked the plug handler's reference.

Fixes: c354a5ff0cef ("drm/msm/dp: don't take extra references on multiple plug events")
Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
Cc: stable@vger.kernel.org # v7.2+
---
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 20 +++++---------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 3493cffb989a..19be4733fc5c 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -994,26 +994,22 @@ enum drm_connector_status msm_dp_bridge_detect(struct drm_bridge *bridge,
 	DRM_DEBUG_DP("aux link status: %x\n", ret);
 	if (!priv->plugged && !ret) {
 		DRM_DEBUG_DP("aux not connected\n");
-		priv->plugged = false;
 		goto end;
 	}
 
 	ret = drm_dp_read_dpcd_caps(priv->aux, dpcd);
 	if (ret) {
 		DRM_DEBUG_DP("failed to read caps\n");
-		priv->plugged = false;
 		goto end;
 	}
 
 	ret = drm_dp_read_desc(priv->aux, &desc, drm_dp_is_branch(dpcd));
 	if (ret) {
 		DRM_DEBUG_DP("failed to read desc\n");
-		priv->plugged = false;
 		goto end;
 	}
 
 	status = connector_status_connected;
-	priv->plugged = true;
 
 	if (drm_dp_read_sink_count_cap(connector, dpcd, &desc)) {
 		int sink_count = drm_dp_read_sink_count(priv->aux);
@@ -1025,19 +1021,13 @@ enum drm_connector_status msm_dp_bridge_detect(struct drm_bridge *bridge,
 	}
 
 end:
-	/*
-	 * If we detected the DPRX, leave the controller on so that it doesn't
-	 * lose the state.
-	 */
-	if (!priv->plugged) {
-		if (phy_deinit) {
-			msm_dp_aux_enable_xfers(priv->aux, false);
-			msm_dp_display_host_phy_exit(priv);
-		}
-
-		pm_runtime_put_sync(&dp->pdev->dev);
+	if (phy_deinit) {
+		msm_dp_aux_enable_xfers(priv->aux, false);
+		msm_dp_display_host_phy_exit(priv);
 	}
 
+	pm_runtime_put_sync(&dp->pdev->dev);
+
 	return status;
 }
 

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261210-msm-dp-prebootfix-febe95942b02

Best regards,
-- 
Yongxing Mou <yongxing.mou@oss.qualcomm.com>


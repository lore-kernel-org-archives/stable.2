Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844457;
	b=khzUj7Yr0TKcTAj2d7PAzc+D2hKH57tDpVDx9RCZOv0Kz1FUaeajkkNTgvptVHxVMsip
	 zluRV1zPZ9RBwp6BRU+kgANUnvmF9LtAYB8bMFya4g622a9SVgPRtr+fxWsXtDrr1lbsq
	 W80sPJgz6i6Ok36FMAuEjbaNO6Svw1td8Xzj+2SR7gkdMAf0Yw1n1onz+tYDqdXjqnc5z
	 lp4SBgCC5j4QEUsr1zhp7Rvnj5w3Zk7I0hTrgWHnak+jyDqSEycbVQvpn40uudwNOYnXh
	 2PbDiRovc1gnRvHBtFKE+hiyg89UPsVnBjh6ykxxutMI/jolgd0xcELPg3pGq2sTFHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844457;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RBWBOzi1Y/nWR2ngS6/xOGc6XoL5xpzJlNgl/10zTmQ=;
	b=S9AZZCDBD22/Grt9w+GgpgmDiWrKd3LuHGmiWAhd5Idw56MOAvHXfVBBY9zRpTj3TDmX
	 cnC1j19kW9CfWmVw717ceuS6rUMa4EwIYAGkoMRfJINP3kcYpvGBsfCkdWGFf7wFOz4IB
	 S4azvriiNqZVgpHNDexOf1BcQobdraiBzy0i1B80Yi25mTZmVQoCeGlp8h2rgBmFMFksu
	 lP/tvUfTAi7iFYhAkCvbOm5J7iAw243jhhPtoM5cAlWAWxKjc+TweYtPSThTDV5/oPqqA
	 uQGO0zOG0ZPZzknRdFVo8tuQbkKqgAgQIlgtNRymX79eCl8KqPPUmIHyM8bKMS6bKtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=koVKvY8j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLv0SJZn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B779B606A332
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B779B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=koVKvY8j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLv0SJZn
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pFQr4097386
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:14:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RBWBOzi1Y/nWR2ngS6/xOGc6XoL5xpzJlNgl/10zTmQ=; b=koVKvY8jR0dt8rYT
	pmZoVHU05mUnbCIkKrY77yPN2WBEfypJTaxphFZayMg0MxzLmdI5CZSUhWPOqmMh
	Rd2NPkPArxCPsWJSGozN6eP/dq2R1dz/tLtcW9A27bdUYEqtQUw3lqrXRD2liAZZ
	yIHniZmYRf5VJWnQdF2fviganGBJ4ttemRq+Baa6yjrpQ/efVTCDXcnJhwTT1HCu
	CaVhdm0LT5HovSjR7aTWV0IjRaWbumQ7h8HhALQ8/Dw75RCCjxGsnf5x2Fz5kM/0
	mAhe9eCTjvMJdCUvqcyTaT/1NZ2RY0RT7zmStD6n/5X49dpsvtwkd83egEXfqaDL
	xAS4EA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpyuj0cev-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:14:15 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso2808464b3a.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844455; x=1798449255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RBWBOzi1Y/nWR2ngS6/xOGc6XoL5xpzJlNgl/10zTmQ=;
        b=fLv0SJZn/DoAik5K5IPAXiK8LaX1ZMwW2eSLPg3QYbrHcxBsie98zMDyQ5bQKcyIv9
         PkHP8KyBzcbh4gZPGQ2iIkluRpQK6xymI5eNRFCsT369AZHHYXRIBpMqFt87/ocXAfMO
         uazdpe6VdK54sFG/Jw2tpdlydeCCrtzDkx1eHTACLEeyQOVqeyjrVEzGaO5VhFtc7Wqf
         Az4ziq/byqVSTABiiIIcxuCGH1rU0reot5G6sXRILIgvulYOvgnjoUcyEJ33L87AU0ze
         vOGTw5l17pfoT997O3nuBdUmhqSP0MMzEOL17kuDtgSDAHmU9lDTEzFLtlQIHuGEhLPa
         N2GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844455; x=1798449255;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RBWBOzi1Y/nWR2ngS6/xOGc6XoL5xpzJlNgl/10zTmQ=;
        b=hKNRzCvEPIjgBdOw4xfAA/9CZInSq0sbfZ3t+Ry4PtWzvAQ2tI+fSwcmTfrwpScGrT
         rYxXLP8o6ZSPwZki3YCe3Kij6ZzK/o2PriDUDbKa8/GzKjbhYTf9SnlJqHuwFqy7+wMD
         jc6ig+KNqptTtktnAy9k6mzhdrOtdd4xEU1SKmvvpcqReCi2QXfxiI13dyR4ut/iQb6w
         hCRMAuCwh1c4HWAE/J6fQ1OcqJIcciw/HNyO49VvalkWV97IQ94YgNollbMsgEfr3fmW
         hcGGk3hrPo5YrrtAXiM7mHv+6kW8zG0txVTegbDAYlAmLaa36eooHHtpg0bbShSp4uZ/
         NVGA==
X-Forwarded-Encrypted: i=1; AL+hErGaODLeowCThlJAGnRgmX7FIpNsepdhfa+ysBT1qHmUHhD1TqcsIT7I8rpyGLFZ+rwXhVGDVpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE94suHd5/VYVnWPgCgoSIkORrZRj09AjRN1kEiVyRAKHu8RaJs
	X3M7fLdOgax8iMKSuxSUxGACzphyAVjl8d7BeVsHh4MkNsrtOADVlfwau57KjIoaIlB1Hu1n+RZ
	o2D5+qjJIWWGHR6YgzYoriX/lfu8DRzrfUQrpTFfeFhUGhQ7bXlICCR5zyAw=
X-Gm-Gg: AZFdTZdZgN//PVcJGxbYoMK0c+QGHn12Bazt5G3H5U8yEexkIGbcO0v8Ds+HGAvbEfg
	wK0cTKlwf3VNy1mjubWqhfZsFsbCLDw2+DOXWdA0rpi8iQlPZgVoF727EKu4lzEiJFNInxDfmzH
	WPSMhcY49ol54QXzDxg+WXjvf9BTuoYnnRzloDypxhYupkJEAigx2Tij+uRdK/8SqBLaH/xb73c
	ysODFl3Agjg615P0BTKnQsqJstvb0qyVLMJe4xOUukInyQ31ehIoVlfzV4zojpM7N2AsYRoHQyK
	uinkTVKgkU8FJh4sDhxyF2nRh8WXDZA8ZPCH7RO7BI8Vu0pyZtW5tLYRJM0tEUIdHlhb/+S6H7q
	23FlFHfkkglGDuwBHKWp/fo/W/ZBo9ssTGc3z9RjvmM3WpQGeqyTluEai2VoMxD9y3kjZnBdhCN
	XUypJ76J3N+0mzOGjbujZv/CoZwsROh7lWYhVD
X-Received: by 2002:a17:90b:510c:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3b9b6a8cc80mr5089146a91.67.1797844454282;
        Mon, 21 Dec 2026 01:14:14 -0800 (PST)
X-Received: by 2002:a17:90b:510c:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3b9b6a8cc80mr5089116a91.67.1797844453747;
        Mon, 21 Dec 2026 01:14:13 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:14:13 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net,
        antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH v3 1/9] drm/msm/dp: don't depopulate the eDP AUX bus on component unbind
Date: Mon, 21 Dec 2026 17:11:29 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-1-edc3853202f8@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=A4/5rKWG c=1 sm=1 tr=0 ts=6b28ede7 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Qd0XN51EstydY5QVziAA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX60XaKA7nXn+q
 KWNQy1CpLmNPHsYxw6wLme/Do+qy31y7QEur2J25rKzfJskMaZAdkrS7rRGqq4SlpvmJbPKK7Ju
 /n964oGmU98S2zifNsIcq4NKx6RjNNWyBtquIa5YDtD7W0sG3j5v5yi7cz+IXa4HkuDzf9nIrU3
 C3nCEfhGfiRtd/SirncfOOMTHkCYJGtG6fY9zNGycQd2hzSBmFn6CdsVsg/Zc0OZ8bXfnsIA0m4
 LfYn75RU/xhuXOdOjkWzivo2di+Xhvr4QiLb4fkdz+LERxeW6d49i48PTocLbFdVUDVm/a9DBDE
 UWM1sBb2OszSTkmb98nDjTec2EbaRfZPn8YgXXCMfA7KqhI5Zqm9RswWXa6x9YGIxRdAMDgHOrD
 IFL8nrJrc56x6FbZBFc9+mAxcSO/2o2gaYNDmOnaKcaoBXGho7EFjtcRzV5DdNgZEiNJgyXHPqt
 kkVQSgJuJQYcvdM8N4Q==
X-Proofpoint-ORIG-GUID: qal9Ls-0ZTlH72bTuL2WHkVWoU4bMHg-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX7HERX6QTlZC1
 PfN3blOgVxU8qva32bbWfXwufKMHkPQdLt95oIXDNUlHyv95gFUr+tyYNOn/UZDR5evLWM+6UrY
 wLUv8Ng3hy7oqvQ9w7Dv8CtGaBdG/KQ=
X-Proofpoint-GUID: qal9Ls-0ZTlH72bTuL2WHkVWoU4bMHg-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 adultscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

Since commit e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to
eDP probe()") the eDP AUX bus is populated at probe time with
devm_of_dp_aux_populate_bus(), but msm_dp_display_unbind() still
depopulates it. The panel is freed while dp->next_bridge still points at
it, and the first connector probe after a rebind crashes:

  Unable to handle kernel paging request at virtual address
  0000000800000000
  Workqueue: events output_poll_execute
   panel_edp_get_modes+0x1b8/0x480 [panel_edp]

Drop the depopulate and leave it to the devm action. That action runs
after .remove, while the panel removal may still do AUX transfers and
runtime resumes the DP device. So keep what those paths use until
devres runs: drop msm_dp_aux_put() and let devres free the AUX structure
and its mutex, and stop clearing drvdata in .remove, which the runtime
PM callbacks need. The driver core clears drvdata after devres anyway.

Fixes: e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to eDP probe()")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_aux.c     | 20 +++++---------------
 drivers/gpu/drm/msm/dp/dp_aux.h     |  1 -
 drivers/gpu/drm/msm/dp/dp_display.c | 21 ++++++---------------
 3 files changed, 11 insertions(+), 31 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_aux.c
index f46d96b0e4b3..155e844110e4 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.c
+++ b/drivers/gpu/drm/msm/dp/dp_aux.c
@@ -5,6 +5,7 @@
 
 #include <linux/delay.h>
 #include <linux/iopoll.h>
+#include <linux/mutex.h>
 #include <linux/phy/phy.h>
 #include <drm/drm_print.h>
 
@@ -692,6 +693,7 @@ struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
 			      void __iomem *aux_base)
 {
 	struct msm_dp_aux_private *aux;
+	int ret;
 
 	aux = devm_kzalloc_obj(dev, *aux);
 	if (!aux)
@@ -700,7 +702,9 @@ struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
 	init_completion(&aux->comp);
 	aux->cmd_busy = false;
 	aux->is_edp = is_edp;
-	mutex_init(&aux->mutex);
+	ret = devm_mutex_init(dev, &aux->mutex);
+	if (ret)
+		return ERR_PTR(ret);
 
 	aux->dev = dev;
 	aux->phy = phy;
@@ -720,17 +724,3 @@ struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
 
 	return &aux->msm_dp_aux;
 }
-
-void msm_dp_aux_put(struct drm_dp_aux *msm_dp_aux)
-{
-	struct msm_dp_aux_private *aux;
-
-	if (!msm_dp_aux)
-		return;
-
-	aux = container_of(msm_dp_aux, struct msm_dp_aux_private, msm_dp_aux);
-
-	mutex_destroy(&aux->mutex);
-
-	devm_kfree(aux->dev, aux);
-}
diff --git a/drivers/gpu/drm/msm/dp/dp_aux.h b/drivers/gpu/drm/msm/dp/dp_aux.h
index 4be02e8b4d0b..d6b29934d731 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.h
+++ b/drivers/gpu/drm/msm/dp/dp_aux.h
@@ -28,6 +28,5 @@ struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
 			      struct phy *phy,
 			      bool is_edp,
 			      void __iomem *aux_base);
-void msm_dp_aux_put(struct drm_dp_aux *aux);
 
 #endif /*__DP_AUX_H_*/
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 3493cffb989a..aaabb953fdad 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -239,8 +239,6 @@ static void msm_dp_display_unbind(struct device *dev, struct device *master,
 	struct msm_dp_display_private *dp = dev_get_dp_display_private(dev);
 	struct msm_drm_private *priv = msm_drm_get_priv(master);
 
-	of_dp_aux_depopulate_bus(dp->aux);
-
 	msm_dp_aux_unregister(dp->aux);
 	dp->drm_dev = NULL;
 	dp->aux->drm_dev = NULL;
@@ -552,7 +550,6 @@ static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 static void msm_dp_display_deinit_sub_modules(struct msm_dp_display_private *dp)
 {
 	msm_dp_audio_put(dp->audio);
-	msm_dp_aux_put(dp->aux);
 }
 
 static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
@@ -569,7 +566,7 @@ static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
 			      dp->msm_dp_display.is_edp ? PHY_SUBMODE_EDP : PHY_SUBMODE_DP);
 	if (rc) {
 		DRM_ERROR("failed to set phy submode, rc = %d\n", rc);
-		goto error;
+		return rc;
 	}
 
 	dp->aux = msm_dp_aux_get(dev, phy, dp->msm_dp_display.is_edp, dp->aux_base);
@@ -577,7 +574,7 @@ static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
 		rc = PTR_ERR(dp->aux);
 		DRM_ERROR("failed to initialize aux, rc = %d\n", rc);
 		dp->aux = NULL;
-		goto error;
+		return rc;
 	}
 
 	dp->link = msm_dp_link_get(dev, dp->aux);
@@ -585,7 +582,7 @@ static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
 		rc = PTR_ERR(dp->link);
 		DRM_ERROR("failed to initialize link, rc = %d\n", rc);
 		dp->link = NULL;
-		goto error_link;
+		return rc;
 	}
 
 	dp->panel = msm_dp_panel_get(dev, dp->aux, dp->link, dp->link_base,
@@ -594,7 +591,7 @@ static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
 		rc = PTR_ERR(dp->panel);
 		DRM_ERROR("failed to initialize panel, rc = %d\n", rc);
 		dp->panel = NULL;
-		goto error_link;
+		return rc;
 	}
 
 	dp->ctrl = msm_dp_ctrl_get(dev, dp->link, dp->aux,
@@ -604,7 +601,7 @@ static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
 		rc = PTR_ERR(dp->ctrl);
 		DRM_ERROR("failed to initialize ctrl, rc = %d\n", rc);
 		dp->ctrl = NULL;
-		goto error_link;
+		return rc;
 	}
 
 	dp->audio = msm_dp_audio_get(dp->msm_dp_display.pdev, dp->link_base);
@@ -612,15 +609,10 @@ static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
 		rc = PTR_ERR(dp->audio);
 		pr_err("failed to initialize audio, rc = %d\n", rc);
 		dp->audio = NULL;
-		goto error_link;
+		return rc;
 	}
 
 	return rc;
-
-error_link:
-	msm_dp_aux_put(dp->aux);
-error:
-	return rc;
 }
 
 static int msm_dp_display_set_mode(struct msm_dp *msm_dp_display,
@@ -1384,7 +1376,6 @@ static void msm_dp_display_remove(struct platform_device *pdev)
 
 	component_del(&pdev->dev, &msm_dp_display_comp_ops);
 	msm_dp_display_deinit_sub_modules(dp);
-	platform_set_drvdata(pdev, NULL);
 }
 
 static int msm_dp_pm_runtime_suspend(struct device *dev)

-- 
2.43.0

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021815;
	b=C4VZKfp4/6ajt/hVm6UNLc9+fiU3SzgXFfjpr5AFctoMRyYaEqNyzdogXWxU6KYeLO1U
	 FK6qHgjfEhuc84t9ZCj4R363ahKKRiNBBXlUrJBefXAMHPlXNhAOx2hqJ9cjTRc3uLsNr
	 K4b67Ve3IBMGXOADKufU8L9pJKw+aKrazL1nCzSgvgvotDX2ue0xWLXAhriM0O9lLXYsQ
	 +KkUJHfo5EpBYc/78B1T082RJZL4j4cgJttVwUq2mPv0gWNtl5n9cPUZbP3WTG7+wKLf3
	 pdPrTKTNnAWkwYUnqz0l6uvoIUSEt4ukankMU8IA6XWoSsE4PRqccNYHXIRerxGFCEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021815;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cI3+4GumC5F/cYUFu2JKZRB+2M3maUkvmUP/UE4irrI=;
	b=yrCWhaVrZNIJBx1RjGraGtcKEGDObmE0//OPKI0LRcPcF4X/Ul3EUqUCBos55o7BdYoD
	 6ZpxzuguoaOC100wwKuFeTvXpNKS+hxe4QiOc0WuWKHNCLA2gzxhjpIwJ3ZgDj1MX+Z62
	 IN1tn6d3K1Hc2xQEy6wZhNQRGT5PfIsRbLYc0Hdf5kuqa/Y9Ac1s2QdETJLxF/W7jHE2u
	 fRVlwMSbroetS8r+zQY+YvOIK2VeIgqQx3Dpil5bTSusVzcSt4JyZ6ozwxDPb1PQbDaa4
	 u3bXTsRuH+fZMzRllDWAUoBoHYietaCMgsgJNpDkZ2/Pvi7KOsVQvhso4zMNkUcyDfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MLoM9WzJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e6rSQAGY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB58606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB58606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MLoM9WzJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e6rSQAGY
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GMo62449012
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:56:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cI3+4GumC5F/cYUFu2JKZRB+2M3maUkvmUP/UE4irrI=; b=MLoM9WzJzsSNVJAi
	f3OJUyVuvg75JTBL6SkqEWTI9LwwbPJ4KNr4svXeUlYC9Fe69i2Rv0IKpXWuXD38
	JTfSuebuwrPv6uU8atekMakzmhSW3qzVe2vTIjbZwwvpNJsaVY/y+1v8IPMrVsVY
	Jk7b0FbhfWQ+HT7D5Kyb58RU6t1MCDLKj/B6II75D4IsHqYE3r004kuUwn0guM1l
	I9a6DGrkq3HQpEVoTeKIJPIxNrDgjvh0sRnAYy50f2OIh2BFCa+rxhLftXttCmHq
	OH36jqdw5sXCq248N0yshM8o3mBlGiEHR1C6V6HLOZfVMmfHO01hmjbDPnopLRfE
	1WmkgA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpgb7t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:56:53 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b0a13ae043so11012371a91.0
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 22:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796021812; x=1796626612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cI3+4GumC5F/cYUFu2JKZRB+2M3maUkvmUP/UE4irrI=;
        b=e6rSQAGYnXvgk3EopQaIPr+LBOjDuBkRVDrryq4jWTsv3bN2ezudgf7Dyf79aFpUzB
         eDlDGQLhn3+kn9nuzGhrOlyGlD/Tna6PvVr1Joet4tPlTk1Mp/pr8B+zTw1PCZ+Bl4J1
         Vy6Cse/C4FkI46KnXLOVw3H7N4wsOltbCFVr2rXaGFfYL9/OEWbCTrTsaA4Y9xLbXwCw
         wed/gXYdMGAwvuze25Dzi8KV14OmMO0rVExDy0ael0aBAEZBEHmvCX47yc20dVndXMnQ
         IkTBM0rDbz4PZKm3YPMTS7kamki6GZ6Fqgi9ckhqPu8Fdhlndp99ZjsCpjfkmp8SUwL5
         xJlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021812; x=1796626612;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cI3+4GumC5F/cYUFu2JKZRB+2M3maUkvmUP/UE4irrI=;
        b=Lf+WngSV855i9eexz+ZUSRz4SN+uI8ncZT0FPJc9VmvsQ8nRVAWdLNpPNZw4fDCPgW
         9AqFF0mWncX7cCIhTNLhkWySvBO1Ml93Fb4czQWtKZTDzmtyUwjyPOitEF5BGNFbrxu0
         EgIi0JpU5wuh1ZY+C/O0tUP7vlrvv32ipQUM9ZLXL0HpTCZ7Mrd5NXF0KBEUmBJPpri7
         kcwlBxEykPux0RCdk0/qAHXLmya4to25vDPZ4/a820yFoJMXfBv5oDLGHyhq0RDdFl2E
         w6K4DIfwaGduYxjtHSE+9Yyl2MUi0jomey2PkV3+c2dHWpQ88S8HYKwTvYDr7CmHFjFa
         TO+Q==
X-Forwarded-Encrypted: i=1; AL+hErGzwuf9wg2yYgY9VsTPJJxR1virG/Oe5aBbCuiD2oW0ELNLsglr9BqjGB7wuh9R2hE9/0c87cI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZtqWMj1J1pe9d6dZOmbCUUf2C67lWTbZMhsW8Tc4W9zpUSvXW
	ukz07meKjUjn507sNdPuP1oShdfskJdfAzw/DKNJAg720tLVze0Ub4dVpF85+/wuBfgw5vD2IX8
	sy9ItzRNceyMgSo2iOY2WFIng3IQyVg0OjPcesPMeS6WiXzy1KYHtidssLJo=
X-Gm-Gg: AZFdTZeZHgIAkSifRse9POx8l2+yn5AwvHvGg7Mb/6LnOV3ScKhngqj04c56Hr1YCNu
	Lw6V3JG/DRC8nWHYtI2tvdTAlKKQ1MMfKjRoF9Au/PvvJi3HPhpvhkqlvayiFgdu/TyYRcK+vas
	GTy1bUj4UmWa2CiUzP5yn0mELadjO3QSWHfYWQrSEprX/mlHrt3TxhGf49jP3lt9o1WDmOlp5QL
	9XFGi9FBnM/s2lhSBJi5WiWFWSs542UbHEJ+Q4jo0IPaq9taQ5LF4Kk/3TQlHqI+z9DgcpSWTaT
	Kq06yyodAtH/sf/0nHSCrIG3WBc/rMk0SBjRWWl05nuCsuDht/2oj/QTg5+h9zOqKPkTjZ6Awrg
	kQTup97jDymfVc5NzCApfmoTSpqizqZGem+bMR/w1+N0PZSboAaLJr8YM48t0ejMVZO7/dPvePM
	fVIz3HTixR5YdDR3Wv0J9x7AGT
X-Received: by 2002:a17:90b:2e47:b0:3b4:1884:9846 with SMTP id 98e67ed59e1d1-3b41c7e0d55mr29313210a91.6.1796021812063;
        Sun, 29 Nov 2026 22:56:52 -0800 (PST)
X-Received: by 2002:a17:90b:2e47:b0:3b4:1884:9846 with SMTP id 98e67ed59e1d1-3b41c7e0d55mr29313184a91.6.1796021811582;
        Sun, 29 Nov 2026 22:56:51 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.56.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:56:51 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, quic_kalyant@quicinc.com,
        quic_vpolimer@quicinc.com, quic_khsieh@quicinc.com,
        jordan@cosmicpenguin.net, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, antomani103@gmail.com,
        smasetty@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH 1/9] drm/msm/dpu: clean up the self-refresh helper on KMS teardown
Date: Mon, 30 Nov 2026 14:55:04 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-1-c335387de1bb@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 0f5Ao3f79nhIJ-N1axeUqVk7uHiD8UCO
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d1e35 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=oDgR1yVhYMtPdC3DAJsA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX3gFKRToiEL1e
 HDQlQt8eTAPLEXN7e+uUq03ARmyLx0aKzbQNDzfJhGCvF6LVHqo9XPFkVec28CziAPOkw1gq70N
 xzQ5/+5AEzvvvHSu4ag9sK5ebFovhIU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX+DlSZltHubNL
 Y5WRTyYtzwKG/0E4dQJlul3+tRzZuwMhkLePkY4isjmhH8Hb7wJUosDdoMEzHNYNZyOdX2Aoars
 9hkq3zxSXOtQbyds7xsUz/At/HOL0L/fPMhGUV5JXCAmjij0mBqyNVXlkXOTIyVdbkS74+sYh69
 j7ZJpmeBYdzXg9gShoVVPzcIOG4u//V1nL4CWbZk77HRfIuUle3gba3Q/talhTFMPCIF8Wg6L0P
 DcTvLwAr0rmopRj6c8S5J3X/VX7vwGEzpnRQECDNs4lDN3ajWzv7fFR8JZvifJ+HpS7Y0G/StJ/
 aSQSFls43XAOdyVvF93XvWa+0AyTJzDLW8vwUWLYM7AXaaWMY7s2aNtf/NitdHelsKDSRsYLRHq
 un7f85jf35OoevGutWXVCZgd6j8ug2U3FFl/YlLDrRen4CMJ+o4WrZ81F+vlRZ+16vG06oT2Ixn
 PZiZuS4Z5FmjYVr+9fw==
X-Proofpoint-GUID: 0f5Ao3f79nhIJ-N1axeUqVk7uHiD8UCO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1011 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300027

dpu_crtc_init() sets up the self-refresh helper for each CRTC, but
drm_self_refresh_helper_cleanup() is never called. The helper re-arms
its entry_work on every commit, including the one done by
drm_atomic_helper_shutdown() on unbind, so the work later runs on the
freed DRM device and CRTCs:

  Unable to handle kernel NULL pointer dereference at virtual address
  0000000000000300
  Workqueue: events drm_self_refresh_helper_entry_work
  pc : drm_atomic_commit_alloc+0x18/0xb0

Fixes: 1122697810e5 ("drm/msm/disp/dpu: add PSR support for eDP interface in dpu driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
index 1b6286dccfc0..efdde46f67f9 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -17,6 +17,7 @@
 #include <drm/drm_crtc.h>
 #include <drm/drm_file.h>
 #include <drm/drm_framebuffer.h>
+#include <drm/drm_self_refresh_helper.h>
 #include <drm/drm_vblank.h>
 #include <drm/drm_writeback.h>
 
@@ -905,6 +906,7 @@ static void _dpu_kms_hw_destroy(struct dpu_kms *dpu_kms)
 static void dpu_kms_destroy(struct msm_kms *kms)
 {
 	struct dpu_kms *dpu_kms;
+	struct drm_crtc *crtc;
 
 	if (!kms) {
 		DPU_ERROR("invalid kms\n");
@@ -913,6 +915,10 @@ static void dpu_kms_destroy(struct msm_kms *kms)
 
 	dpu_kms = to_dpu_kms(kms);
 
+	if (dpu_kms->dev)
+		drm_for_each_crtc(crtc, dpu_kms->dev)
+			drm_self_refresh_helper_cleanup(crtc);
+
 	_dpu_kms_hw_destroy(dpu_kms);
 
 	msm_kms_destroy(&dpu_kms->base);

-- 
2.43.0

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021863;
	b=zd+jecDI6VUNl7Nya9WyvXheaJU18J2grnYJxlbkJa1yG17RlxagVFqrJc911jBB/7vU
	 QwHbupt/SbLSxTQFklTvj8wHM60tC/cdsm43288RK7b/bY4mwDEsHY5DiMjVV37t8B82/
	 4pks6WwIsfWRcUa5LMn1S8GsZTDEsdS+LBILVptytRNkIj4eaNYP6EP8g8AvHVkLOaUNl
	 DoEPcFF4Co49cfWS+jDZ5JM6KEJG0tANoUBAC5fWS5AsnWb3uAgF12cEsq1fUEUr8N1B4
	 iI2KUr8wEuM8NhNJr0s8T3u4rDMdSUsSkY+P341jn5nfd/y636Q3GOoj6OZBS7xYHIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=C/y+HZA2panyUXNOAsZ52w3QRF50h2cnw6Y1eUOKIM8=;
	b=qVUteExY9Gon01ureByUbSgesoeXzIG2XQa34I9bAeHCF6TJC2lNfA5l8mJfFJgQ207J
	 E5492W3wo/xzgvKZS2dITNPUYUxB6G2T7kX4lja0qxSBmWq4yz4sMIZn2ySOnR4VELr4Y
	 OkqK6HT3gHlo1Th8ndr5upX3V9kEdp0m2KXkVoZTs0kz19iSPzGKZn7Jjokucs8a8W2C+
	 Y9BbEscIvKU9Se+AKvpjqxSjjGGXH/rPoj7nQ+HGmzILqN1eSSn3+U8UmO1d/uC0MltDO
	 Fy0R4m5DOY6fm+hXdjvc3wEfaJtW420FG6PjzBa4XPOlAtKdtaTBQDOCVbaf/NztrlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Z/s9yYG5";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wn23Ib7C;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C86606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C86606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z/s9yYG5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wn23Ib7C
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5Gaos1152387
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:57:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C/y+HZA2panyUXNOAsZ52w3QRF50h2cnw6Y1eUOKIM8=; b=Z/s9yYG5nPqZyVuf
	JvPvNi/TzaGLx8YNCUSW+t0YWgZfFwemyxkdFYdhRU736CbusDxNM3tYmY8tsspZ
	mXBYojhsS2ZWo4054MZH8hmRnyQAN03o+ToxIjVNYCpyaKmbXN/OJvgZ8+aMh5vh
	GZpuFuIo5czAQ7OEfwxi5h9haooVgMgouhi86P/QbRIZJsBuzf/adEhfgCZ5MfcX
	PCjyq7hfpEjKV/DmbtxGAUoir2bJJbAZLhZ7sCj0oMLAZ7OIAsQKS8KC56WEvrI2
	QBC073PfOZNFZX9pyuCt+aaYOs8AN7M6nrKXyQmPIViMGFWrtS8y2vLj2RB6aWQV
	WcME1w==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qqen0w9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:57:41 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cde75c957a7so5738498a12.0
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 22:57:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796021861; x=1796626661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C/y+HZA2panyUXNOAsZ52w3QRF50h2cnw6Y1eUOKIM8=;
        b=Wn23Ib7CJsNIoIkgS4kuz8SZ2SxthJ+u7DpTozWltWSK5Ecg6/VNGqbnAceRdiwWj0
         ExT/IR19xjG7ZhfMSc9VOUXsFbiB4/m/42qrRT6x5/QKBW3rXtituefJR51afK/YKGHb
         RQaGGxN2PNwfq4h0vwkcDI0ARafaaCxlQSYzrhHiL4R/LMuGjlJeEcBbTCmMDFKC2Hm7
         SCsUzn7ybRbxPVbztJRag0tMn5FP0TDSvtQZxvZiH/HeLaYDynTA5hoZGCcdRNpOlE3g
         mrLP0NLk/F/m8HwesCHlKhWJi3+BKOObH1OYcjWhVayjrSBD4uOt+X65+wTSSYcxpvBE
         rSRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021861; x=1796626661;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C/y+HZA2panyUXNOAsZ52w3QRF50h2cnw6Y1eUOKIM8=;
        b=l6pdsSgj1yJaksvjc8klf8Cq+rSqHDLgac4ZLr2FtacN/tdiUkrtcGdxrndEl1o8g/
         +3w/41qbF/8J8XkBm+wzgAb5zfD6JoSGqMxv9h5+pIHYUdkoAZK8p7fcZu/VhoiEoMkj
         zMq/M/WTFGx9JKx+TUakmuAyyqWvfo8umFw7NVTbcjv5ZcJxDYzb6pgQMJl8aPNNXDpu
         BnvBP1xWBNRMYVlpSWMM8baJ41s36IS5ZIb6Nxp/OPlXhGU773uKRCqvwKCiRdnRr+R/
         DkV/+PVX4Ddnb/bvCxyfY+qnIpLUrh35YNR2XeFDjLPBEm1k34L59z8S3VGzac8gTRKc
         zsVg==
X-Forwarded-Encrypted: i=1; AL+hErHb3WSB7NRRuvxvMOk+JbbVhQMOeHOLs7wPxA1FLnWWCGvtm+v4iBQ5Ll0ptuBKyiT+y21RV9U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DGAM75xkcpIvtJpUuiKUATa3tG/IWVNb1ywcfUv0MXhFdYNo1
	M0+j5saDyd5mTtcBY9B5hL9nXZ8vDAfmffYclj/QwnesKrI6Axkv9ZuhL8Fncgz298V4EtbP/Nd
	zMcCAx3B9/63oeoPQRVaIrxGMzo0RaTYo1HOoWBOMyfsHxG5V+Xhn1ll65js=
X-Gm-Gg: AZFdTZc8hAL9vFfeBISYbpts1kRox2Eha9c1HjpJbO8WsduytrJeld66FQ5NVvz8NGy
	LJkLxUrfUa8y6PtGBQy1Jbgb7gcVF4bnmum5nd7MlnCunYJkVHwEKeFqahvepvAKN0AjcPSRoMq
	eDE+1Nuk2r6IOogsFH/PtwCpNazYw8/pKfSHR9RD7E21k+lacpgkE2PYx/sG9W/9mK5g48tf7AN
	Y1zbYa9XzKlSEdlWXYN0S/rx4TSCp8S0BP92iWLrY596pXfwoJGNFrigavszTSnsZ8DUhvpZzva
	b+jIic0x6K4+cgT5+NJ47u/6s+AdkgYe9TF0dgS010dSojopYHgEQHvkz7sqbYEAL9N7qhdc9ce
	1DQzcem8XZZR/4eXbP/MGketnQ27G1ZJQ2jz1XYk68Gm7ZSTJdRgEeR+zSKBfKc2cEmpVk/j0rU
	dnRJTG9XmZfJMN0zwHrV96R3hM
X-Received: by 2002:a17:90a:e70c:b0:3a0:d7f2:5a58 with SMTP id 98e67ed59e1d1-3b41c7bc5a5mr23544418a91.3.1796021860708;
        Sun, 29 Nov 2026 22:57:40 -0800 (PST)
X-Received: by 2002:a17:90a:e70c:b0:3a0:d7f2:5a58 with SMTP id 98e67ed59e1d1-3b41c7bc5a5mr23544402a91.3.1796021860234;
        Sun, 29 Nov 2026 22:57:40 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.57.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:57:40 -0800 (PST)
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
Subject: [PATCH 8/9] drm/msm/a6xx: cold boot the GMU on the first resume after bind
Date: Mon, 30 Nov 2026 14:55:11 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-8-c335387de1bb@oss.qualcomm.com>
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
X-Proofpoint-GUID: uI0uhIAQQtr1SFIdzWi4LW6S6JNLyTBt
X-Authority-Analysis: v=2.4 cv=Uv/2pOwB c=1 sm=1 tr=0 ts=6b0d1e65 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=xhAfR-RM26zwZ2_qBpYA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: uI0uhIAQQtr1SFIdzWi4LW6S6JNLyTBt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfXzL3LqWD4LI0+
 Pdk9qeewJMPRXPdw0uCeEKKUqiZxJweDZ8rQzNWu9pUQ83E4SJZH2mzzi4l8uHA5CUaomFxmaii
 +u7aXBUdK1v49TTtidyAroCHUWscZsA/T+HpSorHet/QlsR7dXR8+fXAvVWCAhrQ+sE+g3DWIYv
 WFkluLKe1qsTEXBiyEKoVwCyTMH6L8B7bSAhG6OHKtc0TThhQhgzDFnjgB/ebcgGzd345/kzYLU
 dAuW0Ah01ZJ/qHqWeVWsatdYjSAiFAsfzcALwLipWpf8cpRFUKUu9X5cdBrACSoLdnJZUKXYTZ+
 QzZEW77X9UZKFfsvsmkZXWYFuH4ePYmviBBdBSsVhFmBjpn1mugT/U98taRAGaeXpGBDkEUP7mM
 eWDVVDuRoKnckVOwVOIwSZUd+pk1syPoWY2b/0JF4M1uVbmeY3LEe8LrdLTTpFdx2qVyEmSA1pz
 jKOQhUNZJgJgGA4ZPlA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfXwgKl8tXpLVR2
 fcDPq8jur4/uKFqBCSKaiEgOPM+Qj3+FYBSBUBA1F4Sp8guFXqW8UmjUACCTHWwOutzqjJTGtnu
 V8TEKVYHPmaDBOeMmeZMYIAQ0gPrtss=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300027

On a7xx/a8xx a6xx_gmu_resume() warm boots the GMU when
CX_MISC_TCM_RET_CNTL reads back 1. The flag survives a GPU unbind/bind
as long as CX stays powered, but a warm boot skips a6xx_gmu_fw_load()
while the icache/dcache/dummy buffers of the new instance are empty, so
the first GPU open after a rebind fails:

  *ERROR* GMU firmware initialization timed out
  *ERROR* Couldn't power up the GPU: -110

Only allow a warm boot on a7xx/a8xx once this instance has loaded the
firmware.

Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 4 ++++
 drivers/gpu/drm/msm/adreno/a6xx_gmu.h | 1 +
 2 files changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index e1178053953a..e6b8985c473b 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -992,6 +992,8 @@ static int a6xx_gmu_fw_start(struct a6xx_gmu *gmu, unsigned int state)
 		ret = a6xx_gmu_fw_load(gmu);
 		if (ret)
 			return ret;
+
+		gmu->fw_loaded = true;
 	}
 
 	/* Clear init result to make sure we are getting a fresh value */
@@ -1382,6 +1384,8 @@ int a6xx_gmu_resume(struct a6xx_gpu *a6xx_gpu)
 	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a8xx(adreno_gpu)) {
 		status = a6xx_cx_misc_read(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL) == 1 ?
 			GMU_WARM_BOOT : GMU_COLD_BOOT;
+		if (!gmu->fw_loaded)
+			status = GMU_COLD_BOOT;
 	} else if (gmu->legacy) {
 		status = gmu_read(gmu, REG_A6XX_GMU_GENERAL_7) == 1 ?
 			GMU_WARM_BOOT : GMU_COLD_BOOT;
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.h b/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
index b9e966e602e2..f3b8f22bd189 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
@@ -117,6 +117,7 @@ struct a6xx_gmu {
 	bool initialized;
 	bool hung;
 	bool legacy; /* a618 or a630 */
+	bool fw_loaded;
 
 	/* For power domain callback */
 	struct notifier_block pd_nb;

-- 
2.43.0

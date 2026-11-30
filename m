Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021869;
	b=5cTaud+yKPB7A20SGnZoMtk4Po7++A9g4xw03+BSJtebkrRqZ3OXmv86J+0V7eyZ/KGa
	 8knBvCQoC7POa7pflzanKzo+wTrIX7gMJBwx/yjziKO1q11g2hVvesS71M1IpuJMWdZog
	 VNDJzu7YB3VJH+I9r+MHZSfJszgIZeuSzh5XPViGM4g0Pbx6/MSiAc0cIyPAiyK2n54JK
	 +uZz5e26RFpgQMl7k+6KgMHl6AsKqueq7NezK4kn/6inqU2mLnWmRsbp3aOtnokPARXCn
	 4ePdhwQzjeWEdILBiWvsXMex+baC8YHOWcTnFT9WJkZGz19yv/hK9u1+evpD3lZmABQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021869;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=K89sP3ueSsfLiHvFgCFA04yV2GAjKf0RXvbMMZRhZe0=;
	b=KY7G9EG6idOeJS0/aAbDAyigqcGlFE8Sd/PyjEHpw4DPsF+OnG0quXmxu8nSm94xgPW0
	 H2v7OJX7UoXMrw1xs2btfItGVB0uowCA1NCjt8mxVLej6TGAviq+dmgEDOvciWTk2/xSN
	 9meylhq4DwQGCXRsDHK0jEnxPsYHEbMDb2ypPnchkLtIIJqDDw2ePzdpqQjLzv7aze8Py
	 b6Asre3hqp5AHOOSOT+85buhu6IXOJeSsBLH5UhrLzesRENP/2yNEUu0G0V2Y0RlcNxCN
	 P4FhzFFJHilvc4GEvQd//JSy9tv4oR4Xfn/s+tMD6DWRoIVroDwY1rELQjgkqor/kIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JhJCi2GQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iELZjFiz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 151CA606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 151CA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JhJCi2GQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iELZjFiz
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GMH42039627
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:57:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K89sP3ueSsfLiHvFgCFA04yV2GAjKf0RXvbMMZRhZe0=; b=JhJCi2GQ/Jx3giDP
	BXMbM2/WDigdzR3r9zBSDdQcMm2FzJVzw4JeDUQI1ZKQ5UzhRf2lJLt3Dyt+/X6p
	UukkO+d9FW4fJhjlJbJIzIXSwairGqy1+kjCUnN8dSJk/6iYvY33t9wW8VDrqzw7
	nmoxWYDZAwKd965LnIeR5TLVkkBHlTCNSmjy6YYGK4T3dcQyjM/Ydap8kpROmOXW
	nMC93N3Fc0bjdWeDVayOUmdQxfkNhDqG5HyC/4vmHfXG2Esjz34mHt3riyn2whn+
	xtxdCnCffntU9+oJEPxyosvD503jUGELLeF1Snm/KoWw+uU194TF3njOGkOkVZZp
	iaiiPA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qurbhr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:57:48 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso3492655a91.2
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 22:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796021868; x=1796626668; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K89sP3ueSsfLiHvFgCFA04yV2GAjKf0RXvbMMZRhZe0=;
        b=iELZjFiz1UgwFp9elqKzLPh3wK2++32ZsNhdssZ4fnV9hzYZ3kXj7vDJfJmZWpGUf4
         V5uCaubSuEx5beBluXfWwYf16+m3zlMTGMRkqkXZqk5q0MecNRyMf7GQJzNa/tnjNCYM
         6YmDYb48iITeZyYe+7qnlEuNUZuGS2iWuRJWDpAbv2KH1QKy0EZE6Se2zb0vkNInh4cj
         wxSYBhoqOi5KTSZw1dR8Zuxv3edcMBluMAM7kD2r+p4Q84gErAV6kGUgZ3N/vvAPtqJG
         +Dow5pnkLrpwtjUzTinSdaQ6mzxS4AxmLLbpbapZdrQnn0hN7PViTujQUXDbxDJmjOcX
         UR/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021868; x=1796626668;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K89sP3ueSsfLiHvFgCFA04yV2GAjKf0RXvbMMZRhZe0=;
        b=XvnDdlwL0Ff3BoFQ9SqDW7GU+RTOSuPIR7tjtw3bXG1+9n1E2kIBOGriQTHLaTHS2a
         rfZ4iosl41+mKxepUclZK6IKcAxhwTUA5aO9f3Wz33sLJMlvOmDQQRBkpKX/fAS6DZKp
         RCeOxALv8MWiiHAfeNWb4ZAVUZs6hBeQoV8KHFomRt8SSGJZ4CUU7k46JxdVrFt7XTR6
         gDaoDr3Q+zcGFT5gj7RnGJROS2ICsMffNC3lz1518LPkd4qSmz/0zL69DWEwKGPnAeuM
         zsSWEy0UQgpDwlkn5e5Y0Gh34Kp2V9BfLs1hIsD31CoL7SDgE/M1XnURpCKO4BpTftqC
         TTkw==
X-Forwarded-Encrypted: i=1; AL+hErGmbl8BGRfhg0L0kcJJXpMQdws9rzMTkUeWtFzk4bqtWz8jSrl1om1k3Bej8EvPz4JfOdYi1B4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DvumoeyFo5zYJQP4UoI0cntBvi3NQdYZ/rSRGQrVQTqX2sKyb
	ZsPFwnSPwS7ASFjoeEqjIusoQJv2q7vga/3Ru5ojWbnnt2JXTuRee7W1sJQtW3jVLkyGCBWsFZu
	Qn/Nd5XlqT0HsUDSLJ46C5ulU06lehFk963yMxu7798Uy8TXzQeP52EmUHIM=
X-Gm-Gg: AZFdTZfIEH507S+Rpx6bjybOVuFn27rCBiwwFtzfATIz686hOs+b6gUIr4Sq9vBnzYw
	SeTgLXw7BdiChd94F2YdPywep1Xr7cnwharSuV7G8p6eTNj3KEXuKIEELtmOJoc9VszJRt1w7k7
	K2rCjMm/cQTtQtgo+APkfGoxqhpDhI4IU3TUDENN70TufKVSFjCaRNvdZGFocaFCju1Qtcxn2gE
	Ilu4h5SKkXUD3WzxetoJNem7Z80ZiYLR2G3obZuapnReakiDA+aK/dcRuvNPJM3tzIHUr9CmGCe
	PLjV6zaP5c2wabakOUUGxXRNnFAzwklR3Xq1YA9st26UtYPzrGjGR5xZZe6GlHVw3jYD8Ao6H66
	rYbn45v1aKAatIWh05moqUF4iWGt4mHWFjird4y7SYFdYVe2ExZkVv5HC8rwNEsaXZcoqNnRXjh
	WbeGR16aBqUZjRVuKebXak1MHX
X-Received: by 2002:a17:90b:534b:b0:3b5:32db:12b with SMTP id 98e67ed59e1d1-3b532db04c4mr10967078a91.22.1796021867671;
        Sun, 29 Nov 2026 22:57:47 -0800 (PST)
X-Received: by 2002:a17:90b:534b:b0:3b5:32db:12b with SMTP id 98e67ed59e1d1-3b532db04c4mr10967047a91.22.1796021867165;
        Sun, 29 Nov 2026 22:57:47 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.57.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:57:46 -0800 (PST)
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
Subject: [PATCH 9/9] drm/msm/a6xx: wake up a PDC left asleep by a previous GPU instance
Date: Mon, 30 Nov 2026 14:55:12 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-9-c335387de1bb@oss.qualcomm.com>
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
X-Proofpoint-GUID: PSwBn7wx3nNF5V3u6riSZQdsW8z5q5TL
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d1e6c cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=7ajh9Y5gSY5_ENwTJqsA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX3GFfpmIx6Y+L
 eurQUjruaNVt00kKu3/3iIfof5XidSOyLxJYPLkQhxRDQubmsCoThfbl99f8qYuYwv3D6OUn9T+
 49NJfCIlaWGPOQ3L4+wOaE4Wsfju6lSRNJwj+gsGzCIWKdf538YBk0nbX4NDYqcDdAGzUzEtsFp
 NUAdZT/OU6cyYyEyA1E+ZhOaKZU5mqpf8b/MAX5h1cOLVzRQRK4pLuiXWtN98kuGyj+PrZNGsNC
 sIvJ95h1C3T0cBs+cMhpobu9glbdEOPQLw6SXMzkYuj4JR/b6mOvPQiVBII7IbdsRWEKCqoP8lp
 WUeayIZR7Vy5UaWn5j4KBdKeicT1wKXGF9fP2pQjIOQugBesTw7s2573gKa1OKIjfRU27ROy9kg
 2YqZjU2PNjveMJZXoNXVOrkRNig/BtnafHhiIsPFI3T2shmSeLxxLz8YIKonprNHSTicEUxZKZZ
 Bsrk7VxQSPVWELyx8ow==
X-Proofpoint-ORIG-GUID: PSwBn7wx3nNF5V3u6riSZQdsW8z5q5TL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfXxopSXtvwOQM+
 x3h+WCiKK+yotG11HQ+jg5xQwP8jNGWGFIkPA8mziIUulxCPxRj1LvNpe/KTy2wZaw8W33CTmiI
 GJC9OUJxfAse0WbtdRONPYFXFn4dut8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300027

Since commit f248d5d5159a ("drm/msm/a6xx: Fix PDC sleep sequence") the
PDC is only woken up when GMU_STATUS_PDC_SLEEP is set, i.e. after this
instance put it to sleep. The PDC lives outside the GPU and stays
asleep across a GPU unbind/bind, while gmu->status of the new instance
starts out clear. The wake sequence is then skipped, the GMU cannot
reach RPMh and the first GPU open after a rebind fails:

  *ERROR* Message HFI_H2F_MSG_GX_BW_PERF_VOTE id 8 timed out waiting for
  response
  *ERROR* Timeout waiting for GMU OOB set GPU_SET: 0x0
  *ERROR* gpu hw init failed: -110

On the first GMU boot of an instance, set GMU_STATUS_PDC_SLEEP if the
RSC status reports the PDC asleep, using the same bit a6xx_rpmh_stop()
waits for, so that the wake sequence still only follows a sleep. Move
the bit selection into a helper shared with a6xx_rpmh_stop().

Fixes: f248d5d5159a ("drm/msm/a6xx: Fix PDC sleep sequence")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index e6b8985c473b..8618887fb8be 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -623,6 +623,14 @@ static int a6xx_gmu_notify_slumber(struct a6xx_gmu *gmu)
 	return ret;
 }
 
+static u32 a6xx_rsc_sleep_mask(struct adreno_gpu *adreno_gpu)
+{
+	if (adreno_is_a840(adreno_gpu) || adreno_is_a850_family(adreno_gpu))
+		return BIT(30);
+
+	return BIT(16);
+}
+
 static int a6xx_rpmh_start(struct a6xx_gmu *gmu)
 {
 	int ret;
@@ -657,16 +665,13 @@ static void a6xx_rpmh_stop(struct a6xx_gmu *gmu)
 {
 	struct a6xx_gpu *a6xx_gpu = container_of(gmu, struct a6xx_gpu, gmu);
 	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
-	u32 bitmask = BIT(16);
+	u32 bitmask = a6xx_rsc_sleep_mask(adreno_gpu);
 	int ret;
 	u32 val;
 
 	if (!test_and_clear_bit(GMU_STATUS_FW_START, &gmu->status))
 		return;
 
-	if (adreno_is_a840(adreno_gpu) || adreno_is_a850_family(adreno_gpu))
-		bitmask = BIT(30);
-
 	gmu_write(gmu, REG_A6XX_GMU_RSCC_CONTROL_REQ, 1);
 
 	ret = gmu_poll_timeout_rscc(gmu, REG_A6XX_GPU_RSCC_RSC_STATUS0_DRV0,
@@ -980,6 +985,13 @@ static int a6xx_gmu_fw_start(struct a6xx_gmu *gmu, unsigned int state)
 	else if (!adreno_is_a8xx(adreno_gpu))
 		gmu_write(gmu, REG_A6XX_GMU_GENERAL_7, 1);
 
+	if (!gmu->fw_loaded &&
+	    (gmu_read_rscc(gmu, REG_A6XX_GPU_RSCC_RSC_STATUS0_DRV0) &
+	     a6xx_rsc_sleep_mask(adreno_gpu))) {
+		DRM_DEV_DEBUG_DRIVER(gmu->dev, "GPU RSC left asleep, waking it up\n");
+		set_bit(GMU_STATUS_PDC_SLEEP, &gmu->status);
+	}
+
 	ret = a6xx_rpmh_start(gmu);
 	if (ret)
 		return ret;

-- 
2.43.0

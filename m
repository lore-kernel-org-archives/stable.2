Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844504;
	b=p9Hk80tVHdnE3qUjzrmA7oolvT1m6XkdyNuECYc7Bcl95pU/EZJZR3+qNu85gDJha/hh
	 p2Wgi2sX0+e/Ly7+pRv/iMpdMO2ZNxtCkMc8YYiaXx5GcLbRkurMil6/W9LtIyrg3gmdb
	 2iz5Rt32pJnboOp0BHW5WPt8WHI9vSeqONcSdYemF2+x3h/Q2qvqqNk2JZ1fqxaWcEpZw
	 2st9OYl4Tm/b+N2Wg/u8OJ8jaXczQyHJuRncx8HoIRuxUk2zePYb0Ann/d0zVpUiEGfSv
	 aMuInALRwtuKx5kRp5VJTwGrHW9TNPXcJUrLtOPn1TNhY9fWOHu9LFl3+xvLUHvtcQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844504;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dxuldbZfI53TRRSEdGWNrwhPdo8ZOCLMwU+jtfCacFM=;
	b=BBg1m5Ne16b0AT2ICr9R4qDedDgxUJ84+BX2GCQj3BPYG60nfAB5lCeWM2fsww3mH8zg
	 PNhquWQP+kw4wDkdVNK5rF7X6juSh47Dr210nNznp1yBkKLCsi7oEzemM0TUSwN5MRerf
	 qWQqs1uGKOco0TRsdFOna7dW5zCmg7Yx4QSG/fL+klfomiNqkdb6dhqViOAlJTpdOIwzW
	 SxpN/5um4CUeu11pCmeS9wkyJL8JZaNR8NQCZoFXov/VRXwhomr0U3Hv8fGN0pXLG71Vw
	 +NG9V/IOnnncj+ebIDfhW+UMrHqPLi+i0E4ZtReRacVJHRPWp/ASSW539B5m6tEUYRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CzNU0AWg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BFGnt3Ln;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFAB1606A337
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFAB1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CzNU0AWg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BFGnt3Ln
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL8jnqh911391
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:15:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dxuldbZfI53TRRSEdGWNrwhPdo8ZOCLMwU+jtfCacFM=; b=CzNU0AWgScR1pATg
	UbGttKIcgzQmt+jTRFXLf+UXtOkbrh2sCLVVpHGXhh2cbO0eXSQSqiyzshBaM8Io
	uMwb0dtkKxbSB0VWlH4agKmOICSh4y+5sRk0gZb0t3YVzByelRVCoCCZkS4p4pG8
	pQS+AsnBGgY+YzcfHi8l0h3eJJDuWTWg4QygiZGo0QFgujAe2eDkUF4RAyHq7dnp
	pE2Bo8tb3m9ypqgK3P3dNiyf8g+9kjUzEHPmJiX9v9h6svRfENez5t2XKsLUDr43
	AzdS0rupqYIs5+4e5G1we9NjTqGcXRbn5DgKD14CwgDVspyA81S3rq7MRLB0B32L
	16S/Cw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx83s0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:15:03 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2276936b2so1561501b3a.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844502; x=1798449302; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dxuldbZfI53TRRSEdGWNrwhPdo8ZOCLMwU+jtfCacFM=;
        b=BFGnt3LnqRzIuRhswEASulPeF2S8H8HNAzp4IvWfWRr4FM43iiK8UyOqiKAQJ9SuZe
         yl6/YM9n5YgQdiS/PGgia+P7VNng21k/I9vlag5lA1rH+rQ6SUhxN+td/ZfolvlUWn2h
         k9wYr0lny7Agd/DwT+9FREtDl2tA0g/DHghmIwvKCDifEehujrBWYyctj2qwTcrL9+D+
         ASu2Gfu8eVApG/WoFnGsP6PhSoE4+LuyFSB3sixM3NPBG06FYK+y6jTjUL58XomsayPD
         fWT0mx8TDtKOSThykkP6+XQeoptMAwqafaluR5hoCk94FeigZz/rfEjc3gKJE9A77mUN
         XDeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844502; x=1798449302;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dxuldbZfI53TRRSEdGWNrwhPdo8ZOCLMwU+jtfCacFM=;
        b=0EcgtZImKAd3MHS9xr1ziTNfCMW60eaI5hbKy/Hlz+ZjgcqtwNVejoM89CmGzIFP3y
         l7Zh0KRQWbl+L4w93kYUR1u5GPJ1Oof6UdV/AB7a2DpV9QYHIxxX0BkUYrf9fWXXPaZ9
         mAEjilORAZTpIQqOycRM5L+DPlTZVwyNdEDblDkMVm3USwQMm1FWTcWletVJZoCDdObn
         p5yzHFUP7GCNy7cp5dv9yIQCMv79Drj6+GntU0kl5Qia9jL9ZmZw6c1kcoumw6O/AHxh
         C4sNYhZEkFs+eo6eyRy7MUjGYIPMKtPaM2Z9PWFzD6b1McGg5j5iNlBtX4/KvQdCEmH5
         xfQA==
X-Forwarded-Encrypted: i=1; AL+hErHjPsCnf4bcczmYPNdEx1/kmUCh/gyGjbeYLBN2Ynm6m/Gi5Gha1WVtXD3nh7+RL31Ewrpduks=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxK2jZ0MV8zJLBQM/E+nr1+tsnBRcCFkMcigAYUXX55Z9gUv4Z
	9zvqWAUgXP2NftG9vN1RrETBDTPiNrOIXBj0zJyPhQ1zzINm6srahidPxm2OKBzxEF7K3jpu2hN
	EClnGG1RmSiRPLc5pxEvs1qon0lIP7IiAyltdHlh3FFK7pzGGux+iYNjeRec=
X-Gm-Gg: AZFdTZcpaTwLkS1j3Jdja3m065SpcQxvDc/OrCBmE1pf1fSaNhIIgQYUkd6M9jougld
	t4+7UlNiPA9hHaOMX1RjD8XuXQNUkkCkqnhvQIjO62VJ6PItbbI5qKM9yq2HICFArjbERhEHNfF
	tdc6jUM2VOhQA19NYVxktweUDx1N6PcTfrDRJQIAPhyUhRxYmw1jzGoKEd84y9Gn+Z9rAFeBNXG
	p7RmIlyV2nGhWKmrrhidmCdN5ZnBijQ75wS1vFIzxziv3ebLrb2AwcHj+tW2kmCIsF24TNsz8qk
	2iuozdBmrWGDiEV/icZ44je98ey+o/pDH2jAc8UeGK+LdYh258iIHmN84KLohueB76YHAjlm/Je
	Z1U/Jor9MjrxVykg5S60HJ7vW0iyBTKw+C5fqaS7ky+K4SwtaINYU17aPucF54h1oD+PbeZKy+r
	LpWiQRlqJtYSzhDimeAqlne9RDfbqnAZ/uH37O
X-Received: by 2002:a05:6a00:a0c:b0:8e3:671d:c37b with SMTP id d2e1a72fcca58-8f246d641f4mr4526328b3a.34.1797844502449;
        Mon, 21 Dec 2026 01:15:02 -0800 (PST)
X-Received: by 2002:a05:6a00:a0c:b0:8e3:671d:c37b with SMTP id d2e1a72fcca58-8f246d641f4mr4526296b3a.34.1797844501981;
        Mon, 21 Dec 2026 01:15:01 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:01 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net,
        antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH v3 9/9] drm/msm/a6xx: wake up a PDC left asleep by a previous GPU instance
Date: Mon, 21 Dec 2026 17:11:37 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-9-edc3853202f8@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfXx3oUEag7fnN4
 6T9PfnUuELqQa9UhO+4WEbvDNtuBYq+PCoCT5RqlwOMZOGzuJM92XR5UfZ18HbaIFpyIzoxdhqs
 Z5/DZbSWmyGNXEahb7DXOwT623AZZ44=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b28ee17 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OV5pg2Og8C__QMJfv0sA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: 3jq5R9nHrckhTDvhui1LH_7enHA5iUiF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX8qTsYgUGObnD
 mgrOX9tRQns5lGrC8HCNnCjoWr1aqtH+ro+kdFxd+7jC+ZriNkHkkB20Uys2Ad6fc+9kj5S64YK
 j/vkr6S8MXlAxzJZhEQiRnmedko68nR95hLt7a3NTvuoRChQ/WfmSLb7SPW+RjuPcmLr2hNoNHH
 1hkMgjp1NMcFga6A7Y759wPASFl/LKIn/glV7b83KbaZhumPfwC/hIVYKjQ6mg3rDhdf0dXyzu4
 2DZd0/NRT+Ck8Bqvi3EWuUgHORBgnsjW5/LwhIUFy5KaOsrAO7MIBncSGkIOVZ0nHDqnsKsyFCB
 mGS2JRBBQe6la5gdxw137zgyqkbmb9pD8uwWSVTzVoxiip+dRuvjvGeSIHS7kAa+gOWFRkaXphG
 OWKN6YKbE5jFiNgljj5eHHS7eE3U6hTwRV5RjJfkRGWuVXmeupmUw25Vda5u+6AYmNMGNrjV4eV
 fVZRtEfdzROjm+Xdfwg==
X-Proofpoint-ORIG-GUID: 3jq5R9nHrckhTDvhui1LH_7enHA5iUiF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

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

Set GMU_STATUS_PDC_SLEEP before the wake sequence if the RSC status
reports the PDC asleep, using the same bit a6xx_rpmh_stop() waits for.
a6xx_rpmh_stop() always sets the flag when it puts the PDC to sleep, so
within one instance this only happens on the first GMU boot after a
rebind, and the wake sequence still only follows a sleep. Move
the bit selection into a helper shared with a6xx_rpmh_stop().

Fixes: f248d5d5159a ("drm/msm/a6xx: Fix PDC sleep sequence")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index ceadf6ada462..c40ddf265c44 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -619,6 +619,15 @@ static int a6xx_gmu_notify_slumber(struct a6xx_gmu *gmu)
 	return ret;
 }
 
+static u32 a6xx_rsc_sleep_mask(struct adreno_gpu *adreno_gpu)
+{
+	if (adreno_is_a829(adreno_gpu) || adreno_is_a840(adreno_gpu) ||
+	    adreno_is_a850_family(adreno_gpu))
+		return BIT(30);
+
+	return BIT(16);
+}
+
 static int a6xx_rpmh_start(struct a6xx_gmu *gmu)
 {
 	int ret;
@@ -653,17 +662,13 @@ static void a6xx_rpmh_stop(struct a6xx_gmu *gmu)
 {
 	struct a6xx_gpu *a6xx_gpu = container_of(gmu, struct a6xx_gpu, gmu);
 	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
-	u32 bitmask = BIT(16);
+	u32 bitmask = a6xx_rsc_sleep_mask(adreno_gpu);
 	int ret;
 	u32 val;
 
 	if (!test_and_clear_bit(GMU_STATUS_FW_START, &gmu->status))
 		return;
 
-	if (adreno_is_a829(adreno_gpu) || adreno_is_a840(adreno_gpu) ||
-	    adreno_is_a850_family(adreno_gpu))
-		bitmask = BIT(30);
-
 	gmu_write(gmu, REG_A6XX_GMU_RSCC_CONTROL_REQ, 1);
 
 	ret = gmu_poll_timeout_rscc(gmu, REG_A6XX_GPU_RSCC_RSC_STATUS0_DRV0,
@@ -968,6 +973,13 @@ static int a6xx_gmu_fw_start(struct a6xx_gmu *gmu, unsigned int state)
 	else if (!adreno_is_a8xx(adreno_gpu))
 		gmu_write(gmu, REG_A6XX_GMU_GENERAL_7, 1);
 
+	if (!test_bit(GMU_STATUS_PDC_SLEEP, &gmu->status) &&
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

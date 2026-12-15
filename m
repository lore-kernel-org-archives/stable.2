Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322914;
	b=mPf2dkKHfmqZYOF6HVtl6VpVQxrVPH8ZmujtmcVKKG4xAoyZVZISwm0DqLQymtGmsMiv
	 +VaRPTy/l9twRuJ1XJPc0eM9ADMGnUSteT2vxxJ2c7TZfn60b4wVzrsmC7HjNBZlIHguT
	 Ambnfkmz+PgJscD5gexCrcSGmhj3ZaRayNPFuzvoNTkBDgNxPbH+yHSWZw+Qz2x6+eTMN
	 WrYIJwxcAdE/ot2MF/77aNXfOm3ZyShpd9Zl98KRVJnqobOFfN5fwRleH7pSdlz8h/xu+
	 4wYm5dNYldGT/6zMZ6kgp7jqhD6ckqPOid0Yko2FMQTmO8mrV3ik2yRoX+wI5IiB2SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322914;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9tcN0qsf5O8p3jnKUvuZ8csa1Mfg0rAUBAoeMW1Ku1c=;
	b=egV5gz1URn245cKnEpfjKwwCZs1Rh7DNHPEzoNLcPooY0GNQu3rp5LUqhiminXff0TCo
	 v7fsOVI2PnCJDg/gW5ApIfrmHNyIlESl6lg3slAFA9OU8tdzNq9Sm/NEAUyDFzunDFO96
	 QcXPkuk+x7JmenBJRA5hzMbHAQ3V2VLo6RBhVK90pe/2k2l2DoE70odxwPaaYa3/bfhsM
	 BK0GBZ44jzOVF8M83R+0dCcrTkt2iX/b7/KR73iQFqbSbH+jboWMpMWqJUSYYNvIPs8XU
	 dtTGmYWJp9aV2+djU1Fq2oEswZUp5nCZTaTnMRQsRy8gBBCgIS2VMrZp5V/KnlW/wGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WxnceleD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=chxe5D0e;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B641606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B641606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WxnceleD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=chxe5D0e
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5Xv8u4029521
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:21:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9tcN0qsf5O8p3jnKUvuZ8csa1Mfg0rAUBAoeMW1Ku1c=; b=WxnceleDwX0twWHj
	ltiBdwss7e3r6J8lMiCg5IWrv1KQ7gjLV8ibyvdm2E3XcansHI5HTV/w3ftvt9fc
	/qcMjxnmuc4ZHrtvsjL1mGHOuh+HP84TyONNjkjNMkI5r+ro33NmJr9LIdRFXpA7
	QP0L1YmAD+osgDN0xPj/d2yF0dscDmsqCQOQIer9na54oHJo2QJrKx4dfryXf1lz
	Y/l7L4iqGxHNvza/AAczs3Ka1OKL73wvgsz4kjuyLYAFUgXE1NJoRCH1yB7NFdjG
	u6iWPUBZqPk3vQNKIN/NP/FUySqcqDBA3YgrPXqvO4pbbWGh0FCdfsa0jAEymD//
	KBmolw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08mam-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:21:52 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386df943355so600236eec.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 00:21:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322912; x=1797927712; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9tcN0qsf5O8p3jnKUvuZ8csa1Mfg0rAUBAoeMW1Ku1c=;
        b=chxe5D0eYwYZ8U1WFRq37M8m2rZU6LNJixPVECB++p0ZESHPlrfr0blYK06/Y2ThTa
         V38DpA0+6flT0TNTLqajc5BS0xZMCOrn4E7GzZ08UgumH2OVSjCl/EO9+4RwRBomKfnX
         gV77Y92IiVxp3Nz9rS/ffH8n44+jHrHvy+UGLLddMCr3dwEVQ3hMRokpHgkd+pvBRXlj
         nPsX8XP1fqOXKovhyl9rCSUVWvj8iiPLkE3w18fDCT0QIRKXfYGy7JayTxRrBccuDjVK
         cHCNGd2nrKy8o/Y+v82qmks9Rx5KB6Bg/aP8PZ+EUYIIpON5eFExwBwDS/bzWlE4g5bt
         RKSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322912; x=1797927712;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9tcN0qsf5O8p3jnKUvuZ8csa1Mfg0rAUBAoeMW1Ku1c=;
        b=RNWoNKtfiw0cfg5VcxzD6kSrkb1OPswolzkjoXy+i7OkpNpKNgjPKiYHbydu7zU+69
         wXq3eOZdtaDIxnFGFZKyw3ovjErz7XxOR8p/bmlMiF4gWquBQgirK+IXtT2mYScbJY3b
         fR/uVVTXcflaG9YTUT/yEhQW9XqhzmwqwZ4coMI+W1i1AwHFw/aEjKbllb4tpJRBlpmH
         nrI1z22kKMHZ4TFGWT3BwKrPE8FXkY/Om2llAtgvronSS4pBWnQHda149WJCIwCVxxUA
         77lePPLuM1NF7wRwbIj3Seawfqr+8XuN5+STwRu7qrAKBZ6udC8w91A1Ezq+QW7AblH5
         gUwg==
X-Forwarded-Encrypted: i=1; AL+hErGs/oeFlmYNjJIZO//tWy7HnYcm5Hl9jjHI2WTLgbtu6t0onJpygV5dCS6aOoUPm7311Od9Lps=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vmle+zB8JwdXzoI9Xzek+wveSLo+tCSiCx2GzFqYxOUC4kSYO
	HOikY/+osgRQaF3p4lYntHU8RTSF0B1yXEUoplvvYn/Je0S8R/OdWKZYdyKKzfrDFtuIFjbgoVg
	dj4rZHcwYtUqEYdeJD/vytfAqMhMI8kJs3ChYnnnbZMlm8LQV2YEj/Rc6250=
X-Gm-Gg: AZFdTZfAwt2i08bwXiFnP7dxNa0efIdzm2TT3k3TcEZdDxZJ1JVQbiWh6noALgnkAkL
	7cWMnLAphoBz+lLUDB2FW7lo4cTJ8FvgS/p1JH71m9J961s+kas9gYGwFzVNK7QVq5u0uDtmDBT
	dwIaAHwjvv5/7UiWQbhpYNegJwbgI2sw7oczP1A9zX82how/9tQD6vlBoHzZsdzozpAgAuGFLP8
	stLxtVqTBockzS1kQAktzj+5Vbv0IjYV4ThjqX1qjqFudIa6i1gV4h/DPCBwAyqJMhEwQdd7JRX
	WIuH6CEqcKfFg6pDulMIeJd6mWTOi0OpnrETBPvdqx0CWPq5J4UK6BcbX1fS8T9Ymew6XL34/cS
	Osd611teEEeSkCP+IZF6tQhdQEbNtteyaEP7N91njfUAkergL3JALUmPoFPZpLVwnYPJfTH6TqE
	GPoqI0nwvHGEg5wsNmk/ECHd2qSBJI+DXbsHSa
X-Received: by 2002:a05:7022:981:b0:1b5:d170:6393 with SMTP id a92af1059eb24-1b785fe2497mr1292058c88.6.1797322911990;
        Tue, 15 Dec 2026 00:21:51 -0800 (PST)
X-Received: by 2002:a05:7022:981:b0:1b5:d170:6393 with SMTP id a92af1059eb24-1b785fe2497mr1292016c88.6.1797322911386;
        Tue, 15 Dec 2026 00:21:51 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm2562542c88.6.2026.12.15.00.21.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:21:51 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Antonino Maniscalco <antomani103@gmail.com>,
        Sharat Masetty <smasetty@codeaurora.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH v2 6/6] drm/msm/a6xx: wake up a PDC left asleep by a previous GPU instance
Date: Tue, 15 Dec 2026 16:19:16 +0800
Message-ID: <20261215-dpu_unbind_rebind_display-v2-6-c54133fdf882@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfXxlCzh/aDlP6r
 j9ZNepepTFvEjSoedcejDIhO+KGQD6/7okujut5/G+NBGsqthiSbhuSIaE7pIFmS3R+CYAQZCJj
 xHx26mNkBMHwXgMdlaPWW8EspgwtwdFxvPpBSnn41D2ZxpoJuL83rv2/ndCkQNGgeyItbCZeWYc
 xttCjzWDycTDiAzecjCeU2nJatDj+2PXETXDVkWoW9bzFM4ijFDSG0cwThA60HaOasSoFzZd0zw
 Rqur5p1RPclKAnlB16j96ZPxhmDlENThyuzo7fkpyT/mFPEnTSYY0g85vHhQrdTxVZX9/tRammu
 jv+9U4rkS9OUc9/le7rMPhwTcyMEeWDVeycYi4rNmWTCbLQU8qXL6KlLZyi30ecIdn9/4RZbve+
 QHdlLfsW7UDWUbSFUzSt+jnR1nmagsVCuXlHovPTUKEUh5fwICU4GLbaPV2I3H5DWVo5xaOYtlN
 UMJkMeuvNBsG3X24PVg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b20f8a0 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OV5pg2Og8C__QMJfv0sA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX7tBnViy9oImy
 q2nw/SYqDFSmkpiUzpP98BqTPbOrJMK0SeQzDOEL/9h/nQfh8w4m8DZFj9gFohX+cR6jWOvtNMj
 InIQySrBStl6PTrHdEkFgeZnSPTdPmQ=
X-Proofpoint-ORIG-GUID: aPnSmK0RqVQ4FvgkiIyW2jU863KaUseA
X-Proofpoint-GUID: aPnSmK0RqVQ4FvgkiIyW2jU863KaUseA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033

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
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 90d4bd72f9ad..664a6c2ea29f 100644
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

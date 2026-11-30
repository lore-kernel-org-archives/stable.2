Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021835;
	b=cTeuBdC0dVx4hW4TvRLjiWS2+kL+JTkdQhl3P+zs1YQ2ahImKaTjHqvnzAmq+g6zgrIi
	 q9WBlKt/NxqZNkCGnbEi0GBuQWuU+pU8dUnBeDPx7ho8DZSpv53sQ5qmGMI0+2Sh+s0at
	 /U9Q5juKc+kyaFQ6WYp2Q3eYDlwLGa2n5Bt5eG1TniYyp3s6TxgkjxMrlmvjfKJlM5rl+
	 1V+biy7sRmq721n9bl/ypLKt37FeiuyN76xo4RojpiZl8tH3D7s7QeEJRGHZXCzIj8Dbv
	 vzbIpnCe5xiRDkVXv6P3QFfbENCETFDh37thB3jPlhMZ0XvLH/UZRSZErzmwITILvkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021835;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OQ7vCEianDf8UIu2tzNhezVonPNbgLir7H1Fraf5DtI=;
	b=kD6JneTq33eeCoucWX1p1YY7Rsy3bnq+a1abo6qiqEJzUTpKazH2sX2yQp7R1K/jqvNH
	 WqDYT7YdQDS9LZ6FYmz+YCKruTThaXYG2fKO5/f1FR9ZYo/FcPnQlf/ZqxfyTJRfllYwj
	 xruDodsXNIwkG5xttFi5rbbyXBIZItd0zfYk9YeYfiJo5A2qwJgTkIqURi7QV6Y4eudCK
	 ghqrWMDa/MPeB8t5vxeGD2bn1AYjDNKd38AmoXGG0ItToT7JlYTXNYAQiKJI+a1DZkP0d
	 YgzXo5eZF6NpgwB+4KdW1lurEA3kJ1aJ9B/uKsoFWVstNsg09CveLFghVCzI+ONYcdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d+xswRhu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BcGhUp9V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F3C606A327
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F3C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d+xswRhu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BcGhUp9V
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GKPu2653300
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:57:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OQ7vCEianDf8UIu2tzNhezVonPNbgLir7H1Fraf5DtI=; b=d+xswRhu1HQzrPMW
	NgW5/V3Afbf7cvv6Xpgryt/39RjiGzvwZuwhCNY4QIi4m+p+CC/qM5SO/B23Zt1D
	4NF1pU57WqAPBMk87fEgyGhahHIruV3M6lLkH3SYx6Q/+Y7MNHK9vYBFeQvbXclS
	4ENWOhkp+m+sTa3INszbUWznrh4CDjDwJuAC0DgF8lb/YcgA5Jk9JqhnWpwyN0nK
	uICtDl/IcWHqMo9oM6R9kcnPtNfuu04sUzaDIH202w9KSRP6Kf4hYBlmRqciN91A
	8g1hTj7VVtQX1lYel4wNYUTVxF5yXqDkriNWGO8WvWix2uqKE1VPW7H8Aiz/Kco1
	fsN6Vg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnenbw8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:57:13 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso8559109a91.3
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 22:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796021833; x=1796626633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OQ7vCEianDf8UIu2tzNhezVonPNbgLir7H1Fraf5DtI=;
        b=BcGhUp9VjlbJKUwVT9hvfk5xiRvJjdFXuFFLUXS/5mTQI1lnvDUqXVCv0WwcGhXUxc
         AZsj//jFe7uribdj0NFOS2cPYsmz0+4zQtYVj5ySC56laZEkD5RjFC7PEBSKmpZbLP6B
         WxJlpMrenzCMhRdGiX6MY2YPec4FNigYfk5YqR9aGjZo4i80Z0PLTlXvei5rAlVbTj/M
         oLQGe8Qf3D9iuT7tiWTOERvVFBRijr4qrIo9rbXCqpYgrD9dpbuQ/Y9QJ5acaq/4BvZV
         zdkiGkgsUGDyi3St+H18u6Cv4DHTvC0vUhtlbgi6FQSXl0mVuB7F/1xW0DqFJXJn08+d
         SLgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021833; x=1796626633;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OQ7vCEianDf8UIu2tzNhezVonPNbgLir7H1Fraf5DtI=;
        b=R5LL/FDJ0Y3lDjP2sq36maEKqZr2kfgHMWMbizF4PvzoyQ2AF69khEhbHonDxtpzyt
         HFb155pyV0781B3cceiUp7BYQIBTYfNWMOuTXhQTDuhsLaBC97dRS5M40j3L1YbmDErU
         fp202dX7cfF7YHgy78R3cplDsebW6shP1KD8rK496wT3uCLsdL8gp3a8m6y4noX5B1UB
         cMtipsFRObXHEhtWSRXxikxjwLSUU5ndYWRmSzdsj1xmGVkr0U8tANA/ADvuX/S2+44J
         vZscOUioTkDBHuYEuIkjDkVcn7fRIVIghq9SiUV628iRptDrrSfmoKsdz4qTMd/h8dt+
         hN6w==
X-Forwarded-Encrypted: i=1; AL+hErEYF85AoFAj502uzxtM+p80PQe6x3fGXB55g9PurSZj9SbSqMLPl843FFJ1ANJ/cdXoRXophn0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5EG8iaNc0nqBDeYKmnw0MqJrfPStVKXXD9BG+YZydnSBHirSv
	8u52bqgFQBEwuT3AfpjZzAOabrfKqWhh5bp1PuCxkBXK7GdhoEaGKIIyl5QCHOGDWG8qxQG73ye
	PQCup5W0urv1rdr2RXW+c2ix6zwHWrSxee2zrRxlRrcOwfK70SD1OQjE5Vbo=
X-Gm-Gg: AZFdTZddR2X9JGZDcR4M4RL0Y5T5EoH8Xop8Z7LtvFbLWIIsLVSbd8J/jUTS9CV8N5/
	RfDluKROLfrSHVr63CDnIEXBU14GbupG6XveXx8iNUUDQHtEJcEdnPUxY7hAvjgnfMf8GvYxv2c
	qg7wqTNjzibC6IlkNhXjqFZHsuXvXww/4yvI+AxCg4R3pU0xZ0lSYDiIm+iwY+7ta/TCshWyM1B
	drVM/XWLxXXqvOV7iNwO5/r5CeGBaq991bKxnwRVBK6HpRuOAWypnl88ToRwsuzTuqyDFwfnxG5
	bqwAppAx5+jvM5JGy64F6eMawOCSUFr0I3fI6HWjWWBeavjcH/BnIbB+78wNLi14EcgxxUmzygx
	R4aT8riFjf5e6qnzaaEGiLTMZCYnyDI6vOo0QnZf3ppqEvyaTxQSNmhg6EV7YZNSmyAs/6t76ik
	kLKb3H1uWXNh5IMTDj4LPyea5N
X-Received: by 2002:a17:90a:d2cf:b0:3b3:b595:2473 with SMTP id 98e67ed59e1d1-3b41c906b61mr30125478a91.24.1796021832851;
        Sun, 29 Nov 2026 22:57:12 -0800 (PST)
X-Received: by 2002:a17:90a:d2cf:b0:3b3:b595:2473 with SMTP id 98e67ed59e1d1-3b41c906b61mr30125447a91.24.1796021832364;
        Sun, 29 Nov 2026 22:57:12 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.57.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:57:12 -0800 (PST)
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
Subject: [PATCH 4/9] drm/msm/a6xx: don't leak the SQE vmap in a6xx_ucode_check_version()
Date: Mon, 30 Nov 2026 14:55:07 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-4-c335387de1bb@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: ICezpK1sk8l3X_rvMTtKtZ8GQuDBHwhm
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d1e49 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KQ00_ic-Em7Di-wmm10A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX4QuQw2rfnWGI
 8PF9yVvdazFbH3WuSQET6IKRgrj2HLoiDbXBVPhtJUndOPdHd9xlyolZc88oAyUPmscw1IzbMNx
 syqj6QEoCnluymSwGltEvxkw/m11meK0QMqXDs6/iNK1cwsBK4GYakj97hTygIkoiNjBuFgsp7r
 UCV49T8Nzzqg0RpWU2D052JUu5lp9yNOzUIOrsn2tgTHCaGyiOHdhlNLub4PLYYLd44T1aXOQWE
 ZygZoBBM2v62ZEKTYkZN5tnleO82dIKDThvxZxNHX6XdwNBBGM+JNAD+2xlq2PXALI7CZOHgIy5
 qUzyYjNaBq2aPVRmYqiBHndzGwy4mG926sE/u03pnaUz1iAeXN/HWiOFIEJmaNipDKnK+42f9RT
 R1As/Xlj/RYlVqMEZaWIecMh0h2me6Il4X6GkwcVvbxymyfSAgrFD3+Sk2ATXUeAHowuJQlAgOc
 Sb69o9xLs4CVBJRLd9Q==
X-Proofpoint-GUID: ICezpK1sk8l3X_rvMTtKtZ8GQuDBHwhm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfXyoLY7B07nmwK
 hW8vwiUU6R2peHTv4jlsLzngROKMf/c+TXuveAGi1HFig/SomWT2iz7d3FAUpd6kYf3qpl4Uo6X
 9Eq5O6ZBNJ3vLCy/bfkBw5pIJpB8lHM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300027

a6xx_ucode_check_version() maps the SQE firmware BO with
msm_gem_get_vaddr(), but returns early for a7xx, a702 and a8xx without
the matching msm_gem_put_vaddr(). The BO then reaches a6xx_destroy()
still vmapped, and freeing it warns:

  WARNING: drivers/gpu/drm/msm/msm_gem.c:912 at msm_gem_vunmap+0x78/0x88
  WARNING: drivers/gpu/drm/msm/msm_gem.c:173 at update_lru_locked+0x98/0xa8

Go through the common exit path instead.

Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 3e4afaa5345f..57fede45e044 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -995,8 +995,11 @@ static bool a6xx_ucode_check_version(struct a6xx_gpu *a6xx_gpu,
 		return false;
 
 	/* A7xx is safe! */
-	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a702(adreno_gpu) || adreno_is_a8xx(adreno_gpu))
-		return true;
+	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a702(adreno_gpu) ||
+	    adreno_is_a8xx(adreno_gpu)) {
+		ret = true;
+		goto out;
+	}
 
 	/*
 	 * Targets up to a640 (a618, a630 and a640) need to check for a

-- 
2.43.0

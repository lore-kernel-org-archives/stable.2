Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322908;
	b=Wbao72C8LfG3o5HuLh6soeNIzaVgoOqaZP1w2rJJus2gGHdJXn1uz7EiRXiIXNERjMKA
	 5cHrb1qdFf5N24GfEwv+0Mji/seSGIJv6aKQL4VbIfdYKQB94pqrOVXpJjqreDxIIsoGK
	 a/isAT/+PpntW7/YkfFPEwxPu4jJ7sxTvge4e0u0RD0rSYS1qATLsi3iNhSlXiNvZzpcL
	 3HOhwq2pnesm04/9zg+V+hBPAw1C7MfTNCz43Fm3wba3vEjIDMXhlAiu/b2OIy5rli99+
	 ZbIOi4mnyOkrS1dU5/dHhS7kzu51A3VOUY8EKS1MToHArYeMTw0e6HCLlIUoRNvM3dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322908;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WfyOOfjErmPlwY8xjtQrA5aXQM5CHsHZ0QR7j1q/Zsc=;
	b=SAlnHBVM6r310aUtoeM7336iQeE+KudX8pQICbBk9J1VgE14G9pPI1KlEL+ajQneSA5V
	 AmekOAfkbcSSnSZ3C5u27TaR96TG8WyF6HS3UM46y2d8uuXme+1/JFhBqsZfyeU5IS2Tt
	 dhdmIswWC3sryZ9UNrj0RsGU63wyOB/UioCZXgxviawcMHSOp5BSsX2kSnp38RENnCo2M
	 X9rb9KXhnILygfYrs8Cg8eiUAkuedeYV9AVVEz+yNOc4pUNmXpyDxgukVcyXdTzjU6bCe
	 xKHZqihBaJSt6vAlw8Qj9QTx6UHf9onxpvIxq9rAFu30fNTRH2qUKDLYpYKPVtwOscg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ZHHSa/xH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jmu3Il47;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4DA4606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4DA4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZHHSa/xH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jmu3Il47
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4tvhf1465466
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:21:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WfyOOfjErmPlwY8xjtQrA5aXQM5CHsHZ0QR7j1q/Zsc=; b=ZHHSa/xHu4oCzSeY
	rMb49K2//fuAjpqn40SwQBFlrXX3vOldf0v/HOj5k9uUeyCiU4G4wPwI5RgH+iiW
	g987gGvKfCXcLtisH47oPvEZWtMvXHqK48+GUMzW88oxy06uc0wE3W0kh9Pix9N1
	H8dqySiqNjuOdMpIyMjcnTX1lLZZc7K2sCAbpZclmhJiVewwbBb8NEVhgRrP2pPV
	xpjZPeinz3YunhCJUohpfHl/krOkm5NPPG3at2wqZ9JnGgg2TTS7xY9R6H812aMv
	tz/EDNQJIZuZBtH6/dgDN1SUbs6lg9TBN0pdQQ8eOrIKBk3U413YJsgZOVCkpL7I
	GSt0fQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy40r3p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:21:46 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-139b62317d0so1556970c88.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 00:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322906; x=1797927706; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WfyOOfjErmPlwY8xjtQrA5aXQM5CHsHZ0QR7j1q/Zsc=;
        b=Jmu3Il47/VT9v3xdm5xpsmVOfIShg4Yjxi4iBPZRpaybr7Pmd1/NWgaNqs8cnlPSAT
         UapiP3h85Lq53wGpksylwdOaDsz9q4Gi7xKVW51EaZfushQvCvbok/F3uotzeOPA/hm9
         5wNlaXTtBelF8uyGINI2N7MSOE6lzVCYDi7gBRHTqBgooZDVlHZHeUUmgszanK3bDVfk
         gfn663R1hZinrmUHZTZlR8owItL0OXGCpXnATO7gI5/0+l3V3MH6th3L26YTnbMluG0K
         kTdfdlnpsT+4C5E9R6xZTsAR6RqgE/piiyivhcvykpOJCB15H6d0Crqk7wJ5ZdjyRq0m
         e9Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322906; x=1797927706;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WfyOOfjErmPlwY8xjtQrA5aXQM5CHsHZ0QR7j1q/Zsc=;
        b=Rhd4F3WMx4vsxWnTz+czZcUPkQ24C342UmCb0RZPzGN8GipT5kUqh+jo9+Oyr8hhZK
         6afI8VCkHc2O4VB10rBeRGz9TR+9NbpX65GuQo3Px4yO3l/3yM1+7fgc3O192EDcDDlt
         HGBTpwB/df9F9rdHsBslEPTqMv+5oFagcc2Ih2vS54NymIHB89QhCRFg6KiK6amkMz1a
         pJzhWOCOm5mNIxtAnpQ2KCWlddUFrekwPzhLdrjjq88LguChV8HwlEk1QwLOEo8wQCuw
         JlDl7tP3MzUKO8cSOdp2cDohJYybgReafgJg1n8f2YJOBPPglnIgML2edE1w7AiwsVXk
         MeBg==
X-Forwarded-Encrypted: i=1; AL+hErGXT+SEdJ3xaY5FCUXpsC8fU8Rr3rwQl0aCINM1mybCQc79mGS3EFO5aTZZ1y/HqjrSl0fUd1o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BV46Mx77eqejuXiVkC/j9YMlgZPGcw+Qm31UX1sED6aaQluF7
	GGXxia9kLhoAbiNusxhoSJe93LvgU1i/WBD0b/Lk0Y7TaLcNwV7CZhWlGFc4LFgo95mRPtQ52nS
	ZbHDWvjXwGkvfnora8AEWwpBZ46ae2oBTRjvv0rdzF+lXgjcfTrmryr02BgA=
X-Gm-Gg: AZFdTZclNMJX68xi6bvHmOlcp8bscCVdNtj4ykeGEAY2tEI858CfSmrUzBGi+JDKhhy
	KIQwEgW/mT2pWYmWSYW215Gr2SENtDOfTlrPKHv24B0ebHoew6Fs8PBN3I6Q45L1FBxlWfUUJHK
	rwwm8AlMDRO8rjgunTkvGcTUm4vcpp/TgVI10FfEucRyeQgQ2hh+o04SKf52MVmep1Nu7QQrVCv
	2xLeNwQ4uP/4osUFOB6TrQ2ZNOFPgvfGuhEuGXTTZO8U5mvX6xBRTyvCQTSWswx7qpZBlAEpKEL
	hwbZkUkr5r0oa7wrLiywEMQgJZYAFiu6LKbG4hTvta0iR2JdFP/B5rPaB/3wnA4WVI84u3C1Jco
	4c+uUI9yPHOElwEi7fEsIVkDIrXFqTerG41p3Co5adpYjXZIS1NxL2IG46T9tjAYgha1SDw8bE+
	85B8/Sb2btysFYFAFIHxAKhA5jHrdkcevACSTo
X-Received: by 2002:a05:7022:b15a:20b0:1b5:8a69:cc65 with SMTP id a92af1059eb24-1b6250e598amr6747732c88.4.1797322906014;
        Tue, 15 Dec 2026 00:21:46 -0800 (PST)
X-Received: by 2002:a05:7022:b15a:20b0:1b5:8a69:cc65 with SMTP id a92af1059eb24-1b6250e598amr6747706c88.4.1797322905387;
        Tue, 15 Dec 2026 00:21:45 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm2562542c88.6.2026.12.15.00.21.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:21:45 -0800 (PST)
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
Subject: [PATCH v2 5/6] drm/msm/a6xx: clear the GMU TCM retention on destroy
Date: Tue, 15 Dec 2026 16:19:15 +0800
Message-ID: <20261215-dpu_unbind_rebind_display-v2-5-c54133fdf882@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b20f89a cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=qeuA7zY_gEtwO72On4sA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-ORIG-GUID: Jxofh2_8kHDDSBk5g5cMHAS3edGTC9jR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX5lDFHek8u2Ur
 2+WKytEcrvACVxr16LGvyXlojH4qs6gjQKWUwJW9/9bd2hnw+XPeaaKMgXQlJU8O9fNxqI5a9cC
 +pFgOd/QawZIc1gtWBT4rRpslAFl7O3W/WgmHim3Ma+5SaSdoGolzj2tjtSSsFxh/jyQQUG8MER
 b1k5TX30ZnzpwJ9ZdC1rBr3Ehp/IDNyGPpMn8VpxztDQ6MGepvDvDNzOuN//8Pg+bxbSL/0D5tp
 HW6OLMRd8jshEDumoBpYVZ0Nj/r/dT0YlZWNdIfWv1OXIyTlmaTS30pEDpWGGKOQEzcQX6V8vFa
 O77XsWDC7dk5lPuF0lnsdiaqOH1Q6MVf5ZjnVBFrLwPrNnq8ufSh8ID6qsYO++7ETlw90L4s/m3
 qf69Pu1TXxvBcQ8AO1qanvUp13ynkbFpstRE0fgcGvFYRF+yFjmh1N0hxCWyWOi99K/LAmb19Xi
 FLRY6ICLuxTxWMIrMtg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfXyN7odUx/aNvH
 7xj8e3urt+3KPE/d2uYQ/I75N8Li86n43PqY1Nqxk4d3iwzqFkTcXIlpbW1nEPiG6vi6eubzwDh
 jMr/lm5aOV+Cpvmt5g6ASR3QgMVct7g=
X-Proofpoint-GUID: Jxofh2_8kHDDSBk5g5cMHAS3edGTC9jR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033

On a7xx/a8xx a6xx_gmu_resume() warm boots the GMU when
CX_MISC_TCM_RET_CNTL reads back 1. The flag survives a GPU unbind/bind
as long as CX stays powered, but a warm boot skips a6xx_gmu_fw_load()
while the icache/dcache/dummy buffers of the new instance are empty, so
the first GPU open after a rebind fails:

  *ERROR* GMU firmware initialization timed out
  *ERROR* Couldn't power up the GPU: -110

Clear CX_MISC_TCM_RET_CNTL when the GMU is destroyed, so that the next
instance starts with a cold boot like after power-on.

Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 48f61b62b58a..90d4bd72f9ad 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -2182,6 +2182,22 @@ static void a6xx_gmu_destroy(struct a6xx_gpu *a6xx_gpu)
 
 	mutex_unlock(&gmu->lock);
 
+	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a8xx(adreno_gpu)) {
+		int ret = pm_runtime_resume_and_get(gmu->dev);
+
+		if (!ret) {
+			ret = clk_bulk_prepare_enable(gmu->nr_clocks, gmu->clocks);
+			if (!ret) {
+				a6xx_cx_misc_write(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL, 0);
+				clk_bulk_disable_unprepare(gmu->nr_clocks, gmu->clocks);
+			}
+			pm_runtime_put_sync(gmu->dev);
+		}
+
+		if (ret)
+			dev_warn(gmu->dev, "failed to clear the TCM retention: %d\n", ret);
+	}
+
 	pm_runtime_force_suspend(gmu->dev);
 
 	/*

-- 
2.43.0

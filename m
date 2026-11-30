Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021821;
	b=Qry5p8iH9BWkKhaRgceCQ+FfkXu3Wxgx0l8a5QQ1kRC82Hn/8t3cfRIeaNZw/JynwROm
	 ly2AXY0xEBorZD86oBBuE1u5m0hSvAvcSm7y5zl31ldAgDDT+nU1ekpYJPyXA+amNVGAg
	 vcZJVBMVGI+uo1rs3S5axkqHz/ZT0xl/DISBIJcXrNYf9jIeGpTHdfYTj0CKCMeWvq2eZ
	 YmMmOXAiZzXPqm614X7c1lZa+wgPfDe8RG6VV2by4cdOs5xf1FSfH47kXOGsTy5ez3z8X
	 Wr8v4LKsdGh4Is8vJNe2x2SPJ2wGxWr5J2MJKLMX1Bs6YOtiu1p+/17BJeJy8umeMnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021821;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7EI3+DKE/NaGqDuFvXztfJsPIeA5VMU+12yJ2qg6aAE=;
	b=ubFlZIb9FLoNPG+pTXTeyCHduNvaLaOzFEh4vy8poKU4JKfDJNN2+mW6HbbHBBqZsJu1
	 gCQbUKQPOIxyfQKeJHjW9oZbf2HGZqWhtCA+MomF5P+IsMmcPUdcwtB8ubLlpl08Co0Mb
	 DGx30xNcPfrjbVjasJSM+E6DOBJ9uXj0emRxVVb4TnlQI22IaPHZdDSP9wAWz6GU64NkM
	 oT9wwIkzuez3q9w1pD7JSUnJ7gIUaRP2eA91A6h2hsWyEUdiiYQvIY0jEw7MW1Kurt2XA
	 Qh49PTuxPSqT1VfZJarMGJwjj4TyDN2f8QtW8/JrGTTVxHdfoqCwEok4zhYtz9OdHuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F9UPNLsg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aR6fAgbB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9DE606A325
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD9DE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F9UPNLsg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aR6fAgbB
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GD2S1713665
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:57:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7EI3+DKE/NaGqDuFvXztfJsPIeA5VMU+12yJ2qg6aAE=; b=F9UPNLsgoUpeq1Hr
	sLZMCkRsS3rImThuzUyhlChTbUbIQmaYltYoI9TOl22cPpuUKFHLXsb/5gD/79W3
	u3SS9TxS++M+CaWpXFRwmVKeyaJRj+lpIkxVSSvCy7GrScBMypXq5Add/T4FITVk
	8t2VNFWccEWMAKZFzRq6Mq0omV+0Wm7B0WW/Q/X8jOt6mMJeONrTaEHvFVwJ4Vza
	D6FFktHH0VXqWYXloun+fJN4GbQIdGBXlkd0r+V1coMkuVtiASuv1W5MqA5ZAPXH
	Ujv7vB18hvXBoC4hubjjkZWX1neUPTra2eVvGFlNJqcIDwf0Y2pMvS2IeFlIvYkL
	NCcARw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q63522v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:56:59 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so12891590a91.2
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 22:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796021819; x=1796626619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7EI3+DKE/NaGqDuFvXztfJsPIeA5VMU+12yJ2qg6aAE=;
        b=aR6fAgbBS8hnF2DZFZHdjEcP7lgwP4SUl0ovOSqVrH5FJyXPDS4SiFmzX+CKBm6nQT
         /0z287ptF0ojt/RdPyO8+qgkg8nOI+XCw/kDqEaJw0K6rHSt+XbjkLqeP04Yr8jptAhr
         z6Hy1EgSDD2GACAuqYrj1b1AIsYpIuxykFNvnfBOjx0MNhXQD8nBg4Zm/xHk80d8oCrG
         B4qETDoA5qtzP42b8aFBaqm+aQGt1pOfJtjNy4miF2PrzDUwzkar9voX3GD8oNVySzz8
         QeqJIYYF2fUSdmZ6FHiC9zOPPcBa/m4togvlXS3t71NNZRBgu8ucql/efKqsmWt3YuDX
         ylrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021819; x=1796626619;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7EI3+DKE/NaGqDuFvXztfJsPIeA5VMU+12yJ2qg6aAE=;
        b=YUmJTIaP8/2aIyNbg2iKKIeUFn219bINL9Cb9Jm+JvJb54A4OVhaD5giac+R8eal4I
         N9iz10qKenbA9Qo2QmBDrP8lHcThfO9jKWlbnOZAxxMTv+64PWkKN8P5cmnvvCrbacVZ
         +YyEa2F0/04dH75fn2th46qr5LFCvxMkWF9elD7JPJQt1JHrytK43DAoNn+bF/WOx+S4
         qn/ngmgxAZXwSxfFo7Fzjs8qIYh/j4FZgU5dwa84CnuqdGWGVNs0W5bpsGuKp2kavrER
         nXhE1YS0AwVS6ty0yixizDLMxulP2CGSGcrCYBx8RkB5OGgmDxLjty2Y2zRBDLe0cfLF
         QyBQ==
X-Forwarded-Encrypted: i=1; AL+hErHk8AHOPhqi9uv2jCDiFkc6sYIFhLCPA3/pEhD/rlk+WvoWLWsjzMvk2nIG1u13iioCAaCZ2Mo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kI3roSDsQjfppPK0cO8yTwHpi1N2tDNEFzsqkXI/goVhflUAd
	3CzmatpGE86oQ7beFWSQOV7yFVAqXVp4pt7V0Wmz0Pwew6jYYeXFjb7mtOMn0afaAAe5EDZbWa4
	0NCO4IMcAtHh91F0r/1PLnMQ8g/1riS8RJQp1abXdmpBqV1dvxQbVUWoYbNM=
X-Gm-Gg: AZFdTZfFIlXT7vtN/cEKyK8RF0pJJ5WSVj3wS6GyghRX0XtiVYG7aUZsHsyfZxsK1j8
	YX0i+uAK5YtApzOTILFczeI7akEx2hD+EVi1J1EVyMGJKqSkhZD/DAUU2Nl8iIAv7XP5/hgjxFo
	xEm7gNIY3JK38fJh2S6icnLOdMEVOa9AcGPi1EYc4TSK3LgvtjLdBFVQJz1PEQiQFYH8pzxLfoq
	vDDY837D4Ym4CavDDl8ioddy/vItYC4fqQxzdSeo8H3zqeof3saFmHPeWZIIpmiNl93dCI4t1os
	w9yfnj4IdP8bXmx6vaO/n3bimcFYZoG9dNkEOXGWJir6V13LUVPvOzdczCNqcWK9YloiDAAKXQe
	BryRnc0jmsZ1vhHIWyFnSjTmb+01xftoiATxWAIxglCURIf/+zTg97lHgxJVLqX8bhtvhNJyC4h
	LLunWNUzX7XkujavzBkjD8JgJk
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id 98e67ed59e1d1-3b41c9e45c3mr33283273a91.28.1796021819143;
        Sun, 29 Nov 2026 22:56:59 -0800 (PST)
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id 98e67ed59e1d1-3b41c9e45c3mr33283240a91.28.1796021818503;
        Sun, 29 Nov 2026 22:56:58 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:56:58 -0800 (PST)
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
Subject: [PATCH 2/9] drm/msm/dp: don't depopulate the eDP AUX bus on component unbind
Date: Mon, 30 Nov 2026 14:55:05 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-2-c335387de1bb@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX0I3994/DnJWL
 nuChdUjL9sZuxIHOny+YI8s3YNwjdX7hVSjT/mjtRcPWU5kL4ak8JGcG3W+nu65VhFwUFMVf/X0
 K+NWib+FHwFmmxiJHnR4oGKm+tx0OTI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX1FXj/E2Rr1ga
 FrnUmmCzSm7fMFlzkWSNG/z7h8jJtkpgDeTh41bB3yxx5tEJXvnx7ecl056arzAOFuoi8AeqQE+
 I/wQ33X62jpm47HN+opgDLLUPX6Cbg2tLm1C6urwXXQLUjiT2XAXPFOA2wpw2QSyzgd4TzECQPt
 hfhVHLCQty4H+IJt6k/SY/BCHHVxrFD2PrDmDBGTElWyAY69582zoaU9tKpjI//MpM2/5j3aDAb
 Z670AYYqERZ4/shpNpqNs6f9918URFtL7cmsVsk9Lct+6vTiuw+jq8QJOXpQoJaDMFAe5WLUQjs
 a7k0SzSCOBIfic4GNhHUn5qk1iNzj9nGkMc96nAp1LeOBvXKo3R+QlUMm6nTJ2zN3D1s3jcGVGc
 gXCGJlMHAqapXhYzC+umvcLSJ6ETdChjke4wvk4JQghke+4lEJgLixMP+PDChhoxgtW8Z//i0sA
 UkkEz8pcq0ZzdDAWGWQ==
X-Proofpoint-ORIG-GUID: AAmePHBBnVUMYpa2SWGHBTRHwQClMrdE
X-Authority-Analysis: v=2.4 cv=WtO+otfv c=1 sm=1 tr=0 ts=6b0d1e3b cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=3kUChtqXPeFD7WSI_4IA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: AAmePHBBnVUMYpa2SWGHBTRHwQClMrdE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300027

Since commit e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to
eDP probe()") the eDP AUX bus is populated at probe time with
devm_of_dp_aux_populate_bus(), but msm_dp_display_unbind() still
depopulates it. This frees the panel while dp->next_bridge keeps
pointing at it, and the first connector probe after a rebind crashes:

  Unable to handle kernel paging request at virtual address
  0000000800000000
  Workqueue: events output_poll_execute
   panel_edp_get_modes+0x1b8/0x480 [panel_edp]

Drop the depopulate and leave it to the devm action registered at probe
time.

Fixes: e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to eDP probe()")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index c0c150e2c575..895174e04731 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -239,8 +239,6 @@ static void msm_dp_display_unbind(struct device *dev, struct device *master,
 	struct msm_dp_display_private *dp = dev_get_dp_display_private(dev);
 	struct msm_drm_private *priv = dev_get_drvdata(master);
 
-	of_dp_aux_depopulate_bus(dp->aux);
-
 	msm_dp_aux_unregister(dp->aux);
 	dp->drm_dev = NULL;
 	dp->aux->drm_dev = NULL;

-- 
2.43.0

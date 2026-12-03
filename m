Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293365;
	b=VmFQIRo6qyS2v9TUqhttKvWlRxKZ75GQf+OqyqNDcjqmZFtriWZfvlOTOIlf3nRm7xdu
	 ofwXr0Zms+wmnLyq6sbgSd1zJf+rWD7JZbHkSDmOR1P7z30B44cFvP9TUS+5WSKkRZbwh
	 4JTvLH7J6MsZYrIO7yVVjAAXxWjVS3eu9kIBthNft4sojKroPtkCFE13Y6z2tnUKinnYS
	 l7z+i7Wu/9JHctXd4b/i6GUVuhxl5xdpRxwEnOXi23YdHqeyrOWF3vS5zw+3Ufpe58NjG
	 btk6LEFoE/cLClUkUm/B2zsRohBr3oLjBkp/gyT9m76wpxJ8k+WyDkJLqDD2XpgczyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293365;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5C/TSknilaNq7WXYzDmht/zyNGa3Yo8OqXvxzSRDsDM=;
	b=yPVcYi85V76vCdNx4hTss03zaADlKK9f+7NvZd1dsnzDpkcgmUBUfVRT51+TjbfLoTcb
	 +IpIinJrCMVeaUoPgOYmWft3CS8e/4pfJ+7EZWAe1y/iG/g3EL3CkBCUrmhIN7lQ9B4d7
	 fcK7oPSaOseK2M4PazEsHB2vQ2WYISp3SyBesSjsZwYVN+6opSo2zt4bBWWom6J1wSDyE
	 f7jbP3XoGX+d9hxXgDxxKDgVQ49IcOOTPYw7fH66PvMQgTKaaYxEx0QwGWCEd4Cz7kjwW
	 YKhp96i2C/73A8zcz5AB4JDM/3aStieOplJXRiEnvE58eP8R8/iD/ktht3CBci3m89g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jU4oGo67;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XvzG0xU4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C3D606A333
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 10:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10C3D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jU4oGo67;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XvzG0xU4
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AHDxQ1091149
	for <stable@vger.kernel.org>; Thu, 3 Dec 2026 10:22:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5C/TSknilaNq7WXYzDmht/zyNGa3Yo8OqXvxzSRDsDM=; b=jU4oGo67086cLIhp
	YBnIvh63LB/5fs1iYyY5FuEOx/6QMTq8mOsomke5HUMWsFeeojfHfQKHTSVoxuyo
	wZZ+mYSWQK65/BO+RLhyRH5kPCv90AczPJPqpfNQJ0YwKuXjSQlX1pKPKlLSrW81
	H5P1ro/fEsTcXzOGQ/ZM5mkrFBMC7JJAqmAWE13wt9Pg5pLrlKgF1p8dTj3Gs4Sq
	PHA6CjH6Czmjj3MNA6hjgYp5HcUC/jv9rOWdJMR/5rJqesMXPAXn8elJB8SuT9Q6
	M4EVcFFrb4NdW5162zPkm7jzlsQnX2mQ1RdatgMJ6hEdj1CKLknlxXGaXKxZZJWG
	MkyyRw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdt0a1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 03 Dec 2026 10:22:43 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f17b9759d2so24277855ad.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 02:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796293363; x=1796898163; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5C/TSknilaNq7WXYzDmht/zyNGa3Yo8OqXvxzSRDsDM=;
        b=XvzG0xU4j7iLw21y2T9R4OfKZM0WZCK8SPmAcpLP1ig69ehLFFnBdaB4yHnCjYIOao
         W7y9n5myv6xB28IOA/7hxIwcKF5rTmCiQjMUbI7OJPao2AQ1fO2vqXeXbxDqULv/w6Ml
         aRH9TV9GrxjQrrH0B7wx8uIrkBs+WGQLELUlTTYziNKR9QR8c7r1cYeEHZYtc2kQu63G
         evt9OQaAOaM3yuT7C+dM79RSMvMniC3u7V1Zcl5A3j6gmoiRAWFlf6JM1oCr9LvgRC+H
         4OJLPWCA01h618QY8n0NBDrhUk1gmYB+nRfS0fi9Rg9gbhWzTfmvLCFNoYXBHrhCULgW
         e4yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293363; x=1796898163;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5C/TSknilaNq7WXYzDmht/zyNGa3Yo8OqXvxzSRDsDM=;
        b=XpsSPSnqA/efYQbLy6vM4Bm3F/NPYHeyKmYvKpaA8JRbinYb2mppdvbj3tiQwCY2Er
         Q9RAv4O7mH+9LlTIhi/Xb7GsKpxfWDLzRZGdwAY7TRAwIK9X99T21iZP1KbU86g807aS
         ZW0VhfdrS2wEsUdfhHW0sFuYoLplInCJZrZ166ZcPI+T9NxvkMYON/mzSr6SWc5VRFDD
         YoA64NaMXlORYjHwoReNVG+bS5vpEq7bgIJDwOnh47XgZgTecwDw25IrQxCEWoNaSOp5
         pkqoWFGfyqG0jr5nfs4SFC1GEZxdU7HVKhnnnsJ7206lCKuevAnQbhN5Hg+AxCsdnVis
         ttpw==
X-Forwarded-Encrypted: i=1; AL+hErFZMHfP4yEynceTQO2+JtxX7ioKAxLBYfrY63ikwHgCdtIaxoTWmzDzCW6NgJVY70O0u4bpPmQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GICk+Gx1yjNudSgTcC3b8WtazeUixyad8jyzXzQjq9jkzeDyj
	diXSEySDzxpcZliimsnHLkVZ/efJnozh+HqwV7lfjh//Puer/hYLJteHl0g9/I1Jpb3hhFyeWc7
	iuD0dhk+TgWUeyEa16hybZumP5pvxuMEsttFcMQjnJgtK51KIZliX2mmoWsA=
X-Gm-Gg: AZFdTZezmWfcKs1dzDTCT7TsyA01auNeY3jhsuj6HLsaHbFLuOho/7Xg3JT0emT073q
	q3PBxt5e3sHeRrx32uwpNGYYsWgBM8CQlPrEu77/fl500bg3YYU9rAmJEPpLNEslr4FjvnmQCok
	LXPhXmkDu3Zz+ydLOycKXPsBTWIT9fvPhAqX2Db7SHtdUelaBZulpUAQIUILA/yOU0bVMujdpvu
	57lCufRcL7/iTkgLKPioCJxD2voY3yC7uT2z7Y8w7+Y/Fpb4nP5xdVysVRslvUM8srtTZXJNqlJ
	N4Ax0Hbw0bXdgsqDkL4Qx3mzRIbkq/ZHSPC4+po8QtUQX2uHLUcFwVUb4A/wnvE8yZcI1YT2IqH
	7H2RITzcPdqkgHzf+mB0EJqh0wVUTpqpsEgV6FSK5wJHexsw1fzNZNDRP+ybJTFCQKY/yaRsqO4
	VLR1Jt
X-Received: by 2002:a17:903:1ae8:b0:2f0:b56f:d865 with SMTP id d9443c01a7336-2f0b56fd90emr366219785ad.31.1796293362704;
        Thu, 03 Dec 2026 02:22:42 -0800 (PST)
X-Received: by 2002:a17:903:1ae8:b0:2f0:b56f:d865 with SMTP id d9443c01a7336-2f0b56fd90emr366219525ad.31.1796293362272;
        Thu, 03 Dec 2026 02:22:42 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f17040cc30sm37274135ad.16.2026.12.03.02.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:22:41 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:52:07 +0530
Subject: [PATCH 3/4] media: iris: Return the real error when the m2m setup
 in iris_open fails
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
Message-Id: <20261203-iris-core-open-error-fixes-v1-3-c932ddcee73a@oss.qualcomm.com>
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796293340; l=1482;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=kXDL/JcQTjGEmNGjdRmyJulj2/VzxZig9vNyDTYsJ1M=;
 b=hf1tybPQ1KigrlLTva4JUYo7wFi72QqP1BGrE68zbVuvE5yPhoIsQWgtugFszT5V1axsJSpwl
 CLq9kQxYSa/CtyqZOYhhxsjya8PHcKLSGhly1Cls/VpWXRAYmhkOBbm
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-ORIG-GUID: P6O9LruAz8qLfRG98Bw9CBo_pzfMG80T
X-Proofpoint-GUID: P6O9LruAz8qLfRG98Bw9CBo_pzfMG80T
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b1142f3 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FYjA5w2XPjueDDeaJRkA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfXwLnp//nslxBg
 p9f8h0WUOxc4OuFZ2W39NjRh+gFGs5xYG3RASF7uSeTuMhJRMabD4g46C/+q03upZLE18j8LbkI
 8ykgn2tF3n7y936Oq5Bw0h3eQvQa8RM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX7tPe+PK2Mh/S
 vVW++ijzeDYWPssXLKsbPzKSzsz/BY3aeAIDI/7nA2n9GNHBmk6Tqvy8ULHYcwXqTL/R7Ht+C8s
 PQCy1oaIM85hUL8U+Y7VYtk5jz5oglHdrRmntEJ0IwJI2ETios7aCmW6RZzyFpAQQA4DDQMZCw1
 BvSC8A/zWfeSPddz3HH2CzUx2A3zQREQbBPgctXZkN5f9WeoKsX0syKHOxATHH27vO1HMwv02em
 4d17YcwHjJt61GMsPZrlsh3p54gmoQwWIYfr/+aJINjk4+Sihb26yADWdZJHhC7nSBeradlM5PP
 yDjRCRxR+80g2/Lq4f3rDC+ir7nEcEt6m2U3b+Dcv24puuIJ4E3YRTPgMpur7GP6yl4xQT5JZI/
 v202BIONexU3yzeoJXkiz+BuQABEuu4wesxxivWnRPU6Le49nSUiJ5ASk7yOnepmr5t0q3SSP9e
 mEsL1JIVyHWTxKxaN9A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030041

Creating the m2m device and context returns an ERR_PTR() carrying the
reason for the failure, but open replaces it with -EINVAL. User space
therefore cannot tell an out-of-memory condition from an invalid
request, and may treat a transient failure as a programming error.

Neither function returns NULL, so use IS_ERR() instead of
IS_ERR_OR_NULL() and return the error from the pointer.

Cc: stable@vger.kernel.org
Fixes: fa186c97e3d2 ("media: iris: implement iris v4l2 file ops")
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vidc.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index b99375d7138cf..e7e58790375f8 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -205,14 +205,14 @@ int iris_open(struct file *filp)
 	iris_v4l2_fh_init(inst, filp);
 
 	inst->m2m_dev = v4l2_m2m_init(&iris_m2m_ops);
-	if (IS_ERR_OR_NULL(inst->m2m_dev)) {
-		ret = -EINVAL;
+	if (IS_ERR(inst->m2m_dev)) {
+		ret = PTR_ERR(inst->m2m_dev);
 		goto fail_v4l2_fh_deinit;
 	}
 
 	inst->m2m_ctx = v4l2_m2m_ctx_init(inst->m2m_dev, inst, iris_m2m_queue_init);
-	if (IS_ERR_OR_NULL(inst->m2m_ctx)) {
-		ret = -EINVAL;
+	if (IS_ERR(inst->m2m_ctx)) {
+		ret = PTR_ERR(inst->m2m_ctx);
 		goto fail_m2m_release;
 	}
 

-- 
2.34.1


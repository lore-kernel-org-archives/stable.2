Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922494;
	b=TlspEmhGjpRIC8o+P8Aw4liolgWo7h9beVW73Ss1r0TX2IGC8rdTOXti8vq6iLFClwr6
	 n1V8fI2eKfDCSp3WJ804FMLIy98kc2p2qOedYd0Cu8Kj6rAVUTniQbff74BeCHlWlucTK
	 yxoYUSru1qrXICUaKiQm/19c0FUmuOHbW3vh04BbGKb5dLZn7Fvdu90QJ+/KyCJQjP8Ql
	 hjDBfTIVf8vJUrn7ily7+vjz1cuSZj0kN2nZursrTiWzB3KEtS2Cwm81Xpo4tmTbYz2X0
	 xvXalGjCMB5QZZ2ttfdAX9cARbiXBFwpRPFT6pm6oAEKSD2Qvl/pElfXmpj+cZI3Kwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922494;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RprLt63WXm/Q8+RFMD1XtWzprVDpc6+0vxMg0p9rEgw=;
	b=RbTFeGkQ+xD8YSBMWsAXEirHKI/OqMuQy9yLr/4bSy0pAwzPqVEyaHlDsRZMs9yvz/iK
	 FFDZqQRD4H76b1GGiT7MoF0Ck8f4HGVFO2p+dYlygI8STEfPb5+x4GMMyQbzt4Vw4831S
	 HlWqJgvesyGBywLtGpTX+zFeKaozJZITtrTwfsy4tSOo8u/yoe5uIp0hb7O9lbnhiNTZl
	 SQpAEvnUswTClr6JMaylZRFQzkmkdLIjhOuyJknYexuwfb6eZOYBXK6cnPf9y4siffMp1
	 KGLl5hBvyhZEnIUwg9YaVzNewTtzOWcWj9/abzL/bId9vvAfxFIqT2eS+Ww1RUx9Uww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FovgBtzO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iV9ghZ1G;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7F4606A33C
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:54:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E7F4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FovgBtzO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iV9ghZ1G
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5V2na2818253
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:54:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RprLt63WXm/Q8+RFMD1XtWzprVDpc6+0vxMg0p9rEgw=; b=FovgBtzOc83WH4AR
	1LAQ8dju5ZqkSk08m2KJysf2UAs9lXeq5yEMgGt/IghmiILsSLfGJrYBpENfCRGY
	xAnXPm8Ay5AhGJnzrKc+Y13A+WONZ5JyNTWLrVfxlWKLBL9dH7roFDJQfhgM9Hof
	hIlbAcOWCAW+HPyjKJftSn2KNEwCyuVeWJhWArVSx7O5zLYvK3ESkwsRgJTs5D9+
	PKqslxAq+J0VhbyGQv5cRn0zBI78EWkqfmtoiYuB4KiXKGw/Jg19KIp6ePMiDZgt
	XxWaqtFQKOzhAva3EbgkJx2aGAjKLfK5VqUEyKAFKxGUV2oQVHKeUbik7+uxOgRX
	d7tcug==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3gebpew-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:54:53 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1426c0ee8so8967965ad.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 22:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922492; x=1798527292; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RprLt63WXm/Q8+RFMD1XtWzprVDpc6+0vxMg0p9rEgw=;
        b=iV9ghZ1GWGKE4UXwbzjMX2md9fC9xRearOVqMWwEfVzikwNlgFTnJiuJXOWw1VH8E3
         /02YMMK6PclL+7F3Nvh6XYMVRKxEHyAUt6Jv307EkNHquq3wao5lcOo0soBl/4ZIqCBr
         URZIo+whurJ/rDQ40OJWfO7hZiua+InRfNRtsoRanJIJTOdqac+0N0/uFrgZyGV3khp2
         HXcFvWmj91N1M1Tryxz5KhzaKY5mEozb95npjFvkaq7ECQyBFJ4GKDdd3B4EUeMNg3RH
         1pu5EZTfLMzzi8yPEOB8AiLtiCtf1axK4vM2p9TpVbg4qgO1Oy1lit1JS3VKFeYlK8S/
         Z7hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922492; x=1798527292;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RprLt63WXm/Q8+RFMD1XtWzprVDpc6+0vxMg0p9rEgw=;
        b=jo4hLVqGrWgm+EUUotJxHZlqKYHw5dHYMXXXyJI+eeWa7qft+2ljFaVoJg0cNPL/mm
         g4anTL2qGe8DiKmKW5VuCh3wUI+R/6Sj8jM1eVX2waxsuBWDxlDOSphgODRuFIutRRwq
         e1tDVw865A+3eOUEOTxVTbLB/kv1qlt1OE2IU+Via9rnrL+ZTYY4bPsv+1Dg3qK0Nbs9
         e24g6t4X9W2o7gzdE3szmbHokRXHEwwsHACHGyQyn7mUfM0f3hNKdFX/lbNvN/JrDuJ8
         bikA7xWnMxPMcGN8GgJxfQ7C+is/s233Xg1t0vWRaMxusrZbRAz1RAfNTdAtUxpXtpDo
         0nFg==
X-Forwarded-Encrypted: i=1; AL+hErFx/xhf45x3lRPFZN2bf36Qc482Zonj9b7LhmylWbq/tnORb3CMXAFPL2k+99dVgOAOaktagPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1ACbkwwTCRdKd0gVAJVym+/RwUnhpO+cIRD1hmRZYEmlDlEMf
	mPsa6gM0k1bavD3yunbuyXdX1cZo6qQov6QOHBPr8Z3MUH9iR9O4BmUe5lOadl2V5W06Rd+INfl
	XfkRNWIY3bQ7RVKD0+fEIl7gxnkicDR2YxED2qA6Y3Mgn6jwREnSzQzA5z4w=
X-Gm-Gg: AZFdTZcSzRHhFWWxuehWNhaPyBYvKgXeCWTVJpZCmG60zBg0WXn2RwH4CxsLtPA9/1t
	7NcGX/nWASt0xUKeoC1eK3kgZE3ylkdTTOaMqe0tBVu7Nq/CgspZ3hAifoBO5fy63ZOYeeN0E1U
	DyjtgIKq0IUTlNv5n3gHQXPZ5DiGnAbkNvIlyCsV6SQSxuXLGd1MJkMkrvvopqt77D0t5bmd6Rg
	glWt/ryW9GTZf0wStPC2Iw14vovKU4STY6vKAvBhGQaoHd5F36zL9kWCLbU0Y85uJmM2dm0Ungo
	iZT7E6T/TtVbTywiqkUHlj7DHzFD5svNq5ORhVKjMJ2E1JfVnjM9ygrZU4GhfVE8YkvEjguhy4T
	LHh4+MeB1xY1Dk1fl+iHZgET7N4WCG7V5mqLR+iwxf4BHfStvqu+5RdCzyXV2QPY2/peD4uTPpz
	eMZzz/1Hpom4teKik=
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr11261365ad.35.1797922492069;
        Mon, 21 Dec 2026 22:54:52 -0800 (PST)
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr11261145ad.35.1797922491619;
        Mon, 21 Dec 2026 22:54:51 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm62320845ad.73.2026.12.21.22.54.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:54:51 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:24:21 +0530
Subject: [PATCH v2 3/5] media: iris: Fix NULL dereference in the decoder
 instance init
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
Message-Id: <20261222-iris-core-open-error-fixes-v2-3-b07d9f17564c@oss.qualcomm.com>
References: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
In-Reply-To: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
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
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org,
        Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797922469; l=1131;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=RrXfzmj9WO9fyYrv263+NufW8iCMqqMu0I9dwsrXIko=;
 b=CRADzy5N7zkbmyp97aMUb4tA9vhTKDXg609yObegH7THo0orAnHbCi2sDZF4POGDqNLaH8sFN
 +2NBpMLkmwUBJK+0ANOHzmfrlsvbgX4a7TQuk/KgFCVASLVPv/tuTM8
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-ORIG-GUID: u3G0cJ4GHFNGt5wVqVHtjSzpRUPUwKbN
X-Proofpoint-GUID: u3G0cJ4GHFNGt5wVqVHtjSzpRUPUwKbN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX8ZdvQt2y0SEM
 2OvZXMY1CqzAEHMWlhSNuMlAwu4IgpKq9TzeM2F+2X7UvYupDYFDq1Ec9nNa9s7t5hdKHOK12V2
 rN1LNk9WrG/icTFzmlfwR3uYNr5ca2wZem/yhz2ZrOVwFJbTns4R3qICbZQnZCD8MMDmrG5inm+
 2PovqKYd14tMVZ0WtNPebc1tcVOcwDRYLj8gAAA2CoDMJZ8dD6EYtJomfnuaRZ5ZYiz7+clXEYX
 K2S7mf4WIOfxQdHZM4OxUNBvMjdso4ga+84/KaGc+xJ75N3hLHU7BAJqw2CqovM4jkatCmN4hVU
 to9KouBD8xgy8RbFtcy3ROn2geYsqCtZko6y0toBEsG3nUIQoSiyXEPAOG8DSekoDxKM1HSO9v5
 RmXh1sj6tOF+fK2JA7Bkcao302S0oKzuBEEfiLa6h8yAopv74+VL3lmclV344ZM0bA2wvlttURJ
 vEX3vCq1IuQXUNNw/aA==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2a1ebd cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QVit9S_wQwOreKLCQWgA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX9kz8VIZKrW5R
 fNpmKzMZ0l8JFyli7MOmCjrASnwsRAMYSXHPBZYLy6iP3+cQtDUEph0mgMUVbatoBJeVHmioIqX
 K4UY1s4wt4PgQSVvFqEBctNG7pfabRg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

The decoder instance init uses the format structures right after
allocating them, without checking for NULL, so a failed allocation
crashes when a decoder node is opened.

Return -ENOMEM when an allocation fails. The formats are freed by the
error path in open.

Cc: stable@vger.kernel.org
Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vdec.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 0dd33ff447bb0..2c7d173ebd0b8 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -24,6 +24,8 @@ int iris_vdec_inst_init(struct iris_inst *inst)
 
 	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
 	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
+	if (!inst->fmt_src || !inst->fmt_dst)
+		return -ENOMEM;
 
 	inst->fw_min_count = 0;
 

-- 
2.34.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946914;
	b=WPu2lOybtCKVZfGVZjlMdc9KqjsldC/N8dgjOO7Msr4bd8ZVGceJvIskuoqNnyIbJaBD
	 DSUQ7an1Obv4ZMYvPX2Pg5ekSXn75ikb4IpWl0lfFh8fBN4lCyyZN1T7DzgyGBjuheBIF
	 oUUiFEZ+hoykK2kYJtjH20A0RAQV2U42KaxI2tLM9sWFMg/vROrkpeOqj/0Aim0f9UcOO
	 rHa1I2nGsNGIhqNVg/TE1bSBZ2TXald1KItZTXhwNh/lC+1s7aRwBrKA224lGqOs+HL1e
	 u1r6w7kZzeULi6TijFbBu9QpAPWYWNzm7n75VwzLlEXJHWjvEzABB9udi0DX8jrZPng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946914;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=V6wSEapX8zujY/MR4E49lRlWDCTkzZ9OsSa8lOIaAJ8=;
	b=FhLQWjmazKT7f17yMTR7I34VqwhjYmJQh/PCsSymY6P6Y2alwwrc/BDvsgAcfesSVk4Y
	 Xcw2RpoHZOOJ7r/RhMREBW9lNEC0EczGiTGzqXbyeF331i0NBIJC3+oP8AQKly9r0VseK
	 yyNiLqBoOvxopswvyqpJCTX6f97a94eRPwdkQqngMbml5Ph9YMN4FVI3YshjtaWsdarb8
	 EfmSuhdO5f55vXsG7L/61dDUAbRmssmhlEzyFMWCjzn7FWyT0k6HUynjLU69Uk2LZ0Ha7
	 /6VtnrGhs22LgC5ADBtEd2wyh4Vv5SwkooScEPRRZTMyZHakl8xS2yJIMeuwRQDPKKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k90I728p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GnB6dCr1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03998606A681
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03998606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k90I728p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GnB6dCr1
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDY5ux3852601
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:41:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V6wSEapX8zujY/MR4E49lRlWDCTkzZ9OsSa8lOIaAJ8=; b=k90I728p61VQCQ7N
	iMGqRkMk9+RCmJqoAYzslq1gF43G2r36rRyPH7pCGMHob9X2HTtLQBGZq/0WLxds
	rg6zMvX3781aSqTci6BgMFZ//kb+6P0Fvtu+d5wsRC+2Qwzu9tlU+xvUqBymHzwn
	Yt7BWjhjOU5uaDn0QtfaVROCc2OlBgV8c196xQla/FvsxT58qe70TXdiZOdh0Nks
	CemVJ5KZvZlCd55RVxrzEvOYS6bELGV9YYEkKE0RAGJeb3PKJg+GXCL8gTJaOpXj
	3k1RK50yIbQoqGAn4sWwOQlIDIqAFUR+LnmBJeKtqDmdRcfFvn2Lj0rMZhR2KXEK
	gDrYMQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbugay60-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:41:53 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95266775625so141846485a.2
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 05:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797946912; x=1798551712; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V6wSEapX8zujY/MR4E49lRlWDCTkzZ9OsSa8lOIaAJ8=;
        b=GnB6dCr1JJ09a+7hmwLFLWTYo2cPdO3VvRrDpBW0f24p7rsIh1JjL9F34Fq0BFwW5U
         tf/0xeNbzy0BsEnyLRt+Aw3CxoCWK5ttPN/tXSx7NRVcNEbs1s/PRImUNG77dtYzx7Lg
         j2HRKyuYUrg29a6bIv+cIs80UMdzX9CTnuP20TIJAZNvrM/EQ9zk6/98kQ1MqyhP7GYp
         dhW62zkK8WoObMzi4aX13ERYCzTowTPBZLN/BfTBdVEq/8SvFqiQDKE6vtlN4mPdrh8I
         uT/OxhO7069pqa/UmAZQUT8M3w9EVkRp8SqgIz2LAX+3gpGsbRhlwTJxW74e9bqVY011
         r0xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946912; x=1798551712;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V6wSEapX8zujY/MR4E49lRlWDCTkzZ9OsSa8lOIaAJ8=;
        b=c7fY3rHdGrnYi0Uq0d/u5PaoTeG21oe0jU4cVW8mk2US/XSeGu/MgkZgOhwlRa0wH5
         YtwyWjnZSaubNqx39y6O0t5gJ1pnHPI5KrlHDW14bJ+Ni1DzVeiOTR7f3+88SKRmmHhR
         lTQcEYz0hWP5crCIsN4uS8sD/ejbTCH6Ry0/366+nPPMJP14bRIPBPo+yukl32nGLgHB
         wREAgZN+3sPfsY5wFEbGohq5AVFULXEROiDvP5JtbUHN659IpEiOY86048TBMlL1DD9S
         i63kj5YGzCEFntFLkZWpycdqdyCrBwXV+/x/XO+onkhKIYdrpaiyygV7rhxhr0CuZqzO
         yzzQ==
X-Forwarded-Encrypted: i=1; AL+hErFamQldwiq2MqbpPJNbIN7kd48OPQcgxmrF4yTAt0fgszXK6+0WGOtWcadLfPxcMG2XbiDgGh0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1z6K0PPfIWpUBkfAUGVQ9loHIjsb/llR+lpfOh994cGMcXnXW
	wzIpP0o/2xgSPNNRgfuU0WyB7uKiXyBdAn4AFO9uZ+49G0Lx0zp2CDQ4OjuU7oQny4yg2peW0Gf
	fO44hl5esfmOxaOsPgUtywLp5wLyNwvsaBh9fe08O9E4uR3EKaHl8R03i4/I=
X-Gm-Gg: AZFdTZfa4IB3C1WcPQ6oRaBYcKlHP9/yIkA25mrZD0/puaFv1ql2B0b70bBYxRs+Z5B
	oksMeeQ+MVXOXeMMoue9i3CB4+z+HhxwCVqwiKvdqSDxA9mCcbFjUpsEgoI6BHmxksMKZyDlPR4
	c68PSXLF5IV4aLi5e0Vo8eWnLDvzXtreTWfHhvwlF3tCVoMfBhxkM0c7bSmDDktkrqRv0vz7pKi
	rPcGJEEP4tEkazmDs57rhFxH6V2LDFFmJOuL0YiZm9TyDKcc7rk+Per0dXAoSBflaxeXbrz9DTN
	CpXU2+7Ii+0Wza+FFNDrQWUIQLwgWzerjfSG8D3/FOeoSnR+Y8Rqv6R3pS6npz+PDmVDxA8oVCk
	6c3uhCZX32mUDNyMC3NyvrfxHSBpM3qierEFQBFIEvm4PU05VhKo03L9tyOoQZEDVSkjA3YlTPm
	URaV74duipbRh5LAnvZ3ifkNHCR1rBK/sjIyhP3d2hNKF6MxONK3iPWyoxoJLGMA8g0DGOVGVvA
	Vp1VnZl1Zs7cA==
X-Received: by 2002:a05:620a:410c:b0:953:2649:e4ac with SMTP id af79cd13be357-9562b366719mr334163485a.13.1797946912020;
        Tue, 22 Dec 2026 05:41:52 -0800 (PST)
X-Received: by 2002:a05:620a:410c:b0:953:2649:e4ac with SMTP id af79cd13be357-9562b366719mr334158385a.13.1797946911479;
        Tue, 22 Dec 2026 05:41:51 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm4944283f8f.15.2026.12.22.05.41.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:41:50 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:41:43 +0100
Subject: [PATCH v2 1/2] media: qcom: camss: Fix frame height clamping for
 line-based video nodes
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
Message-Id: <20261222-fix-camss-height-clamping-v2-1-0cf6d4c118f2@oss.qualcomm.com>
References: <20261222-fix-camss-height-clamping-v2-0-0cf6d4c118f2@oss.qualcomm.com>
In-Reply-To: <20261222-fix-camss-height-clamping-v2-0-0cf6d4c118f2@oss.qualcomm.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>
Cc: vijay.tumati@oss.qualcomm.com, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: dHJls2aOpHaPDoH4MTLISWK4r45hRS5r
X-Proofpoint-ORIG-GUID: dHJls2aOpHaPDoH4MTLISWK4r45hRS5r
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX6QH5NivPUkz/
 5xCtyYTURp+VUNEviZbfypYvGyV1p6sm54R06JHdNFVlMjcLR19bzmXZrXmpXOjIsjb2J+ret6D
 p9RI93W1iRU0RoV8v8KNYD7/56k058Y=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a7e21 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=6HO4WSjz_GUoIttMVRIA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfXwvF/bDqLiFIE
 7Ny3u+qCWCJiQppiU9mNOFXeSeodZeQpaPrkpKLdT+dhLWbKDJ1C/97FTM/37Ehtm32tNnRG+S5
 7e0/Tv8E/fuhHcHKyF/XvzPbbeDFfKNRRHdRo1Cc2zF6i3O0Xf1cYIwl82DsxI8uuh0vigCtJSH
 oaxMnvKOyR+edR7RTrl2e17LDTOFcOUMKgXYRnWWfZvfpMC31W/5SPGo5NPEoY6WOZOlPbBZ3RP
 IRytyJiqB6gzWS3aFr9aCnoCzZ4VbSCV7Ll2EAUZH1QGtOLW6nv7ORewUv0P6A5MAD2I2UYF4xT
 QaCz3vm89WCXNuiV0gYuxpSuUJ4F9c5LBifcrKFCQ5ZOT7SRmqZIYT9FLwrppg0u2OSNgjV9KhQ
 razu5Yi4SNi0AaFT+8NGfAXjXmLULQ4XVwBAA3NNxRpMBINcqgnUsulRiepp55WnpaCMUXIkxUr
 zGeGXzMg1I5E8hxC+MA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220037

__video_try_fmt() unconditionally clamps the requested frame height to
CAMSS_FRAME_MAX_HEIGHT_RDI (8191), while for line-based (PIX) video
nodes the plane sizeimage is capped to CAMSS_FRAME_MAX_HEIGHT_PIX (4096)
lines.

A line-based node can therefore accept a height of up to 8191 lines
with buffers only sized for 4096 lines. As pix_mp->height is later used
to program the VFE write master, the hardware can DMA past the end of
the buffer and corrupt memory.

Compute the maximum height once, based on the node type, and use it for
both the height and the sizeimage clamping.

Fixes: 7b4aff6f8104 ("media: camss: vfe: Support for frame padding")
Cc: stable@vger.kernel.org
Link: https://sashiko.dev/#/bug/linux-3a25c105-f8a3-4839-9583-7899449acf5a
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-video.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/media/platform/qcom/camss/camss-video.c
index 678d1cae8dae..02f339ace4a3 100644
--- a/drivers/media/platform/qcom/camss/camss-video.c
+++ b/drivers/media/platform/qcom/camss/camss-video.c
@@ -476,6 +476,8 @@ static int video_g_fmt(struct file *file, void *fh, struct v4l2_format *f)
 static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
 {
 	unsigned int alignment = video->bpl_alignment;
+	u32 max_height = video->line_based ? CAMSS_FRAME_MAX_HEIGHT_PIX :
+					     CAMSS_FRAME_MAX_HEIGHT_RDI;
 	struct v4l2_pix_format_mplane *pix_mp;
 	const struct camss_format_info *fi;
 	struct v4l2_plane_pix_format *p;
@@ -494,7 +496,7 @@ static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
 						  1, 65528);
 			sizeimage[i] = clamp_t(u32, p->sizeimage,
 					       bytesperline[i],
-					       bytesperline[i] * CAMSS_FRAME_MAX_HEIGHT_PIX);
+					       bytesperline[i] * max_height);
 		}
 
 	for (j = 0; j < video->nformats; j++)
@@ -515,7 +517,7 @@ static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
 
 	pix_mp->pixelformat = fi->pixelformat;
 	pix_mp->width = clamp_t(u32, width, 1, CAMSS_FRAME_MAX_WIDTH);
-	pix_mp->height = clamp_t(u32, height, 1, CAMSS_FRAME_MAX_HEIGHT_RDI);
+	pix_mp->height = clamp_t(u32, height, 1, max_height);
 	pix_mp->num_planes = fi->planes;
 	for (i = 0; i < pix_mp->num_planes; i++) {
 		bpl = pix_mp->width / fi->hsub[i].numerator *
@@ -541,7 +543,7 @@ static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
 						  1, 65528);
 			p->sizeimage = clamp_t(u32, p->sizeimage,
 					       p->bytesperline,
-					       p->bytesperline * CAMSS_FRAME_MAX_HEIGHT_PIX);
+					       p->bytesperline * max_height);
 			lines = p->sizeimage / p->bytesperline;
 
 			if (p->bytesperline < bytesperline[i])

-- 
2.53.0


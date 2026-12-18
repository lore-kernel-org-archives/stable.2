Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594986;
	b=FaNPdJtmbvTqtLUmMVqJ/IZuV4C6bEbKW0fWtPcVHqz6n3h5KnlRIkye6IWVc+ppvfA1
	 uIRq+ANyDLWfEC0O8RcrqUNU7JeaSInpnRfGjivSbIvX6APKUi+o10hMcsuQ9CjyMG6rs
	 Dz5JRcm7rNg51qFR6dM20QDIW13gr6EgaqGvQS+7iC3XUMeXWO1s5eYnMVS7+nWAqRPA7
	 /Sciei6DRwogFhonDRGM30NlM94Abf0DvWYgjySh0jhIQIfiAS/9BO1J+cDeD4JOfCyJY
	 FFc2hWhnSBlolJjrGobqWruVqYx0HEDmcavGoxPSPuqaOudIZ0RpkkOn9tu+VjrxvCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594986;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yTrkyD7Vum791mFcrHL/xLHHcl2OTnBTmmYnnlwaqhw=;
	b=oJJNLDCf5YxHXmIPnarreTz4scZRTacEkQ8rnuBvf5gl0JSmoP++3I4WPGO6w1Pc5e3F
	 xeDbfcuJK2RBvmnOoggQa/ZhjI/xdYTTve2vT77yh9kdKsin4V6VdjlnUduH73q0NKhos
	 Naphc18sUYZK5ng3TwuSbehnXzE80tzGoWzE0kqmxdY/VOmq1eR3pKzWBG9kks3Jgt3gm
	 tKaswDMCpJ32aDSsLLic8g52QKC9z76ReIkSQ4dqmCIRgeiF/LOnC07Y4ybfCGY6aBZXy
	 r3QK7MbuOa2mMTDFByZSDPmaUYdhDuwkxCV3NXHyNbbFWsLQYl2memaRlLZ51FsnGWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oQrkdKyj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S17vBhJk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E6760A260C
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E6760A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oQrkdKyj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S17vBhJk
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfrro2075045
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yTrkyD7Vum791mFcrHL/xLHHcl2OTnBTmmYnnlwaqhw=; b=oQrkdKyjbdOFqRg1
	sFyaSTTmT9cP30A1k1byda16h8DirJXa2NUo698U8vHt8FpD9V0j0wqfMeN73rUM
	j/tFDIAxqcFXO0g15PARVotmpNm3ZsQmfmXrAyYarT7s5e59j0DymCmMJHR2YXjf
	zRCwbSMgBcXCbETn5caMJNinCbD80mjyO58iYDHvJGD4gMwfGQqb68z0nplbJQX6
	yxU2te8JbCA+DBF5exKRG/Sn4el6HLsFx0AsHxtWhY2xu6ALShIC70tPpVmxF079
	xWDLHjYreGgPsR3V7MrKkeJRLBLD0iZRE8VLpznSX5LSh1MTMtDsd6EBvOF20THc
	8RuSqQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5a6bp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:25 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9496ff065bcso295170885a.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594984; x=1798199784; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yTrkyD7Vum791mFcrHL/xLHHcl2OTnBTmmYnnlwaqhw=;
        b=S17vBhJkOoV9rLgI7+ra1CuY3yFrGmNXNYngpX91+W2y7Xfrav6OUECvK4wN9qpz/S
         S+mq3xADmaaVmUHdZcWX9WMlAF9rAAvJA87I6mggJsPYs8pMmFGvp4XzwVFpEazcJ0hC
         BBp++G7ZoWgSqnDiz6Bo3jqsZH4GL7An2MwOXehCe+HU3OYO0IYMjn/W41m11Uir8fPh
         v0Wr8BR3BpU9kj+nPbtH3SY+Rvm4SqfEjSVwN6vnOS4uCZhR4QBkQpjbN5dADm9Nse9t
         uUd8en722O8phqqNY1kDCptHVz4DIr+R9H4G+72DDEtwdUwYi3RScdF1QMWccfsROX7m
         hRkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594984; x=1798199784;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yTrkyD7Vum791mFcrHL/xLHHcl2OTnBTmmYnnlwaqhw=;
        b=nFCcBfb1rHS0OMl605FgKLLZRJBwsZtQ2xvxovn/I2VDTfZozhHR8RnEBjn7otpwVT
         LZ9j/bcx4aZWB3fKVtm4eqWGoYefVNRZUvpBpvdQG5IIr2Mb7cI00pfllNbncpWa1YHu
         M9yZzPMFBrZ6mTgi2N1txLvnhuQ4THuh/FzvDJEdD0ISCN2Z3hLe6xDkZ7rYvADAf0jl
         JdgqTpMj+5YDWFHcdyCsg8CWNLXs4kPb9V/xkVPBosMwnqf//BzRpLnaeUrrEDjCgY0f
         MQL52glDXwkd5MK46YkkjCkMSSPscXG/+e7ddC7cSb7bN04aeSfsF/4hgSJe03UV279+
         zmCQ==
X-Forwarded-Encrypted: i=1; AL+hErHg3ZXINZdIi9qPe7oPkpgrrI9wolxshTvKMJedzN5f2l56vDHLrxCndph5QDQNP2Bpml/3xx0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMMVwWpDGsmCVKupkjdarT72vFilBjBlEtBJO+p7Cg++Sjqqh+
	w0PN0C9uC5afM4KhY6FeVIXrawYGqdk4pdEEVeYlYbSt6+kn1PZOhmrHSwLT8JzF7HKN6qtqinh
	N9SeBPWdl5zd5Y2WQ6e9XdaU0CfUxZ4EspRQXy0RbpaWpxXuZwNxD4dxmHmc=
X-Gm-Gg: AZFdTZcgRK3QYV2HQBBSUpHnbns0S5DIJjlJYrdJsArOpit0WrBemQ81wANbnWKUao7
	TLmqeN5pCL8Mj2lnBP+vniRxB+CqU+SPdy+MERUTjdwLgR8BDbQMGSjiFRXx+h4mIkEifriw2JC
	x0DwenbHu/3RxOOvo117Cm1D1+F56upUbpv+LGgBVAPVHP1bSNTmqkpyJ8qs19l4nq0xJKsCcW2
	r+PDIRUn7RMoiDhsyAZKpXq4WR6BMBPEOikoLz31+2Cr2BPZidWnRIRlrcOhBYb+BkkznQb+jnx
	UIf7S9L2m7ZjbYCbonqScdx8omzz/TR2tWVRt8cGnj4/jg+gMw1lMepWnfThUEAfzy8PAX21DiW
	xBDd5V5odbSCcazOgpjcEpqH9UcIYKmlRVAuLFdBgyIuX4s96HvySsQgSAUaEy/5lD19irG8nKG
	LzczRxHFIXZW5MWKvUmEQsu8rQYD1dhPVJWkj0ZchxJwOzqm1vR61EMlOofzsXpZAq6sGYaAIR
X-Received: by 2002:a05:620a:40cd:b0:947:3673:f902 with SMTP id af79cd13be357-9504e683054mr364647685a.55.1797594984181;
        Fri, 18 Dec 2026 03:56:24 -0800 (PST)
X-Received: by 2002:a05:620a:40cd:b0:947:3673:f902 with SMTP id af79cd13be357-9504e683054mr364645385a.55.1797594983749;
        Fri, 18 Dec 2026 03:56:23 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:22 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:41 +0200
Subject: [PATCH v2 18/26] media: iris: don't return a LAST buffer while the
 capture queue starts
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
Message-Id: <20261218-iris-gen1-fixes-v2-18-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1753;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+6LfejesuaXHPojxAfvKYmsblUL+/9KIVCbyBqIZI1I=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR86BijAyU3caYoO73uE8RlIYlfHjORN6Iqr2
 sX7ZX3KZl+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfOgAKCRCLPIo+Aiko
 1cyyB/0fXzGqVSM3fZqmU1iKKHqz31Nrh5wsYsr/uX7cSQKYFd9l2Ju/VF4g/vSaATaCkoSg/9D
 lP3BjMBpZ0D3PAxaexiey4pEOTGjQiv2BMFr4/9iQUA/48DOYZw89nNxrBgYlrFn0yT1dE7YEOI
 zRPmpTgvefU0Fg5lFC78+jvBMP/UR3FzA0QtDqDTlfns9mG8A0ylFmqJjI2cxoGRWwyD0lWFDfx
 s9+bc5Ytn3cY+ny/Sbk2Ugur3G0jZSDVDBGSclBGPaGFrbuZeQxta6xqvusJCk6lcgHfltIJj4d
 2eVL8yX/X5y6Y0lBLiwdlywYWTRivRPqpo7Rh9635Sv863TD
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX4NPrYHoGfuYM
 aifgePA32DbEBIW0m9PUh9bTFS401jsTMcAcX7FGS/Blqbi+J0TtKlk7RocoQTYYeM2HG/9tyon
 NIfhauVucW9RUXURYq87X/sTl8bEWB12o4DaoqGKhvNc0wR6XMJ6TsdrbZvzdk82e/q+RcUsiIo
 OfW3v/uII0woy0MSc5R2bkVQuhmN9uQSvfvFTla0bfNBIxb+rOTQhWDI67VXZZPSdU53RA7kVwZ
 8IZNdyFwS8hpkbRJBNG4i5iuUYV55N0erd/3gS8AnHpFpG1geTZvD+UyYIJjn4+uJpHXZM27Cfg
 EJA3n8V6XKJnGQyJBK/CwRI6KduQJYaFNbyhwOyKFO7pQA3Sf2QI6poliLg2BfF49Vx7DNs0iWd
 j5SkVaUcf8Tgu80+CLK2pBJLn19qkxeoQWsHSZNALw9ajlO7WO6UZynaQjJgrvvm53X+lhthHOy
 1KDOyQ7Ji6LoZ1rLbNA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX4v+bBVujXAhy
 r+Fzn+T3O5Omj3g5paBMKEnOagwImEhdbJsnaPTtmXUjZGPBtGaTjoQ9J+Hd2ZMSRMlDCWlvF1j
 pFYLgyU4Y/WM2Z4L35Z0RlnJb1toKHU=
X-Proofpoint-ORIG-GUID: 7qKBU6kBQ5e12O8yIXLz1VbD2jbTzp9k
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b251f69 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=RlkS5Wjw0XufI0C43dAA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: 7qKBU6kBQ5e12O8yIXLz1VbD2jbTzp9k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

FFmpeg ends a VP9 stream early after a resolution change on Gen2
firmware. FFmpeg stops the capture queue as soon as it gets the source
change event, so it never dequeues the LAST buffer of the old sequence
and last_buffer_dequeued stays false. When it then restarts the capture
queue, vb2 hands the queued buffers to buf_queue() before calling
start_streaming(). The resolution change is still marked as pending at
that point, so buf_queue() completes the first buffer as an empty LAST
buffer, and FFmpeg reads it as the end of the stream.

A LAST buffer only makes sense while the queue is streaming:
start_streaming() finishes the resolution change. Return the LAST buffer
from buf_queue() only once the capture queue is streaming.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vb2.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 54792b48a832..16402938aae0 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -337,7 +337,8 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 		goto exit;
 	}
 
-	if (!inst->last_buffer_dequeued && V4L2_TYPE_IS_CAPTURE(vb2->vb2_queue->type)) {
+	if (!inst->last_buffer_dequeued && V4L2_TYPE_IS_CAPTURE(vb2->vb2_queue->type) &&
+	    vb2_is_streaming(vb2->vb2_queue)) {
 		if ((inst->sub_state & IRIS_INST_SUB_DRC &&
 		     inst->sub_state & IRIS_INST_SUB_DRC_LAST) ||
 		    (inst->sub_state & IRIS_INST_SUB_DRAIN &&

-- 
2.47.3


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594951;
	b=q1QoLY7Pi0BzRtLKOo/q0rEBM5AviNhKfFCjYnBxS+kATIy0T2z7GbRRhQq8Ru8br0Yf
	 setWHrEVWwIgoTOE6gTQKQ72TnTeWRDjoc/dDaja1k33hibte6lYoBZ+ovMb2N0rtEp87
	 Oya/p37lQ+zY8sRIsS/CFbVL0b3gTqNJCOVZn3qidrDfDPrisqEnFcrKzzpfWd0ugPlt6
	 IIERBkmwaJnlx/BbxhCg97gQR1nzXJkxtWNBNFV+ohrayYJkjoMXidFZOr6+qFR8fp5w9
	 Q1AbYo/UAf82e6Hoa7bkN40nCD5Ewlg8I2/cNpzurL/6deiyUAa3vfNczoRKdAOgk0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594951;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+IxsZOtvPuLVHfD7QSpm0h9JlzdpkmUaz1GjIoWtyGo=;
	b=ZIsj3Gq3a11JfWm5/Fr0uYWf/Gmb3JSpL0sEZyIYN6nU3GWZ0sxuxshHq03a4WyBySS8
	 OKF2MjkxrSbG2pV2fNd1izbTUfI3eIGjEV6qBYvVC0/zN7qXdDhUkJC7Winarr7zalpBC
	 chp7oMwh4+jLc6gEWWQaikJ6gnvuFJe6TcAOSffd0Ej4F3LAmzBLSVfng12OPlxLFbD/l
	 QgwLM6GhtmP1Gd0+4z0pFvetnrjAlwNQlvqnWEQsxT8OHMz1IwiIapzFxQhxYqrwGB6QR
	 7iZdX5a4M24MknqSGt8migT9vaezEsZY11p4SSFc9B6S4TBnDtMVVYhYuF5YJHYXSpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LXGWLtkZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jHc5smk3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0544606A69B
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0544606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LXGWLtkZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jHc5smk3
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg3a9173449
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:55:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+IxsZOtvPuLVHfD7QSpm0h9JlzdpkmUaz1GjIoWtyGo=; b=LXGWLtkZ6g6yXb42
	Xlp2l1lYeFuA+Oele1pin0jV9bzCK9Jz+PfezYw87jPWFs8Wz0y2Fzv39TQQUeIz
	4dZ2rmVYfwPedd9vDfnZbqsHT5h6UVNOdWuR/4I0qln7RwDKLvYZ5pNaRJ13KdtV
	zelBgrXGrCw2IKgrnzEczVzvmWzap5DTbFEczj+XmEXUFVIJ4WBWtHY8vDVa4qxQ
	ReDNBQPTVj6txXVFtOLA8vbZyA8/aRoLW992b9B2df/mK5iOTkmH3NM0gN9Gw8pW
	xagROcxUPyeNpaLaEizmbkvgtcX6SFyAYdzhxDVCxJrPj/aCQ0SgPmg01Hkd0FOm
	/fwNlg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vmbx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:55:49 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-934963b2bc0so401829585a.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594949; x=1798199749; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+IxsZOtvPuLVHfD7QSpm0h9JlzdpkmUaz1GjIoWtyGo=;
        b=jHc5smk3SMlJpmm4ZkI06UIb9ELn8VAubxp5QojEXS7h3sPSUZgsRoo7LfbNz9pPyF
         msdFXk4P5E+lEA3sBHOncRATBENXVlLTzxW4LLNEDP7aIGcmZr8J22jL6VQtFkmSnM/X
         2XbJFa/B7btxTHojV5cz8QrPleNqC/1n7BPQV4H/XKZBPVQu9Wh6rk443OsD0qDdut3G
         1MFFQYxvn+dnJeWIm/SyR9Y3z/vvjXZZx2W5XQu0ho6lenSIoeLKKkiCpBcRu0unKVJG
         03LV3fRD1GSaZ6xr/KHhiPfSxhXbKHtvlDhrpn19U9mLQbaTh4cAOdZHBLu0lm3rL1mz
         Nb1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594949; x=1798199749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+IxsZOtvPuLVHfD7QSpm0h9JlzdpkmUaz1GjIoWtyGo=;
        b=x/QBQ3lnOTXUiig9NGJS7oHUmX+vbNGBJBZBOyJhxUIdYHz2uOLz60gqP//jmZNp6B
         wwfa+co1k1dbbbvZG8vdITmbmpjGB96Hjxt/xarpRbxz1BW80rmrakMi4NNzIrSTWxfO
         q589QbYnQynuGR4NlaFCJAp7g+Qz7hO+4HETyYMWjhJ+DGMxdu0iIsYBYaxn3LYuQZp8
         3Z7VKNO4krNUGyslthAQ6AhamM8srdDEokmWiLHv6EmgZBeRNr6DQbKjnyhhsJ+bzeRC
         f+x4pvZOyM/EJHEXiKMrsmOCWcosxT56wsuE47qTOYM2NUi3J5qVOKjcbktcWUXF58fE
         MEyg==
X-Forwarded-Encrypted: i=1; AL+hErEM++1p6xut36xOYYcB6m/Y/mk5vJ1EevX039SqWxf5MGWPUh5BdYXA12SIrdnYwBU89LOByok=@vger.kernel.org
X-Gm-Message-State: AB4q+uEizvKCfifcmuMi3AhkQZ7uwgBEVuVSpL+uvU9ESio1hPbORzGe
	IMiDn3jwxXcxhypLsmiZ11dhT85dJ2kVdqL7pTRh+aen/WEf5wVYSgiXH/FGM4ybN0mZoq0ejPB
	nWJZHXG5u0YGtO8BjUFwa5Kpoygu/w58G/znLAcrFNOMk4IPyfNSj6sp1KX4=
X-Gm-Gg: AZFdTZe/yVXTeQCAJrSKpgNA9dU8oAf6XJ4bOu3+1qaE3DyqeiHCI8YCUGHkku8JpAk
	woAnPIzKxGmRImd5JOV8/HVQDjOBvnlt6psq/ePzBPJvLXAJG3XZTS2xoRo+DhT3Ziu/2y2io1u
	M6n3zYB+jlpZP70Fo8LbK+ECqHhBAtiAjJaRf3LrMGC3zV/0D+pp6j70NT7MKrI6J/MNw/uKk8k
	DynHW9X4snWRX+TI70ml98wfl7DzI72TCGDr1ekqUhez/axF54Ubu32bUmKrI57lJzB8uoFBj68
	RsQ5O84Rw10MtQ23gvWcoCnQO3Vumg7n1GvDd4Bn8LPl7qldCu1PuCZ5ZtDicXw1tgo59/dEDve
	8HP8Oj9qeuWpaytsqw2EWBwV1woIMJVEdm/7yyYIW6UJuDLPevg+0WIq1BpLQjCiQlQ6UTOKl7+
	Frp6WyZSlff62aofENuNNmQ0Cf9MlOtswCHRfgWUe596xSYliN0yUZ9MPlx6AiuhabLCmC392N
X-Received: by 2002:a05:620a:440d:b0:939:fde0:a71b with SMTP id af79cd13be357-94f0b74cbb8mr956840585a.0.1797594948747;
        Fri, 18 Dec 2026 03:55:48 -0800 (PST)
X-Received: by 2002:a05:620a:440d:b0:939:fde0:a71b with SMTP id af79cd13be357-94f0b74cbb8mr956835485a.0.1797594948137;
        Fri, 18 Dec 2026 03:55:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:55:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:25 +0200
Subject: [PATCH v2 02/26] media: iris: defer Gen2 decoder capture set-up
 until the first sequence change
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
Message-Id: <20261218-iris-gen1-fixes-v2-2-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6010;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=BuPbXm9gHqq8pod/wosWQw8kM/p2jWZwYevvIU8dAsE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR8xOi49jv0fcuQZ50Uw2UzMwG3C/W9gU26gF
 7S0Vybvu+aJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfMQAKCRCLPIo+Aiko
 1Xh3B/9erV3oqmIwHN6m+juy1O6y2j2LBMOqg1Ct+6nzJR0ZgNTwvQR9FMztypr6LnQJ/YuYenb
 AiSICydehfBU+hKE9mER3NKVI7qbX2CKrQHv3G8VHezimL6RnyBSZBpOGttGhrb2tn+X/1W1dUX
 OQxBsJgr2DbYl+oUydJcEapTMgwnbEdLSN2Q9GDTKoG4PqVVOdSO4T7BR9o8yXZpYAl4PitvYOU
 wXzLWp28EfuLk4l2apJXCTrWRwIboUkKKL0BH+ucp5bYoIkbn7OsnTmrXQ/Wj1PBrA9iFQRJZvJ
 Kl2kcBzEapZ+6pazGUS4PPQpLYQMKK9i6MRxNn8Yr5SZUY20
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: AtIPgpgV7XePZcnWz9GYhbbHK322tbOd
X-Proofpoint-GUID: AtIPgpgV7XePZcnWz9GYhbbHK322tbOd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXzZlAZCOPBLSK
 l6M6RVYwRkCdk9e+UIIMD9dVpr8EtpK4a0z0C/mMtQ40oiCktqC9L87J6Nma1TAl12xRaTQkEsD
 CP0aC/AgdIplUWei4HmPGGZjx5T3vV/dRK5JLz/tMIo1Ch2rENtfj1i+kD9L/FIkFABtlsyN2vG
 /vWIoFeeTX/o2Gbd1/3LJkvLdzmIt6e9CYvnDZukXgOTvdHE9ACsdHMtLBlTNE09ten7sXkJIZ5
 MOg516KfQrxDqOB4WmNyGTucomUONqurGAtHkjCbBtRzt2tKM3097Ek7AWES98RTa5mPO6A15+g
 eg+7AXSTIFA6HF886Ng8KekHd2p+9HzYcjJtMS1fE1vcSgavZkgdOoTp93LY3XWntj3r3OAhKXZ
 Bzl0f9smUNGAJoHJyHURYgmacCW5pLSdetDN+wbxG6rfD3NNi0Y4eU/uKDs+yH8EM8h/MGjuNHV
 5w0XL/uMOQqXrlg6Luw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXylleK+R+31JH
 gFqTN4PuRTvxQV2GkDXyB8B6/dSJORWkjB7fzuG1B4Wigw0+G/35JqUYnCkqB7HD9pQpDGXtGVB
 0gTQUKJsZJKqqSDkiq7Cz//s5CrUcMM=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251f45 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=1jycVrCIcZuL-fSko8EA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

FFmpeg starts streaming on the capture queue right after queueing the
first bitstream buffer, before the firmware has parsed the stream. The
driver then configures the raw port and queues the DPBs from the
defaults, racing the firmware's own parsing of the first sequence.
Depending on which side wins, the firmware either fails the session
with a fatal error straight away, or pauses both ports on the sequence
it parsed, which the driver turns into a resolution change: a source
change event plus an empty capture buffer marked LAST. FFmpeg sees the
same format it already set, takes that buffer as the end of the stream
and stops after a frame or two. On SC7280 this breaks most of the H.264
conformance vectors with FFmpeg and a varying set of HEVC ones.

Gen1 already waits for the first sequence change before setting up the
capture port. Do the same for Gen2. When the sequence change arrives
and the format, crop, colorimetry and buffer count the client set up
still fit, set capture up from the parsed parameters and keep decoding.
Otherwise report a resolution change as before. The coded size is
compared after the S_FMT alignment, as the firmware reports it
unaligned.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../platform/qcom/iris/iris_hfi_gen2_command.c     |  1 +
 .../platform/qcom/iris/iris_hfi_gen2_response.c    | 36 ++++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_vdec.c       |  2 +-
 drivers/media/platform/qcom/iris/iris_vdec.h       |  1 +
 4 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index a43a9d7687ad..73c705e562e1 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -1385,6 +1385,7 @@ static struct iris_inst *iris_hfi_gen2_get_instance(void)
 		return NULL;
 
 	out->inst.hfi_session_ops = &iris_hfi_gen2_session_ops;
+	out->inst.defer_capture_setup = true;
 
 	return &out->inst;
 }
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index 0c4ee6361e40..e836628f4fec 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -666,19 +666,55 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
 	dst_q->min_reqbufs_allocation = inst->buffers[BUF_OUTPUT].min_count;
 }
 
+static bool iris_hfi_gen2_capture_fits(struct iris_inst *inst,
+				       const struct v4l2_pix_format_mplane *old_ip,
+				       const struct v4l2_pix_format_mplane *old_op,
+				       const struct iris_hfi_rect_desc *old_crop)
+{
+	const struct v4l2_pix_format_mplane *ip = &inst->fmt_src->fmt.pix_mp;
+	const struct v4l2_pix_format_mplane *op = &inst->fmt_dst->fmt.pix_mp;
+	struct vb2_queue *dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
+	u32 align = inst->codec == V4L2_PIX_FMT_HEVC ? 32 : 16;
+
+	return inst->state != IRIS_INST_ERROR &&
+		ALIGN(ip->width, align) == ALIGN(old_ip->width, align) &&
+		ALIGN(ip->height, align) == ALIGN(old_ip->height, align) &&
+		op->pixelformat == old_op->pixelformat &&
+		op->width == old_op->width && op->height == old_op->height &&
+		op->plane_fmt[0].bytesperline == old_op->plane_fmt[0].bytesperline &&
+		op->plane_fmt[0].sizeimage <= old_op->plane_fmt[0].sizeimage &&
+		op->colorspace == old_op->colorspace &&
+		op->xfer_func == old_op->xfer_func &&
+		op->ycbcr_enc == old_op->ycbcr_enc &&
+		op->quantization == old_op->quantization &&
+		inst->crop.left == old_crop->left && inst->crop.top == old_crop->top &&
+		inst->crop.width == old_crop->width && inst->crop.height == old_crop->height &&
+		vb2_get_num_buffers(dst_q) >= inst->buffers[BUF_OUTPUT].min_count;
+}
+
 static int iris_hfi_gen2_handle_src_change(struct iris_inst *inst,
 					   struct iris_hfi_packet *pkt)
 {
+	struct v4l2_pix_format_mplane old_ip = inst->fmt_src->fmt.pix_mp;
+	struct v4l2_pix_format_mplane old_op = inst->fmt_dst->fmt.pix_mp;
+	struct iris_hfi_rect_desc old_crop = inst->crop;
 	int ret;
 
 	if (pkt->port != HFI_PORT_BITSTREAM)
 		return 0;
 
+	inst->first_ipsc_received = true;
+
 	ret = iris_inst_sub_state_change_drc(inst);
 	if (ret)
 		return ret;
 
 	iris_hfi_gen2_read_input_subcr_params(inst);
+
+	if (inst->capture_setup_pending &&
+	    iris_hfi_gen2_capture_fits(inst, &old_ip, &old_op, &old_crop))
+		return iris_vdec_setup_pending_capture(inst);
+
 	iris_vdec_src_change(inst);
 
 	return 0;
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 075535109318..b7e9b3c98775 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -497,7 +497,7 @@ static bool iris_vdec_held_buffers_fit(struct iris_inst *inst)
 	return true;
 }
 
-static int iris_vdec_setup_pending_capture(struct iris_inst *inst)
+int iris_vdec_setup_pending_capture(struct iris_inst *inst)
 {
 	int ret;
 
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.h b/drivers/media/platform/qcom/iris/iris_vdec.h
index 5123d2a340e1..ceb0d9133a5c 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.h
+++ b/drivers/media/platform/qcom/iris/iris_vdec.h
@@ -18,6 +18,7 @@ void iris_vdec_src_change(struct iris_inst *inst);
 int iris_vdec_streamon_input(struct iris_inst *inst);
 int iris_vdec_streamon_output(struct iris_inst *inst);
 int iris_vdec_qbuf(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf);
+int iris_vdec_setup_pending_capture(struct iris_inst *inst);
 int iris_vdec_start_cmd(struct iris_inst *inst);
 int iris_vdec_stop_cmd(struct iris_inst *inst);
 

-- 
2.47.3


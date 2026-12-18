Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594970;
	b=kWDz5RqwjXSljIJpksSO58VxZtzS2Qy+lt6fDfd/xQs6DZuCH6Yrd7XoVglO1Az0/5Rl
	 576MvH1ksDV9zFGnISpE4ooWXmwfm7WNgbkDdAT/waNwYyiQg4AwQMnPLHw6L4efJH+hF
	 G9g8fy5DE7Bc9zADmrYSP0R2ATCnyll4eRFKKjX7s5Rf8o2BhcluXgwnLuJCu0gm6mM4g
	 BJzqa4dtsxZ+p3gGDi4cawhAjNmVyuqKw4IhCqOKCmWK1zx4/IXwzN8jeDPM3el41XOp1
	 eK+p2HkcAqhWzudmPxKYiN7b8iGbRgBA+CMX0A7ShkuYreo0+y0n0p8dZUFw2XxSW5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594970;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aPQWeknY+wReOOoidUKw/8R1DvnngvQQS2E/Mt1W0NA=;
	b=4peIagPnrM9AAifvZPY/SauETJIiihpftu0dDqfIOSJUKkYWSeZ0Cs7KTv9G3H9m+/yf
	 ssjgONCLp17KxRrsIrKXqe2+w7oSikDgIPnFA6BkUYPL+a/3Fzeu8ywtLZ7CChr0mmWb3
	 dwrOpemisIQ88MT1nGbCaNO+I1bw2ZTSgC51YN6Cseo0/GIA8pBo7bAfNkncERiTgbHgt
	 sEkVctTNK9+VNm83Begx6DJQCLHl/Bh6x6bPOAhDgkt6KxlW/mg5zsz2z60E1/pNtdAX1
	 qRICOHAmnlnDVhl8xRkT6UeftJwqYUav+J9jnh9/clcpXdkyQlDHGK9Wnjav/lqYg+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8FVZk+4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TmHfZEMw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3784360A380A
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3784360A380A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8FVZk+4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TmHfZEMw
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftTa2436784
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aPQWeknY+wReOOoidUKw/8R1DvnngvQQS2E/Mt1W0NA=; b=j8FVZk+4I1SQf/ak
	YKw261reFgzQQrxj9LkGJ2arB21FdnTRbxEEJX24jlPVG2Oyd5E5XRF9hY9+S5Ft
	MatclAHhnTMy2gi9wbd3GGLIaMdER1MxiOVQU2zD7Iqb2HkWfjk5JM0q4ZhLtvMg
	cLX9QzAT1oc9b6bUCNWpzR8+SC97F/IwCBOLKR4wvy6mVDG7MUMNks0VHxFkhhjr
	DHKNGYdY1a886wKI0YGN4o3FDesdOHemu0aZASfgKtl86cJ4JAKon2bWuUPhED39
	mFt7U7z9u4HWEGY+7RRH1MOWioLMlWQM8CdLxIBfxbYBaFsuHV1W+rhBaKIB/AmN
	+AhYLw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2f99-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:09 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f1f2fafeaso288793585a.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594968; x=1798199768; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aPQWeknY+wReOOoidUKw/8R1DvnngvQQS2E/Mt1W0NA=;
        b=TmHfZEMwC8bQpMrOMjvsVjWi57rzbbnkHT0JBPJEcgGtwaAdgVgyropOMIKK5e+qiq
         xwnUGtHwA5A0Yo/OFFoDTv+gSK31p06D7r3yuNqVWdMPh1lDYtGzqgzFsY474HKlRQY3
         0pgr/Uhc4N2Vd5ZP+2/fUdywTSUI17zzfIiGBhq605d1ttJ+hoPp+jfF6q1NZeVuWiVK
         KIb5uY8WM1mSX2V2uzUmDiCwyykBbQKvXJfoRikAApZofipEr72O9M8aM1EQ3/F6TjcP
         NF4GKp/v84jKQMOQ+yemdNuVd42KXVB6FmzLX8MlJ933AtwfrS5LjtUSttpqU7aNq8hS
         oHrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594968; x=1798199768;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aPQWeknY+wReOOoidUKw/8R1DvnngvQQS2E/Mt1W0NA=;
        b=DwG7FYCeb9lpc/C/djmwI47gBlK62lepBh3wqtW3D2CuhbnwaXKes/4dBvYIm90l3J
         9AHr7RE1WGLk7IznQvAzS4SeISk35eXF/y0znC3XuLWnabsuyxchJAH+QBINs1n3iU/J
         2h0fmwsHQFNvFY36kpI7j8balX6pEdzpvDMrNDJYnDMHyZFN7hQGnrmvjaF/bV7OR7ch
         bRtaMZiU+Du9jqf69S57wJo2jvOtHzNwOTUt2ooi5czXQS+/aFKyZBIbAkSDI98AQgQH
         jSrxX41UxcuaND3YrK+WFOPKXPK8S8ctoQSEIOd4AumWUxcWXFIWlN9/WeTnl17YXHTf
         Vhjw==
X-Forwarded-Encrypted: i=1; AL+hErHqAtJf6PCz0WsBdcu4uPbc7jcgrJr2CiEKLQixA03YqmH/D1xAtKqfi7XNqXgy3DPlnP73Urg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqdkonkhbGj5/vzcXOSnfkhTOe8TokGU981OiPhX/PPogdRCnG
	uiA+pLXh9KF8Rj6apULlP2XIfsjTzi6oYVduMQksPR4Hib8zdaiV4Hl17Wpz34wLG0hi4fknLMD
	OxT4gmf3Omad/bk7C2WoXhAaXiA3Rx88jzVRrXUimEr2pwwvfv71nSCzLbFk=
X-Gm-Gg: AZFdTZcXdz9QCRhAMbzi9voReo7PuoqvpEpm6iwc0F6rBjxdyGYvo8AXHOBdRkOlywi
	xrAbbteyspYqYx5R9Gyny0E6R7QofovOpgKx3/wF+DsF+GeBD7IAQR3+7ocZd76tiXL9EWp1PkZ
	sq2SimQdiLb6FwB6lsZZ1SUdRkh770N02kdaZqfC6Dq0ezi3rlxwNYhUeeRnLLgohF0xX06HFM7
	TmLzXBBzhFwGdbgcggJ46Tik/c0N3qnmbuniTHskxtMqViRzSHC5GsxujJm2RRuky4Im1Pop6NO
	Hjt5WCvMZWKpvnEvU4LkWuL9UMuYBLgX9yZbr8NCKfkbTiyDJxfjDkUkAhTwA/BYr/OxUm10XA8
	jG+zzMBebBI+Snt5/cW5KcR4sFMHUtUQxnsQP/I4XKlfoOESafYA8VI+t/ZxeZdMRzeBSM6XmEG
	aFtwmOSsBD3dYVUVN3DcL9lKZq6dao02KV3ozretjPv7VQh8mcWtSvpgxhDlihFdmF+sdK1z4l
X-Received: by 2002:a05:620a:4502:b0:93e:c12c:9dd0 with SMTP id af79cd13be357-9504ea65cdcmr355605885a.80.1797594968401;
        Fri, 18 Dec 2026 03:56:08 -0800 (PST)
X-Received: by 2002:a05:620a:4502:b0:93e:c12c:9dd0 with SMTP id af79cd13be357-9504ea65cdcmr355602685a.80.1797594967888;
        Fri, 18 Dec 2026 03:56:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:06 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:35 +0200
Subject: [PATCH v2 12/26] media: iris: keep the DPBs over a resolution
 change that fits them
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
Message-Id: <20261218-iris-gen1-fixes-v2-12-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8491;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=hnzCPEumEJs5PdgkOt6ROLFOMlQXWPXWITR2ZUTo6Pw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR83bpcubUm/RZOJlCO7emdHS+jYhSTyqrRNF
 7JtqGYoM9+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfNwAKCRCLPIo+Aiko
 1XK+CACynWShUCDxuPC9onBWXcAyd3a+VgnSKkq5u9teSRM0WNUD4LyE1Maq0pVBM16WaqnZeKO
 wDFLZNpo/ysgnslnyeskCYU3TNp7MiJjz1jqVffti/oi6pkYWq8iGIPauPZ9T2GJRgCoXi6ffjn
 GLd3qZWm+7Yv99ickPzhyTQyA26Y221OqXLgZWnFkBew0XvkA4vBOuns2D08mfvbq90H33/Jhlk
 lAq3eLpKtEglMV2Q7Hwrx+9AjN1lHpRgTllCj6O94FYhb7nQkaACxfXD+H/79tWXwNH+lC8zYiQ
 dlRRMEmnH6+iXpRnv1ZKMGPF+uCAYEji+VE2bpRmlRx48jnY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b251f59 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=yDYeW3pEI1CGKGk8:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=2c67xlo8YjWWm0C6krwA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX8XB9bqVElTu4
 ihIpKL7A6QRxyUoMPEgbMAcBfSwBq6FDzmKsj8DJCQYGchzhoFqaZR0NiXkxSZ5HHpeuuRUaMu8
 MPdbyzA+xpqb3InbynQFu6B9aubetdobK3S+XQIiRl11Gf4FoiWQcBYMFQCZ62I7jclv7symDeI
 XtTWTtjdT+FxvsObPea5WqMu8QBj2SBeCuncVkFL4BYSQDOVfNHonZONej+QnH8v/i7lAd6CBwu
 AFSB39ur7Vm3SeeI/kNgNvf/97coFFys9wUNFCs67tQlzGCyCsH6PppyLCfZ+lWqFb+jEB0aXo9
 FAWvC60KcaUZ5TPq7BD8nUByyCmBMPN5TijegFf6yTqsYbCzfsOJw/wZAfPlt9OHsM4R9K9G1Wl
 WvyJYBo0RG4pScY5gHlkEAKHySgZEysh7WQulU9wV5ZCf0trROax4S5ij98SDZbm+ABze/B7ZNC
 6ByLixtyDcVeHJe5ESw==
X-Proofpoint-ORIG-GUID: d_5PPgnB1lBU0QFV9R8tziD4q-xnrCgS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX3R3iSRWDjGai
 fyFgK6v7RAqVYsbntCbaWvxHBrYVVIIbmwDD0qATCIuUntUsoLeGVn6tUuVkHOzl6UVzlZEK1R8
 rQrlp8Lcwq/BcFDx5Niv70WrfUoc/CM=
X-Proofpoint-GUID: d_5PPgnB1lBU0QFV9R8tziD4q-xnrCgS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

Every time a client restarts the capture queue after a resolution change,
iris_vdec_streamon_output() frees the DPBs the firmware returned in the
flush and allocates a new set. On QCM2290 the firmware crashes right after
the replacement DPBs are queued in every VP9 inter-frame resize vector of
the fluster suite, when decoded with GStreamer. VP9 frames after such a
resize still predict from the frames decoded before it, so the firmware
does not expect the DPBs to change under it.

When the firmware reports the change as sufficient, the DPBs it has are
still large enough, so requeue them instead of replacing them, as the
downstream driver does for this event. With that, the resize vectors no
longer crash the firmware, and three of them decode correctly. Add the
missing ones if the new sequence needs more of them.

Changes reported as insufficient still get a new set. Do that also when
the client only sends V4L2_DEC_CMD_START: its own buffers may well fit the
new resolution while the DPBs, which it knows nothing about, don't.

Fixes: c1f8b2cc72ec ("media: iris: handle streamoff/on from client in dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c     |  4 +-
 drivers/media/platform/qcom/iris/iris_buffer.h     |  2 +
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  1 +
 .../platform/qcom/iris/iris_hfi_gen1_response.c    |  3 ++
 drivers/media/platform/qcom/iris/iris_instance.h   |  2 +
 drivers/media/platform/qcom/iris/iris_vdec.c       | 62 +++++++++++++++++++---
 6 files changed, 64 insertions(+), 10 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index c98ab7c6a312..bcd958fd97fc 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -529,8 +529,8 @@ void iris_get_internal_buffers(struct iris_inst *inst, u32 plane)
 		iris_fill_internal_buf_info(inst, internal_buf_type[i]);
 }
 
-static int iris_create_internal_buffer(struct iris_inst *inst,
-				       enum iris_buffer_type buffer_type, u32 index)
+int iris_create_internal_buffer(struct iris_inst *inst, enum iris_buffer_type buffer_type,
+				u32 index)
 {
 	struct iris_buffers *buffers = &inst->buffers[buffer_type];
 	struct iris_core *core = inst->core;
diff --git a/drivers/media/platform/qcom/iris/iris_buffer.h b/drivers/media/platform/qcom/iris/iris_buffer.h
index b969edbe530e..cf6e27f79f7d 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.h
+++ b/drivers/media/platform/qcom/iris/iris_buffer.h
@@ -109,6 +109,8 @@ struct iris_buffers {
 
 int iris_get_buffer_size(struct iris_inst *inst, enum iris_buffer_type buffer_type);
 void iris_get_internal_buffers(struct iris_inst *inst, u32 plane);
+int iris_create_internal_buffer(struct iris_inst *inst, enum iris_buffer_type buffer_type,
+				u32 index);
 int iris_create_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_queue_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_queue_internal_deferred_buffers(struct iris_inst *inst, enum iris_buffer_type buffer_type);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index f26a68973eff..c540323d00f0 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -238,6 +238,7 @@ static int iris_hfi_gen1_session_stop(struct iris_inst *inst, u32 plane)
 				ret = iris_wait_for_session_response(inst, false);
 
 			iris_inst_change_sub_state(inst, IRIS_INST_SUB_LOAD_RESOURCES, 0);
+			inst->drc_sufficient = false;
 
 			iris_helper_buffers_done(inst, V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE,
 						 VB2_BUF_STATE_ERROR);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 4e7eca65f0b9..7f32c16f75a9 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -188,7 +188,10 @@ static void iris_hfi_gen1_event_seq_changed(struct iris_inst *inst,
 
 	switch (pkt->event_data1) {
 	case HFI_EVENT_DATA_SEQUENCE_CHANGED_SUFFICIENT_BUF_RESOURCES:
+		inst->drc_sufficient = true;
+		break;
 	case HFI_EVENT_DATA_SEQUENCE_CHANGED_INSUFFICIENT_BUF_RESOURCES:
+		inst->drc_sufficient = false;
 		break;
 	default:
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
index bcc44443dd90..2482342948b8 100644
--- a/drivers/media/platform/qcom/iris/iris_instance.h
+++ b/drivers/media/platform/qcom/iris/iris_instance.h
@@ -50,6 +50,7 @@ struct iris_hfi_session_ops;
  * @defer_capture_setup: wait for the first sequence change before setting up capture
  * @first_ipsc_received: the first sequence change event has been received
  * @capture_setup_pending: capture is streaming, but not set up in the firmware yet
+ * @drc_sufficient: the last resolution change fits in the current buffers
  * @max_input_data_size: max size of input data
  * @power: structure of power info
  * @icc_data: structure of interconnect data
@@ -103,6 +104,7 @@ struct iris_inst {
 	bool				defer_capture_setup;
 	bool				first_ipsc_received;
 	bool				capture_setup_pending;
+	bool				drc_sufficient;
 	size_t				max_input_data_size;
 	struct iris_inst_power		power;
 	struct icc_vote_data		icc_data;
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index ab1b351c4ee3..c49ae3fd3723 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -398,6 +398,49 @@ int iris_vdec_streamon_input(struct iris_inst *inst)
 	return iris_process_streamon_input(inst);
 }
 
+static int iris_vdec_update_dpbs(struct iris_inst *inst)
+{
+	struct iris_buffers *dpbs = &inst->buffers[BUF_DPB];
+	bool keep = inst->drc_sufficient && inst->sub_state & IRIS_INST_SUB_DRC;
+	struct iris_buffer *buf;
+	u32 count = 0;
+	int ret;
+
+	list_for_each_entry(buf, &dpbs->list, list) {
+		if (buf->buffer_size < dpbs->size)
+			keep = false;
+		count++;
+	}
+
+	if (!keep || !count) {
+		ret = iris_destroy_dequeued_internal_buffers(inst,
+							     V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+		if (ret)
+			return ret;
+
+		return iris_create_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+	}
+
+	for (; count < dpbs->min_count; count++) {
+		ret = iris_create_internal_buffer(inst, BUF_DPB, count);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static bool iris_vdec_dpbs_returned(struct iris_inst *inst)
+{
+	struct iris_buffer *buf;
+
+	list_for_each_entry(buf, &inst->buffers[BUF_DPB].list, list)
+		if (!(buf->attr & BUF_ATTR_QUEUED))
+			return true;
+
+	return false;
+}
+
 static int iris_vdec_prepare_output(struct iris_inst *inst)
 {
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
@@ -409,11 +452,7 @@ static int iris_vdec_prepare_output(struct iris_inst *inst)
 
 	iris_get_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
 
-	ret = iris_destroy_dequeued_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
-	if (ret)
-		return ret;
-
-	return iris_create_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+	return iris_vdec_update_dpbs(inst);
 }
 
 static int iris_vdec_start_output(struct iris_inst *inst)
@@ -557,12 +596,19 @@ int iris_vdec_start_cmd(struct iris_inst *inst)
 			ret = iris_wait_for_session_response(inst, true);
 			if (ret)
 				return ret;
+		}
 
-			if (!iris_drc_pending(inst) || inst->state == IRIS_INST_INIT ||
-			    inst->state == IRIS_INST_ERROR)
-				return -EBUSY;
+		if (inst->state == IRIS_INST_STREAMING && !inst->drc_sufficient &&
+		    iris_vdec_dpbs_returned(inst)) {
+			ret = iris_vdec_prepare_output(inst);
+			if (ret)
+				return ret;
 		}
 
+		if (!iris_drc_pending(inst) || inst->state == IRIS_INST_INIT ||
+		    inst->state == IRIS_INST_ERROR)
+			return -EBUSY;
+
 		if (inst->state == IRIS_INST_STREAMING) {
 			ret = iris_queue_dequeued_internal_buffers(inst, BUF_DPB);
 			if (ret)

-- 
2.47.3


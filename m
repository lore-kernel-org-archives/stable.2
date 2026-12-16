Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462933;
	b=oK8NyDKiUu/2/x+sDu3SGGDOdFHrPfmg8Pwjk48s+N+Lw3lELotlsS47nAKb5s9eb1Ko
	 +f9tPsS7bI3WYt/IRU/Q9I+7nhEV7PUmGDfAApiN58X0zRf17STAm+J+kL+NBrWg9nHhU
	 HPwx2P7WFhERNtOomKB1wFGDfgU2Pk5k9PqXGgzPh1HAyCJXbyy+wunR9TXxskWjOjj+I
	 aZf23h0Q7xHqnXhKVP0eiypJaHl9mVaNTUSvXGWcrIfmiw7lurokkMCGTPX76gK0bEv/S
	 Yy0Kvi65e1jp+kaOiugyGfEiUJoI1MlWKJxD9LgrALmXvtDC/exWkylYfGDPFQlj9Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462933;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WsISgIl/2oJEfQFkDXdenSyn4PYPvf830KwqUpmPjfE=;
	b=4aCEyxRvfb+GnwxBuv0s208fiWHZQ4Ldg0JdmGtWICFNVbvNZu8hXTc0zKay+NNIrm71
	 vcA66hOtDJxvX9lNGDdYgmAVXbTk9LGM1q7iDNNut0Bmr5YBOyp5SeX38l++LCSPgPgTe
	 cl0lVaaR9ZHzSso5NslRrz7JxJ85JgJD2fX36bwo2xRK8zUxU3m/9GOczAnGukUmHvUXx
	 G4pmQd7TW9Bk+xo6F6VszWg9aQUSU9SVTvCviItU397F5IXljEpkREO4+TeGm+0wm3+5b
	 l0qcURT0E7J2Eaqd033MVPaXSG99MT6Ku0QujAmTCRmPwAi5WNiwJuDgTzPOjRBYGmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f6sWUjo+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQTD00OJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2873D606A6B6
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2873D606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f6sWUjo+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQTD00OJ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6dIa854867
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WsISgIl/2oJEfQFkDXdenSyn4PYPvf830KwqUpmPjfE=; b=f6sWUjo+1JABPV6b
	DmbMQ987akaC3VhOp2JDmNeXx5MV7LZytviQbuBW7Uen7aNxHqu0dLtIZutQZnOG
	jVR2uJguK8mge2bCtGxwxwpMv2vCKdg0wy6ZUPBNiOsPOmzxDBNHI85Zpmw9LOGR
	J0Bg6P35ciEoPOvanRKGBYQDuw7jHW1eO/0WMBJH8dnhaEUq9D45b2k4Nvt50s7U
	r2fcEyRk/xcC/ab2+PtUdZ/fz3qYf0d0ri85C5kT2fIEviNgutYh0Y5BhWx7FwEH
	wab4p+Aub+5nqzhz0/QP8PCmy8RDq2RFrqi079sRVaN17Nu90tqoj3Oy1SXmYpgK
	dPMEBQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhe49-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:31 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9496ff065bcso27363685a.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462930; x=1798067730; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WsISgIl/2oJEfQFkDXdenSyn4PYPvf830KwqUpmPjfE=;
        b=MQTD00OJYX/aqZL1AFN8yIIXy+v6yDo0o3YtZ3xRgq4of9TfhXQyOkUaXMOtaH4KzM
         o8f5z5EDIbusYuwEWM5RvWO1i30YV1QqF3pZ9gEcVO3E8lhzhlblfoh/6whNFIAqmpSB
         mWfYZajhIsvM/0jKWb2CYTTgOKSkVtNsuaa8dJWxfIVy2xmb0xYdyVp2cbGXgkGSO1DY
         MwWCODT9gGLmREcVii2uO3Wu/34sT5kRuzogQJj+tZgSAogw675uyKUdaDNyy9AdYRV9
         zOOhVzKdNOzQdsl0lZdcs4qrmcZa1sHVQnQ3eFLl9/Bxqpu4W+ZSw9Fa+V7/fI07+qHw
         n3Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462930; x=1798067730;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WsISgIl/2oJEfQFkDXdenSyn4PYPvf830KwqUpmPjfE=;
        b=Swy31vbqD8m0DuYiYWZQFz2mmj40ymdsk5XhqEVjJde4XAujf8FUSv8WK7r5uZpeb0
         UB1JdSjqXLtqLfLgfXXk4QM7stRJA7gYRehkkMZWtyORtSrDeoWlTAsKTtonyS2fKuFf
         coi7R4YLdW8fP3DJSgWqxuMIqINVyWA2TivgMfTJIzHxeKXyfve9xbnpD1nVz3eWux46
         dqmvRxNoCf4wbyr0QfKUfMSUjFz8CdrUfUEkZsLRNFLSyUsIyZVgNtt3G+o9/sigSmST
         8fC7RwWHjIkFT1FDkzNdfn0ESj9lDuBeuqAwQojdSF+4kaIZfohEVZ6FBqkKl08bsaJ9
         yijg==
X-Forwarded-Encrypted: i=1; AL+hErGc52XDVAqnYFR2OYQcWaqUFafJX7108jttTEq7Kocz6pQoiA6+UvO40j7VCiHFh9oJmHh83Tw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJdNWazi0kdHTpLDv60Zw+2uYNPqTot+8cRuUm2qqN0FcAgax6
	niM9jxE/3afG83VWOYaTwCs4vYF3ine0diNVO0GSD30bZhEEHhEOV4kqELDMBXRjOWp/KUllkRm
	Yz/0SfZdZWiSnG5FCET0judbRR1RRh5d5EHDaJ4pG4amrX4KSMz301hFcshs=
X-Gm-Gg: AZFdTZdjTi6d8/ipRNQsJkppNr6RM1R84wB2BH24J9ZLeq8xzMIYayCP/LPnUc+MRS8
	sYkP0e4RK/G6CugVPlpaKhO9FBIv4gZz5fKi729uECfz6t2yeZ5jdCpQmYW26ypJuHIQYtps8Pu
	oA5wrWM/a2EHu6eSJ2wKgfqs2y53p23sWlObCNDYbq+8TIaGZowKa2c4DiYTFvTvZMl+1R7AeG9
	qg7Z7myzi/FIKs3lJo1fGM5Q1bFJBBX+jvSGFZE380cSIl5TeJi5wkn5wVfwz7xOHZT7aXZF9b5
	qKFr2wJt5ge3TpNGOpFDCJHy3yp2HYYx7k5pqKXtPk9GnoWCPysbVJnkcjBb/ubiV17QOsg5cBW
	ic32OH43X56YphyQpujnZmyUJ5XzXYM/NQP6lYSVLILjnllhCY3q3srZVNT7hMNboXH0IaVr4ZV
	cvpEfasZSYebJfQTG1xTCMiEGL4QrGtwbI380FrMWIY6LP/fHB9RU6ucSZrP+oF2TtfF234V4q
X-Received: by 2002:a05:620a:5405:10b0:949:7bb1:ac5a with SMTP id af79cd13be357-94d4762f932mr564297685a.16.1797462930397;
        Wed, 16 Dec 2026 15:15:30 -0800 (PST)
X-Received: by 2002:a05:620a:5405:10b0:949:7bb1:ac5a with SMTP id af79cd13be357-94d4762f932mr564293985a.16.1797462929808;
        Wed, 16 Dec 2026 15:15:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:28 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:43 +0200
Subject: [PATCH 12/27] media: iris: keep the DPBs over a resolution change
 that fits them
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
Message-Id: <20261217-iris-gen1-fixes-v1-12-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4152;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+NaRcTBlanRmcJ+zDJ14QWo99FUcOjLf2ITX6MSKx5k=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtpxNt+YG1Pz/IsWOCcI0TF5DS4M2wcxUpEG
 NAboey4LnmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbaQAKCRCLPIo+Aiko
 1UJXB/9TN0QLa7JHGIg1Pn10sbWTL5gEkaEx2cIOVKTRmUvLWPbV2HKAULdqJ72aEArsM9qoL5h
 0CEp+obijGaRE7uoXhYBR2Cu46Awv2UdDF+/644OXXXzXQKgQd4+0U8+JrBFkct52zdQswQhAmM
 IxDO6z4zQC1+RMI583B/Q8Jym+xfKyFHewbd3s7077JV7TsH0VrkSZqSGL+6ahVNGs65uRRve9X
 ljahsMaI6oqisJh25HehDsOgXynwhVpKM0XjFR8bADMB+Knecf2iAtPx2KB11wEo/bKNJEAGcDD
 MCIZsjr4WPv+l7jdAVdkaCTmr1AvOE8KVB6tV0qowaHs37eD
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: pIm1rSO6hpzw5lsVTnbbJN-WpJL6bU_F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX12aH8FUAqrJg
 iMnV9e6GGm5rHSVD4I97V66IIrIHeGZG/qsXbHkQvZQxl7NON+XHTzn3E0f3M5kkb+Y9gEZhvUk
 Wl1V6UCUBLhPeqNIehSyOIoElYHVAEI=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b231b93 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=yDYeW3pEI1CGKGk8:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NNkPjTt9l78dSMgKJcEA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX3tpkTvlZqvzG
 zm1cyLZKZhIb+ICsWdi2odELMhlBM4hNEqBvoy8msfxeHgAjOH5DFZ9Rh1hShOXaYkq6zKkFiUP
 bNPjr46ZgZxLOBe/RD+ObvGW7+4rBpBoRNFQiueX7ZpbUWxshX2h+188gxzUJrnGvmkCRiBTLV0
 eqmK4yNUOUyL/S+WinciuMxD8GhkzShVsU1iugOU11sQcoJSCWvq82KdKXavVjsf8D65LOzkugl
 76BnU8veq1mHP0Z9tsB/5CszeWtm1puWDSTVhOluX6t0/VzN9bn0rEqRB5fOPCggvfAjIr5w4eB
 7uPFjhL5Uno0RFcnBg/Gm/GxXBQH4VW9EfaJ9HVspomREB8FaOZG7IOHbZuhUXJz282y49/RVva
 uTWcM3mU/w/0iQRwuewcS/y5fjAN5HCBk7jv6JW3YTcieVfRzUXSEtOO0LofqT+aMCOKJBac7RV
 NS+nXrPBbQaLNU6pdJQ==
X-Proofpoint-ORIG-GUID: pIm1rSO6hpzw5lsVTnbbJN-WpJL6bU_F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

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
longer crash the firmware, and three of them decode correctly. Changes
reported as insufficient still get a new set.

Fixes: c1f8b2cc72ec ("media: iris: handle streamoff/on from client in dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../media/platform/qcom/iris/iris_hfi_gen1_response.c    |  3 +++
 drivers/media/platform/qcom/iris/iris_instance.h         |  2 ++
 drivers/media/platform/qcom/iris/iris_vdec.c             | 16 ++++++++++------
 3 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 95b0a2bd5078..ab52b602a282 100644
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
index a496275dab9b..c206a501e71e 100644
--- a/drivers/media/platform/qcom/iris/iris_instance.h
+++ b/drivers/media/platform/qcom/iris/iris_instance.h
@@ -49,6 +49,7 @@ struct iris_hfi_session_ops;
  * @defer_capture_setup: wait for the first sequence change before setting up capture
  * @first_ipsc_received: the first sequence change event has been received
  * @capture_setup_pending: capture is streaming, but not set up in the firmware yet
+ * @drc_sufficient: the last resolution change fits in the current buffers
  * @max_input_data_size: max size of input data
  * @power: structure of power info
  * @icc_data: structure of interconnect data
@@ -101,6 +102,7 @@ struct iris_inst {
 	bool				defer_capture_setup;
 	bool				first_ipsc_received;
 	bool				capture_setup_pending;
+	bool				drc_sufficient;
 	size_t				max_input_data_size;
 	struct iris_inst_power		power;
 	struct icc_vote_data		icc_data;
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 8df7380ae115..d77e9f6e6488 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -408,13 +408,17 @@ int iris_vdec_streamon_output(struct iris_inst *inst)
 
 	iris_get_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
 
-	ret = iris_destroy_dequeued_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
-	if (ret)
-		return ret;
+	if (!(inst->drc_sufficient && inst->sub_state & IRIS_INST_SUB_DRC &&
+	      !list_empty(&inst->buffers[BUF_DPB].list))) {
+		ret = iris_destroy_dequeued_internal_buffers(inst,
+							     V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+		if (ret)
+			return ret;
 
-	ret = iris_create_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
-	if (ret)
-		return ret;
+		ret = iris_create_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+		if (ret)
+			return ret;
+	}
 
 	ret = iris_process_streamon_output(inst);
 	if (ret)

-- 
2.47.3


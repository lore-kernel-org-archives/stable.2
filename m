Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594954;
	b=RFp1yaHUk8ky5tDIshP7TvCuWRR99jaHV+qRoOK9xmSO8ctz3j3qhRX0CyQCbtJlRPX5
	 1R1TyMsIP0hC0hJhGGEZlrwWbqdL0jNXRXgeLbdfi7/lFahq6PdIEl3J0f5yt1XLUFsrG
	 7N+O43rigILTYFb0iv+/W51WMIEAHw8WVYQscaqAaZVw8BdEk1WjfNW5xBMtvVSUc8wt2
	 2VHeW0P6lNlgArNJdYerfsp1N1FCDNi5J37NS9VbmTSD0vMmAWVjSnYgMO9jhIiOtkmUK
	 UGJp9ZVSCq1J6vbZ2gOH28epTc+ilWjHNWAc2yIkp5dGNW0DBKyeqyveJh69d8D/kcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594954;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3qTI8/Fy6SLlACQUaI2SlW1qLVPJiQ854b2nLzh28qo=;
	b=rSYhjQTThfxgbT10iN9Z+FxUJTzq85Dv1vip6WsMgrf7xVd1XvH+7sG2piCYEnTvIjI6
	 ZQdRTpUlD3nG2P3uGJ1/PwHTwh6UoGpCfmUVBLH8EnL01wIcJFJ7MV1jlfZb5pkaJ8GIs
	 t0g2UZW4oQPxs+h3qAxpGrenbDLX7C8PXeTCKByhCQVev8bg8TQOg3PuxxDTTuV4tbin4
	 zWvg7/pVdBtG5L/g3t1wH1UGhyZuGOQDOK0uxRuBcCN+GlCPPjNYGlpT0cAEPW/kxuIzH
	 MBqLv4VfX3oNRqfRvCwNwVY5hSqo6QZZkE+wZTHn2TkF20r6uX3Uc6jI4hx83X9atfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bkEvYjk4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VrQexR91;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E7CE606A69C
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E7CE606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bkEvYjk4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VrQexR91
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsME2075066
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:55:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3qTI8/Fy6SLlACQUaI2SlW1qLVPJiQ854b2nLzh28qo=; b=bkEvYjk4pPwjvx55
	3OzL4RvpDf1AJK1vOefGpmFEnOnuclBlsJ83OkbDPnXrLTlVgJeKRLZjP1N9ju5g
	ZSmZm0p7R8Bw3MiIl1OLhqsX0JM7GLubacHQVHkQGSg+Inesd/5YuhPJvVkkPIhq
	VPTvvkSO3nTeqJ7T8dOdWfvX5Bj2LB4zBnPvI8lUMw9r5WHy8ksjGUanGSidA3lG
	gm6qdSck6qgXOwS6AGFsyopKZdbYzuiPhCbX9AORnE5Gx8F0Ase2rG0hyNLMCkVQ
	HLHA3eqkcf3tH70a+Ka6EJfo5jc+83L87ZDKnnSF5oIIJRjZIjJslFAz10bEFgHs
	Vt/YFQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5a67t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:55:53 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d322fbso298218585a.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594953; x=1798199753; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3qTI8/Fy6SLlACQUaI2SlW1qLVPJiQ854b2nLzh28qo=;
        b=VrQexR91FAtu6VVGhffXyyLAHVw5s2+ZyUYFgEE2+p7NZR9D9VXd36iTwpVao6SBcZ
         kEJYmgf2tJFnT7xlShK8pAogsU1LG6wm5h6JMYYIi6iXxW4YWCUEEzZl4rQYKTqjvWvR
         QxhRssLs6WLqXZOfQ3sv7tZHRXbSCiMchc0As9+cZVKhvJOoDHivqHk4xMqaDMop+yup
         ia2Adg+vB/gGRjTBL6m4cC34HBIvg+1Y0B8s/IQgVAeVHU/k6s34DqVDzSGUuLxIeE6x
         +Ae53+pl+H/Vw+ehf36qfjEnZKtEg2mP/+mLCYmsmLJ5qTCl6B1JjtuNY7yDgcGsp8gp
         RGMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594953; x=1798199753;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3qTI8/Fy6SLlACQUaI2SlW1qLVPJiQ854b2nLzh28qo=;
        b=qEMc4YtZJYFzD1V0AUDv9WWs89W2POAuIABTeBzvi/6gQ+RPpF+0Tdn8vG8cQSO/5J
         +LJscSYAbz15xgzyPMT4dPfKXQOTqCnAxrKA43bR+vdJ4XSvZbbTbGcWvamKxv13ekAT
         6KWLi0uzGjf08NpRMpkp1fVgY5TwCtdSibHlDA4lf4A8ucrhZUn2xunQEdvWjzq8v99K
         ad2SpPSEXHNoay9AwSoIN6sAMEI/iwgvNT1YWfaKreKJG5MXQzBs3IcdnlRagvuqxvvm
         32N8z++e4Wsekbe1SdeKtUpMgqlew14HuoPXh6b9o1FhjxNXJADIlS7M7EvsxvY1D1i1
         d0AQ==
X-Forwarded-Encrypted: i=1; AL+hErF2j12CqOSIyNiLhfVSKQI1kmcFKULn5xcHvN61JVxRHPOOLTQjgu4TwPldXEyHU64rXElCfeo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEd/RmcRoq32Cj4HnhJlcGpcyrex56Hn4pNqXosV+LDgGma7grG
	Mg7WwAqdMd5g4wzELjly1md3T9Xr/1dyCzLFB8Sw6cW9rTo3f++aGcjBnRAiB55SoqeGHpRK8HT
	D0CrYqCNW20UKWXSvc6ExYZaQiSyjI8eoxvFGOjw6qzUWa15GAiMLnRkCxns=
X-Gm-Gg: AZFdTZdKDibpo9F2omlDAUZiTZ0aOJZOJVMg7mzThQiJT2IUqM5VIVhYSkcWjDdCIQc
	LEr56rO61U6AxXzhhaebgXVvL435w+hrcnum8P+TyAUR2A3oX9NplAv5XdejzaCNxOvjx43RS4d
	2iAsUSTWCi/eO6jsGx3NpiKptOfDOOwbym6ZNvYCf5Krw4e6e8tBq5nM9/4jujiivmEXPDmIV8Y
	OWmCXLduvn3joy35Bc3mMZAOjZbZ0KgOiyXSyzZLyUaql/avZakjOSj6SPegKQ4dneCJinZOwmE
	tLxOLcwnBvuyM2JLOGaosDUz9IffWw9u6VVYvl8AbBxFomW8Y/8m84RRTNBtbtDuMydby2GL4ZS
	oACGFKHvwclJgnP9mgZ1Hv0aeU4qmKTH9c88+EF6UtOQuAzduS0dMKg+cZVSB6NDZl/Zhb8pNLn
	O4fAzvt+1pUVTW0AiLOuQxizyZwucQRkJ4v9ZA6Opd3FgkaNEUyoHBGJ1VE0s6qqMkVGQPke6X
X-Received: by 2002:a05:620a:5408:20b0:94d:4e7a:fe6f with SMTP id af79cd13be357-94f126c86a9mr718024885a.65.1797594952520;
        Fri, 18 Dec 2026 03:55:52 -0800 (PST)
X-Received: by 2002:a05:620a:5408:20b0:94d:4e7a:fe6f with SMTP id af79cd13be357-94f126c86a9mr718022485a.65.1797594952027;
        Fri, 18 Dec 2026 03:55:52 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:55:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:27 +0200
Subject: [PATCH v2 04/26] media: iris: don't free the m2m context while the
 session is still live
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
Message-Id: <20261218-iris-gen1-fixes-v2-4-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5311;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=k9XCgzuTBCcX1BhdiXPZfUNVtOAfwfxbq/y5/os1N34=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGslHzKhxks83RmXOFbxekkOZ0gVZLBgkhIMY4eta64BakixF
 IkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrJR8yAAoJEIs8ij4CKSjVyFQH/jWv
 Q4sv1z0obRo2IbAYfEmdg1X/iC1wnujDbHBoPZd2BXYERVUs7/YPGFVMppy8X2NTtQBDD9JxWIS
 OjqJFl81n8z597fZxUSwseiyVfosLuupcAVBxQH5T+GRUmj4f80g3ssg3Vzuojdmi+qfUXf2cvg
 koAIogD7gPDuG8VUDCnTiJrOLOCpEFINnNRl7WpaerxoFMZa1AMUwtQ4OBc2DdEMFu/VkhDVM7a
 mV8w73ZIzpQD7R7cbScRL2cSpQ7CbmywNBqUuZ/mf+pDzWAA/TcvM98lHNWIp8vEr6Yissv/v/d
 i8IGRMalajrAKO6CuTGD+wVx6BSdA5Z6vYzOyGc=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX8xZCTe/cu8lR
 y91ncvfPH7QnBMqAgRq6Y29ShOws0YaHRaq1fOmfXsmGvWSsqm76X/Ky7uReJJXPtOGRCWWkKQ3
 VxA0HJtdoaaJ9zmNSR7y6uyGieDCUu5xzKQuBuobH0nlUkO92taFTO6t72A13Ri6EaBWf727Dkj
 QJYRe27HCYYj5XIXPHSRcogCkCpfWG7SymOHthm6dvC9zAQAXhnfM36222CejLieJ4RYGFtMCS2
 f19CS9zlq1C9fccVH1ZE7jUVsWx52KxCfPENqWMElDCzwdv0AeQQHE08lonbdzJr/nHjMP4Wkfc
 iCMWPfC2ZbTzBlsFMmcTkKPO8PM3kxgS2OBRJfsrhq0yEVku5jK6V8kcGepx0JL6CZK5aZlzvDL
 aMj7I+2u+zbQiL3sCkLCd19riSSdzd5hihosagBCg6OKKXybrgbj99F/B5isEotHx5MPaTolrVU
 9IkGfLO2bDdSBjv2OHA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXz04IIqWGIIi1
 Y7deZdH1fhFZYMszHgtPA+T62hiAOpi9q/FMWL612Ha2w55UYzJHvNsh5jzb3qvbe+oiIF3lYlG
 Z1AVwEiYXPTzU/CjTE1YGEawIxm9eXo=
X-Proofpoint-ORIG-GUID: EawOfbwPF-5tuJLuZSESTZE4k7_UWTgD
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b251f49 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=GGMkajElDPkVJ2xR9HUA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: EawOfbwPF-5tuJLuZSESTZE4k7_UWTgD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

A firmware session error that arrives while the instance is being
closed can oops in vb2_queue_error() on freed memory. iris_close()
releases the m2m context, and with it both vb2 queues, before it takes
the instance lock and long before the session leaves the core's
instance list. The response handler still finds the instance, waits for
the lock and then calls iris_vb2_queue_error() on queues that are gone.
On RB3 Gen2 this happens when FFmpeg closes the device while a crashed
session is still reporting errors.

Stop streaming on both queues first, so the firmware still gets its
flush and stop while everything is in place. Then close and unlist the
session under the lock, and only free the controls and the m2m context
after that. Response handlers that got the instance before it was
unlisted now find it off the list once they get the lock, and leave it
alone.

The controls now outlive the file handle, so drop its pointer to them only
after v4l2_fh_exit(), which needs it to unlink control event subscriptions
before freeing them.

Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c |  7 ++++++-
 drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c |  4 ++++
 drivers/media/platform/qcom/iris/iris_vidc.c              | 12 ++++++++----
 3 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 66992c1a212b..63fddf658f3f 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -710,7 +710,8 @@ static void iris_hfi_gen1_handle_response(struct iris_core *core, void *response
 		inst = iris_get_instance(core, pkt->shdr.session_id);
 		if (inst) {
 			mutex_lock(&inst->lock);
-			iris_hfi_gen1_session_event_notify(inst, hdr);
+			if (!list_empty(&inst->list))
+				iris_hfi_gen1_session_event_notify(inst, hdr);
 			mutex_unlock(&inst->lock);
 			iris_inst_put(inst);
 		} else {
@@ -729,6 +730,9 @@ static void iris_hfi_gen1_handle_response(struct iris_core *core, void *response
 		}
 
 		mutex_lock(&inst->lock);
+		if (list_empty(&inst->list))
+			goto unlock;
+
 		if (hdr->pkt_type == HFI_MSG_SESSION_EMPTY_BUFFER) {
 			iris_hfi_gen1_session_etb_done(inst, hdr);
 		} else if (hdr->pkt_type == HFI_MSG_SESSION_FILL_BUFFER) {
@@ -749,6 +753,7 @@ static void iris_hfi_gen1_handle_response(struct iris_core *core, void *response
 				complete(&inst->completion);
 			}
 		}
+unlock:
 		mutex_unlock(&inst->lock);
 		iris_inst_put(inst);
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index ce353dc11d72..f928c27cfe08 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -981,6 +981,9 @@ static int iris_hfi_gen2_handle_session_response(struct iris_core *core,
 		return -EINVAL;
 
 	mutex_lock(&inst->lock);
+	if (list_empty(&inst->list))
+		goto unlock;
+
 	inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
 	memset(&inst_hfi_gen2->hfi_frame_info, 0, sizeof(struct iris_hfi_frame_info));
 
@@ -1016,6 +1019,7 @@ static int iris_hfi_gen2_handle_session_response(struct iris_core *core,
 	if (dequeue)
 		iris_hfi_gen2_handle_dequeue_buffers(inst);
 
+unlock:
 	mutex_unlock(&inst->lock);
 	iris_inst_put(inst);
 
diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index 0ba96a86cba4..17b7a6b85c2c 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -36,8 +36,8 @@ static void iris_v4l2_fh_init(struct iris_inst *inst, struct file *filp)
 static void iris_v4l2_fh_deinit(struct iris_inst *inst, struct file *filp)
 {
 	v4l2_fh_del(&inst->fh, filp);
-	inst->fh.ctrl_handler = NULL;
 	v4l2_fh_exit(&inst->fh);
+	inst->fh.ctrl_handler = NULL;
 }
 
 static void iris_inst_release(struct kref *kref)
@@ -304,10 +304,11 @@ static void iris_check_num_queued_internal_buffers(struct iris_inst *inst, u32 p
 int iris_close(struct file *filp)
 {
 	struct iris_inst *inst = iris_get_inst(filp);
+	struct vb2_queue *dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
+	struct vb2_queue *src_q = v4l2_m2m_get_src_vq(inst->m2m_ctx);
 
-	v4l2_ctrl_handler_free(&inst->ctrl_handler);
-	v4l2_m2m_ctx_release(inst->m2m_ctx);
-	v4l2_m2m_release(inst->m2m_dev);
+	vb2_streamoff(dst_q, dst_q->type);
+	vb2_streamoff(src_q, src_q->type);
 	mutex_lock(&inst->lock);
 	iris_session_close(inst);
 	iris_inst_change_state(inst, IRIS_INST_DEINIT);
@@ -318,6 +319,9 @@ int iris_close(struct file *filp)
 	iris_check_num_queued_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
 	iris_remove_session(inst);
 	mutex_unlock(&inst->lock);
+	v4l2_ctrl_handler_free(&inst->ctrl_handler);
+	v4l2_m2m_ctx_release(inst->m2m_ctx);
+	v4l2_m2m_release(inst->m2m_dev);
 	iris_inst_put(inst);
 
 	return 0;

-- 
2.47.3


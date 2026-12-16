Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462936;
	b=vIl1143WE6dHbAPphlfNvHU9cMITxpYrPx0JsKa9/str/CI5V+tnKfLp9rHCt1miU8li
	 yFEtqqiPH+vVhx07JgvIyU1g46lC2vH7xRD3g79MQa4eOkejL2iSwmkk+VZiktyad2PB7
	 ldlbGxboFfiqM4RKx7BQwhhV8ZKDiEDSd5ZuZq8ZVCKTgETvoPUhlSupEkF0p6wHqvm55
	 6HGbKoPmP07z5E+XNsz15HXGshofas7Y9go2BpN09LBSuNCbK5zxI+ZVl7vMO+VXjf7mG
	 A/4gB1qynPcuoJeA+oFUNRb/0Lzd+HBW0TZKNJXZLl8U59UOIV90T8lhEOmdIZzw3bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462936;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OyhkUt6kiRxPPmyplHGHepb1YIc7Wzyq9b0HjMiqL3Y=;
	b=WsE9wyMHBdP1iD3UuVRlMFQLADdW8l89H+DU7KAo94JL3aqprNoGFqYh+t5DlNxA6AOo
	 h29qHsVtl7RAdj7CWMUTD5ThjO4tknt87DUSmyKqESQF+FfMoF7Rf4Q031SBsnfMyfCYq
	 uWnWN3QVRmoKiqGR0AsjjwJXNwQw3yqiCil3umegl3WrFIMgIAY0TwYgMVmEamZ+YuMVW
	 eGJ0JUc5crWLRuLkvPlkfgD2O0CUaTXcen2pzC1v6I/79PYu7XzShvvU9S5rcMEzcpbQO
	 hbRUvrJzqAXFEZFYBWBB3pNhf8Flkf4dU6p/20CmCdA5xpSj1J/PWF45Y2gfagsewpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LOphGy6G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WC4MEwsQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6676E60A263C
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6676E60A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LOphGy6G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WC4MEwsQ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6maa3166697
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OyhkUt6kiRxPPmyplHGHepb1YIc7Wzyq9b0HjMiqL3Y=; b=LOphGy6G+Z/28bT2
	HSiQ6REeFDFM4i09FOte2YMUuc9zHjMc5nMXQ9io3Tao/whY+9a3boWaGQryj093
	W7XpIEURXTjhFlqzdhA0COQ3H8pOu54bwU3xTLJfjKvzxlJflLQ3JKNnrwv94U5j
	7fNtWhYRLloUfAk1TIZeZqfphblomVNYT5wVwjR6iHTFf0kiiZJeTsk3klbm1ir7
	r5V1CF5YolSqTmwg8UrhbCRTUD8SDHtX2TxE88op1LsiqoRaBgzXWiv7EPVWqwK0
	vMwzQ6YM/iRr+qGEvNTUiKUIzIyw5ByNRQrDtifS6uWb+y7gPuzoPN7u9OzzXcxa
	VLgEXg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0t2n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:35 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94c91069873so38995285a.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462935; x=1798067735; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OyhkUt6kiRxPPmyplHGHepb1YIc7Wzyq9b0HjMiqL3Y=;
        b=WC4MEwsQuf2+wmMHFMib6cWoc0sspnqKs8vwdsZ6fqmT2OtsjV3JFxVf2pJmRa9cA0
         KgQjFwnXIVADCitV+RtM25REFQsCFZDz/hKuGRPXPiBAJynsnfu6tKpLZ9C72pNTMLWL
         iAy7wBBUHdiONWz8ZhJf3otw/3BgwuaiWwdGp/8xxO8g1HkfT5nikTk0D/epZMGQgz+O
         ZFBMXLx90KkJvrOKpDmS0t+ZzksLnJgEkNtmlA3G/maVOhGT/CNTq/wOhv1WiU5uFcuQ
         liEAirkrcTcejB9wX0Ndb6aMJAL6Q4RXjm10IqzvuHAmWuCX8mFJoDuP+aYS5dcDG466
         EHUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462935; x=1798067735;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OyhkUt6kiRxPPmyplHGHepb1YIc7Wzyq9b0HjMiqL3Y=;
        b=wTB9RiLTYJ2n+7AbJWx28XD1fxnA/amZ9myq9IebbA5jiUfx5MIIkJY43gJxwEIu7h
         Miskl7rE6QVJUGNCEsPImFf2wJYKFRC1VPBXVzboRcJywdOMBTzr5SgaY1k8Qlp4WOh/
         WyaiC6RzS5gCdWHNeExQqGAGnTQFk5xesPntadZD5kgbLklFLYk5veKpTHVo6ZzNFO/x
         gvcZaWbZA5gQdYruU3HVXpK4zBVid96O8DbElIEgrpEEnGKXfPZbgDjZeovuB2/mW4Np
         d3TSj6YNn91S+kSc15TaHnMrp+03qhjQnRhMELujMmQvZViFTiL8tyW4VjA20iyYrIYI
         SX2w==
X-Forwarded-Encrypted: i=1; AL+hErHZTKfet0owmQCijGiyQVTO4htrjRsJhMsGbodJYWijKjiZTPOB4nqJ2T9wY5QiUie6d04n2sM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5dR2mHmMv3eRfCsj9mAtJpAW1Cu3cdTX5Yn2lsWeYHOBgNrvI
	Bj1iKlHTM5dbYZHrwG5yAqy+XUhL4bHPwbxuOXE42WhUJU5RpGpUL6cieaF5ETybzDFfX8+IjjD
	wiZ8xBOaOHdQkiQJcnYLtaDp9dRHssG1m2rdb2H7tCBLDJwx10wT8K4hTFlw=
X-Gm-Gg: AZFdTZd6+W+5DbECYpB5+zUIZwOX6h6YXwzzxFSIW2u6fv8HDvzEufTIly5g/IJZ6VM
	W+4GbqhFCIiVnApBGeT5pBf+yg9Z0kkwXiHER1pNZKfARlUkDnYiN/P1PX7hV+raygZfv7TPWoA
	+bjRsUfAg8hLfJS+421ZNoY5dfFkftgWeigDjX0w/4J2pCDErYX2JG5XaVZpKj/kS1W/PJurs/+
	YWnA0san7XMP9ILELqoQWRL5wpnLkcaEJdMvPm54fZZBbKTedTPfnzfBAPfDYEwbwWuV/0PaZR8
	WuPmf06RTYmHqZzrmepHFijJDHiEfY5WbFZHW7+Sk8vUtm0Ekk8AXVkHjEl0GOsqhHmcCCWKxq6
	u69WaX4nObElIWQ/QL3YQfLpbgPWd03EL+TfwvN4u45Ek+9WxUT08+XcVb7qDyEboV51qV0IMIn
	bC1u0BGT0yDEXK+zqbWse5O57JfLcgsOyaJql+wYSw436l7mMUkq7NZ2aM5nI5ZNYTMnXOfeME
X-Received: by 2002:a05:620a:a8c4:20b0:949:9cf0:badd with SMTP id af79cd13be357-94d48d70449mr617833885a.73.1797462934429;
        Wed, 16 Dec 2026 15:15:34 -0800 (PST)
X-Received: by 2002:a05:620a:a8c4:20b0:949:9cf0:badd with SMTP id af79cd13be357-94d48d70449mr617828485a.73.1797462933868;
        Wed, 16 Dec 2026 15:15:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:45 +0200
Subject: [PATCH 14/27] media: iris: free the DPBs the Gen1 firmware returns
 after a resolution change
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
Message-Id: <20261217-iris-gen1-fixes-v1-14-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2354;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=UaAx16mcnsQC0S1ed33uhcxRPjjrO93oh0tyMDxXEDc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtrF3BCNhBPsLsGmVIifwd8r1E7Z+aMEUD8G
 ZnBqKQREweJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbawAKCRCLPIo+Aiko
 1bpUCACLP6mDQctyZCdTUsZrsTnG98CbPs9kYQ9jpZffA16DhhSBR209z8C2zAI/9UTwgdvVMOX
 lw4Z1RUsXRPxtuNpfGylg8HDXjuy6/xFLaQZLmJGsydWzzmgRne0yn6NrAgZQwaAv6U27qsc7dX
 KA/eEPRHZXhuk0F3T0eTK1QR0eLcA7pXIm8OG11eWQHvFSl5kaaHrLsrINyq5dOFLlzFe6ct61e
 8fn1THucTmeub6E7FUDs5S/1DwwaQvBqi/kpnH1+r9xwSSqtyXEr5QLiSCX6euf/nM/GxNbF5+D
 gsdVC1gMNHg6gWVHC79v85s568MpcsuezhPpX21ri+kjmm21
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: wUEoCm6JC5TPizb4gADks1OW_MjO2Fxd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXxAzVSSWi/QBd
 3M63AkhfpyV9cSRngH3fuwb/Y1JnTvxuf0DGDjJ7x0GbXCpp52X+bJS+JIOPcLlb6PiS/MezEl9
 UB/lZKxNtqntHFPGV8Wj7UdHgCVp7Df5C1O9OUrS6y07ESceV4BsLdwtTC2cm4qSSxwm1PJZpex
 YJoh+C1kI/K0dFDdHLBc1cvRKW2UEA0Y46DFkkXV//A74piPi7Y030qR8hpNbSfsmqKyXSr1Jgc
 LaHwZUs5v8xmlNjcuHjRgHKz1NIwsuzsAfnJe17OAjuSng51rIiVgkuZTEI8LpY6PiPiAO1NkRI
 qq4uQZmZ9R/PG8XkrWOezk4e6vV8Pn9iT4wqkeDm3eP9vq8mC8jdGPHB+3Obc1/tgoZiAwqn6oi
 G55fJo+a6pFx3fF/XlNw4pYnh9EPlZM5bxbWxJJVbuKgIqNk3AZV41LHk0H08vPRb4ZFE5WzFKt
 kyh1mwLYCUb/4w+hHig==
X-Proofpoint-GUID: wUEoCm6JC5TPizb4gADks1OW_MjO2Fxd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX4hV4SFkx4lfB
 T+FS5Da0AEOgol9yvu4pfGxzsQ2cyj1Mw0A46c9r0h+cGgwV1RN4NqVy3yMTXioEnLcTHgfmdEy
 qV/kxGQdOMHi2XG0tG4zAHavSuHzjnA=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b231b97 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=uWSumr-rqZn6uDwCHqUA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

vp90-2-22-svc_1280x720_3 crashes the Gen1 firmware on QRB2210 RB1 and
on QCS6490 RB3 Gen2, after a resolution change that needs bigger DPBs.
The firmware keeps some DPBs over the change, as references for the
next frames, and iris doesn't destroy those. The new DPBs, however, get
the same indices as the old ones, and a DPB returned by the firmware is
looked up by its index. A new DPB coming back is then marked as an old
one being returned, while the old DPB is still in use, so the next
resolution change frees memory the firmware is still reading from.
When the old DPB itself comes back, iris treats it as a free DPB that
can be queued again, although it is too small for the new frames.

Look the DPBs up by their address, and free a returned DPB that is
smaller than the current DPB size instead of keeping it for reuse, as
the downstream driver does.

With this the svc_1280x720_3 decode no longer crashes the firmware on
either board: 6 of 6 runs complete on each, though the output still
doesn't match.

Fixes: 7c452ffda30c ("media: iris: Skip destroying internal buffer if not dequeued")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index ab52b602a282..7d034d71faed 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -461,8 +461,7 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 			if (!(iter->attr & BUF_ATTR_QUEUED))
 				continue;
 
-			found = (iter->index == output_tag &&
-				iter->data_offset == offset);
+			found = iter->device_addr == uncom_pkt->packet_buffer;
 
 			if (found) {
 				buf = iter;
@@ -485,6 +484,11 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 	if (!found)
 		goto error;
 
+	if (buf->type == BUF_DPB && buf->buffer_size < inst->buffers[BUF_DPB].size) {
+		iris_destroy_internal_buffer(inst, buf);
+		return;
+	}
+
 	buf->data_offset = offset;
 	buf->data_size = filled_len;
 

-- 
2.47.3


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594968;
	b=tM+On3pWPt8ifqeLyR0Uu6Ap2bDxS4xE/djLvKf0TtXl9ft0S3UFVQvK+7//3zA8TOJE
	 NjMHGTBTd4zs+7BnCg0VBWnhXno5TU7cKAYaaVXfOw8pcPR0fyGuxDZlVfiyTUsGVpVUU
	 lQ4Y8PQl2YRsxxN/mBqDyZqACiXke9sGCcguGJaAJ8x7GVmGsSAGDdFUfOzMYjG1UNXdH
	 Si4e6m62cxGEO/e3zmlrtapUVogByQrbNJz/q0O/C4tqZ/mBtv3Ff8KI8W5iSn/eBhruo
	 l3jZf1spsEUhax3iaRWT+PP4y4A0LTfCJwwdIP8jmKS7JFK3kfJB1As0wY8K5O8gjNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594968;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=;
	b=WFzzpk1Kx08ZzfUY5E6eiq7BoZZwYwtFkuIvcheUsKNkmtDCybxBejhSXgAFHhKHdvSQ
	 sbitiWz22NqTVtKRWW06CYTM3+N6lQZ/nn6bBOX9UuKSr12xdA8ppCQmJtQqE1eeljaqU
	 pP9GI2O8rmsunjyXXAQTpxJe5MBOTfE9jqkrb1VHP+VkveTN9Gni3320lj5h6HZC/ALBN
	 udhCaSkV+PmRffrTOZC8JPzuVSIT0FemJ0zNCsDzBUfTXtrMf909jnANGVbcbjGNA6Pno
	 +TjjoF8s1bSVeIC6dCS6+jyUKjPyEt3G9iVbyXenxFBYSQFsvhBZXXE9HB0rZvcVihQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFfCRsAJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="VLlQodA/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D20606A682
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7D20606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFfCRsAJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLlQodA/
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsR71523781
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=; b=HFfCRsAJWb63YwVs
	5+CVgKSFfqh6lEnWwG9wsWg1/F0BA4fmISCXw+ZQ8o2xAeQxmImAetaMs1+jcPIh
	si6V1jtehIIJ+fU//37xXlNe8mDlZrU3QmbF03mvw21Rq5eMjOES7dT94hRO0f7O
	KUcwhaJV++i7H3ZdK1OZU43yazz8dGIQ55ZNGQdrW4SwNU1PE+6PG8E1CHQL8MAn
	C3FmPKr8DwBK1hM5PNnSNvpFZMi35aLeFJ+vr6s2sxPdN4J83Mz1LR4d/gCn4xvN
	ug8u8YT3u19NXuJ5/foaOv39QCWZspVWB0lbp9RnXGY6ZLUFxw8fNg/VZlI5PzDS
	oYS4wg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hug9y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:06 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-934963b2bc0so401877985a.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594965; x=1798199765; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=;
        b=VLlQodA/f9pYFf0POb9S+PR2gnvRvQHB14weJslNdqUyLsOz+E48L6OqFHn75Bx9Ks
         oPLifXnBVAEk9CsMtws8/7PE/PKt9MkFgT1R6IETWwgC2Bbo+taCjT2Oki7FqcC2QCjC
         sJSATw7iZaBgKrwdOO+wCxtJWUAgZMKyTnhjuVZ2sMx5RT0maQgkW/JRFPkSVjFzr0Sm
         BIl5t1DqxbN/F2Bf9ShYVKpz0gjjD9WxrH1fRDGUXxFpYyZs0H0Q/ToWRwRpOSL/doRV
         ak7KJgqTDFA2n40cGnJhd7if/b64mzUqlj0/PUerRU2vu+eZkrBauI5qIN7iuO1SCeEa
         hgog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594965; x=1798199765;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=;
        b=wCIl+82yVuOF6tFq8XyyRxqVRN4LV65/jzyBg2+ZnL671gg6CLmQf1dkzIxk5vZx74
         uBzxV0jkWbx+oXUBM6L1OZCvzcVGKxQkOfug2wE1gKQ9xbqbobsf8QUxvLUFv+aA4ouO
         3jAwUJ9vOl8MHXA9INL3s0Z+FqsV7ctIioiG/VLWMYbvDvZmrXojE/9RCuHzhYbuvUKv
         euUwTOAwZRF1heGV/KQr5wh8E7MC7/ev4Ght3OzoLUAmHEk/E5Kad0pbsttbUIqDB2U7
         bxenW+0uF51wqJxV5ZSSamcgrxzPdohGVYgGGvAXGr+h5ZIvTQ+tbpfN1fjJW+5mDuxJ
         728Q==
X-Forwarded-Encrypted: i=1; AL+hErHq0Va56YkhKjAILOmErNhScDhHGq0kAK89oEn+SHamlCUj4q/6ulrnEzDAfL1BLVjSn5Ro2bE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7WFfzBfFmrMSN2vlTZo1RjfXzhmQfUPwYy8PViEURlNH8gcez
	SIP4Kg5pHU38AmjZdsVrATtyOWqnu6/veTgVwP0EJT2ZOmNf4iIMmenkJ191gYWfVfH5SdwK0Xw
	oT0ThMlCeCy2de5Ikc/+rP5r6IoIRKKoWJ6ogJFqHioKL7ZvZpQj8QdDUuJM=
X-Gm-Gg: AZFdTZfVFRi8N0+JKV46z8REcIgsTBLeIVGYUsEOmYhhBaaPWqNgc/GNWtJgbBbZRws
	8iANpCPY/nyyMR1G1A52RtSz7zF3FxJ5IP+kfpTymP3pSgI6BUNG/xPFmq1sh8KnH++lkf8Q25X
	WKOoBcZ++3RQfgiHZiHOSK0yWmxRBe6vOMJO792a67T9NSxMszMX7k1v38uEf39WuCZqm5sHQUC
	9fu9R2WpUk/aAzlUiRezt00hKQHA2mnjLqIVDAacx2AZIcjpdFNCTb/Y6l2dGn8WSki7QbhOyx3
	3eMXZetK2lvIUZca6qshi/UoPBPl9wc/DT6i6iXZ+i6K4PMXesTciaCeNXP0f1cJLYOVU3jP0oJ
	G817aUW+HQXfwzG6Vl2QIbaVQIUGWHjjhEgDtjyanNPylJDd2Kwpwz0Djswo7rNfu579A6KJrce
	PhGmy/3ySgslhLFrIIC9qNl4offAEx981Xug8Xwf/cKbxnMjt8aikQEt4UOuU7kwd6GZKQmpnm
X-Received: by 2002:a05:620a:4116:b0:93f:309a:ba5 with SMTP id af79cd13be357-94f126cba96mr1042130485a.47.1797594965347;
        Fri, 18 Dec 2026 03:56:05 -0800 (PST)
X-Received: by 2002:a05:620a:4116:b0:93f:309a:ba5 with SMTP id af79cd13be357-94f126cba96mr1042126785a.47.1797594964866;
        Fri, 18 Dec 2026 03:56:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:03 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:33 +0200
Subject: [PATCH v2 10/26] media: iris: send a single CONTINUE when resuming
 a Gen1 decoder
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
Message-Id: <20261218-iris-gen1-fixes-v2-10-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1560;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=07BnadAV6Y+IlYM5WeoCCwLQeyY0OLYIixOq9nTf5lo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR82msEA5PgeyoIFG+FdGUJ20IL2F1f1TzTMM
 GMKWhabavWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfNgAKCRCLPIo+Aiko
 1TUTB/9bdvLxizjpwAlJ9vOMGrFvmcnup92vK+aXLouZYG9AnVGPIyeX19dybMkfRsH2d+Bw2bd
 LJkwi9bdvRHWvZRJwY23C7Nr70jCALGbVo0RTFfgDHuItnUwlQUaQutgjUHuQvodbFdFU2797yO
 kO+1FAma1gj68WnXTYCtMhPOKvW/rd+X6BqoG250wSLZFHwxW1GdVqBE5RnWFeKRp9Kqxvl8Jg/
 4nwF1zyln591g5o8f9u/zbQDCEhQYsIgvzQJSoHWaFBjtk2p0JparnyCnrMeKmRRm/fR8fqS4gM
 yW3aiDVwmugIHPZ7bfqKi65QSsaxaYYG+j1NkqRLWDwrA0OZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251f56 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=zJuAT-UckmbXj4dmLa8A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: RGYrwomnWhAoGXybP7rZRXv0N-R7tZoL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX7lfCOhH1Ee8t
 raNiV03QRfkcdskAXxenGwzGHOn8tTBs+rkAmQdHz5VO3r1jQFVp++amXBEO5dV+S16KFPLS8jr
 lXRminCkVP6CvbusKcstJ5JP8xDX9rvycln6dW8iQb3FKdAIV3f902LW7D2kFYGYIhk5WsAeEe6
 MKvJpcF5w5TIWFtvmr4QJKDV3W22abVenIww3t/H6X2zZ2dM5QbVmTvVolv9DaAMGC4vgD/XeZV
 UTkku+h0NiUZklazOHS8s5FJ6sz2Oa6VfHoHsB+xOeqvKlSDG/N/fTxCj/XZzFJ1QCWKFrfH+lz
 t+T1C6LUTWPdRogwQcsE9WUH7K0tstcJ6nrJ7VLApP+yGtuUirVLuBiro1/5VBetvTbxH1EhOer
 fJL2Pk8woLeRZBhUxCbD60RKxhD3IHElga/2spCCes64cs8iW/p5Vw7URPZFBYQ6nqK/D2TZJ0x
 40pdjLWIYc3sgv3sCfw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX5g4A9PUn9hYZ
 GBw5moBnU+Kx/Nwh+PXFt7A4xQpc227c6L5yeiTfKOCr2zDDrnRWW2pmcMgtxBopQOGkwLR/soS
 7ybBjRf6D7ZWwFT3R6zEFLDy1IAmwL4=
X-Proofpoint-GUID: RGYrwomnWhAoGXybP7rZRXv0N-R7tZoL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

When a client acknowledges a resolution change with V4L2_DEC_CMD_START
instead of restarting the capture queue, as FFmpeg does when the new
format matches the old one, iris_vdec_start_cmd() resumes both the input
and the output side. Gen1 has no per-port resume, so each call sends
another SESSION_CONTINUE for the same pause, and the second one reaches
a session that is already decoding. The SC7280 firmware rejects it with
HFI_ERR_SESSION_INSUFFICIENT_RESOURCES.

A Gen1 session is paused and resumed as a whole, so send CONTINUE only
for the input side and make the capture-side resume a no-op.

Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 3b006c7d51c4..f26a68973eff 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -277,6 +277,9 @@ static int iris_hfi_gen1_session_continue(struct iris_inst *inst, u32 plane)
 {
 	struct hfi_session_pkt packet;
 
+	if (plane != V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE)
+		return 0;
+
 	iris_hfi_gen1_packet_session_cmd(inst, &packet, HFI_CMD_SESSION_CONTINUE);
 
 	return iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);

-- 
2.47.3


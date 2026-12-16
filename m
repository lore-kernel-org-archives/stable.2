Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462923;
	b=1uNZnZgvmvkaIZ/GclGcmhTHXEDQlbMybV4h6fcMZO5GyP7T23fPPsc+ORBXzKmvFov/
	 lfClICU60aVTodoIPlA2w+NUK70lxbfO57vbCxXvc4SaA5kxkHlb3X8MAmxuZ+y05A99B
	 speBhop+7CrtC8LL3JpYalNgSf8U/9BQgqyQ3cBaMcxvEofM0nyf9YnvPNAr5PdvEEiIj
	 k2h8u4EImdDp7ULxcPmBzXeD2TbxvFqtabHuHoFnM5vdFcqQPVll/ZnWzCuVB1uOTixkR
	 cUx5Y2AyZsXDm9t8JEw8QB/jdalttIVgWMS4cGflKV1Xr7d+ot+QhCmZ7MirbSicWKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CHQDUw/r8vec1PNFxaDBJOTSSv2ZaAYIxnQWSA/+ZTc=;
	b=DFG1jYCmawEVxEYiWTslyXFery/Rb2U1D1eybKrZMMbV05txJcZSUZApEpw1kAQ+u4WF
	 jgYuasSdsvkTD9i+ReXaYxT21slTjaUBM2ZqBV9UTbN59OtvGMzonJd+dmd2ih+jwSM0s
	 7JeqnJjfOCD2OlEypSEBHwb0B8OpEennrWUDZ72rNlz/VmzZf5nCGqkOT6kOBcHSeTUcN
	 fR7tPqaf5ijp7bvBL5Gq2kzsZPEBoMyKfwzYaI/llWBZeZcykGyYPqP1VWCz2bWsr5OWO
	 Y2J7JAsnchg6MRTBItm8xt7M550hC2hs7ojBd5BXl0ZC+cobWsKl4sWlAY24fhlhZUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jfo5Wcsj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nbu0TtwA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A76F606A6BB
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A76F606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jfo5Wcsj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nbu0TtwA
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6qlP3467624
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CHQDUw/r8vec1PNFxaDBJOTSSv2ZaAYIxnQWSA/+ZTc=; b=Jfo5WcsjZn2QRFBV
	L+L1YDmuuH5y6o8P8NHtzmWycOTxhZ8qv4E0WlcFrht85dABRPpAd33dPXkOBRF4
	Bpgn+YShIWXPalAhCkSmfmtky5yrbzy/riTbDPiPSIwFIcYDTi1pPcUsUfOpiD0N
	uJIcIi2+FiqaYPrpNO+2BO12aPptU4iqsg50HtzPs1wXRDWMyqiBZkKv0JibRVef
	0efOMwekIx1MLKMkpvVxTbNsTES4vROod5eGSAXKHLNdS2hxI6+5HahLIntRCFFd
	pyhMGlgAGEm+vs5x+JfO8tCjYSJ5NW3Tlh0MtddZ1OxAr0o5P53izzJ0/3bi3+QU
	dLE4vg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9ct649-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:21 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e09c4d687so36477485a.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462921; x=1798067721; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CHQDUw/r8vec1PNFxaDBJOTSSv2ZaAYIxnQWSA/+ZTc=;
        b=Nbu0TtwAy8BdB3WoR6FaUiq5vd01vwbwlLK9JhdXqmI7XJhDu5kbUkdYpxpS+vUXzW
         12aiwfU6zrgEkSsOthE319fJ5b/ceskrpbvizZMUvohkJZTNf4t1KulpHiYASCeXVNxf
         mNzj1SR13EkFrUXyPJOP4SkebgY4bxCFb9S5MLaad4qHa/4RY0y3jLpF1Ux0g/Ajl3kS
         /0H9956b3VAGzibrz7ma0Cfvldslcn5bgwaZyR2fWnKamHgSe9WmB8u46U7Hus6/60Uy
         OB3gjoHbgdC89UkLlsiGrORjoeY0FCCjmNuriPfJfZOULcENicP9FKjbgP+RgEigrect
         sFoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462921; x=1798067721;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CHQDUw/r8vec1PNFxaDBJOTSSv2ZaAYIxnQWSA/+ZTc=;
        b=qufcDVYihABmXTiKm+CozIwq/vc1m+ACrd94hbVzPBsd81qLQ02Wt759rTAwJlElF6
         wrw7bFRrrn2HgJH6F8zPFJ/fQ7fXn/7PLsqmwq+soavyqvWiwt2HgoU+yiPcaUG9r6OJ
         6SK5eppqtQNRrbr6lt0GlbQEdJwLdJZuMpWP3JAMissglxMv9G9EYaqpsP+gvBsEHtSK
         ny8pz+Is9RLec7xh+Gogtm7rpcfXESIoMDzaxk6oSKh2KAFdLaNQzQcHagFnaFhBGg/I
         duisLRWhJ79DtOlq2My09sTTgm3kYOp+F9xlXqcOZqXtoOpP7yTjsBNrGfAD/Oiw4v8a
         /Nzg==
X-Forwarded-Encrypted: i=1; AL+hErFioSMe2iJAK9fJ/guz0gog5EstIG8zE1GswS2a4oSRHv8lKTNr2dHVhonRGgbV444/WgvXkls=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhE0hCHPpfEX7gqLMYuPyy0TLAj00K6clX5JuIKOZHfwFthI82
	NjAjZCEV1nMElKZvvJ0pN7dMJSFTz9RkvrufiWMLM1eOblycGxOGacuji+aRY6Npm73JGVPb3+z
	q/7ARiT8X5yXJXqoDRBGWCdcZzq4IKrU1WvK4JprxgE5jikz/8+NIsQyOXVs=
X-Gm-Gg: AZFdTZcTz5Yp9B/yGDYr6Wrlfjm2d7ETFNPjEe3T9vb5YEN0/5g1+c+VHnU2O0hPSap
	3mioIL/GF942fIN6KZNsFiUVHK23lq0O5S1oZEZ9AJp+3gQceD+03Wr70H2OQ3EuFRg29/75Nf0
	b7jfKu4jR6YTvTmK3bY6m8hEHldsgt4ecX6dsY4XI05i1ehv7mXXFYJudZJb5KR8s5eMYNDZ6HP
	1EaSG74aisA4Dm11Pfp2kucJ4pOg4zdzGqGkYqZhZQ1lmLlmUsLvyQB6MW10tcJpfhIVcnafeW1
	hANmJD7G7Li+jNgiL/eGT65QXyXcq3lZuAZ2yiQBWq0GTQdfP6l2oGzqno6HMubntFzODBq9Tz4
	Iby2hBDTv4P14ZodPZGyqxJHbaSPeKEuuP4E7bJRTLHY+jro0+s3K7pkEFd5qFdwAu4yvbrcoSB
	CYvZ0Q5OZjlldSWqsW4uXRMUx0V1HOPkDraRyDOXQY96m8q6mSR5OGKphh5YNRDqhym/75DB6g
X-Received: by 2002:a05:620a:1a07:b0:94c:a370:37db with SMTP id af79cd13be357-94d80814deemr670427485a.58.1797462920781;
        Wed, 16 Dec 2026 15:15:20 -0800 (PST)
X-Received: by 2002:a05:620a:1a07:b0:94c:a370:37db with SMTP id af79cd13be357-94d80814deemr670420885a.58.1797462920200;
        Wed, 16 Dec 2026 15:15:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:18 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:39 +0200
Subject: [PATCH 08/27] media: iris: restart firmware that stops answering
 session commands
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
Message-Id: <20261217-iris-gen1-fixes-v1-8-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1716;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jlQ76FVCRJxMDNMggelVNr02tyjJywLdl20vZtZUm2Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtluLAjZDuaQK+PDGDHexqM4PGimCCc1r6A2
 V8DUP/P8DyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbZQAKCRCLPIo+Aiko
 1We9B/44Kf6GgP9Ps/RHeHy4L5GLo86vh76AqDIKx7cD5aL7zaBzSvxqZNqqGJ0K/FzAI/Qlqyd
 uJ+/SwVkIWY+6X68UyuONYvHTAnPthabrVso9l0D6iGq31EI/sJhMi4Q4Ee8Lzepc0HppIkgI1W
 +RwuQqjJmDZt9GK8/c1VkQW60odan27SDvfgQbqPrBdpWWhf8zt+LkB+U4Jo035zR7or3XWYioL
 K7tmMiZtplxjYN1uC5we4RScId4ZwmLuvPgIvRbmlPOWTtU/F1C9oTS9JCK8qp5iXiLIypR29Ge
 trDt/fgw078X9mSq1HLO0imP8gZKuUwtqMt4OAkLsHzqgz5v
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b231b89 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=3fZqE2x3T4Pa8zdMdPwA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX85GUfB6gbg8k
 AtKmvzvDgXianagD15/42FEzoUlsDRInEqUE5dwBz+S+ydOnJUOa0LMhQPgyCBOmEEhVKj/Wpzm
 UqZba9Hlc0zWfSPLnx6IMwo8NU4o2cE=
X-Proofpoint-ORIG-GUID: IW2OJdrV5gAD7xJek675uMkTSNqjUzlu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX0EwJDRuA3lB+
 CyQCfkGrarZulW4jLh1zG0s+uj5SGN2Uab31R3m3ML8OGsxKJh8L6gZM4KiEl4GuXE/k6SnJLSd
 xSn9mtEE8Cl4LI0uVC11YPPiZ9/fEI6EX7csJXiqSGEcsTo6lnH1l7jGL1PklqmV+Z+J9mNbuD4
 ikLKn6QtIzQaKFCmQRiqZg4c0R/cerU8Yg1jeZkKEW8VZrJnUd9YCCdZJ5rOKcbKBecUPagt1kr
 S0IKOglIWyJxcEiobZ5ZHx3n5dvy+LVEppWvJhkaY7LVQHt+LLISSkpd22K+kkZQmqQwOgRQ4RN
 /N4wmkkI5zQgxZ8O72nKJ5R9nS5s67b9BCp/fwi6kDKDdCbqUPnbu5+Xrr/fbqn6ubpnNoQDu7d
 FD///U9wOoBODMahYx7cAywhI6W8oX7U2Ft0zFn20ntqSVsrETUtpzIfdBLJRPneYeXHvEUb5l8
 PNa94mPtLxaL7Lp4kdA==
X-Proofpoint-GUID: IW2OJdrV5gAD7xJek675uMkTSNqjUzlu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160092

Some streams deadlock the firmware without it reporting anything. On
QCM2290, HEVC conformance vector TILES_A_Cisco_2 hangs the VPP block on
every frame; the firmware resets the block each time, and after the last
frame it sits idle and never answers another command. With the core
idle, the watchdog does not fire and no system error arrives. The driver
only fails the waiting session with -ETIMEDOUT, so every later session
open fails until the next reboot.

Treat a session command timeout like a system error and restart the
firmware through the existing recovery work.

Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_utils.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_utils.c b/drivers/media/platform/qcom/iris/iris_utils.c
index 1096cc4b01c3..595e934a2078 100644
--- a/drivers/media/platform/qcom/iris/iris_utils.c
+++ b/drivers/media/platform/qcom/iris/iris_utils.c
@@ -78,7 +78,14 @@ int iris_wait_for_session_response(struct iris_inst *inst, bool is_flush)
 	ret = wait_for_completion_timeout(done, msecs_to_jiffies(HW_RESPONSE_TIMEOUT_VALUE));
 	mutex_lock(&inst->lock);
 	if (!ret) {
+		struct iris_core *core = inst->core;
+
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
+		if (core->state == IRIS_CORE_INIT) {
+			dev_err(core->dev, "firmware not responding, restarting it\n");
+			core->state = IRIS_CORE_ERROR;
+			schedule_delayed_work(&core->sys_error_handler, msecs_to_jiffies(10));
+		}
 		return -ETIMEDOUT;
 	}
 

-- 
2.47.3


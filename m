Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922488;
	b=LvtiFlFvcipAYxOtKF8gTrNGhPXjFniLKdiklUQPj+Kz4gmTaQTxArYWu+2ZjQO7sQwd
	 xzJhIQLg/tdJ4V6j0+90sWV9d/ZCkMOcHI13m+XLmTCZh7uIYf5msCAsBOApJnI7DSBBS
	 GNAoDMFlUby5mtUnApLl3j6+yqdyNJlAA/KlAzMenhwtZtlnmtJ8DKj3F3hLs685C2/8B
	 f+Te/Ap7SRhTSs68v5VW5fmFCMWT4MmMuymXkjwYnFawRDezr3ly3AuvY8RmWCBSW8w33
	 onmURrCr0GoaM6NfqhDpqWHcTp9oPCXvelQ7YsNfQOJKZyrFo6dQyMQK4hkaM2zXmzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KYmmvp7dnEdGBbDAxce9xpQthLV2qMaHai2DL0BO0j0=;
	b=eAZbWNMNvIxUtEJUOWrHzJd2pZ6gQGowjc0whLHLE7iQo414qKzX5RGpYmN8HbqMlmzt
	 UEWbEsj21yZtCrdN2W8TIg5+1Cyzu4yS0xWLTrOgcCc/Xzd8V7sBpBhy2ARdzIIAgRf96
	 RY+Oz9oVd2j3BG1HPcAR+gnGMzvD2vT3fiHcpSh/YQmyyVmuQQaOn2AMF4jDvLmIKWRGu
	 i/F3EsBUVEFmUL4fY6irZefSn9Ljf5PV+FbKbjAgQmFRHDPnY3Wp6a40NtOUk3RRU3pcq
	 cdm7ctbjpbj5Yo5pOq945tBYDCrqyTqkC15fyki1rrQg4qVmI4xZOF1woKOTiE7bJrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oVK+dbyM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jPC5h350;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA48A606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA48A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oVK+dbyM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jPC5h350
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5Uw8t1144787
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:54:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KYmmvp7dnEdGBbDAxce9xpQthLV2qMaHai2DL0BO0j0=; b=oVK+dbyMQ1BczQms
	0OJguF/3HPztP/W46mAJJpGoB4kKmNSN/aGo9Z1pYf2F0ggmsthSeaT5E9ZxxdzF
	ztEhWwKNGCi5NpUW/B/5r5nTqP2408XdwUbZRRuPmG9q8GpdeOarpApTrgXmTmhL
	nH+TkXDiA0oCv58NZTYyCTyC59yKPx1jNxx6R3u7kyaby2fbFOku1II+klTFEg3l
	juOngRW+2QbF/H2NclIJm0zEmXgSbMfKFOJ6L8UC/ZLNFxXlM1PN7u2iVPacU63+
	Jfpjmm+T1XpujCdjmrfFwo7hBeZl/BY5C8DKCj5hYfLXerY2PiQOuo0V40OP37zB
	JBAh2A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnhjxj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:54:47 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9c4f48b8aso628352a91.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 22:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922487; x=1798527287; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KYmmvp7dnEdGBbDAxce9xpQthLV2qMaHai2DL0BO0j0=;
        b=jPC5h3505eIbP53coXtsXxsybVkcw2ihTz+j4uQWoEfPTjpAuHw69yH73F2Wec8302
         Epbq8mRPvO6la/7XYttiHqwUxy3WW2vkBA6vYCqWfwgkAhIXir6Nq4sC4zED+aLVBC2k
         zq+M5QXuM7vQK1Rfkin9WrI71W7ziyyK958qa1cx4GLE4cl1AhwmCXTz+6k7M+o58GvA
         1wTYTW9w+iO/5gjjQsDHkt2bSf5v8cU/pi9sidqSZ6YTVm4fP6ngG7Il525kJGLLcdhN
         QbdXYhAfg08MJjwu6SR5GJ0p/S0lGYQHbSDXmapyMBp4ihpZcaiNQAHN8lOhhgE/Tciw
         1zew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922487; x=1798527287;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KYmmvp7dnEdGBbDAxce9xpQthLV2qMaHai2DL0BO0j0=;
        b=1pqTWbe9rhV6vrh9BvcgiSvaEYM8hZFinSC/yrmYFHXG7e/RLH1PwLvZS1U/pVAHa8
         6IzjMy4pth4YM3+pRep87POERM0d024BvZlPXxvMiF68+VyvioMNybGq24Z5t1pog2cE
         MRPSq4VnRuzdQ8KSy7b+MUrNEAH9FGGBvVQErt/p2V2b0OYUhmZ+v1SwQiSBsGfrYuNW
         pbsLLgZpYlMQL4Gnd+QsE7V1TWTueRWau2egQhwzwNgjjC1ho4NXzZGeJvJpPqm3ql1V
         8iJ2qUDmx7Q5xJQNGUBcIfYdE3aYG/P5R3BKkAuWXQtJNeKhHMqHiUiU9VKx1ezYIra1
         //jA==
X-Forwarded-Encrypted: i=1; AL+hErFg0A4YZBEH45s0+FiRbk3D9eTu4UXt8x60hwYpod20R+74GIKMTRW2Jtdk5AiBFlzwCUr49FM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRaRfzlJ6rU1xLAOrihJI6B1navt4U6HaLZctFeG2JZKe39njj
	XJ4w7HL7QpKWHUNJMZldnK/tUQZB083nmbwKUYyOORsYhXpTP8vPI5+huGjJ7Lb9GHr3vAHvlS8
	z297/PSWYmGoU/FRNasDLZdpyjVmkARTO9BwbjwhVewB8NS3AaN4aq9ctO6E=
X-Gm-Gg: AZFdTZfTuKSxZqy+VOaSMdIB91JhFguaf7mc4ws4CO8JeOidHXxftVOquCGwAB0o9g1
	6ewc4Vrk2AO7gRP0EFL2KrAnPh3586l96PJ0NWB8JKNJ5BJHW2AVRADeXu1SsWEhVDUYYzLhly1
	Q9ZC3c7Fz6LAjgpfFQLjpXqrs7fBNOMsFfKrPdO4yS7qZd+IsM8hw8J0qLEg+Yf/bubuniSWXWU
	puNaCN9V24g5qyOCeFSMYYEwcqQlToBwzMKEek+oKk6dVieAKXw5MKwaWzhXm/VpucSqScQ4MSa
	n26hIHJZJdJoDOz/oWRnQn0rYKJMm0h3C5DuybvMhLqsfkNAAHgwDIOLSYuo9maapRoc0D7WD0g
	XRQlqSfMz3CNrSBgO25iR+7Kiggy5O+HXZD6Yfkcj+II0Y6z/0e3DUCF3CRdZBXtVk7TbC686WS
	Sm+sEJl5JyGpC+r4E=
X-Received: by 2002:a17:90b:2801:b0:3b0:9deb:d991 with SMTP id 98e67ed59e1d1-3bbbb7c373cmr1063320a91.35.1797922486623;
        Mon, 21 Dec 2026 22:54:46 -0800 (PST)
X-Received: by 2002:a17:90b:2801:b0:3b0:9deb:d991 with SMTP id 98e67ed59e1d1-3bbbb7c373cmr1063309a91.35.1797922486168;
        Mon, 21 Dec 2026 22:54:46 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm62320845ad.73.2026.12.21.22.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:54:45 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:24:20 +0530
Subject: [PATCH v2 2/5] media: iris: Fix leak of the formats in the
 iris_open error handling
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
Message-Id: <20261222-iris-core-open-error-fixes-v2-2-b07d9f17564c@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797922469; l=2050;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=p/pzLC0Sjt4yzyU9y9AyUnf1BBkP9+TPMCqkYZHiSMM=;
 b=gzEiNYtFgnK37HlPxOxOyDJ92aibY6BHXwtCpP2oEgpRMK3pwKbJRjsxJfwow1gPYa7nA/AA0
 KAjGbIsmtPhB4zrw7kVC48wYQecquOXR2tnEOy5Snartu0WZJ5ehK/k
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-ORIG-GUID: RUKjniWTZcgG9WZYkUB9eYHTfjzX4t_2
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a1eb7 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tFan6HMktA0eQjW-PiMA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX3JcP6IHVpr1l
 gL5jptwCgOfM0Lb/SqIpZA59TELIMtc7hAeaAqfz3Iaq5fXeXMMqhQYVQ+f/ybXveSdF1UQ+wUd
 iNiNFWpc8rW+LxMQnB7J2FJHQQswZlw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX3YWMqFSDo2O1
 x+c5omKYLy5FDv+ZtpF/PAml41FgBvRoPHxFIHEScnlX55Uy5okJXYa0vfguhavo8LgJox2ulcn
 3EIo2P/pj3c9kpMTBzF07505Zzd9K9hKgHoqkX4O4X24uzkcS4cUXfbl5W7M6cOVo7PnvbXQ/aL
 8mNignYyBkosrW8ZSExC1Sg44T/S7EuoldkbWeFU9kWkUPLb9UbgMWOYRAeqhdNUOUt2oYwETic
 Wz7MFFWyPg/xwD5WI/ih4ag1AdchUNKt/XDob1hlrQSxbfCw1NM5ecCzbWOBsJuiF4hWFd4bJCz
 eAOpOiv2CpQwb21XlUQPDj8/Ras2R8+nA3KxMBbIASUIOB7hBnr0zDrHePTD63250OkME/fGGSb
 sdbGwDZIdPUqD+I+NgsoW/0YgWOtDCManqZSCl+REcfSxyvp+2CwF7vKmHM/HCmzDtlf2OnpJo2
 XARIDzBrNNHH83t19Ug==
X-Proofpoint-GUID: RUKjniWTZcgG9WZYkUB9eYHTfjzX4t_2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220017

If the instance init fails after the formats were allocated, open does
not free them.

Free the formats on the error path. As open now frees them, drop the
free from the encoder instance init so they are freed only once.

Cc: stable@vger.kernel.org
Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_venc.c | 5 +----
 drivers/media/platform/qcom/iris/iris_vidc.c | 6 ++++--
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
index 2f2c56bf9122c..0be34d63ea022 100644
--- a/drivers/media/platform/qcom/iris/iris_venc.c
+++ b/drivers/media/platform/qcom/iris/iris_venc.c
@@ -22,11 +22,8 @@ int iris_venc_inst_init(struct iris_inst *inst)
 
 	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
 	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
-	if (!inst->fmt_src || !inst->fmt_dst) {
-		kfree(inst->fmt_src);
-		kfree(inst->fmt_dst);
+	if (!inst->fmt_src || !inst->fmt_dst)
 		return -ENOMEM;
-	}
 
 	f = inst->fmt_dst;
 	f->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index 0101983c45055..c4a311bb522fa 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -220,7 +220,7 @@ int iris_open(struct file *filp)
 	else if (inst->domain == ENCODER)
 		ret = iris_venc_inst_init(inst);
 	if (ret)
-		goto fail_m2m_ctx_release;
+		goto fail_free_fmt;
 
 	iris_add_session(inst);
 
@@ -228,7 +228,9 @@ int iris_open(struct file *filp)
 
 	return 0;
 
-fail_m2m_ctx_release:
+fail_free_fmt:
+	kfree(inst->fmt_src);
+	kfree(inst->fmt_dst);
 	v4l2_m2m_ctx_release(inst->m2m_ctx);
 fail_m2m_release:
 	v4l2_m2m_release(inst->m2m_dev);

-- 
2.34.1


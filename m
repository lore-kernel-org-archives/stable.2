Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462930;
	b=fcCW+VZMsiJqfwklhZvKlSkkneLkNqfVBE/VKN5HyE6xYc+y5C0ysBCAVq8JYjRJQoyM
	 6n5uzq3w1ajlE6d2s6VTMH9CHWBWH8rFfLaw1X822LP3pLahR90MMAbmqByHFKcl71kMb
	 RnKO33bgwhMICWzzbQULD/EsUzi4AqtlMA5hnLqcKLkZ6pbwAmgZ0FrcwXj31XAH7JeFv
	 GlIG4uJGglNQPRjeDQrqDHbpY1ZMXieofT0RU4MSY7fdVL6dn0vYzTS5cjeh1iFl59qqs
	 Y3Gv2IgAkhbGw0M3NhdwQZ+GoTSGANDBHqmX02ZCk+Du/IJhgY8Kj4iKEtCHSiR0xSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462930;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vGkwIRhGOOi+hiBaIMRTB8OTRJsiyRPzZpBC3irDEeI=;
	b=iovnIpQ/zrdpgEynwu5YcVsTVAo56+quxzjVD+DavYeU6MbhA4ILd2gY6qY5AMizSoS2
	 ImC+dI9wtBIu5Vfsq0IbmXe5e9Mmkr7M+uRbUNmBeqwXrDIfguU8bvsCYHQv95ZfGx+Cu
	 LS7++eeTqndh/zkPGw1beyslB5IcrTGSNmgBnVqziPclAfkZWPV8N+K3WB/U8bRg4SKLH
	 0HsBHuwPOfekGFpIdt0hf/GGSkrAGW2AMcgSiq6AMS4PWvtRx6b3I0E61fetlkVR2w8VV
	 YZD89rgmd3xf7sJAAGf5yBUbFLC6bt3h08cRLIAeCvqU1pD82q2bmttAcxLcCAieZUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S2BcIFLa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BYwYFt3j;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C89606A6AC
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C89606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S2BcIFLa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BYwYFt3j
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6uRX3167121
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vGkwIRhGOOi+hiBaIMRTB8OTRJsiyRPzZpBC3irDEeI=; b=S2BcIFLa4cIe1rR+
	4gx+HQooH8drg6Mc8wd35gdr9u0baHoYQ6LphN+BYvTJ9pQUTNhLtXy0zUxsncOI
	lrRNTJyc7kn4xZyFgDOCLnZXYcVzS8LJQqfe58qOeh+BC4LYhlSNVW/FLum1u6HK
	CFq7QOLOW0qpVtR6356VtpWyY8jFlv+DIFONHwekvCkDtMwQWf9YDgU9U6YH91Vo
	N2rc7DTqQ/6EYPUchZ78BJp4LRbttKxTWvFVRykAbtrkWBeA+7w1/5EpWg7JSxXp
	pLgrnE/6qq8eA4gG/0ZIORdFH39P09H3Rj5uV7xjCTIlNb97/WwpwYaOqkgF3ItE
	ht+QOg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0t1y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:29 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9308eafb465so48379085a.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462928; x=1798067728; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vGkwIRhGOOi+hiBaIMRTB8OTRJsiyRPzZpBC3irDEeI=;
        b=BYwYFt3jpak365Il+XHPqCA0F/zbHyo1QyljlUNtbVYjRuEDVW9wEHscGEvoy2Tzg2
         pipwHFLNkp+fI4GDquTqPRYZ1suhFOkZJNJPo/xNnB/B7unC5XS1kbtFTdxVKUxTnUpS
         blYEjc6WRyOiDd5UuAY7UI3nSjPxfcI1w0miNVX/ZdALJTTv2RwzRmETvR4wb2HKiOcH
         Nv1Ktv5YVer7I4xfEyhIPCQ6pCfWshYAzlKCgObMyUMvlkck+4HSFUvCoROYHdKiROz5
         UWOKCSCBdySj50jSQ3F5VGiU7J8sCww/e7H6GZNsOBhsZqv3Azz7vf+J9PP/91ijo7Ep
         79LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462928; x=1798067728;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGkwIRhGOOi+hiBaIMRTB8OTRJsiyRPzZpBC3irDEeI=;
        b=YMALl/AQ0K5Qyg91sxEOdMYPckMbKJsmcdX8SDE7uyrXSxsdd7sRL6pH3Ge7ZhaoYo
         jmZvULizWO3sKgCfxRX7IPgYqU768punI3A0G+LckQGKvwJEHAGevXERjkbKg7XpDGFm
         C6fc//YAtyG+45Xk4MXWjJFU5S1HaxKIx6fM7vQVW2eLHTIuedjo0GAr0IqS1nZmp60K
         N9oglE9AqsN5TxC85gzoNK10CgVmd/WbDxHHRdzokNHeYpWshRdMgzk5J6AjSsmWcMxE
         2GItVqUbuDA7egS/xQdHBi6klOIxUr6XTIEzjPYc7N8w6Cb2lAlVMXm07SwpsTHaPFaO
         2nzg==
X-Forwarded-Encrypted: i=1; AL+hErEGUjZATQVF9/B5cj/M4Ktu/khOnu4KJm4abgWEGdQgG/Y8ohNNgxk03e9zlHe4FrdZl7gJ41M=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1MS5r894C6UrHG1aqJcKIuru+dpAGn2MFQlMCWB4X6FblPzps
	k58c0bhK0EgOVW9JjtQNtZ0V9J4pNKrIVJWKyaDiCioc2LE350GThy/fGSuqpfI8kB80ZyfsOMy
	7aR94igXtBaOOsEiDImuWeETRvCfMrsTgYDAjsD+KL/lTFwM3nq4uky4713U=
X-Gm-Gg: AZFdTZcm4nPW0z8BBdeDh3UH8aLaQr+T077b49LAcVolvrSdzLPdLaFeqCUgmdKFD+Y
	lETbdGcSp+KOLuU4QxPBm+ArovMxVqP43+K3LVrW0o2JM2rsBa2O7HGAFsYyfXAbtJY0SJznz5Q
	TCAl8jelgKC0KT08vB5dPFLFhbrp3m2ZkaGN3+DZcNLRoV/3umcR2oUGePUT+lQkUhOblAetsu8
	+zc62Jm1+KAKgmIJaNBaNibcpGxzof/tO5HwZfHtqqWzg5Wq2BmIqtk/ytIXqzr/mt6GUmbkVZc
	WcWMgTY+unbY0iH/D14jqjdCSiZAf94+8ii4LDAMFGA0e0dug6nkqfptOkj+oqOwgwNFtqfuQVu
	ejJU2O76Jq/xPRq2uphyNp3mJq3Ha5/a4omr+9L7QGfwMOdb4mUUUCmAQfo9wQZIQUUrAHs/n0H
	pplJvjhF+lNg45GHYhzham1aeIFOy/Jkv9cUT5h38GDB7bAIEfK2EguZ8Dap187NK0W1wObpNr
X-Received: by 2002:a05:620a:f14:b0:93e:dc30:6acc with SMTP id af79cd13be357-94d7c8acf6bmr737832585a.11.1797462927667;
        Wed, 16 Dec 2026 15:15:27 -0800 (PST)
X-Received: by 2002:a05:620a:f14:b0:93e:dc30:6acc with SMTP id af79cd13be357-94d7c8acf6bmr737824785a.11.1797462926947;
        Wed, 16 Dec 2026 15:15:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:24 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:42 +0200
Subject: [PATCH 11/27] media: iris: requeue the DPBs when
 V4L2_DEC_CMD_START ends a resolution change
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
Message-Id: <20261217-iris-gen1-fixes-v1-11-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4809;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8M2WM2K+JOWV5JIhKxUsxhcSdSfdiXSe0XdG+KA37So=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxto/M7R5WwnTTgriZg6pm4Ai7m3NkuHhddjn
 FmHOg4LZ/eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbaAAKCRCLPIo+Aiko
 1bcfB/9Iyh6LC8jf28493fLAnZJ9izY5kvyR+WI9ZkN1TnfSZxOiwM8u2vsp1F2nILcsab+NbLG
 BQamtMokXgZne///g3FaAoW8deDNHc9tJumEflO99UCPyUX5MwALvBEMCOnZ3ufF0zlzVPkjfML
 PxpTDFrH2TT57T2TjbUy9RpL2alsjNts/4fUV4mrEfMP60jO0iNJLfLcFJY5oY55mJVuz2W1F3v
 Ck8dMqTzVuRyfQpcRojhZ1vz+z7i5DH9Z9QIPsoLbXhnMx3b6vrzkxMfWFYaGiLspDGWNmdzE31
 3EL0A/7EWoENfaRNW/zp1moqZrtOJ0XZGQX1f75IosmWqhC8
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: mOsD-OgIhEgs92_7W0NO-vJ6bmx2mi7q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX/o433jomfhp3
 Q8MtL9QSJ791d/xPnuQ3nt1PFzWr80NKqsRA5hSaah+tAJjpQWsoRJ7QIBMrKmd4ixzOHmEynz6
 L8ypNQACjdrCN1ZVMEzvJfILMk4qz/ig3/d7UhUZ7vkJe8rxBu0pB0wXPJ+cg1cMRbzHkMfHTnr
 ng5L2XPz+hgs2CcZS7EHdejZBgd5FWTRDSusiJ3YAgufa+1o/7S/mEvrer+c4F+gqIoEnblYtxk
 mYqCRhkQ0QJb+U8/iE9iDEH28DJyDc+ry4tMnQ7j5Ap91Rd8abjSnU5xek/e72WCnweVXGeJVP1
 ytwXBSQsai752Qw0LJgJluATqQDR4mm2pWq80o5lg4kj9BbEsJlBv2Pgm7ejSXH9MwChI6ajR7N
 iY1FzG8LciYPLZIo6n5QjDM6E0TZSH3d2dmYE8r0AVpEPAuDhmydXewQseC27uEsIlDXswdtn+s
 /SMWJSXEIPY9YYg9cTA==
X-Proofpoint-GUID: mOsD-OgIhEgs92_7W0NO-vJ6bmx2mi7q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXxlE8WO8rTKXP
 ivwGaMgcfL4IxKcmhZv1sda9o7CVLoFleHC6IniN7BgRZRQbidWsT96hMTuBfOb+ComizEVGzP0
 iQdRIRXXpIH63M1NQW/EQJMUPNc0OII=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b231b91 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=rF_nJRW2i7NFwpTgbykA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

On a resolution change the Gen1 decoder flushes its output port, and the
firmware hands back every DPB it holds. A client that restarts the capture
queue gets new DPBs queued by iris_vdec_streamon_output(), but a client
that only issues V4L2_DEC_CMD_START, as FFmpeg does when the format did
not change, resumes the session with no DPBs at all. On QCM2290 the
firmware decodes a frame or two, then stops answering, and the flush sent
when the client gives up crashes it. Every VP9 resize vector in fluster
ends like that with FFmpeg.

Queue the DPBs the flush returned before resuming. The flush may still be
in flight when the client sends the command, and DPBs returned after the
requeue would be lost again, so wait for it first. The flush is sent from
the event handler without re-arming flush_completion, unlike the other
flush paths, so do that too; otherwise the wait could return on a stale
completion.

Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c          | 17 +++++++++++++++++
 drivers/media/platform/qcom/iris/iris_buffer.h          |  1 +
 .../media/platform/qcom/iris/iris_hfi_gen1_response.c   |  1 +
 drivers/media/platform/qcom/iris/iris_vdec.c            | 10 ++++++++++
 4 files changed, 29 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index eb8de60c1177..310a0cb89608 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -618,6 +618,23 @@ int iris_queue_internal_deferred_buffers(struct iris_inst *inst, enum iris_buffe
 	return ret;
 }
 
+int iris_queue_dequeued_internal_buffers(struct iris_inst *inst, enum iris_buffer_type buffer_type)
+{
+	struct iris_buffer *buffer;
+	int ret;
+
+	list_for_each_entry(buffer, &inst->buffers[buffer_type].list, list) {
+		if (buffer->attr & (BUF_ATTR_PENDING_RELEASE | BUF_ATTR_QUEUED))
+			continue;
+
+		ret = iris_queue_buffer(inst, buffer);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 int iris_queue_internal_buffers(struct iris_inst *inst, u32 plane)
 {
 	struct iris_buffer *buffer, *next;
diff --git a/drivers/media/platform/qcom/iris/iris_buffer.h b/drivers/media/platform/qcom/iris/iris_buffer.h
index ab8e5d953101..a2e90cd05dfe 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.h
+++ b/drivers/media/platform/qcom/iris/iris_buffer.h
@@ -112,6 +112,7 @@ void iris_get_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_create_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_queue_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_queue_internal_deferred_buffers(struct iris_inst *inst, enum iris_buffer_type buffer_type);
+int iris_queue_dequeued_internal_buffers(struct iris_inst *inst, enum iris_buffer_type buffer_type);
 void iris_destroy_internal_buffer(struct iris_inst *inst, struct iris_buffer *buffer);
 int iris_destroy_all_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_destroy_dequeued_internal_buffers(struct iris_inst *inst, u32 plane);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index ed1b818adfea..95b0a2bd5078 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -204,6 +204,7 @@ static void iris_hfi_gen1_event_seq_changed(struct iris_inst *inst,
 	iris_hfi_gen1_read_changed_params(inst, pkt);
 
 	if (inst->state != IRIS_INST_ERROR && !(inst->sub_state & IRIS_INST_SUB_FIRST_IPSC)) {
+		reinit_completion(&inst->flush_completion);
 
 		flush_pkt.shdr.hdr.size = sizeof(struct hfi_session_flush_pkt);
 		flush_pkt.shdr.hdr.pkt_type = HFI_CMD_SESSION_FLUSH;
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index a71724344142..8df7380ae115 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -510,6 +510,16 @@ int iris_vdec_start_cmd(struct iris_inst *inst)
 		vb2_clear_last_buffer_dequeued(dst_vq);
 		clear_sub_state = IRIS_INST_SUB_DRC | IRIS_INST_SUB_DRC_LAST;
 
+		if (inst->flush_responses_pending) {
+			ret = iris_wait_for_session_response(inst, true);
+			if (ret)
+				return ret;
+		}
+
+		ret = iris_queue_dequeued_internal_buffers(inst, BUF_DPB);
+		if (ret)
+			return ret;
+
 		if (inst->sub_state & IRIS_INST_SUB_INPUT_PAUSE) {
 			ret = hfi_ops->session_resume_drc(inst,
 							  V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE);

-- 
2.47.3


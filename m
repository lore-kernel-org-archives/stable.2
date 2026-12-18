Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594953;
	b=uVrddnus6vQdFyQqztH5OEfjQyzs++Uo1ABeG0BrOQIadD5Grla2E/H5PPHD7DGJ8FgX
	 Fh0GgksZbX7+/HVny3xUUm7kLqhRKch9N4qwEBh7VsahLnO6HiJTRJSWtFBaPu4oPj4Uf
	 CH2TJsoSESo7lemdYVERRpv5rjf8e0TNi5JvOUD35Yqr1JuPiXUQYZoQmtXx5Nl9TvKvV
	 RjQA9aqsuuKW0ZA0URlvOxmqPQasdV+e54pGUKyEaly7OOpRHMHzrAN9FjS79swPLwPGV
	 rTcTFAQQiPrSSzzDfK7YMH5eJnJC1Y5YYGYbY5g2Urb4bVAANCODCRVBeCmlERfHB4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594953;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JWmhdtGVUKRXNKllSOg+EfBfsNiecELDIrdRa39Hw5Y=;
	b=b0u3YtfRujw4BlRiMH3mnrpTyBQ0WyXriXnKbKJzzfEAg5hCTS5rrtecsq6D7oMbH3Vi
	 FlhOfyivsn53ZwjFW4oaKaJd6Z9BvzftdcnCXLtjq7cYT8/cfVIF9O79RXofeVUZpUUH0
	 A1Agc8DT/VlufPHJnlwa+1qsFwr5ILJ72jK4NxDHEVdhMJ7pk/h+0lI5v8Ee4Wb5Ik2iC
	 YtVt1M0WE0YDlvMwW3cH58tHz2w/TxRP8hfBIl/H/7tED9k4Qzy0HPQj+FRGpVOBbp3Xb
	 9kAn4cSX0HdN4nwFsSi4votPYywV+4Pg5+Yb3wSSCl7JdOBzKfHUNpzi0lVAoeLXCpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BUNW3H3b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KzG8D1O5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9058606A334
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9058606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BUNW3H3b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KzG8D1O5
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsR21523781
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:55:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JWmhdtGVUKRXNKllSOg+EfBfsNiecELDIrdRa39Hw5Y=; b=BUNW3H3bp/Jt4o+X
	BgY3iikA9+faY8pB7cBs23pr7hwovvsGjILFbl664jNuxQt2dqenwtmIpujII9Fo
	m+jFfA2/3ilfATBRavT5vQA9DJMub8EyVx28ttooSFNM1hoGLi8nF8OCMydeFItV
	ih0LI8vQc0SA3HwboDBZ3VtqhzaIbZXzwV0aGIAEjIV6zo1liBy6OHPM/qrYa9YR
	Qbiqo5mgmAfeNfzQqASdg2D62Gu6QT7TB8PLyqTflXjkOKL7L3TVDnrwLErFvJKy
	YNq0zUfFhgu2rzJQj44qUC1JR/XYDz4s7oWnMBKUno6yGVUgwUfbyNJJVzBjIBD+
	EopxGQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hug88-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:55:51 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-947a607ec40so199929785a.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594951; x=1798199751; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JWmhdtGVUKRXNKllSOg+EfBfsNiecELDIrdRa39Hw5Y=;
        b=KzG8D1O5FM9Tmuol2CmnWmcHzVPZCEg4yr3EgIxBEQ0ujjygSTXk7b34IIZ0U4gw5r
         sM3cgUg/hBOrsM8uYUVhPyN6RJ0CFdlsbHq5xcSxNX1MMpNhq67Z/tW1AibKMlxrs+zK
         d/GMahsDsFD4Jm31juM6DhRb6wYcCZF44Jh3xKuI4R1sZ2G0EAwI6WREQxURD32smaOc
         7iSjTen6GQHqOFtvcCYKWL9OgTuEraU3OtL01EcqCrhhWPH9XAYn+2W3C5uIVgnkvuPT
         vxIqZgDLOdvbQWyI5H3e6JEFBhv+Z6+boDcj4yPjWBECbRyvExF5bWEhm0WwKucuTP5/
         5k1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594951; x=1798199751;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JWmhdtGVUKRXNKllSOg+EfBfsNiecELDIrdRa39Hw5Y=;
        b=uorJaIzkvUW6vx/TZhwuPeiAjJc1o8SZjHvo+sgjUw3w2MBnYGQtYiG8+7VkZIMPFI
         20spBP+d9/d4FX2FBT9gxKU9m6EvN316zBPG1v8F8W5R/NVOmXSC5B7Ifh9j90Up57eE
         XHv/dWXvT5FwqGEkA9+A8cTJM/knMaJO81lO9zmJNESLQ+K63BrZ/jnsWlV6xQ2S9Y4Z
         AVJLev6OmTRG4AcWoUD7S1mIMsEGj6vbBENB4Aj3XVhcUoQc+iaRC0rX957O/k9UUHiN
         TcfGqoSrzWi61lil5iQOS1jNMCPb62UorzuISl9WxOt7fJuWqiq3wHRU7deEQBC4xzPd
         +Clw==
X-Forwarded-Encrypted: i=1; AL+hErFa5ts10IodoXifL+vOl5AaMwMW5lFrkzbGfXpSLCvbKa7NNud+4UqZWAFxlKzp4OBMP05GA0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyKowoOws3CQIpKnw6sn6uFhSPbimwJaZZhBY6LVpfPDZ/N5TF
	vCHFbW2b9mZpzWlBM1iLBbSQa5vC/q0/ssRpho1yTgYXTLSLTmy4eZyQMvFbRp+wGIpmyj02+Jk
	BVGDa6Qr1qXUW+NlZOWug//f8OMQXtLeV7/NM6XnInrnirdgU0g4UQcH50DI=
X-Gm-Gg: AZFdTZevS6qv8Ty0vxy8ve/VUdqBM4SP0/Mp4kCqUTXiITEWRh8PJmsM/a/kyB0vvI+
	JzhZBldqUP1BGTjjPdOiJB0ocWuc34njNZgzT/DvxKGx3DiFKS5DaLF0iUtr3SqiTnYRLCzxUW2
	Xt3S3sH9RvNgifulh20EAgZwIyKbZbOxhBnaL0YF/Jbr5osC6KLMqaBDqv8LZsvQlw3dxeCpGk0
	udfJVmmJ045vtiHPLjydqdm9TcARdVakT0bULWJC6peCmTFCY81rweHSlI1GiwhjgyFy+ClSgPP
	rhSaRBSc56V9czGaLcX5z7VWK+4BahSQfJnzr/f1jsRAUVrZTQcZKPSp058VKYypRPAoFDrpcGB
	zk88QF1yDHXXEWQUl1+PsW9GYapiKPYdBKqpo6k2+yOOKlOddVoDtoFb4aSvEFvO1QyCrB3dS/c
	NMVbH1ig08Ah/HRLpG/PmBt9RJLLKyYxThPGJoseKSAUxDXpoYsIIuihhrwYuNIifexpt/91X0
X-Received: by 2002:a05:620a:178c:b0:94c:91de:9070 with SMTP id af79cd13be357-94f11c0f812mr983412285a.43.1797594950789;
        Fri, 18 Dec 2026 03:55:50 -0800 (PST)
X-Received: by 2002:a05:620a:178c:b0:94c:91de:9070 with SMTP id af79cd13be357-94f11c0f812mr983407685a.43.1797594950079;
        Fri, 18 Dec 2026 03:55:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.55.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:55:48 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:26 +0200
Subject: [PATCH v2 03/26] media: iris: keep returned Gen2 DPBs until the
 next keyframe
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
Message-Id: <20261218-iris-gen1-fixes-v2-3-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7923;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5QIXiJ8KiWo6bCZythi8FY1FXqh5Z7FTJ32neV3dbsE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR8yZlw4VRuz7CfiynmcA8SOWyncLQVZXBd68
 fST/384m/uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfMgAKCRCLPIo+Aiko
 1a3UB/wP15isWEaxbtjKzQfMW022Jz1H38mTlUoih9fW4iiAZyuaOKowdTBvdpb+RPcuURLUFRw
 K8KEiqVQPY6ly5c+VH39PNwT6RHHVu/7YRk63DVQyPi/a7HyvgD85cEq9jhpZXHFxsCVPF9iPmZ
 4S25zH3yUTnVwyeFlQGnNsRzCS11e66lIuvIhK0pyKwSBgd4/itSv0UoZkV6jUeaf8cSJ16bx1O
 cuSmH+JzixVj1iyqFJQncHEnjAksedBOKHRnsI2uV1kO0mNKLiY50fp8+LPcbU/yi6oMss3Q0XY
 NIbmgeq9sD4aCdzx13pvLZR6RIVju9FMF4iEqBsun9Lyvo2w
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251f48 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=l5DN6RYPu7bbL0RtANIA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: HWVFg8L4iB78NKSJhLUoFtSFoW7PTlmT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXyVeXI6tZc8YO
 DfXMx0oOn63x9LBUZFgcvfmKNvYG7UubFtOpX29Oi37eZ21V02n3U4wy72rIVmTwDuCSK5J3i77
 gp6mwpSZ3pGsJbBimihB0IloiRnXXMbdPdpC2+t2kasbvo7tig3UWZUYn7yt40oKqqhWNl+bE20
 HTMOu4x94mQwWDHL01vUoJjVu8UPnNJlgdgVZTNSQZzwAgEVLMPAH7LKcqk7uOOxqfPjSms1tQh
 e5mkFyvtxQHLYcPhMLtEibrOI1GJVGUGKtwMOkZVBWgtunqWLLC/35EyQZo6lYo94k18dNoRjQ5
 XiWuL10Ncs/tN5OO79hqN7zBApI4bWofaRVOl3WqkTgsS4JviIcKJ4wizDnuCaW0s4AxVvJxJ4I
 NXvBEhrknCx79A+Er5yr+PmJzxNT8qDNZhCOAbkkPxR6oH3gWp0Hre9X78fvARImxfqSJ0hBfhu
 RBwOQ5VN09kIT6d9Qlw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX1beuDTM4pDPh
 CDF/GxgkuKteaeHJ6XbTJeYUYTHl3RbFrl17BMCDj2KUCPxaOre/Ay7h8wW8Avt7ZYYTrhP0C5G
 l3zplsIo4UXgIePfA3ePs9cyBASwS30=
X-Proofpoint-GUID: HWVFg8L4iB78NKSJhLUoFtSFoW7PTlmT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

When the raw port of a Gen2 decoder is stopped for a resolution change,
the firmware returns all DPBs and the driver frees and unmaps them right
away. The firmware has not finished with them though: a VP9 frame after
a resize may predict from the references at the old resolution, so the
firmware reads the old DPBs after the new ones are queued. On Agatti
this hits an SMMU fault, the firmware watchdog fires, and the following
sessions fail with it. Every vp90-2-14-resize vector triggers it.

DPBs the driver asked to release come back with RELEASE_DONE set and can
go at once. The firmware gives no such signal for the others: it rejects
a release request for a buffer it has already returned. Park them on a
per-instance list instead, and free them once the firmware has decoded a
frame that resets all references (an IDR, CRA or BLA picture, which is
also how it reports a VP9 keyframe), once the bitstream port has been
stopped, or after the firmware has closed the session. Cap the list, so
that a client restarting the capture queue over and over can't grow it
without bound.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c      | 21 +++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_buffer.h      |  2 ++
 .../platform/qcom/iris/iris_hfi_gen2_command.c      |  8 +++++++-
 .../platform/qcom/iris/iris_hfi_gen2_response.c     | 10 ++++++++++
 drivers/media/platform/qcom/iris/iris_instance.h    |  2 ++
 drivers/media/platform/qcom/iris/iris_vidc.c        |  1 +
 6 files changed, 43 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index eb8de60c1177..3587626f97ae 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -11,6 +11,8 @@
 #include "iris_power.h"
 #include "iris_vpu_buffer.h"
 
+#define IRIS_MAX_RETIRED_DPBS		(2 * VIDEO_MAX_FRAME)
+
 #define PIXELS_4K 4096
 #define MAX_WIDTH 4096
 #define MAX_HEIGHT 2304
@@ -658,6 +660,23 @@ void iris_destroy_internal_buffer(struct iris_inst *inst, struct iris_buffer *bu
 	kfree(buffer);
 }
 
+void iris_retire_dpb(struct iris_inst *inst, struct iris_buffer *buffer)
+{
+	list_move_tail(&buffer->list, &inst->retired_dpbs);
+
+	if (list_count_nodes(&inst->retired_dpbs) > IRIS_MAX_RETIRED_DPBS)
+		iris_destroy_internal_buffer(inst, list_first_entry(&inst->retired_dpbs,
+								    struct iris_buffer, list));
+}
+
+void iris_free_retired_dpbs(struct iris_inst *inst)
+{
+	struct iris_buffer *buf, *next;
+
+	list_for_each_entry_safe(buf, next, &inst->retired_dpbs, list)
+		iris_destroy_internal_buffer(inst, buf);
+}
+
 static int iris_destroy_internal_buffers(struct iris_inst *inst, u32 plane, bool force)
 {
 	struct iris_buffer *buf, *next;
@@ -690,6 +709,8 @@ static int iris_destroy_internal_buffers(struct iris_inst *inst, u32 plane, bool
 
 		list_for_each_entry_safe(buf, next, &buffers->list, list)
 			iris_destroy_internal_buffer(inst, buf);
+
+		iris_free_retired_dpbs(inst);
 	}
 
 	return 0;
diff --git a/drivers/media/platform/qcom/iris/iris_buffer.h b/drivers/media/platform/qcom/iris/iris_buffer.h
index ab8e5d953101..47bc8cf225f2 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.h
+++ b/drivers/media/platform/qcom/iris/iris_buffer.h
@@ -113,6 +113,8 @@ int iris_create_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_queue_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_queue_internal_deferred_buffers(struct iris_inst *inst, enum iris_buffer_type buffer_type);
 void iris_destroy_internal_buffer(struct iris_inst *inst, struct iris_buffer *buffer);
+void iris_retire_dpb(struct iris_inst *inst, struct iris_buffer *buffer);
+void iris_free_retired_dpbs(struct iris_inst *inst);
 int iris_destroy_all_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_destroy_dequeued_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_alloc_and_queue_persist_bufs(struct iris_inst *inst, enum iris_buffer_type buf_type);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index 73c705e562e1..31f242411d64 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -1155,7 +1155,13 @@ static int iris_hfi_gen2_session_stop(struct iris_inst *inst, u32 plane)
 	if (ret)
 		return ret;
 
-	return iris_wait_for_session_response(inst, false);
+	ret = iris_wait_for_session_response(inst, false);
+
+	if (!ret && inst->state != IRIS_INST_ERROR &&
+	    (V4L2_TYPE_IS_OUTPUT(plane) || inst->state == IRIS_INST_OUTPUT_STREAMING))
+		iris_free_retired_dpbs(inst);
+
+	return ret;
 }
 
 static int iris_hfi_gen2_session_pause(struct iris_inst *inst, u32 plane)
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index e836628f4fec..ce353dc11d72 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -390,6 +390,11 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 
 	buf->flags = iris_hfi_gen2_get_driver_buffer_flags(inst, hfi_buffer->flags);
 
+	if (!(buf->flags & V4L2_BUF_FLAG_ERROR) &&
+	    to_iris_inst_hfi_gen2(inst)->hfi_frame_info.picture_type &
+	    (HFI_GEN2_PICTURE_IDR | HFI_GEN2_PICTURE_CRA | HFI_GEN2_PICTURE_BLA))
+		iris_free_retired_dpbs(inst);
+
 	if (!buf->data_size && inst->state == IRIS_INST_STREAMING &&
 	    !(hfi_buffer->flags & HFI_BUF_FW_FLAG_LAST)) {
 		buf->flags |= V4L2_BUF_FLAG_ERROR;
@@ -447,6 +452,11 @@ static int iris_hfi_gen2_handle_release_internal_buffer(struct iris_inst *inst,
 
 	buf->attr &= ~BUF_ATTR_QUEUED;
 
+	if (buf_type == BUF_DPB && !(buffer->flags & HFI_BUF_FW_FLAG_RELEASE_DONE)) {
+		iris_retire_dpb(inst, buf);
+		return 0;
+	}
+
 	iris_destroy_internal_buffer(inst, buf);
 
 	return 0;
diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
index 92c05dc6a152..b1492960d2d4 100644
--- a/drivers/media/platform/qcom/iris/iris_instance.h
+++ b/drivers/media/platform/qcom/iris/iris_instance.h
@@ -41,6 +41,7 @@ struct iris_hfi_session_ops;
  * @flush_responses_pending: counter to track number of pending flush responses
  * @fw_caps: array of supported instance firmware capabilities
  * @buffers: array of different iris buffers
+ * @retired_dpbs: DPBs returned by the firmware that it may still read as references
  * @fw_min_count: minimnum count of buffers needed by fw
  * @state: instance state
  * @sub_state: instance sub state
@@ -92,6 +93,7 @@ struct iris_inst {
 	u32				flush_responses_pending;
 	struct platform_inst_fw_cap	fw_caps[INST_FW_CAP_MAX];
 	struct iris_buffers		buffers[BUF_TYPE_MAX];
+	struct list_head		retired_dpbs;
 	u32				fw_min_count;
 	enum iris_inst_state		state;
 	enum iris_inst_sub_state	sub_state;
diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index 0101983c4505..0ba96a86cba4 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -198,6 +198,7 @@ int iris_open(struct file *filp)
 	INIT_LIST_HEAD(&inst->buffers[BUF_SCRATCH_2].list);
 	INIT_LIST_HEAD(&inst->buffers[BUF_VPSS].list);
 	INIT_LIST_HEAD(&inst->buffers[BUF_PARTIAL].list);
+	INIT_LIST_HEAD(&inst->retired_dpbs);
 	init_completion(&inst->completion);
 	init_completion(&inst->flush_completion);
 

-- 
2.47.3


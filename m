Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462917;
	b=hKz5AJclYKmCPxzmk0T/onXwSheTwt3My/EnPRBgCWddS8Rp1MvoeIzBBXS/R1XsfJB7
	 Dz1JCqGjzlqo8sy14XxWtC34xSV8BXXK0K12t06RLcGcGdMwVRd1y2I7frtskGyhxXQtX
	 v4QnFGbhFL+hsSsJIQ/+lXgJrXUhBDUn/mwXxC2PoqJiLCEplS0O7cew/cuz9nzKJ1mA5
	 GQBMy9PWfzdd40iHOO8OIlaMuFQG7UAATTB9BvzwlNTuhej7ROPFkcQjjT5lECqk7Z55L
	 4V6FzRausSEevNjvNWHhKpBdmeMDrm1Y7xLQfuXN/trMgiMWIajv8On4b8RGUdDmfHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462917;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pEXeoNQUWI5RLZCfr855BH2FCwwX4gpoBYGOnFmywhs=;
	b=jnlwu6nKvGHzjBOSPOtGJt4NUXxOawWKpHPMQPOSPNMBCnUN18fNiooxxbbHx3Mzz91b
	 MQ9N3bdIJuAlVGivO/bmlcS7GPn/pqxdGoCczRw1m2qk2c+bZMSDBicf9A/IRoc6W6cfo
	 sKnLAvztqaVN+fd12qYEC6AHwTyAp8CWUuzhbK/I8uDmtJzLBkoQt42ZYM8vn0vR2QKks
	 vwxVMF1lk0cINjehT5XdbFbquMTrinoYqYgmCrSKk/uKTtyKF6CQ+gdAyajiqcY+DJoU1
	 5Y/71vseWl31QJyb3uOfWYLM7KNPjYwQiIbmjzXxsy9FpzladTh42pVgJRFhEZrQ7LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W73EP9ho;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vc2zUSc2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDF7606A332
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFDF7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W73EP9ho;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vc2zUSc2
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6gBL3467248
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pEXeoNQUWI5RLZCfr855BH2FCwwX4gpoBYGOnFmywhs=; b=W73EP9hoqH+VkOeu
	Nyk33y/9oO6N/5LrWqOO1RtlLsQmH3XHdufyL/e0eJ//0YrJ3BSl8D4y7z/90Zyt
	IcWSyhSW7zEsjS8CsQfFV/u5ImwBex17IAA/E3Qe9eo+CK66a1YfACxr0xigXFmH
	kbZxQBySJpCDnA1ZnFsWjMpr1k/M1mguE1vgNZo6it+dAMkA9viyYc+y8YvR2lyN
	oLdjHThBsfAEA81H5Tw33fvyYZwVEeoMm00zQWt/9nzi9TqFN/owkDF4ZDXOkm97
	vVTiBOxo+4g5y3coD+J/ci85GrXXuu1Y2gt1YQ8s944GlZUdVH0TSz+0Dnj7rGz3
	noAfAw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9ct63q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:15 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b03c45677so39530185a.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462915; x=1798067715; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pEXeoNQUWI5RLZCfr855BH2FCwwX4gpoBYGOnFmywhs=;
        b=Vc2zUSc23XE51YFU/5Idska3gNabVcb4E1QwJ9P0JFQ6xDGCXrD8PE4d+GKOu2M46O
         bn6X5thU6NbXzqgOq+N8gc4vIxl5OrFJ04hdjc+oEXACC77ECkMTdY4r/ZJRXsbdctK9
         QHzeaV8pDGt8VpfXUbwpNolmcUu4vkI1D+fwQNWZKFQ4Xo7mbKUAhPy48l0ePrdqbcMn
         l0DBmvAvn+lI8qStULIaPRRwfdzo8hXqxbNKrZ8eLjLmoVYfRSSlskz6xZ1NJ/HFuDFQ
         v98LHX9BZRTwphZgwTutez0L4Ml+Agr5I1vqIdPhcaJz5rOItUXGAcDPXR3kc9/XnyPK
         pf8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462915; x=1798067715;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pEXeoNQUWI5RLZCfr855BH2FCwwX4gpoBYGOnFmywhs=;
        b=vgkvzXKq1fj8OWPEVVQN3gzJA0itrPiWP7w1/Z+y/5R9XmapmlkdYIQn3FX9pBw/zp
         8eGfl6A3e3t4HXwguosDn3Z7t5BnH6PcR5LyyXIJHi/z5NcC4p+MFZa/te9PIWfz6BMO
         51Zt/vKa1Fuim44WKtCN/m6adoTKvQmR1weBdJ7Mc4CgjBec7jwHwf2NyaEpEFZU6+20
         3s5EFuSVhfeR+dT5baQGcPV4+SC9oC95e4t8wfExgLkpfJYeLXLXZEsaSm15jiqL+JjP
         WTulr5uKYG0rM4FOVDCfSop5gFttEnBUEUwQGJ7M3vSlImEjDNZ08wAAIDuzy7iVHuwI
         pntQ==
X-Forwarded-Encrypted: i=1; AL+hErGBV3gpwCllgl+fSY65rWCa8BRpYUvAaOJaDq/EnFWZWekXlAWoYjWk+ZmAwGvbHG3fpibp67I=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/2fhD4PvCTe+hdJt9A2Lt6QPPn8KNCtIjgcs8ZjT5PzldEvMv
	AkcyzNirSURc/yots/M9Zj5t8U+wzuHDLJzjX4BEL6TOhRTbpPxL6pYpLsVEwEqMEPCW0F9X2/G
	Q+LhCMu4dphBsZa7zz2D0adha8HIJaBVOEo8P1D1xkgMOTnrZx1CsRI2Zo2E=
X-Gm-Gg: AZFdTZfSj2N/VndHUfdsedXcquJrmB82CTMEBYHzagGNEgxSJBOaQGr9eRTF0s/QlQ7
	PjJ2ESFtMTQtHNcoB0c1wWQ34P98A95aUoMM/flUs9A9IL9oT5LCPNRqS1KYUsl0vKvhmbM3QMd
	hHZNI8Nt5S/3JgDPzK2gTqWfQgZhisqOcV1juF9ptKP6sSFvoAc41fVmmDR5OA/Q5F+E9r7ArLy
	Y8XmBcYWb2pYyy8vinxzYDOBIvW6iJhawbV8BgBKXZHjsOaLgWVIIUc5K0hJzVu3cjenFfTKwUh
	/wHV9GOSaazEmCm6MmdwOXuADI03yjH0xDDpnqJBg1TDg+ZHxr69Xbe6X7HoMn0kkrP4bHmmHFQ
	RVOXl09+QGnTpw6vAxdpV6M1bgkNSgswrd1qXjPMJen60P9D9WA8ytBkdUI27rtyzXCyOf66q2D
	CXAycVGVl5xAwWNj6tTvAaEt7gxrye+GviDQuRPz/AL4w0Y1AE/dPDhLRLpqNQ8Hd8QaX7UDsY
X-Received: by 2002:a05:620a:408e:b0:94a:7c04:6317 with SMTP id af79cd13be357-94d80c01c4emr704894485a.73.1797462914511;
        Wed, 16 Dec 2026 15:15:14 -0800 (PST)
X-Received: by 2002:a05:620a:408e:b0:94a:7c04:6317 with SMTP id af79cd13be357-94d80c01c4emr704884385a.73.1797462913715;
        Wed, 16 Dec 2026 15:15:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:12 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:36 +0200
Subject: [PATCH 05/27] media: iris: don't send commands for sessions lost
 in a firmware crash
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
Message-Id: <20261217-iris-gen1-fixes-v1-5-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=21141;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=zzzTOqr7q+J3prEVhD0q52gA5vab4h+0suiG+xkhMkk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxthOEI6dPj6wpGFHqtZ/obJ3lN0rLt5UaMoh
 AckTK4L9PqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbYQAKCRCLPIo+Aiko
 1ehZB/0VVolO/ZGpnZknS/8ofET55oV5fx37W3oTttjDE2/q0Zs6T0iz4g7B0X2VkzsjqW0vjEt
 e3epcDzAO+DoDuQyjAqdzf4mcavsxmmmU8qkDuynjDls1POc7q2lZDZbJ7ovswNjoplkhoK6fU+
 +0Ty4vfcd7+wOsy1quF4pmu/dia6Z7jBN7QoWrhg5lT2X0G8DjRkZyfYZcm9SG0SWhoH6nSDIT9
 mXPn9XAH3W/Eq/cZC6IpmTLI+vMmcsAeGZQP5VS22ej7ZxQjNlADTmb8yPc/EPsUQNJ1NbPGqa4
 x+nqYEgc05VeSs6WiYoTIk2q+zqkulhFOT/SKWFt9kd5MB77
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b231b83 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=3Np3I7JdqgNhGR9J86wA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX5abwLZtQW4Bn
 ccK96mP1J2ApZMJ68rkPNl/d0bq3LpSf1H5j6PhTbDJzlsuSpPGwZVrDbdh9P7p/Fn5lky+9QgP
 s0kqr+HLCxtb59KCEq73M7OV6GFC+OM=
X-Proofpoint-ORIG-GUID: QxeRN06vflSiZa6V9YSvx-tGPwxQB3gF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXzXF+Ap62WykS
 tgPWhjXhqaXqgsMaRMFcVuUHsRiOKFYB9ipK2RGLHzFhAHYSOepu1mC3pfNvfTCQ7sgPxg86vhR
 cMgxVBbo/cPzkmkQvOZ2iavRc861NpFtYY9PTH5fyfpbLJ/VMsxpKtzfsNcGOitPAaOuzzkg3Fx
 B6CsfErGVd+LcRKykHKPtUDMbeeujloSKcplKXwmLJMxYz267OUCb+sxQC3d6Kqtw4bLPRBRHsm
 jORM4CtfMVdzHx5uAXcQNP8ggYzK9vUPzyijDJ3TmXAt2YoAwK3X7ph1q5lVBVCChKXBpuQpKi/
 HTV0KmZRag3i65vm2NkWrcfqCAuhGXempgpZ8Q5nV4054ywoFjfVsAbwylDNqGUYbAlt5c6Z66T
 7GW1wlLLY2iMEdazoaz0fjCsUERcuDI4YC/LkRBe5Gb8KFtvM+d+LSDxHux9nNcfgimOXdzjlEi
 CF15gcyc654Sqmei7cg==
X-Proofpoint-GUID: QxeRN06vflSiZa6V9YSvx-tGPwxQB3gF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160092

After a firmware crash the driver restarts the firmware 10 ms later, but
the instances that were open keep their sessions. When the client then
stops streaming and closes, the driver sends STOP, RELEASE_RESOURCES,
buffer releases and SESSION_END for a session id the new firmware has
never seen. The firmware answers each with a session error, every
command waits out its timeout, and on SC7280 the firmware then crashes
again, taking down whatever else was running. In a fluster run on RB3
Gen2 several sessions crashed the firmware two or three times this way.

Count the firmware boots in the core, record in each instance the boot
its session was opened on, and refuse session commands from older boots
before they reach the queue. The venus driver does the same through
core->sys_error: once the firmware has crashed, no session from before
the crash talks to it again.

Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_core.c       |  1 +
 drivers/media/platform/qcom/iris/iris_core.h       |  2 ++
 .../platform/qcom/iris/iris_hfi_gen1_command.c     | 40 ++++++++++------------
 .../platform/qcom/iris/iris_hfi_gen1_response.c    |  4 +--
 .../platform/qcom/iris/iris_hfi_gen2_command.c     | 28 +++++++--------
 drivers/media/platform/qcom/iris/iris_hfi_queue.c  |  9 +++--
 drivers/media/platform/qcom/iris/iris_hfi_queue.h  |  3 +-
 drivers/media/platform/qcom/iris/iris_instance.h   |  2 ++
 drivers/media/platform/qcom/iris/iris_vb2.c        |  1 +
 9 files changed, 50 insertions(+), 40 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
index d558475986ff..6f300f27f636 100644
--- a/drivers/media/platform/qcom/iris/iris_core.c
+++ b/drivers/media/platform/qcom/iris/iris_core.c
@@ -65,6 +65,7 @@ int iris_core_init(struct iris_core *core)
 	}
 
 	core->state = IRIS_CORE_INIT;
+	core->fw_boot++;
 
 	ret = iris_hfi_queues_init(core);
 	if (ret)
diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
index 3e4cf652bf39..134fbe60a7ff 100644
--- a/drivers/media/platform/qcom/iris/iris_core.h
+++ b/drivers/media/platform/qcom/iris/iris_core.h
@@ -62,6 +62,7 @@ struct qcom_ubwc_cfg_data;
  * @iris_firmware_desc: a pointer to the firmware-specific descriptive data
  * @ubwc_cfg: UBWC configuration for the platform
  * @state: current state of core
+ * @fw_boot: count of firmware boots, tells sessions from before a crash
  * @iface_q_table_daddr: device address for interface queue table memory
  * @sfr_daddr: device address for SFR (Sub System Failure Reason) register memory
  * @iface_q_table_vaddr: virtual address for interface queue table memory
@@ -108,6 +109,7 @@ struct iris_core {
 	const struct iris_firmware_desc		*iris_firmware_desc;
 	const struct qcom_ubwc_cfg_data		*ubwc_cfg;
 	enum iris_core_state			state;
+	u32					fw_boot;
 	dma_addr_t				iface_q_table_daddr;
 	dma_addr_t				sfr_daddr;
 	void					*iface_q_table_vaddr;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 0dc2951dab69..20b1497e5bba 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -123,7 +123,7 @@ static int iris_hfi_gen1_session_open(struct iris_inst *inst)
 
 	reinit_completion(&inst->completion);
 
-	ret = iris_hfi_queue_cmd_write(inst->core, &packet, packet.shdr.hdr.size);
+	ret = iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);
 	if (ret)
 		return ret;
 
@@ -145,12 +145,11 @@ static int iris_hfi_gen1_session_close(struct iris_inst *inst)
 
 	iris_hfi_gen1_packet_session_cmd(inst, &packet, HFI_CMD_SYS_SESSION_END);
 
-	return iris_hfi_queue_cmd_write(inst->core, &packet, packet.shdr.hdr.size);
+	return iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);
 }
 
 static int iris_hfi_gen1_session_start(struct iris_inst *inst, u32 plane)
 {
-	struct iris_core *core = inst->core;
 	struct hfi_session_pkt packet;
 	int ret;
 
@@ -163,7 +162,7 @@ static int iris_hfi_gen1_session_start(struct iris_inst *inst, u32 plane)
 	reinit_completion(&inst->completion);
 	iris_hfi_gen1_packet_session_cmd(inst, &packet, HFI_CMD_SESSION_LOAD_RESOURCES);
 
-	ret = iris_hfi_queue_cmd_write(core, &packet, packet.shdr.hdr.size);
+	ret = iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);
 	if (ret)
 		return ret;
 
@@ -174,7 +173,7 @@ static int iris_hfi_gen1_session_start(struct iris_inst *inst, u32 plane)
 	reinit_completion(&inst->completion);
 	iris_hfi_gen1_packet_session_cmd(inst, &packet, HFI_CMD_SESSION_START);
 
-	ret = iris_hfi_queue_cmd_write(core, &packet, packet.shdr.hdr.size);
+	ret = iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);
 	if (ret)
 		return ret;
 
@@ -188,7 +187,6 @@ static int iris_hfi_gen1_session_start(struct iris_inst *inst, u32 plane)
 static int iris_hfi_gen1_session_stop(struct iris_inst *inst, u32 plane)
 {
 	struct hfi_session_flush_pkt flush_pkt;
-	struct iris_core *core = inst->core;
 	struct hfi_session_pkt pkt;
 	u32 flush_type = 0;
 	int ret = 0;
@@ -207,7 +205,7 @@ static int iris_hfi_gen1_session_stop(struct iris_inst *inst, u32 plane)
 			flush_pkt.shdr.session_id = inst->session_id;
 			flush_pkt.flush_type = flush_type;
 
-			ret = iris_hfi_queue_cmd_write(core, &flush_pkt, flush_pkt.shdr.hdr.size);
+			ret = iris_hfi_queue_cmd_write(inst, &flush_pkt, flush_pkt.shdr.hdr.size);
 			if (!ret) {
 				inst->flush_responses_pending++;
 				ret = iris_wait_for_session_response(inst, true);
@@ -215,14 +213,14 @@ static int iris_hfi_gen1_session_stop(struct iris_inst *inst, u32 plane)
 		} else if (inst->sub_state & IRIS_INST_SUB_LOAD_RESOURCES) {
 			reinit_completion(&inst->completion);
 			iris_hfi_gen1_packet_session_cmd(inst, &pkt, HFI_CMD_SESSION_STOP);
-			ret = iris_hfi_queue_cmd_write(core, &pkt, pkt.shdr.hdr.size);
+			ret = iris_hfi_queue_cmd_write(inst, &pkt, pkt.shdr.hdr.size);
 			if (!ret)
 				ret = iris_wait_for_session_response(inst, false);
 
 			reinit_completion(&inst->completion);
 			iris_hfi_gen1_packet_session_cmd(inst, &pkt,
 							 HFI_CMD_SESSION_RELEASE_RESOURCES);
-			ret = iris_hfi_queue_cmd_write(core, &pkt, pkt.shdr.hdr.size);
+			ret = iris_hfi_queue_cmd_write(inst, &pkt, pkt.shdr.hdr.size);
 			if (!ret)
 				ret = iris_wait_for_session_response(inst, false);
 
@@ -239,14 +237,14 @@ static int iris_hfi_gen1_session_stop(struct iris_inst *inst, u32 plane)
 		    inst->state == IRIS_INST_ERROR) {
 			reinit_completion(&inst->completion);
 			iris_hfi_gen1_packet_session_cmd(inst, &pkt, HFI_CMD_SESSION_STOP);
-			ret = iris_hfi_queue_cmd_write(core, &pkt, pkt.shdr.hdr.size);
+			ret = iris_hfi_queue_cmd_write(inst, &pkt, pkt.shdr.hdr.size);
 			if (!ret)
 				ret = iris_wait_for_session_response(inst, false);
 
 			reinit_completion(&inst->completion);
 			iris_hfi_gen1_packet_session_cmd(inst, &pkt,
 							 HFI_CMD_SESSION_RELEASE_RESOURCES);
-			ret = iris_hfi_queue_cmd_write(core, &pkt, pkt.shdr.hdr.size);
+			ret = iris_hfi_queue_cmd_write(inst, &pkt, pkt.shdr.hdr.size);
 			if (!ret)
 				ret = iris_wait_for_session_response(inst, false);
 
@@ -268,7 +266,7 @@ static int iris_hfi_gen1_session_continue(struct iris_inst *inst, u32 plane)
 
 	iris_hfi_gen1_packet_session_cmd(inst, &packet, HFI_CMD_SESSION_CONTINUE);
 
-	return iris_hfi_queue_cmd_write(inst->core, &packet, packet.shdr.hdr.size);
+	return iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);
 }
 
 static int iris_hfi_gen1_queue_input_buffer(struct iris_inst *inst, struct iris_buffer *buf)
@@ -290,7 +288,7 @@ static int iris_hfi_gen1_queue_input_buffer(struct iris_inst *inst, struct iris_
 		com_ip_pkt.filled_len = buf->data_size;
 		com_ip_pkt.input_tag = buf->index;
 		com_ip_pkt.packet_buffer = buf->device_addr;
-		return iris_hfi_queue_cmd_write(inst->core, &com_ip_pkt,
+		return iris_hfi_queue_cmd_write(inst, &com_ip_pkt,
 						com_ip_pkt.shdr.hdr.size);
 	} else {
 		uncom_ip_pkt.shdr.hdr.size =
@@ -308,7 +306,7 @@ static int iris_hfi_gen1_queue_input_buffer(struct iris_inst *inst, struct iris_
 		uncom_ip_pkt.filled_len = buf->data_size;
 		uncom_ip_pkt.input_tag = buf->index;
 		uncom_ip_pkt.packet_buffer = buf->device_addr;
-		return iris_hfi_queue_cmd_write(inst->core, &uncom_ip_pkt,
+		return iris_hfi_queue_cmd_write(inst, &uncom_ip_pkt,
 						uncom_ip_pkt.shdr.hdr.size);
 	}
 }
@@ -333,7 +331,7 @@ static int iris_hfi_gen1_queue_output_buffer(struct iris_inst *inst, struct iris
 	else
 		op_pkt.stream_id = 0;
 
-	return iris_hfi_queue_cmd_write(inst->core, &op_pkt, op_pkt.shdr.hdr.size);
+	return iris_hfi_queue_cmd_write(inst, &op_pkt, op_pkt.shdr.hdr.size);
 }
 
 static int iris_hfi_gen1_queue_internal_buffer(struct iris_inst *inst, struct iris_buffer *buf)
@@ -364,7 +362,7 @@ static int iris_hfi_gen1_queue_internal_buffer(struct iris_inst *inst, struct ir
 	}
 
 	int_pkt->buffer_type = buffer_type;
-	ret = iris_hfi_queue_cmd_write(inst->core, int_pkt, int_pkt->shdr.hdr.size);
+	ret = iris_hfi_queue_cmd_write(inst, int_pkt, int_pkt->shdr.hdr.size);
 
 exit:
 	kfree(int_pkt);
@@ -436,7 +434,7 @@ static int iris_hfi_gen1_session_unset_buffers(struct iris_inst *inst, struct ir
 	pkt->response_req = true;
 	pkt->buffer_type = buffer_type;
 
-	ret = iris_hfi_queue_cmd_write(inst->core, pkt, pkt->shdr.hdr.size);
+	ret = iris_hfi_queue_cmd_write(inst, pkt, pkt->shdr.hdr.size);
 	if (ret)
 		goto exit;
 
@@ -461,7 +459,7 @@ static int iris_hfi_gen1_session_drain(struct iris_inst *inst, u32 plane)
 		ip_pkt.flags = HFI_BUFFERFLAG_EOS;
 		ip_pkt.packet_buffer = 0xdeadb000;
 
-		return iris_hfi_queue_cmd_write(inst->core, &ip_pkt, ip_pkt.shdr.hdr.size);
+		return iris_hfi_queue_cmd_write(inst, &ip_pkt, ip_pkt.shdr.hdr.size);
 	}
 
 	if (inst->domain == ENCODER) {
@@ -473,7 +471,7 @@ static int iris_hfi_gen1_session_drain(struct iris_inst *inst, u32 plane)
 		ip_pkt.flags = HFI_BUFFERFLAG_EOS;
 		ip_pkt.packet_buffer = 0xdeadb000;
 
-		return iris_hfi_queue_cmd_write(inst->core, &ip_pkt, ip_pkt.shdr.hdr.size);
+		return iris_hfi_queue_cmd_write(inst, &ip_pkt, ip_pkt.shdr.hdr.size);
 	}
 
 	return -EINVAL;
@@ -771,7 +769,7 @@ static int hfi_gen1_set_property(struct iris_inst *inst, u32 packet_type,
 	if (ret)
 		goto exit;
 
-	ret = iris_hfi_queue_cmd_write(inst->core, pkt, pkt->shdr.hdr.size);
+	ret = iris_hfi_queue_cmd_write(inst, pkt, pkt->shdr.hdr.size);
 
 exit:
 	kfree(pkt);
@@ -1142,7 +1140,7 @@ static int iris_hfi_gen1_session_get_property(struct iris_inst *inst, u32 packet
 
 	reinit_completion(&inst->completion);
 
-	ret = iris_hfi_queue_cmd_write(inst->core, &pkt, pkt.shdr.hdr.size);
+	ret = iris_hfi_queue_cmd_write(inst, &pkt, pkt.shdr.hdr.size);
 	if (ret)
 		return ret;
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 63fddf658f3f..d384d4a5c28b 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -208,7 +208,7 @@ static void iris_hfi_gen1_event_seq_changed(struct iris_inst *inst,
 		flush_pkt.shdr.hdr.pkt_type = HFI_CMD_SESSION_FLUSH;
 		flush_pkt.shdr.session_id = inst->session_id;
 		flush_pkt.flush_type = HFI_FLUSH_OUTPUT;
-		if (!iris_hfi_queue_cmd_write(inst->core, &flush_pkt, flush_pkt.shdr.hdr.size))
+		if (!iris_hfi_queue_cmd_write(inst, &flush_pkt, flush_pkt.shdr.hdr.size))
 			inst->flush_responses_pending++;
 	}
 
@@ -433,7 +433,7 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 		flush_pkt.shdr.hdr.pkt_type = HFI_CMD_SESSION_FLUSH;
 		flush_pkt.shdr.session_id = inst->session_id;
 		flush_pkt.flush_type = HFI_FLUSH_OUTPUT;
-		if (!iris_hfi_queue_cmd_write(core, &flush_pkt, flush_pkt.shdr.hdr.size))
+		if (!iris_hfi_queue_cmd_write(inst, &flush_pkt, flush_pkt.shdr.hdr.size))
 			inst->flush_responses_pending++;
 
 		iris_inst_sub_state_change_drain_last(inst);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index f9827eedef6a..509adc434c2c 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -163,7 +163,7 @@ static int iris_hfi_gen2_session_set_property(struct iris_inst *inst, u32 packet
 					      payload,
 					      payload_size);
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
@@ -775,7 +775,7 @@ static int iris_hfi_gen2_session_set_codec(struct iris_inst *inst)
 					      &codec,
 					      sizeof(u32));
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
@@ -792,7 +792,7 @@ static int iris_hfi_gen2_session_set_default_header(struct iris_inst *inst)
 					      &default_header,
 					      sizeof(u32));
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
@@ -822,7 +822,7 @@ static int iris_hfi_gen2_session_open(struct iris_inst *inst)
 					     &inst->session_id,
 					     sizeof(u32));
 
-	ret = iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	ret = iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 				       inst_hfi_gen2->packet->size);
 	if (ret)
 		goto fail_free_packet;
@@ -874,7 +874,7 @@ static int iris_hfi_gen2_session_close(struct iris_inst *inst)
 					     NULL,
 					     0);
 
-	ret = iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	ret = iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 				       inst_hfi_gen2->packet->size);
 
 	kfree(inst_hfi_gen2->packet);
@@ -901,7 +901,7 @@ static int iris_hfi_gen2_session_subscribe_mode(struct iris_inst *inst,
 					     payload,
 					     payload_size);
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
@@ -1136,7 +1136,7 @@ static int iris_hfi_gen2_session_start(struct iris_inst *inst, u32 plane)
 					     NULL,
 					     0);
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
@@ -1161,7 +1161,7 @@ static int iris_hfi_gen2_session_stop(struct iris_inst *inst, u32 plane)
 					     NULL,
 					     0);
 
-	ret = iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	ret = iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 				       inst_hfi_gen2->packet->size);
 	if (ret)
 		return ret;
@@ -1188,7 +1188,7 @@ static int iris_hfi_gen2_session_pause(struct iris_inst *inst, u32 plane)
 					     NULL,
 					     0);
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
@@ -1207,7 +1207,7 @@ static int iris_hfi_gen2_session_resume_drc(struct iris_inst *inst, u32 plane)
 					     &payload,
 					     sizeof(u32));
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
@@ -1226,7 +1226,7 @@ static int iris_hfi_gen2_session_resume_drain(struct iris_inst *inst, u32 plane)
 					     &payload,
 					     sizeof(u32));
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
@@ -1248,7 +1248,7 @@ static int iris_hfi_gen2_session_drain(struct iris_inst *inst, u32 plane)
 					     NULL,
 					     0);
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
@@ -1348,7 +1348,7 @@ static int iris_hfi_gen2_session_queue_buffer(struct iris_inst *inst, struct iri
 					     &hfi_buffer,
 					     sizeof(hfi_buffer));
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
@@ -1372,7 +1372,7 @@ static int iris_hfi_gen2_session_release_buffer(struct iris_inst *inst, struct i
 					     &hfi_buffer,
 					     sizeof(hfi_buffer));
 
-	return iris_hfi_queue_cmd_write(inst->core, inst_hfi_gen2->packet,
+	return iris_hfi_queue_cmd_write(inst, inst_hfi_gen2->packet,
 					inst_hfi_gen2->packet->size);
 }
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_queue.c b/drivers/media/platform/qcom/iris/iris_hfi_queue.c
index 545bbe75e174..d5187ec58971 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_queue.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_queue.c
@@ -7,6 +7,7 @@
 
 #include "iris_core.h"
 #include "iris_hfi_queue.h"
+#include "iris_instance.h"
 #include "iris_vpu_common.h"
 
 static int iris_hfi_queue_write(struct iris_iface_q_info *qinfo, void *packet, u32 packet_size)
@@ -126,8 +127,9 @@ int iris_hfi_queue_cmd_write_locked(struct iris_core *core, void *pkt, u32 pkt_s
 	return 0;
 }
 
-int iris_hfi_queue_cmd_write(struct iris_core *core, void *pkt, u32 pkt_size)
+int iris_hfi_queue_cmd_write(struct iris_inst *inst, void *pkt, u32 pkt_size)
 {
+	struct iris_core *core = inst->core;
 	int ret;
 
 	ret = pm_runtime_resume_and_get(core->dev);
@@ -135,7 +137,10 @@ int iris_hfi_queue_cmd_write(struct iris_core *core, void *pkt, u32 pkt_size)
 		return ret;
 
 	mutex_lock(&core->lock);
-	ret = iris_hfi_queue_cmd_write_locked(core, pkt, pkt_size);
+	if (inst->fw_boot != core->fw_boot)
+		ret = -EIO;
+	else
+		ret = iris_hfi_queue_cmd_write_locked(core, pkt, pkt_size);
 	if (ret) {
 		mutex_unlock(&core->lock);
 		goto exit;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_queue.h b/drivers/media/platform/qcom/iris/iris_hfi_queue.h
index 2174fc5ce618..ed5520edd6e7 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_queue.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_queue.h
@@ -7,6 +7,7 @@
 #define __IRIS_HFI_QUEUE_H__
 
 struct iris_core;
+struct iris_inst;
 
 /*
  * Max 64 Buffers ( 32 input buffers and 32 output buffers)
@@ -175,7 +176,7 @@ int iris_hfi_queues_init(struct iris_core *core);
 void iris_hfi_queues_deinit(struct iris_core *core);
 
 int iris_hfi_queue_cmd_write_locked(struct iris_core *core, void *pkt, u32 pkt_size);
-int iris_hfi_queue_cmd_write(struct iris_core *core, void *pkt, u32 pkt_size);
+int iris_hfi_queue_cmd_write(struct iris_inst *inst, void *pkt, u32 pkt_size);
 int iris_hfi_queue_msg_read(struct iris_core *core, void *pkt);
 int iris_hfi_queue_dbg_read(struct iris_core *core, void *pkt);
 
diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
index 92c05dc6a152..a496275dab9b 100644
--- a/drivers/media/platform/qcom/iris/iris_instance.h
+++ b/drivers/media/platform/qcom/iris/iris_instance.h
@@ -43,6 +43,7 @@ struct iris_hfi_session_ops;
  * @buffers: array of different iris buffers
  * @fw_min_count: minimnum count of buffers needed by fw
  * @state: instance state
+ * @fw_boot: firmware boot the session was opened on
  * @sub_state: instance sub state
  * @once_per_session_set: boolean to set once per session property
  * @defer_capture_setup: wait for the first sequence change before setting up capture
@@ -94,6 +95,7 @@ struct iris_inst {
 	struct iris_buffers		buffers[BUF_TYPE_MAX];
 	u32				fw_min_count;
 	enum iris_inst_state		state;
+	u32				fw_boot;
 	enum iris_inst_sub_state	sub_state;
 	bool				once_per_session_set;
 	bool				defer_capture_setup;
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index be45e7ea7a9c..ae95bc45f2ef 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -133,6 +133,7 @@ int iris_vb2_queue_setup(struct vb2_queue *q,
 	if (!inst->once_per_session_set) {
 		inst->once_per_session_set = true;
 
+		inst->fw_boot = READ_ONCE(core->fw_boot);
 		ret = inst->hfi_session_ops->session_open(inst);
 		if (ret) {
 			ret = -EINVAL;

-- 
2.47.3


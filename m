Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594959;
	b=iHJY4xtZ8AyyMa7ErpFqGdSJY/ctJpIxVeJ7lInGouxAIhi7vM4WhZTw0RwDfkQ56YmN
	 tsAfZVqAb/fjWPdgXBRP9lz3yspAT+b2+xXGX3DkaX2zF0b7SNCUfjaL7kxqdHcqN6JWL
	 D8YLQvCz9LxYOoivftl03/POT4MhHuBE0nMcE+vi0iX34Pt2zlTS93y/JoV6OJ8zGUj8y
	 yCrpw5k5dxzj+Utg+q0SvoPjBZWkQ2JpftHpFi7+s0MbJNC3dxDcXMax7ksrvoaey73Qm
	 W5vSCXnfCSRfvfkUOgIC7oGL49pkO0YK6H8SO+l4gjKwYRcGaoKclmYjl83WqM63MNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594959;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fzs33YLHsNibDA+GuTuCuPOsRRK2GMo+ejrVPAZJhrw=;
	b=siRBLqBBbfLNbTfw3Dp2GCNJQQU6WIUxnKXX5jrqvM9ArLixvwwW7gHd6z7QVKaiYyf/
	 d7wMXy92qbJEed7xdEcMTeLObJm/91UrKQCjGbI3e8XWDdcgKsNitGI+o0ybjL2gVf4oA
	 FTtf2uRyBRAe+vf0kdWZyPsd0I6UiU4sK0YUB04pHWK2y20/cUnJeK6vvj//LREK9hx0R
	 PbugfSjD/vXSzZe6qRSlB4XRZjz9AdvXKRP79QBuiFiNKjuphhdn3E2tvoN508a+bYtQ9
	 9TOOfvFEYzShrLOa+7j9dRxMk+tDtQsZNO2982jGezf+P74jzJUQ9IIN601WMIo1sng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SnEWwHL1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W25uWhbs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BC9606A334
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0BC9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SnEWwHL1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W25uWhbs
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftEk2436788
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:55:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fzs33YLHsNibDA+GuTuCuPOsRRK2GMo+ejrVPAZJhrw=; b=SnEWwHL1hHJHd+p5
	fSHkaLmYopz4C76Pgjtu/pF/wjcM/IEHP+g6408N27TFWs8M9fphYqxRT/dq/0T0
	N9vxC5jiarRKt43X4n0v8a8KTMLP6VoNi7CF2Vo7Ndi1MiIyGyybY/qRk3ZAx+AL
	P/z6fgRJtNnDiNucGyvAhYB+B5Hcmgl4nrnc1u6o+MBF2Xw35PzA6XNSXKDQMAT1
	phY8RPMHj8IR8Iw3ktLuIJZOKRUgUzvApQS8RvNKk0x+NXjYXXnoeQ9AJIHZdLf5
	gWSPEOwL5dFlNXSb/eKKOcIxk7ArT5xieh/zeRQpdd0Rzx5OHAcwUvTTaUUYDAxF
	edLZMg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2f7n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:55:58 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844cb60so119795885a.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594957; x=1798199757; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fzs33YLHsNibDA+GuTuCuPOsRRK2GMo+ejrVPAZJhrw=;
        b=W25uWhbseuEyUNpmzb9kJMiOgb0Rs4TkDvtpCTE0/EhQjSO5r0lriucLIUEboZ5BYL
         HzO3SL4jYra8hcZVfhY8EKv4ZVPr0sk08RdWB41n9JzdtVRg4WRlFAHOoHKalPQa2VWM
         uN2YTJ5Hs3X+rLY0AEC4ZW5HwADl83vOmQkl7KC9IJCP8Tgw0wkR8vgLvPpo2fcPeUkB
         /Fv+0zqhW6mlqW77vqC9B89NmitV0nBJkDqZncQceBJJ5e3wQhlcE9kpeTg6anD0RQBl
         zIMzlMIPBw6gggKOWSx5LdpJ+Ms5fu/Qkruq/nHWspZjwdHVPHMGaFjWYKr26npRI1pJ
         wQXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594957; x=1798199757;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fzs33YLHsNibDA+GuTuCuPOsRRK2GMo+ejrVPAZJhrw=;
        b=YXNupqj2hFdJzEq4TyitXa1p9hZ8htKJp4ufUyL/D1q5swD5MhPJK3A0xeaQKpNNkn
         hB2GvPdtpzBfSVV0ySffguO8aoeVbcmGTDpM+9hRTEPYtvAAu9PfJ3zMQkpx4WVSfv8c
         bCe0pPEfac9K0TQrspa76ZKZmG3q/XdsUb+IdwEbNtr8x4yz5oEfU3jEo9Ij6g3xOCXR
         J/p84yikjUQvCTiLHQT7K3gis6lRFDVi6h9aG2IUyWAKC8kiKvSpVB/9wYjaO+ew1H3t
         t5LAzg4IShScntVRxe9V5F/9O8dHWx6b1FJWsyGOCu6BMF3ED72NZxCKYxbbGiJi3jf0
         GpuA==
X-Forwarded-Encrypted: i=1; AL+hErHWVUH/Kx7Vl0IP5liyXqxJ5f/nrbTykQmCDNu92mzwMilstRhnVH1x6Mc9nmtHRgN0/5whXbM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2DpfVjTxLKL2Fq6bDWa5U38otrZwi0aebm1sFFdDMueB86lpz
	kR5iNmEN0tajj7tm5rxMu8Y+pjx4IyGSG9c/ym+2+RPgvBfqES1xim2nbNmCMo19IW6aN+mM4o4
	D0xXtXWsjB2JiuZ2D3EthB6n3yg5gZ1/5ZK4ZHw/uzaeawzYSreoa/AvXKG4=
X-Gm-Gg: AZFdTZeU0xsl1Pf3rRQjDH81Ltp3n32Jzs7Jp1Hu0kktVXmdm3QjHFS9NJquEvimJUP
	t22S1xzzwR8E1POsBnKzxsIg0/xHchM8CwhwHyX82PE+x/P95/fXeYQumeaxNkbcCicTjGHmcx0
	XxKJnDrn1LPEEak6UYwzSETN6M2QsDG8PyUfJLe2mBSEFhSbP7MWJvf3Pfhxx1K8cS3IuVQknkh
	Tx9RAJcT9JHVR7QUw27KmZgxyrZ4whZYnZ8yIkKpbmmUXzd2sl870jcjCAsUix0+HEN9PzbLjzj
	sj8W/Co5Kf0/NCQ5M3UCzTeyk8GMIkI/DLOsBI++41nDynRvoPciAUbyDFaVTQnXqBmq0mmqzYC
	EX4zX2vkXUoH/ouxwbh43uxUgfG2mJZ13wYo0/nw1buVIWRWuUqe/D4klEilzAvTi9c61Wtwcxb
	VycU3nH+On7gbKdvITLzv4vj/efj+2EYLZPPQlYTSwsJ/K7tXaG5bPadXJpiSQhPlszT6LJ2i1
X-Received: by 2002:a05:620a:9345:b0:94f:9bbd:3f7 with SMTP id af79cd13be357-94f9bccc82emr535844685a.42.1797594957043;
        Fri, 18 Dec 2026 03:55:57 -0800 (PST)
X-Received: by 2002:a05:620a:9345:b0:94f:9bbd:3f7 with SMTP id af79cd13be357-94f9bccc82emr535840985a.42.1797594956494;
        Fri, 18 Dec 2026 03:55:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.55.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:55:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:29 +0200
Subject: [PATCH v2 06/26] media: iris: don't wait for the interrupt thread
 with the core lock held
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
Message-Id: <20261218-iris-gen1-fixes-v2-6-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9215;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3QJBeiKga8YumbOQYZyoFiLt7PjvulwkEIG2JszCg8g=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR80KpisuOX2VvZrv5Liwpq13SYDmGPrzjYrb
 vCJNGLAtdCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfNAAKCRCLPIo+Aiko
 1eZCCACGclI2endgDwwPZnWDS/x761Zb3K/L/TsPpRaAGUgGeLq98Lcn8pFOcigfvxG7jBKKduj
 LK/nAlcA1EEHUfKif7ayw/kRorFqtPDlmnOTt3/BTpTjuBrSM/uMPrjDCOt21pEjsNRyo/h1L2W
 9jGFfX+3ZOmudQ/1DivIUmiiyYo1d2lVuBkPEQuxz+mxQXUhx7pDXs/MEJbinwYBsPGTmrr1NmD
 goq9GnpXS6oLVjFPwHkIvx7u9F+8f0AaGwSj3QoBUfuL18Mp2s9KBoxdWZVoRS91UHGw7Old/1J
 gxGj70eWOYP/5CgQUNUaPDd2twXL7F5VCjTO0nMXvAnCh+QF
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b251f4e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=Kb5ArSUYdVQ7MMHu:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MFF3j01A5g2EZ9OQpkEA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX3BQDPnmMuHo6
 3OkZFUrbxNuk+VZKCjDIKf7ea6DjgBwDKDT2OTyovOxXxS6IMUZUfo85AOeiopuvIXhFu+0vfQk
 bnKCMle73wlIbzQ9tdnFJe+4AWrx+piK1aTQg1p8l2hQw0WvEFzvTZDkvPoa5uBP2ckavkVfc0F
 e4TMUamjVPpu+yLr06rpE2mWR8e3VTcY4DJxMWAb9S3nackI+fsiHZt3nksONjQjeJAuZr3QmgQ
 WZ16PlA+qJRfglsZFVQkp347EDVBKKLyFoBfquGaWg5KVLQkUDJUGeyaqvK9nCmPpP0oan5MnlM
 M589oojkKHYsRYHovrDvh8WweH/9d/H39l51AUBJyHy/388cDwWw23EcPJb0jb9U/9cn2yRnTjs
 +wKGNSDl+2IFYb6inp+DYCjP4/AawBhkahrx6hU+KjXKY6Cp/7jLqVwTiIcpYV5yLftwT+SkH/j
 AXFGfZWQGLidgbpPVUQ==
X-Proofpoint-ORIG-GUID: YrxpdBqGcsZZAR7m0cD0N7cccJe774C8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX8yl8O8YnZhUY
 oRMs92Rk52UEJgo3DpjVmw05BNaEplt+w/UUSEeJsQ5pSsCoL0L98Hgkh4ILQs/6tn0S6Ad5AJ4
 ENGLJY1UKYbgHtLehNpO9V+VIXWRPM0=
X-Proofpoint-GUID: YrxpdBqGcsZZAR7m0cD0N7cccJe774C8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

After a firmware crash on QRB2210 RB1 the system error handler never
finished: iris_core_deinit() sat in disable_irq() and the interrupt
thread sat in mutex_lock(&core->lock). Every caller of
iris_vpu_power_off() holds core->lock, and since disable_irq() replaced
disable_irq_nosync() there, powering off waits for a pending interrupt
thread, which needs core->lock before it can do anything. Runtime
suspend can hit the same deadlock whenever the firmware raises an
interrupt as the core is being suspended. Not taking the lock in the
interrupt thread wouldn't be enough either: reading the message queue
takes core->lock too, and a response may send a command, which resumes
the device and waits for the suspend in progress.

Go back to disable_irq_nosync() and stop the interrupt thread from
touching the hardware once it has been powered off instead. The thread
already takes core->lock before reading the interrupt status, and all
power on and off paths hold it, so a flag set and cleared there tells
the thread whether it may access the registers.

The thread can now still be running after the power-off, so don't let it
report an error for a core that has been shut down, and don't power off
the core a second time when it reports one for a suspended core. Wait for
it in iris_core_deinit() once the lock has been dropped, so that it can't
run into the next firmware boot or the removal of the driver.

Fixes: b9c2215bdedc ("media: qcom: iris: use disable_irq() during power-off")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_core.c           | 18 ++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_core.h           |  3 +++
 drivers/media/platform/qcom/iris/iris_hfi_common.c     |  3 ++-
 .../media/platform/qcom/iris/iris_hfi_gen1_response.c  | 10 +---------
 .../media/platform/qcom/iris/iris_hfi_gen2_response.c  | 12 +-----------
 drivers/media/platform/qcom/iris/iris_probe.c          |  2 +-
 drivers/media/platform/qcom/iris/iris_vpu_common.c     |  7 ++++++-
 7 files changed, 32 insertions(+), 23 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
index 6f300f27f636..eadada66cc49 100644
--- a/drivers/media/platform/qcom/iris/iris_core.c
+++ b/drivers/media/platform/qcom/iris/iris_core.c
@@ -3,11 +3,13 @@
  * Copyright (c) 2022-2024 Qualcomm Innovation Center, Inc. All rights reserved.
  */
 
+#include <linux/interrupt.h>
 #include <linux/pm_runtime.h>
 
 #include "iris_core.h"
 #include "iris_ctrls.h"
 #include "iris_firmware.h"
+#include "iris_instance.h"
 #include "iris_state.h"
 #include "iris_vpu_common.h"
 
@@ -29,10 +31,26 @@ void iris_core_deinit(struct iris_core *core)
 	}
 	mutex_unlock(&core->lock);
 
+	synchronize_irq(core->irq);
+
 	if (!ret)
 		pm_runtime_put_sync(core->dev);
 }
 
+void iris_core_set_error(struct iris_core *core)
+{
+	struct iris_inst *inst;
+
+	mutex_lock(&core->lock);
+	if (core->state != IRIS_CORE_DEINIT) {
+		core->state = IRIS_CORE_ERROR;
+		list_for_each_entry(inst, &core->instances, list)
+			iris_inst_change_state(inst, IRIS_INST_ERROR);
+		schedule_delayed_work(&core->sys_error_handler, msecs_to_jiffies(10));
+	}
+	mutex_unlock(&core->lock);
+}
+
 static int iris_wait_for_system_response(struct iris_core *core)
 {
 	int ret;
diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
index 134fbe60a7ff..19e6214a31ec 100644
--- a/drivers/media/platform/qcom/iris/iris_core.h
+++ b/drivers/media/platform/qcom/iris/iris_core.h
@@ -78,6 +78,7 @@ struct qcom_ubwc_cfg_data;
  * @hfi_sys_ops: iris HFI system ops
  * @core_init_done: structure of signal completion for system response
  * @intr_status: interrupt status
+ * @hw_powered: the hardware is powered up, its registers can be accessed
  * @sys_error_handler: a delayed work for handling system fatal error
  * @instances: a list_head of all instances
  * @inst_fw_caps_dec: an array of supported instance capabilities by decoder
@@ -125,6 +126,7 @@ struct iris_core {
 	const struct iris_hfi_sys_ops		*hfi_sys_ops;
 	struct completion			core_init_done;
 	u32					intr_status;
+	bool					hw_powered;
 	struct delayed_work			sys_error_handler;
 	struct list_head			instances;
 	/* encoder and decoder have overlapping caps, so two different arrays are required */
@@ -135,5 +137,6 @@ struct iris_core {
 
 int iris_core_init(struct iris_core *core);
 void iris_core_deinit(struct iris_core *core);
+void iris_core_set_error(struct iris_core *core);
 
 #endif
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
index dad906d03fdc..7ae38a2d1b94 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
@@ -106,7 +106,8 @@ irqreturn_t iris_hfi_isr_handler(int irq, void *data)
 
 	mutex_lock(&core->lock);
 	pm_runtime_mark_last_busy(core->dev);
-	iris_vpu_clear_interrupt(core);
+	if (core->hw_powered)
+		iris_vpu_clear_interrupt(core);
 	mutex_unlock(&core->lock);
 
 	if (core->hfi_sys_ops)
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index d384d4a5c28b..73fb9884098e 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -220,21 +220,13 @@ static void
 iris_hfi_gen1_sys_event_notify(struct iris_core *core, void *packet)
 {
 	struct hfi_msg_event_notify_pkt *pkt = packet;
-	struct iris_inst *instance;
 
 	if (pkt->event_id == HFI_EVENT_SYS_ERROR)
 		dev_err(core->dev, "sys error (type: %x, session id:%x, data1:%x, data2:%x)\n",
 			pkt->event_id, pkt->shdr.session_id, pkt->event_data1,
 			pkt->event_data2);
 
-	core->state = IRIS_CORE_ERROR;
-
-	mutex_lock(&core->lock);
-	list_for_each_entry(instance, &core->instances, list)
-		iris_inst_change_state(instance, IRIS_INST_ERROR);
-	mutex_unlock(&core->lock);
-
-	schedule_delayed_work(&core->sys_error_handler, msecs_to_jiffies(10));
+	iris_core_set_error(core);
 }
 
 static void
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index f928c27cfe08..9bd3b005b054 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -275,19 +275,10 @@ static int iris_hfi_gen2_handle_session_error(struct iris_inst *inst,
 static int iris_hfi_gen2_handle_system_error(struct iris_core *core,
 					     struct iris_hfi_packet *pkt)
 {
-	struct iris_inst *instance;
-
 	if (pkt)
 		dev_err(core->dev, "received system error of type %#x\n", pkt->type);
 
-	core->state = IRIS_CORE_ERROR;
-
-	mutex_lock(&core->lock);
-	list_for_each_entry(instance, &core->instances, list)
-		iris_inst_change_state(instance, IRIS_INST_ERROR);
-	mutex_unlock(&core->lock);
-
-	schedule_delayed_work(&core->sys_error_handler, msecs_to_jiffies(10));
+	iris_core_set_error(core);
 
 	return 0;
 }
@@ -1067,7 +1058,6 @@ void iris_hfi_gen2_response_handler(struct iris_core *core)
 		struct iris_hfi_packet pkt = {.type = HFI_SYS_ERROR_WD_TIMEOUT};
 
 		dev_err(core->dev, "cpu watchdog error received\n");
-		core->state = IRIS_CORE_ERROR;
 		iris_hfi_gen2_handle_system_error(core, &pkt);
 
 		return;
diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index 343e44c6b9c4..6f02bb629867 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -251,7 +251,7 @@ static void iris_remove(struct platform_device *pdev)
 	if (!core)
 		return;
 
-	cancel_delayed_work_sync(&core->sys_error_handler);
+	disable_delayed_work_sync(&core->sys_error_handler);
 
 	iris_core_deinit(core);
 
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c b/drivers/media/platform/qcom/iris/iris_vpu_common.c
index f277120e80ab..1ae81d0c2b6b 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
@@ -234,13 +234,17 @@ void iris_vpu_power_off_hw(struct iris_core *core)
 
 void iris_vpu_power_off(struct iris_core *core)
 {
+	if (!core->hw_powered)
+		return;
+
+	core->hw_powered = false;
 	iris_opp_set_rate(core->dev, 0);
 	core->iris_platform_data->vpu_ops->power_off_hw(core);
 	core->iris_platform_data->vpu_ops->power_off_controller(core);
 	iris_unset_icc_bw(core);
 
 	if (!iris_vpu_watchdog(core, core->intr_status))
-		disable_irq(core->irq);
+		disable_irq_nosync(core->irq);
 }
 
 int iris_vpu_power_on_controller(struct iris_core *core)
@@ -525,6 +529,7 @@ int iris_vpu_power_on(struct iris_core *core)
 
 	core->iris_platform_data->vpu_ops->interrupt_init(core);
 	core->intr_status = 0;
+	core->hw_powered = true;
 	enable_irq(core->irq);
 
 	return 0;

-- 
2.47.3


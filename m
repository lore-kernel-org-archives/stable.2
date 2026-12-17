Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490693;
	b=mfFqfgHESe5BilgY5AKvTSwNsE9nWSnetc9jDOBR3JMSNwMQd21Ykjt6e6avi4gIj2Bf
	 MGBZo9YIUQeMBBZumJvUjXDO6MMGK68CyCKmidqt0KqLp+xzNuxAy+Soeb5FA7MZf05H2
	 NmVdZdf719hWqO1dstwbgM96rl1keeiezB5tIbQbZ3zv95gyyT5L5q+5DuvVdXhy+0Sno
	 coewao0ys39Ru417kPm9GrGbGVGtH1PJgwQ+0q/eXvM78f4edJLWIr5/DHJ/K+6BtoB8S
	 YvI/T1DytrDDZGLnd+/G5+/tC5f0ZrdzQTWqo9COyi6wG+LVA+NCANo1cccL0s8DhCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490693;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=D44iqatTDd+q+Y6wZBxbky4gSPMYb/wI4cCFsL1bXFs=;
	b=AbDJxp4WQUtt1sVVeben2fyds58h6Z7pnwQJz6ZOS9txfIxItuCGDpKgzX6o0CWcVoXj
	 VZ2Ivcxzz242JC1wNy0uvj345tB1gU7zrVagXXQNu3pY9dg21Vw80PrgNiIXuk3NRs3c/
	 slX0OrSh+B8UQshCeWfv51UDVOO8XfS0KtLO+PN4x2Oy4XkZHlUtzjcqdFuLvn8+FItZl
	 pnwnzwgvLAMM/QDYtRR2Jj/8jpo7csjrwjSqqJR8uCSsHE1t5GJ1kP20IcW4CiLR4YAxp
	 SASrG4eh8QLkR0R6dvQxxTb/hSb4hikHipUzAKZ9F951rjFkLynAYXPL/hxOj6/zxcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hgeFXXni;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kN5oI2jx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A04606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71A04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hgeFXXni;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kN5oI2jx
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b2Zl264324
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:58:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D44iqatTDd+q+Y6wZBxbky4gSPMYb/wI4cCFsL1bXFs=; b=hgeFXXnio1L58EaQ
	zCb9fkGS2v45JKlDtFBqoq25DtZd4zQYPK7b7349xGrZydfssi1n8gAHUjVo49dR
	Ws4Loe4E7WpVft4wYJlw1x46GlBOh6qT1/Q2/EFh2GAQoEB8oOfZ6iO8DGmmhU06
	YEugur0s6fzJcWstcQGRWWn/tlH4ksjChHBqUpzb+2hRWm93HuEDrKQ+Ky1xo1CP
	g11GjgWtw61WgQk6ysFTTGEcNHobTRxu5OZcES79jetcV8v0XBXMjgCejzBdYMWJ
	hRXbkLoKZ52fo2DOBDsmTvrbO4qnDK8Ef+dFZI/SVNwTdeAxq+QwVrluq4P1MTof
	AuQCww==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9curn9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:58:12 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f5319947d3so7616445ad.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 22:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797490692; x=1798095492; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D44iqatTDd+q+Y6wZBxbky4gSPMYb/wI4cCFsL1bXFs=;
        b=kN5oI2jxgL2dPCewy/juQCWxfZjupD464yoNUDsmNFnfI2Yy3h/ETPFDFn54KEIHz5
         7KoF83HqtEU+F+eL0VLOxekLJSDrxQ9h8/V2OIXlm2sZHExgRhPUNk/Q3YUKioda80RS
         /d7N39IFBvXu24thzB+GeWYjBmPAFsGL0YA8gt/mAEbFoWjRcg+p6gotLchjgjPBOYi1
         TSIU7QzmJuuFfjKuq9mZSrfeeXZqy+CKXEoOYwaFCN0hrvOuUTsYRu/CWs98yEfpk/+f
         5sdWCnO67r7ivemSODI9y7nurkyQ68j5tWPJpVDU+XQmbJz707oqqdG4720NWb7gltcz
         Ftnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490692; x=1798095492;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D44iqatTDd+q+Y6wZBxbky4gSPMYb/wI4cCFsL1bXFs=;
        b=qNmBQYPFSAPgpGw78r4U8eLqlEKPlzoYcgn3EEUJhweXn1Fpb3uBCZNXXm3XyM9P9g
         Gc2InFcwMonAqc0PVeTvFgklnaJsXmBFJsrf8SJ7LY+irKEC6QNvN0XapUm9qeadWHsC
         iQDiYaBabTN6toV7vHaDT3xUpQCPTzqztc+1WhCEmpKF3YgzEMeMjZO3vvMzGYP3Ds1D
         85a+jBX5VmwLmIvVU2M43pF7LPi5GmP9xsxZchTq1XOuHZkcPip9VmIThFK6f5RKP/2M
         opcS+S2LRZCGLkuBdXDz/cEq0wjGj+RCe7ft4xf4qHrvRHUCem8T0HJ8i9qd1eVql/a9
         B0Tg==
X-Forwarded-Encrypted: i=1; AL+hErE7SX1v1zHld58riSICBRii9kUljq7mxZMao3Dii4GRKauPvgJpRyX6SOm19oFHqjAN74KfhIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrr9LCNEPGJC2B1k5inGtcBUJomRhDohJ66gdRnba4hPk5Tmia
	UzcdwerSC6Y815SMLH4WLnke2m7Gvjmo7KpgQaoOMBkA9CsV+JvaYhdIOwn/uTeRtLCushfTWWD
	W5Ozh5MZRyO0D6SfP4CCOViMhcNDcwsQ/tfvrgj0we4W9zBpPqAaZyqV4eD/3JOEU1D4=
X-Gm-Gg: AZFdTZe94IIw6huC8XHUR1uIBGZH+/xlGLV3+5PP5L7tgxKLIZTcTaiRP+l0a7FPwgN
	qbsJmWF+EOq7YeEWSQQJeTjAC4aRvoZfzcKsDOThecGXxgFBiP2tQACFNle/C5JrnW131UrvU4y
	SdL1CZPKZEKfdl4aFEJrCLF5GwvmeLIE+dWaxzawX/oT3ZXEPuqW6d/60uidjJqr1PIPg1+Tl3N
	qpfd8yUSZ7m3maee6S7pCx8IFYEn0d3yTZ9shrOw5IE4x1whm9BPOaBq9sg4mq9XGv3KhiVLMaL
	ltMM84BLJ0srP6qz5WYsHEYwK+Ytyfxb7wB003LDeKbbU5uhCW5V1VhNFp4jv219AZxBuj0v+jn
	ge6UWAXNVm7hkp146OLpJ6BEklQ9Dy08C1sYhH3v/4YNvPqlNs8VYbW7ttRuriO7ZIR9wo+jfrE
	qlnUz/mdMj5sqFNtuve0dUv+rVw8Sr8hySrfNMZnqunxLhShjMdA==
X-Received: by 2002:a17:90b:37c6:b0:3b9:6982:78d with SMTP id 98e67ed59e1d1-3b9702a1ed2mr659401a91.56.1797490691983;
        Wed, 16 Dec 2026 22:58:11 -0800 (PST)
X-Received: by 2002:a17:90b:37c6:b0:3b9:6982:78d with SMTP id 98e67ed59e1d1-3b9702a1ed2mr659390a91.56.1797490691500;
        Wed, 16 Dec 2026 22:58:11 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951dad0aesm4247988a91.2.2026.12.16.22.58.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:58:11 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:57:52 +0800
Subject: [PATCH 2/2] coresight: tmc-etf: Disable the sink when a sysfs read
 is in progress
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
Message-Id: <20261217-fix-tmc-random-crash-issue-v1-2-72d43527fa98@oss.qualcomm.com>
References: <20261217-fix-tmc-random-crash-issue-v1-0-72d43527fa98@oss.qualcomm.com>
In-Reply-To: <20261217-fix-tmc-random-crash-issue-v1-0-72d43527fa98@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        Jie Gan <jie.gan@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797490680; l=2891;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=5UUFlZ1C+xXZpkGP+pb7Ec2L7ufKt1NtYx4ajJMulOY=;
 b=d3A1ip2ibKtV2LIlAMR0haVOVDbpAk4gTg0LH8oulgJclfCg9fQMZdjvGVEmWMs1So7mPQcf8
 80XWJG987AnCXg/aDVnAJ34m6spm7hGoSJoFJH1IJEogp5w7zokjC5n
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b238804 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=PowdoLhcjn69gdlJ:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=sfEtovka3xb66hLfISwA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfX0/xX9YDBk/CQ
 MrJbHUh6Dw3/59U7K5eRRo47lriIwNfUL3CrHLLKozoeJ2awrb10owawCC174b6EgwXf5wrJC+o
 9b+OERTNPCfuoxc09QMkDJhJMGSagEE=
X-Proofpoint-ORIG-GUID: FINpzvEqnEIIJLJsQvYFgJ0w2aFJO2X8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfX7Z5cjaKi/NFi
 FKCd/RopC/14P8F2bOOQLf6Nk8EU5Lr8cWRxqnnNgetKECi/7yPN0r+j7V34Lih1uWeChir1K2z
 Fq5dtd9hrSOB8lll+tnjcH4PuOx7ksI6WbbPBP9e+uCYFlI3KZn0qFxTUa4VH5OWavbMrAxTtl3
 c1uiwyASBJgVmLvK+oV0LyJL87s6Yh1tVX2Aj2SSN854kM2qkNlg9SqktmSjiPu5nDU3X2yPzyq
 U3EshQCQu38NWvx9XsWnHVF90W7ITLfj33S8Qrc8S7DXBGllFGbb+wayKsBStOeoB6B+vzjWrRF
 qfovoItJc0CbfYblUjJObK42veNNh1JK14oCZUrUvCBTfmypZfBTF0m2gMlKtjN6bRgBg6M+z65
 T8gfhPln4G+lqp4ASRM2h4le5jMuduPrmmTLmh11w4TM5cF+THhh+suPO6wVVUK3SL3Kmc6Ll7U
 9MH7okMUIt5GD8Ct0qA==
X-Proofpoint-GUID: FINpzvEqnEIIJLJsQvYFgJ0w2aFJO2X8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170027

A sysfs read of the ETB/ETF stops the TMC and copies its trace data when
the sink is enabled in sysfs mode, and restarts the TMC when the read
file is closed. If the trace path is disabled while the read file is
open, tmc_disable_etf_sink() returns -EBUSY and leaves the sink enabled
in sysfs mode. coresight_disable_path() ignores the error, and the path
drops its runtime PM reference on the TMC anyway. Closing the read file
then reads TMC_MODE and restarts a TMC whose clocks may be off, under
the spinlock with interrupts disabled. The same sequence on the ETR
takes a synchronous external abort and the system is reset; on the
ETB/ETF it was found by code inspection.

Disable the sink while a read is in progress as well. The read has
already stopped the TMC and copied the trace data it is reading, so only
release the claim there, and leave the data to the read. When the read
file is closed, the sink is seen as disabled and the buffer is freed
instead of the TMC being restarted.

Fixes: 6c6ed1e244c0 ("coresight: tmc: splitting driver in ETB/ETF and ETR components")
Cc: stable@vger.kernel.org
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etf.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etf.c b/drivers/hwtracing/coresight/coresight-tmc-etf.c
index 8882b1c4cdc0..8bb74a6aa76d 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etf.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etf.c
@@ -337,11 +337,6 @@ static int tmc_disable_etf_sink(struct coresight_device *csdev)
 
 	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
 
-	if (drvdata->reading) {
-		raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
-		return -EBUSY;
-	}
-
 	csdev->refcnt--;
 	if (csdev->refcnt) {
 		raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
@@ -350,7 +345,18 @@ static int tmc_disable_etf_sink(struct coresight_device *csdev)
 
 	/* Complain if we (somehow) got out of sync */
 	WARN_ON_ONCE(coresight_get_mode(csdev) == CS_MODE_DISABLED);
-	tmc_etb_disable_hw(drvdata);
+	/*
+	 * A sysfs read session has already stopped the TMC and copied its
+	 * trace data to drvdata->buf, which it may still be reading: only
+	 * release the claim then, stopping the TMC again would copy the data
+	 * under the reader. The sink is disabled while it's read too, as the
+	 * path drops its runtime PM reference on the TMC, and the session
+	 * frees the buffer when it ends instead of restarting the TMC.
+	 */
+	if (drvdata->reading && coresight_get_mode(csdev) == CS_MODE_SYSFS)
+		coresight_disclaim_device(drvdata->csdev);
+	else
+		tmc_etb_disable_hw(drvdata);
 	/* Dissociate from monitored process. */
 	drvdata->pid = -1;
 	coresight_set_mode(csdev, CS_MODE_DISABLED);

-- 
2.34.1


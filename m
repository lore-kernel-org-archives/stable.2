Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281168;
	b=XxFjjHSE3stgPK0WklwltE1BUS2VV9z4QcYvwCVW+MyiPKtemCGMt8qNilkofj7MBIWq
	 fsegq/nnL6N1nB9yRPjqKH/ePmqbaWgF/w0CFzugeA12o8FXgIZyXTgt1q65blDR+5Lzt
	 nod3/8nhiA+aItAR2lWsTJqqWc3gKn2tNXB0s9lL2+0sT8Fj9a6NvEBEUxK1JcpNjHIag
	 6MIFtLeGSs3AScJwT3YkJIFDAPFwKWWVKGwRZowEi2H0c7oAwre0ScuEpUyo2lCIfkUQF
	 gvKo9BZYhPizqQlM9Da96CijWswQABBBofZlKYUk/Qh+QuWHPMd7XCcjEowTGm4CSVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5x8Eb8rLGQ4gmLgdG7ONEUbTLqm1e4b7U1VgKiAP2qk=;
	b=NRwbTr9fd2G+zHutUZ+JDWunHOFZM1QgHgyv0hJEiTRHaR7qMAkRd/qUvlJrurftgJcm
	 wh2lTXZuOk6voI8CbQQlEYsOfu6jAuIIJZZz8CXZpumJ6Mz28Iw6NO394N/r/vJ9qQRNg
	 sm82zvo8G4FZaPm1bu2V5RykwgvlZ7vxZ+G6fV7pSxCaXgXz+adI2YA9HKWGH8eAzCT5H
	 TvIjY6TgaJNT0Lsmjn4oJlsuCnN+CVVxKrnFCcS/bTW1nqZcO5fh1WRyjjBZ1NL55xQNp
	 +yxqBrt0v/jk4shpQWLONdl+kqzqchBHNP7cBw/kEUSBGLNu7Bz60YzkVr2qkmjXs6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NvpWzu/t";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kmObbqV3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00017606A330
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 06:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00017606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NvpWzu/t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kmObbqV3
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36k1RV4058644
	for <stable@vger.kernel.org>; Thu, 3 Dec 2026 06:59:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=5x8Eb8rLGQ4gmLgdG7ONEU
	bTLqm1e4b7U1VgKiAP2qk=; b=NvpWzu/tLzYdqPDTNG6LyC1dwndqkEPKJcadph
	Q7ztkGfQk7XDWQj2G+pEnq5a/cJoPkM9hp+g5Ud48a72+99yTAc0Utf1Tx1iFWyE
	HfLm43YbAeMe9AZl29lgXOuBenIxTA0Wlh3YKft4EolcykrGSZt8HIkkaiXO6MWv
	+p9HaeZEOhLRLs7s04gVUWgPQSbj0RCjjQhuhaZsRqJDVkXBxmAlBAEpLgTJ1vrO
	/2lvmo7RYEBdZZ7tnQ1Hi5gqklw73I1SHTTDzGJ8rNPSnyNuM0lYfHvsTZzAFheK
	Zwlu1M5At7M7D+y/FyFNEaOUx6Ai0TNCWONUE/xB9zkSzdUQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqg7et-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 03 Dec 2026 06:59:26 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdd77f53db5so6919346a12.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 22:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796281165; x=1796885965; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5x8Eb8rLGQ4gmLgdG7ONEUbTLqm1e4b7U1VgKiAP2qk=;
        b=kmObbqV38u76yc6ib6skp2kCZmTpUBYFUfeKKuMrAcVHwMQO54FyPMG6P17Ll+KXuD
         NrWNxdT5cMT8RFOgNDG4lD7ukMRcQqSQAf6b7mVlMM29TbDeUXDyn5K+5eFAeJ8Yf/Wu
         zdiOsQXHWcB8CcCBzE4+nEqAl00Ot5Je4yE7MfB8FgIEQ/UC+HNX1LWx9VcrMVEDc4Wi
         HWSvKUTieJsIjXr/lajrU9RoKMliJkSa6KG3Bgg9g07OopX04wiYB1qVsaZ+Tdy+RD8o
         V5fcXg7qgY8OBnmxbYdghFK3jG7wWdW+xYarcETezdp5Zki5nlji2haIMAovJbelNTlp
         KOsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281165; x=1796885965;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5x8Eb8rLGQ4gmLgdG7ONEUbTLqm1e4b7U1VgKiAP2qk=;
        b=S7tp9VFo6EECbS5RxfhK5tuCO8hRdafaWOE3hcJaHljXTIrlXO231Lxpz3/AOauILr
         3LbbuA+IEx/oJOXdu/b2podLN1HmZ+L92tB79BMDXswY2iVnWHfn2Hd2OHnM9zAhSHn4
         C//HqbO5Xcky/Ba+9K/c/wAw0Gq3QLkeONRo9ypoROg7HutRSU3FoDzGaQMWgmxraShE
         mESZ/lVTTeIpFkT+hitVdfRsUaf3leevCfumaSxIFMWeKt+Zgom0pAo8djoWb921PKDt
         4Odw/ZDQnvO6JcWkr5xeW5p01uZGG2jTaZwzk1NXgE4j1imUVg0JKne/2Q/8tKjlxtel
         qFrQ==
X-Forwarded-Encrypted: i=1; AL+hErGKjVoZ1Cfg4oO7MwapiXNFlLH3kyaAHb/k7P5xEl7q6hSDVLdYz8LRH1IiMh4l1muGr833Sb8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8b1bAMqFokfFEWe3QHJiZs1dMQoJFt5Ma7jy7OheFYfyip4kC6
	Hp9h9V7h/umPM0rdbO8LCjH+IxW615RHzG0poDZFKFERXBw5kOJ53ycNfItQMaXhHcMCxJEt9hZ
	UY8cxD/6b3NpsJaRrNOI7kx77ECtPHEkqTRVRgqMFBRumtD0q2fVAEkWBZBg=
X-Gm-Gg: AZFdTZf1gIFPmZELPR06vwkoMoveWCk3B0EsY7ptwZeT7LZZDtEGHhdd8qLJLtkzAvP
	jP6C2mDar71IwH6Lyo4z6h2JeUl42w/tZ1gNv/VlkMBSDrTpgFGHlpKzu4KZ70F64vES2t1u2Us
	15cbOvIq/fK78aaQqsWicTaJaMkNM0jGQ/g1g2bmhMhKBqZzOKJJA/5Niy4evDo0BY2nPLnDfPf
	ZAENTYoWi+Be1q4DXcTkJM514oSDZllU+71wPiBmXrQq8VqDqYUa01jJa4YMK1XxEG3tl3SMkaS
	BA59bhcSUjFjEHWazKIku1kxKBdZSG3uJSyv7KTMoysCkg28/BP3VEAKTxTUQc6rqSAurwvBYch
	ZnTHaLXh3GCQ+uqoZ6M9uPUX+SeYCpmO5lS+n0Rm/fQkgUfaQ3tl9UJ8q2huUPbPsrwyGWh4UDl
	PLUY8rAO4=
X-Received: by 2002:a17:90a:d2cf:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b41c8fed4bmr39798681a91.31.1796281165449;
        Wed, 02 Dec 2026 22:59:25 -0800 (PST)
X-Received: by 2002:a17:90a:d2cf:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b41c8fed4bmr39798672a91.31.1796281164928;
        Wed, 02 Dec 2026 22:59:24 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm2886842a91.7.2026.12.02.22.59.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:59:24 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Subject: [PATCH v4 0/3] media: qcom: iris: Fix IRQ synchronization during
 power-off
Date: Thu, 03 Dec 2026 12:29:04 +0530
Message-Id: <20261203-fix-disable-irq-safely-v4-0-2774a9e036b2@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADkTEWsC/3XNTQ7CIBAF4KsY1mJgSn9w5T2MC6CDYqpVRhuN6
 d0FjdGFZUHywuN7D0YYAxJbzh4s4hAo9McU1HzG3M4ct8hDmzIDAZUUQnEfbrwNZGyXnuKZk/H
 Y3bksLfhaQiOEZenzKWJqvuD15p3pavfoLlnLjV2gSx/vr+VB5t5npJ4aGSQXXJW1qrw2Glpc9
 USL89V0rj8cFulieWuAr5bOpAZJa1AWvmocoNcTWvGjgZjUiqyB12UlC62c/aON4/gEMu0v/3E
 BAAA=
X-Change-ID: 20261004-fix-disable-irq-safely-15b2f712800b
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, stable@vger.kernel.org,
        Wangao Wang <wangao.wang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796281159; l=2577;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=Lu7eIG02aH5Z6uDk9HEsD3TJrVp47G9GrE9kMjZVONI=;
 b=79MAjAAU/QliBQEGjNJTfHzXicqnAn6SWc5l6CtCv+DH5GDeT7Aq5DVb7qKWLUmW472m1b2j4
 UTuQElQaXysB3CfSyq9M3+EZk0vYWuGkoEAub9lwcwrBEQWeGmbT9J+
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfX7ZrrEXYmHvWB
 VlJOBNRKZna0T97EMcEU2b52gHzzx7qSfqJIOUztG0uN95YoBY/wq2bIuGRgstYqIMwUDRN852Y
 u8fI2jmUKC5IU3eiaJReVLy4rLEa9BllVbfpxtOqotpUdPGSlJfCVjC5HWhU8ahEIAwRLnZLRUf
 H1ZN+NjTHyHYvGtnfA2jwWIDO2FXMYPV8nRjEEuDKmBqVkKjPSfjV8rR3ffVUDI0/aLVx0N0Pms
 ir4wqVhdOp1O+N4KL4AKE6z0IV8iwu65TqLohmNITJIcUt8dprxC3CltbOYs9mRWYAd+absn6QP
 hWSLDGIH7XQ7M5iRoJ+6ViezrUAtsLIISlP2wiRkpENjFs3ueteJwwFBfYct4hhvKi6k6sp1/wv
 qhhdRJkg2cEZPgRbwDDUAHqLV4zsbh8yly9IeGtO2/LValSLF3Rm1+r+pIam/HDVQYqeG9cB52q
 jDLwfLuFL1/cQAuRPzA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfX84FRsy1OmouB
 qBZbJYXeatEhnXMjLWJur2MOpnxXPQCAEsl0ZS1hV1h8FVanU5LjQ8JDfoPh0Jx0QKXXces86G8
 8f3SbzzGJXddw1NfqieH3gGXLQE96Z8=
X-Proofpoint-GUID: 0qtUIuFMuddcO6m9D-KZTAzLmK4i1_uY
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b11134e cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=P87UKV2BOb1Sjn_7k30A:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: 0qtUIuFMuddcO6m9D-KZTAzLmK4i1_uY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030027

Commit b9c2215bdedc9c ("media: qcom: iris: use disable_irq() during
power-off") changed the VPU power-off sequence to use disable_irq()
instead of disable_irq_nosync(). This was intended to stop a queued
threaded IRQ handler from accessing the hardware after power-off.

However, iris_vpu_power_off() is called with core->lock held, and the
threaded IRQ handler (iris_hfi_isr_handler()) takes this same lock. If
the handler is queued when power-off begins, disable_irq() blocks
waiting for the handler, while the handler blocks waiting for
core->lock. This results in a deadlock.

This series reverts the commit that introduced the deadlock and fixes
the IRQ handling around power-off. It keeps the IRQ disable depth
balanced across power-off and power-on, and makes sure a handler queued
around power-off does not access the registers of powered-off hardware.

Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
Changes in v4:
- Masked the watchdog interrupt instead of disabling the IRQ (Bryan)
- Dropped the wdt_irq_disabled and powered flags (Bryan)
- Updated the commit descriptions
- Link to v3: https://patch.msgid.link/20261120-fix-disable-irq-safely-v3-0-82f9561394cb@oss.qualcomm.com

Changes in v3:
- Used IRQF_ONESHOT and dropped the manual IRQ disable/enable (Bryan)
- Avoided the irq_disabling flag, waitqueue and unlock of core->lock during power-off
- Skipped the register access once the hardware is powered off
- Link to v2: https://patch.msgid.link/20261111-fix-disable-irq-safely-v2-0-8e13f68c2ef9@oss.qualcomm.com

Changes in v2:
- Added new patch to handle the irq depth
- Link to v1: https://patch.msgid.link/20261007-fix-disable-irq-safely-v1-0-45746f9a92de@oss.qualcomm.com

---
Vishnu Reddy (3):
      Revert "media: qcom: iris: use disable_irq() during power-off"
      media: qcom: iris: Fix IRQ disable depth imbalance on watchdog interrupt
      media: qcom: iris: Skip register access in IRQ handler after power-off

 drivers/media/platform/qcom/iris/iris_hfi_common.c | 25 +++++++++++++---------
 drivers/media/platform/qcom/iris/iris_hfi_common.h |  1 -
 drivers/media/platform/qcom/iris/iris_probe.c      |  5 +++--
 drivers/media/platform/qcom/iris/iris_vpu_common.c | 13 +++++++++--
 drivers/media/platform/qcom/iris/iris_vpu_common.h |  1 +
 5 files changed, 30 insertions(+), 15 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261004-fix-disable-irq-safely-15b2f712800b

Best regards,
--  
Vishnu Reddy <busanna.reddy@oss.qualcomm.com>


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293349;
	b=jyIpkxhTIwoJ6hLp+ZjoBuTuk2o8vMAYiR7VBIcCJy/kaH6BQhNvxxEfY4gW3KB2oDTK
	 vCQzyBhh6NuZzb5BVUIz0g+upyGvbBVQ4mTXQn2FIV2hKI+QeM66X2gGLwBJfKKmt+EQA
	 253A/4203k5k4JVwSEr5GnJAcIlp0XQCyjYQHijhOuuOjb13Xtu/YctGrfyG7yM+Hs8sl
	 96cbfg4N6M3V2O4LXiowJ2oKcVQT4kjGXbZjAfGml23KzwePSQNeNTo1rJHRCyKEk/Xbk
	 BWdrSVip5IfgQYXrcE4uuEho34b7PjBWGQpcuCZ3RUXEhCkEYa6hpocQmc14bWF4Fmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293349;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oHRXqiAKjRR0Z8aUzQclPNsBo9fMpUiduRC1RDyJLxE=;
	b=ACd4RGoSbeDfdaAw5tMC2MmzaTr8r3KeIx6v9zmI0vP0oyv0RtyH7mHR0k9i4z6vHsVO
	 LoCEltMTorc3kg2JhiYAozX6q5Yq2xlR0sFq5XJcbGlN19sMukZUmfqh48qPeJv5nrTJG
	 /UjYkBvFRM8+nqUco+KGT4J0ENl24+tg7fi80HFGDsrogvhEipLHLgpZ2vmizj8aNKaSW
	 84RipWTBuvfDj9HDl+qabqfCmpRs7PnkIHs5ZsQttbrsGnp2D47csHFuLfANLyfrqJAJ8
	 /rl8Q+PpBfeAuurcnALJIBU0JszRw5fqug2jgcXYvOmHVrCt+p8zxBweajpaZsciLZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U82n5D7n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cl2gXvJu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91F4606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 10:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A91F4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U82n5D7n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cl2gXvJu
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGaJS3324016
	for <stable@vger.kernel.org>; Thu, 3 Dec 2026 10:22:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=oHRXqiAKjRR0Z8aUzQclPN
	sBo9fMpUiduRC1RDyJLxE=; b=U82n5D7nAzGKlsEkftpxV7uUuQbym6Qjb5Go/+
	iM6cUbss3DRz+N6fdTQRGrJuUbVo9NczLqh8ap69mWf+TqPY1EYXYXCheMHiXYng
	mO71Tx9jIrLRXZ9drhGQninUFwoCF2c5pSIOGnsRx/oNbeUp2HaW+3ffgtPKjqpJ
	1Lw+GBLElKcHvKff4CGxIiECK632ZI5pTnjNP9haJ20b7yDQElqf6xzdqQl4TPpp
	MnnILg4eY8HI3U0uJVvQ5hJxSpofDSibA6pciRqBzCxH6C8cS7joULq6OEkoibVF
	fi8kJheLy1ie1dVyQRQiJ5Q3ahP15whi2wlqdqjUNSLccdZg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y79b2d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 03 Dec 2026 10:22:27 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cde9044a96aso10199258a12.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 02:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796293347; x=1796898147; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oHRXqiAKjRR0Z8aUzQclPNsBo9fMpUiduRC1RDyJLxE=;
        b=Cl2gXvJuT7owt7GrDVyKH3qfEz0EOAFz3pTzExE8abNZ4MrhNiFQ5UftDDlZN2Clmf
         VACPCZ93oC2SXQgsf7q3/yxvatUi1VVYLzV6uUYxIInR+ANoa4V34Rrzqpjofcd+Cpef
         Q3qI0Hgmhs6sjFG1Al221sY+VQZ9WfmxkJRzwhUWgeC+05ItNF9X0BoNMXn4wwheko2z
         fWyxz6TRYghBTh70AKWeVBx9flZTdPy7EbsGmlEG8d6fr+ReFK3Bb2EEJXm/qs2uZNBV
         c8ozYfO4deDpTs4NDKFF6OC1+UmQJNEd37mFHMWJSh/qW7Oisp9R+yFS8YnCDFynw2ll
         5pYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293347; x=1796898147;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oHRXqiAKjRR0Z8aUzQclPNsBo9fMpUiduRC1RDyJLxE=;
        b=boNKL5qzMIK9SAIu5UbM8YPNEHg7wr4ue7sRXXU3Q/UScNSf2BElkrIezORCo+uzjR
         BHHrYcOdA5kEu34QfcpwvOsrX25hPO6bcOZ124KrKpcgLqDZ4F3BskkqpCYPi4Ha4yBH
         H+acPRL9fAIMh4EHt/4gZHOG3SEn0+/+gked2UtgcoypLh84AF4shFuK2lDUZCUrwc4b
         jtxrFZ/htPBEnwbCarr1uwgDcBwmPmM6FxNwwVRbu+Rna5hdLSsgzSyXfWJfiVHzrHyJ
         j5b7Vw2Xz1U3S7Glnmm+NlZMbhwmFPF+uhnkOd8oF6qVPDcQvx3s5H8JHD3zoeOqbe29
         OINg==
X-Forwarded-Encrypted: i=1; AL+hErEi4OuVFmhZ+9asIa/dLq3+ZeJQBHkDD+RRcqbWsmFYb/bsHkupM/S4LbfnaLGdSFPo04lbjBc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ofdrmWPKsr/vjNReaO4mlwIsak8s3PAm699BEwSyKHPJsYeWl
	DF+2UJylfsD34CUQoMnIMOZcFU2fxAATb4ZAjTctkWji07eIRh6Q5+0wcMxnQ7uvsc8bCQqCy2g
	WDL/86/8h+clre5E2hNV5pZBkXF1aAvhUU+BKEv9+XgzJ7S+ZHLgIq5QA1TM=
X-Gm-Gg: AZFdTZfE17WoxnDm5a06+Psbx/F4XzBb5oYqdoLBEAgXFLH71zkvQ4Ug9uFY2bJwd29
	+oKMYg13ofcUwaxDENkQuXuke6txnBu1QoilYPYdAv8lJKPb3BqZNmr/TZXcVAJXhLwYTpsaK9F
	ZfTlboEtga8ncjxBAULHFqyIiX1LFK55y/JW+g9yMU72JREt0mEXorHFuhTl9UqxeLCi/K0k2QS
	c/NQg848mYv9xzKV4EqIBXk1ryY4Ql8GPtI4NX3k1RxW7f6GKjnk09wBlI51tYRwv9vTSQxMtUu
	4YjKQnj19XcZreNSeh1vE6aA522iSLAUu3U2oJmFCu1W4mZjV2Ks66WSqlIJfTa82irn2tk/aXY
	E0BZ0t046RKdpP0711PXcM58eZHO5ievR4gwV2vxn5PzCGU4XPK0Od7K2KzCjj3mXZTFW8hktVt
	SftChT
X-Received: by 2002:a17:902:ef49:b0:2ea:192a:13b8 with SMTP id d9443c01a7336-2f03f1cfb70mr430252645ad.20.1796293346584;
        Thu, 03 Dec 2026 02:22:26 -0800 (PST)
X-Received: by 2002:a17:902:ef49:b0:2ea:192a:13b8 with SMTP id d9443c01a7336-2f03f1cfb70mr430252385ad.20.1796293346146;
        Thu, 03 Dec 2026 02:22:26 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f17040cc30sm37274135ad.16.2026.12.03.02.22.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:22:25 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Subject: [PATCH 0/4] media: iris: Fix core init failure recovery and
 iris_open error handling
Date: Thu, 03 Dec 2026 15:52:04 +0530
Message-Id: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMxCEWsC/yXMwQqDQAyE4VeRnBtwIwj1VaSH7Tq26WFXkrYI4
 ru7tsePYf6NHKZwGpqNDF91LbkiXBpKz5gfYJ2qSVrpQ+haVlPnVAxcFmSGWTGedYXz3KdOpqv
 EKEI1sBh+Q/2Pt7/9c38hvc8i7fsBqQBsNn4AAAA=
X-Change-ID: 20261130-iris-core-open-error-fixes-f6c32d92aa22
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
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796293340; l=1425;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=cZX/VQyFV6uQhLeO+Fr3ErwtWKZaR59LlrscI6+r6NA=;
 b=SGBSVCN60CLOXQbAqI3PXObXx0EaAzg3eFrx14GfXKD8o4ONSjpv1DBL7LPvBHot0+Ma2dzAP
 FUkqBivCEjrCoalLa2+X/o31YaEUo/WYv+07L7+iC00h13Ep3OHUDo7
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfXywgTzY4b0Xc1
 bRu0daAjn4RJs7bN0UrrYqGNauKW/tR3GzZVTl8vbIeqQHmfGcYoULZYpjQfq5KwRecT0HLb/mI
 KLX+NxcsDPEhVQfl5xdIZ6WckkaYYw6Qtef7yNY7g2eEF0pKcRpKP5ElyrGt8ZDU+rrpDssTC+h
 ItErjy9e20tDw+cNN5l4VPDnmjwtFE5nchOu3okwXRYe0NeaAtqAqzutDgVxOYrRGsTX17ahTa/
 Q3ZPbj8Xc3n6tVnc/94gfaDJkt2CHG4yHynzRilYZx4cW3uZg97/p02Xti5FZ+m0sf70nqfygog
 qs2lvYRmoe5PnZkEtYgGgFIWdUOLsgWuAinJPxUy0lsoRYztqqLQUzrcukV+exRu8oqszpAfrH6
 2p3rUpciJR2Im/JrUD2OQvmvr8aul8RpQ6lZWagKtf8+ikKPcghd75Lp0gwB57Q6KN1YEJt971c
 oWGN/GqIvMMuEew5PtA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX7CKNB0BL1MtF
 TCTeM6mv6I8cacBAS0kwBMTyR1g1ZXfemdOT7sGpFdPRkIT1EpW+a9R/q5qdNn8+yFGSs7AwPjR
 YCTVhS8j6S8bwXWS3cOsb48o7xUYviE=
X-Proofpoint-ORIG-GUID: 7qrvffsUFK1_uQHCuXwXZ0Z228PN8y6W
X-Proofpoint-GUID: 7qrvffsUFK1_uQHCuXwXZ0Z228PN8y6W
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b1142e3 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=VtsdGAVJt_niEtcScVAA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030041

This series fixes a few issues in the iris driver when the core is
brought up and an instance is created in open.

 1. Tear the core down when the firmware does not become ready in time,
    so the next open starts from a clean state.
 2. Fix a NULL dereference and memory leaks on the iris_open error
    paths.
 3. Return the real error when the m2m setup in iris_open fails.
 4. Drop duplicate defines.

Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
---
Gourav Kumar (4):
      media: iris: Tear the core down when the firmware does not become ready
      media: iris: Fix NULL dereference and leaks in the iris_open error handling
      media: iris: Return the real error when the m2m setup in iris_open fails
      media: iris: Drop duplicate defines

 drivers/media/platform/qcom/iris/iris_buffer.c     |  3 ---
 drivers/media/platform/qcom/iris/iris_core.c       |  6 +++++-
 drivers/media/platform/qcom/iris/iris_vdec.c       |  2 ++
 drivers/media/platform/qcom/iris/iris_venc.c       |  5 +----
 drivers/media/platform/qcom/iris/iris_vidc.c       | 17 +++++++++--------
 drivers/media/platform/qcom/iris/iris_vpu_buffer.h |  6 ------
 6 files changed, 17 insertions(+), 22 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261130-iris-core-open-error-fixes-f6c32d92aa22

Best regards,
--  
Gourav Kumar <gourav.kumar@oss.qualcomm.com>


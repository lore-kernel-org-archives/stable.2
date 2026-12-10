Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880078;
	b=kI1ZGkURSF0SNFxYvM2et4FNdp85E2R2HqgMPHqbVIcNYUZIhD7gwaNX3HgnnBZdtrjd
	 vFOm/7TApem7i7cQZtRyaofrh4bQGyZQvpWtpJ0su2YspGl9R/LKsPQVMoyOJSi4Dkh2F
	 /a7zR/1QxkqX28G0Eciow9FppGVQQ93c65B+adRpsRtESaNxsFig3BcWNdj+qVwCVXigH
	 PgEZjBBAYDgbPe9R9ncTV8hBUGnC0slsqxLJXbpLxPSvDV1Vs/T6GfEa3m9zXGwuHcoRb
	 Ktt4O5Q20UsDhS1Ioifn8Majo0QPGrJpfox3o53wJo92ho8A+zmg+cY9Rw/0BnphBBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880078;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LukJPJQRoaFBn/i7w1M+u/wz4UzLjb8Yt0FkGxXv4/s=;
	b=Bva8Av3Y7drjOKUE7CAk+C9SPx+0YrmEloMEtdZFAwoykLvWkUuW0r7cDXMrM2+/H2fu
	 mt/DkchVJ+vDnB1SQyfM0EgrsBks8D5yHHC8QxoKSRIUl5jPduFMkJyRIBf3saGlZAHQB
	 qyop2SbrSsA4TOI4jtbTHvEGE7Ehrh2SBHYbutwi65t37A8gFpmWvYsRkOzynnwOYbAAU
	 7wzsOWS7ziFuqU/CPsTKZGz2tBAJsFK6YBaJbrhxuZefv3yQcQDD9Q08saS8tTuOEEyCO
	 10oldXmNY6T6Pmk2ZTbs6EIYz3ZcSnifcQ2Kga0DmeYaWWIwPmD0MrqAmPZQsrxSDDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FCCgQizD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="bUcL5i/S";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277C4606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 277C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FCCgQizD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bUcL5i/S
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA1jJgV513623
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:21:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=LukJPJQRoaFBn/i7w1M+u/wz4UzLjb8Yt0F
	kGxXv4/s=; b=FCCgQizD9zY7R5BUEgXQ6fk4XM8kaHduyR7vRS9bjGo7U7hsA9P
	BURI/JYoLXgBDnFOOUyWrtnnzReyGMQygl7hY+XnF16PNCBay787WnkbmQBw0CmH
	2TBBmRIYvpD+1mezJDtX7PpLCdHMvz9MO7SzeNoDsarRQBFXQZcv+fwm19P/eF3K
	lzNo4XzrP8msCrsfkyMzd45rV3++dzNS+YBAkGg+xSxPOx1kUVbNjcpVG0uqV2Qk
	tf383YWZ2gyCMsJIA4FV+XOShRAZEkrdkMyP/Rf0QgGN4I65FLbvkTK7HKG5OKb7
	gGzz+KTWTaRA0YySOZmt+aks2zJvdX+YJTQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k25g1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:21:17 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8bb1a7b0e52so1384167b3a.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 21:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796880076; x=1797484876; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LukJPJQRoaFBn/i7w1M+u/wz4UzLjb8Yt0FkGxXv4/s=;
        b=bUcL5i/Sa0sdG3mRuYQ8ENtRL3FG6Knn/B5e14XnGvuU1oL9vr9pmbMyr7JolXVW2g
         VyCD0MOzGeOSwxovY9Sg9EdSkdeEgiPFwTzUQTC5hJeRPssV+T32UF3zWJmWPEnP5tIM
         6hfUpUUihtq/DK1G3gOgbfy1+CesRE2XkOFKyiUysT4+jnYKPLv04wh+5/lA5GTNew9m
         xNCf01S/EtmjJfQA7fyKjoaK2/sStn2orZzcklioxtjcmcBlCooc9pnchwDBxscE7X1q
         JIf1ArD14TuC2/Bc59BfpUWdi2k0/wCNBSOzJgTJlyNVFz7PcU7c/E3pGshH4e+PmjBN
         yp3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880076; x=1797484876;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LukJPJQRoaFBn/i7w1M+u/wz4UzLjb8Yt0FkGxXv4/s=;
        b=GQikGf77NXJ+1ECDkqI4lRALsoQ93FrKQdGy1Kj8tdNWR+4jjG1ELGmJqjVvSe0bPy
         qdvx5I+dpyx42wHfCf8fkffmGSQbvFw1gJ6pOnSicr0a1DbXDGT0MyBbIb2Yw81/mh/A
         zt6/7d1Um3ygAJ4TqoLjnBRR2J97z03o0jBEo7saKqPO3TthehvC65wax+STw+xhwXHt
         yl80VN4LpH99uOwLcOB4laG5Wbuab4w7kOG78I/g8UUEIZ3qiLNv21rSXzonjtJIOFdg
         wJmPmvnwkEKb5uJ45yosfcd1gbJ/t2Es4HEZkWHQBgKDOafMZxwBkmCzTa+6weM0StOH
         AtzQ==
X-Forwarded-Encrypted: i=1; AL+hErHgQ9pFOfQJXdVyDD+w8wdw/Xeg8Y5OOaohVEfyNdrupuQpaPXaqxUqmDvzUnrCUPq7EbaBEQw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4oliz6v305X4vHOBfN/GpbhSsamBILx9KIbtKh7jRIKP9MVhQ
	B+G/SjMvcAyO3xRWROlAk4wK8dbOIx20kbw0GjD1O52NRCzK6L2EjHCSmPraDuxRRmlhPTs4xM+
	XN3QnccOmNY2MWCemM3hK3ivwOrURWTtQjazx7c1QUQ9Qce90YTBN46cHTj0=
X-Gm-Gg: AZFdTZfwD0pYQeK/dMupj0/I2cjiO2WVkDTPTP9q/VNCue7cAMqsHMYE6OO530DfgNM
	U3OipoHNmx8scy8Bua8AuQ3hjpxpbnVVidH2en9UUriDR6AVykAZRdcClr2y+7xPFfAJW3IM5Jf
	l+VPxdf7iBLCpLBYCtTlUzrNRxXz4LdelVOl2FQVZRwadiG2GJX7I18vYkNh3oh0W2jLMhETIe1
	OL3+1JFQpAJGxapMFlPUPVVqBvC6Pd2BMurnZhzNHaKyGOK2Aklb1YUMjxLvGloDamepYS1GYbM
	CaOO14iYotuFgudHe8iiB8TgfM8M3yu+VQaXyFGU+2S/wtzKxrWRjMxZfRqhSsn1Vysa+ZrH2gY
	voR0qLQIwuE9tGN3/yy+WEfkusYS6OOPItupeXVxaWqvesG84AoZyWLClqD+408EhbBmr58z+s1
	FXaBYfAUPLw/vi2yAauILbUUsWf7LnrqvEIzEmNohqaP4/1ECjGhpuRNPywE8=
X-Received: by 2002:a17:903:3bc8:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f42c58c837mr51485455ad.37.1796880076098;
        Wed, 09 Dec 2026 21:21:16 -0800 (PST)
X-Received: by 2002:a17:903:3bc8:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f42c58c837mr51485225ad.37.1796880075664;
        Wed, 09 Dec 2026 21:21:15 -0800 (PST)
Received: from hu-sawahn-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de24fsm30229985ad.51.2026.12.09.21.21.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:21:15 -0800 (PST)
From: Sawan H N <sawan.n@oss.qualcomm.com>
To: will@kernel.org, mark.rutland@arm.com, anshuman.khandual@arm.com,
        robh@kernel.org
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
        linux-kernel@vger.kernel.org, ganapatrao.kulkarni@oss.qualcomm.com,
        trilok.soni@oss.qualcomm.com, ashok.raj@oss.qualcomm.com,
        jonathan.cameron@oss.qualcomm.com,
        Sawan H N <sawan.n@oss.qualcomm.com>, stable@vger.kernel.org,
        Leo Yan <leo.yan@arm.com>
Subject: [PATCH v2] perf/arm_brbe: fix shift-out-of-bounds in brbinf_get_cycles()
Date: Thu, 10 Dec 2026 10:51:04 +0530
Message-Id: <20261210052104.4141021-1-sawan.n@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: laLjWVkOnKFpiss9NX_okTssdBp6-qgh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX1lSOfH/9Dxo8
 U23GMXBN3wx63GTtS1qI0OHFlui/y4vllsS8MCLlWIN2Ih+G38haVM4Eh59dHleslKT5TbC4jsD
 inH6yWw4SEbW3NSrQNprGzaKx76HvxA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX4PytzEA35EQu
 ajhs0Alyu7o2jREujDQZrBClBoISARY0Vt9U0YclM8eecCZhWlum3tDmn7H2bL3z6S8ASLir9xI
 t0ufvKG3d7JTRZRTDZYWxDN6Pb1AmAbR0KEBpS6vJ/FzL8g98+BQD4t6UozbAxowMTCSI3d60za
 UNun8drN9iHgclz9HSUElC/xiIwUjoPW49m2fz0lKNWoVrrpoTq/V6RpzNbnOtglfN+yUs/HcOf
 XG+t13HpnJj+xjEFJvgME62Taf2YXiCg6VE3Df1ypvNgQCcsPMjKjPuMzCGuWaOd+cK0MBKytYt
 7/58dA7oI+Qaci/AJ4idEwffr3Lvc98zldxofXOy5BSUuWPj01mF57yJegr+NpkfSXP6glzxtrd
 alBtSYFKgdcaW4v3/qvsc5j7mmZia9HVZpRrWrvKiXHBDGG/5AKQTZv3IeOy7mnKFAdLUSNYIa9
 HXOtUFUcqe1VZWIGB5g==
X-Proofpoint-ORIG-GUID: laLjWVkOnKFpiss9NX_okTssdBp6-qgh
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a36cd cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=b4QbMQgcCY26UlbiE5AA:9
 a=zc0IvFSfCIW2DFIPzwfm:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100021

brbinf_get_cycles() computes (mant | 0x100) << (exp - 1) in a u32, but
CC_EXP is a 6-bit field, so the shift can reach 62. Shifting by 32 or
more is undefined: UBSAN reports it during "perf record -j any", and
in practice the shift count wraps, so exp == 33 yields a tiny cycle
count instead of a saturated one.

    UBSAN: shift-out-of-bounds in drivers/perf/arm_brbe.c:200:26
    shift exponent 62 is too large for 32-bit type 'unsigned int'

Since (mant | 0x100) is 9 bits, the result exceeds U16_MAX when
exp > 8. Return U16_MAX for that case before shifting, which bounds
the shift to 7 on the remaining path. The min() clamp is then
redundant and is dropped. Decoding for exp < 9 is unchanged.

Fixes: 58074a0fce66 ("perf: arm_pmuv3: Add support for the Branch Record Buffer Extension (BRBE)")
Cc: stable@vger.kernel.org # 6.17+
Signed-off-by: Sawan H N <sawan.n@oss.qualcomm.com>
Reviewed-by: Ashok Raj <ashok.raj@oss.qualcomm.com>
Reviewed-by: Leo Yan <leo.yan@arm.com>
---
 drivers/perf/arm_brbe.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/arm_brbe.c b/drivers/perf/arm_brbe.c
index 073d14584741..2ee0d8e0c532 100644
--- a/drivers/perf/arm_brbe.c
+++ b/drivers/perf/arm_brbe.c
@@ -187,9 +187,16 @@ static u16 brbinf_get_cycles(u64 brbinf)
 	if (!exp)
 		return mant;
 
+	/*
+	 * Bit layout: [ 1 : M (8 bits) : (exp - 1) zero bits ].
+	 * It takes exp + 8 bits, so exp > 8 exceeds U16_MAX.
+	 */
+	if (exp > 8)
+		return U16_MAX;
+
 	cycles = (mant | 0x100) << (exp - 1);
 
-	return min(cycles, U16_MAX);
+	return cycles;
 }
 
 static int brbinf_get_type(u64 brbinf)
-- 
2.34.1


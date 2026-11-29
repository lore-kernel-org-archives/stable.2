Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982572;
	b=kKLlxnLdQsLcI2wlLALltUqkovERUrXsQiSJ6WrlNQeEC9k9ea2lD0ewRlzemCA/TS5/
	 BH6i0tYUiMvn6VBA/or7jazoT1RzF3msd62PA72FBDyGS2BT7zlrOp9HxBu0+r9Qh60fs
	 1WSAWpZ9q2gf/SZ+1K0IvO16QjK4JXUEMDq7KBqMqY3sEQV5MIrkROYogIpWRhsoXCik9
	 trwuiEegWj3RFu7IxqZffMPkfhSFgec1XDo4KM8HWjyUzwNVl28u7VHfiih86K9dKDFLE
	 qFaNb4fMZWZ9MpxaMm3cMfV2v2skjeO3X6pS4eD/i6Z8cMCBusRHaZv4GgUXeGQTaSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982572;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ecfhAzwDgvi7Mldfgtfc90cpm9hNairKqKiH9MMmmDw=;
	b=N8D8y+WcHtYsb6kd390rh0N5B6bSMqtzKeNx/r8BxD4TFpiUsoXr/fWa0BIFfkIekPsj
	 5YEk/L1AD63ZwLeke8QozEmWAHPZQ8MkLquCBiXZNmS6CXV7OzVCjfrLzW/24rKujHNrr
	 0KL/F7dveiNCPxZRPyO50w8AIRgA/ngQvhobrY1OW17eKcfxLsdRFd+b+ySgrbaGH/Zdf
	 T4IlgvT4zUH5odGd4u2HA0jSXyANwDgEhTNFCxZ98la+QVQMjsLTWfWi1v8LQpNZmU9R6
	 NaCiUG1LpPNGJQTXXxxQncvBa6y9Q4qZnYq7u+nlvhU0OrjT4WGpkCIXbib3CypCwyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W4xvoe1g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HCqVBkea;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3491E606A323
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 20:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3491E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W4xvoe1g;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HCqVBkea
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALYQE3020740
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 20:02:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ecfhAzwDgvi7Mldfgtfc90cpm9hNairKqKi
	H9MMmmDw=; b=W4xvoe1gigdlwj16m2g1DbXfuvrRBnYpDwv2n4iUtTYkH4yuZGU
	xYDZzZP4B0lkCxqVpkQnKW3VXx623t1Ha9thC4bZbbCJnEBVmhSeEky8mfjHU2S3
	BOffzJKGdkYF8olOGT1EnHPkE5+ui+vsjpkA8tEkHekdFFIfaYX3SMhv3KOELPOY
	6E599/jsEhvuaK/XIBiT7rCh5ORy7sZYsNVTZxfwXvJZIKcUvjG2dtac/g+uB+Qh
	YnghvkOUJDX8d1okyORVXfI9CgA9khGcSlybmkUF5YTNz4VD+fHbjNrt+M1JqE9v
	Pk5XQ+ZfKZmfd07EUoqov+ajwMMdW7Dkntg==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qqekkmd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 20:02:51 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67be4f2f42eso14710914d50.0
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 12:02:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795982570; x=1796587370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ecfhAzwDgvi7Mldfgtfc90cpm9hNairKqKiH9MMmmDw=;
        b=HCqVBkeaBtAgL4g5qBISRXlEmjYzZkUo2nFnXFo7b0DUuIqhoc7vGdKwlMCVlcpKYg
         /MYI+eK7OYaxcZgYqm95Y7EXhDA5M6iFUjdLd7+7DsB3Cch/vkc+Ui9KwSbrhmY0Mus9
         PVwtRRglFgfS0Kgg+YhKOw6vSOphQnBMMUYo1JnLHkn6HxWaDQb6gQ5DghHoblcwgNV4
         SHHRaK9ZWknbw0pp4kqILk5X0gOybiRgfitejGFRc2mAw0k8D0gY/VEn0vT1J55qpIPR
         GdyR2umu28NIvcIfjJ95iOB7JqeLuibFANLfoCxpDZVEuJnAAoGCg2GYUnl77oHzSZpn
         TR7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982570; x=1796587370;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ecfhAzwDgvi7Mldfgtfc90cpm9hNairKqKiH9MMmmDw=;
        b=fLGzwt30C1kk1lUralltuQ2AX4hRDaJVQN5rI2Y3S7CQcvs7B0/2l0v0sd/335/l2P
         IJRGmeUw6zjK5IktRa7ZhF0z066CArezqK799WLYHGSmE8lup0KT6CsVS+lz0c5SVgdN
         WJYkNlcU1IqkVg6uI4UvBPyU1naXFHVvEul0w9KNTFehWakyLjnJmGHWToLGVFO6+vV1
         cwwz7O6gUlvXblWj6HPb2RXbEPSnqYbwwIwXVs3vGy7QwGPIe4yYro1gfC7xf5aGVn6B
         o4CFlYR3kG9/KZ5Og4SnurxPgY2gZwlUzhfpNOojnbN3sms4EOZj24scZZl89rWmwz6V
         EHcw==
X-Forwarded-Encrypted: i=1; AL+hErEAwp4YO4tTomgfn5DnDGNvaXlB/4Xq2wtG/HSv7FEIO0hDXUVMpVCy22xJCImnBQorYP5uT/4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kYBe1gAeDbZBdWv7QwGnEsl6Y5p12CZturddfPKR4+QY8eHPB
	ET5W8N0JwFffNSFvtYA84mt1INUFORsu4W3zJTmC9DIvMSehvmjMOecsEUsW3ISaJRzRFpTInJx
	t16phB7Wg2RxCF2YMKNa4WAfFI9OUAa4ORIJR+cMRERZVHIopLdHiq+ILrek=
X-Gm-Gg: AZFdTZdhgdsG88yNhuOKs4Daf/POEftA0aHUf/ZJVAIdm4XBQ+QRv+rkrAqSkfUiC69
	9lyvfq5UZ0R9/yuuhYdklLLvPuYdiQZIaNn/+7qou0cVbc5E0vUUSoe5cxdYIF7qIVkL2UejRVD
	Vkl9uZ4PaC46xxt0Q9EndMobURPwmy4p3oguIdrnkJKQm4HfSVAkgs3mGdLrcgVwrQUi/2eIZAN
	ML246fDc+7OzCaFgtpaNQyb2qI4JsSSyVBskJrCMr2+C6G/JCKC8+6qgVedw4q4/6aM0AVgSC8D
	tGIjXyGWBSsGii7prodi+QojdTpyRLlxeAkHEcyDnSiPuWLqoomkUMcaxmr0yUe2qZtdn+Cy1WR
	AYjXV5zXQK1SeOwyhiQX/0r+uxfxtr8zPfFnzpe+dWVLbyqnYSi/xqSwLpPJMMIYKnlqHwLp6dX
	tTSkZS8nPGVjyS6lO3oB/dU1UhSwpCcA2UDfldNENqT55wxuZG5HWpyb55Ek8=
X-Received: by 2002:a05:690e:1388:b0:67c:1cf8:84fc with SMTP id 956f58d0204a3-67df44f731dmr12790933d50.125.1795982570233;
        Sun, 29 Nov 2026 12:02:50 -0800 (PST)
X-Received: by 2002:a05:690e:1388:b0:67c:1cf8:84fc with SMTP id 956f58d0204a3-67df44f731dmr12790907d50.125.1795982569689;
        Sun, 29 Nov 2026 12:02:49 -0800 (PST)
Received: from hu-sawahn-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb38c903sm2362443185a.19.2026.11.29.12.02.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 12:02:48 -0800 (PST)
From: Sawan H N <sawan.n@oss.qualcomm.com>
To: will@kernel.org, mark.rutland@arm.com, anshuman.khandual@arm.com,
        robh@kernel.org
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
        linux-kernel@vger.kernel.org, ganapatrao.kulkarni@oss.qualcomm.com,
        trilok.soni@oss.qualcomm.com, ashok.raj@oss.qualcomm.com,
        jonathan.cameron@oss.qualcomm.com,
        Sawan H N <sawan.n@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH] perf/arm_brbe: fix shift-out-of-bounds in brbinf_get_cycles()
Date: Mon, 30 Nov 2026 01:32:17 +0530
Message-Id: <20261129200217.3193798-1-sawan.n@oss.qualcomm.com>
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
X-Proofpoint-GUID: g6GFSt93fIRzsPKwaAQa8-mAqPpulJKE
X-Authority-Analysis: v=2.4 cv=Uv/2pOwB c=1 sm=1 tr=0 ts=6b0c84eb cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=b4QbMQgcCY26UlbiE5AA:9 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-ORIG-GUID: g6GFSt93fIRzsPKwaAQa8-mAqPpulJKE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA3OSBTYWx0ZWRfX/sH64xgEVZNe
 Wkep9940efw+E9oKzK8cCleHZt1va0aV3jAl0bgZIcvvGfpDkEWHPFElBJQYQsTXtUWxVxy19WX
 An/mL3Jpms9r8d417MvCoAnvmBj3g9o/zpWF/08gPK6d1tQ6On6yFkBgvAoVFVYkThBrASdKty9
 esXbfyFuzc9cB+qH/hi0yxj/z4mc3WSSHzy8Qx1oub07jvaGN8aB7Au1NfK+KZC6ufjAIvFWZhO
 eGrKhDPEk8IPQcunJoSQWfQdCmKFPNXLrQYOxKZRA31R/oqpAO6HhsnzoU2gnRp/y3kWdPVdirj
 B2icNobyZ4wgZtFh9MImwvNapsPcUZA0wNw7HI/Ih1cXWrZat8RUKF34ECeud6Xk1oT6wa51B4x
 96apPXg3PkLo5HqaxuDZEwYp15zxm0+zCw3KJoHhFGWl9ebqxAcPZzfqhEeMI6lP3Sj/rOo/t0W
 hT3SkTWPq9jP0fpZ03Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA3OSBTYWx0ZWRfX2+LDWWgTmQem
 6R3C6GCmDcIFoxSvO5oRBpqkFtnXZRDaBktUCF2IPdoKMq2hY9kWRWIc2DU6nyE3oHbUc/PB55+
 Xjsnep0KKSpOKgdEutDY0a4YBH9d8ws=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 clxscore=1011 malwarescore=0 bulkscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290079

brbinf_get_cycles() computes (mant | 0x100) << (exp - 1) in a u32, but
CC_EXP is a 6-bit field, so the shift can reach 62. Shifting by 32 or
more is undefined: UBSAN reports it during "perf record -j any", and
in practice the shift count wraps, so exp == 33 yields a tiny cycle
count instead of a saturated one.

    UBSAN: shift-out-of-bounds in drivers/perf/arm_brbe.c:200:26
    shift exponent 62 is too large for 32-bit type 'unsigned int'

Since (mant | 0x100) is 9 bits, the result exceeds U16_MAX once
exp >= 9. Return U16_MAX for that case before shifting, which bounds
the shift to 7 on the remaining path. The min() clamp is then
redundant and is dropped. Decoding for exp < 9 is unchanged.

Fixes: 58074a0fce66 ("perf: arm_pmuv3: Add support for the Branch Record Buffer Extension (BRBE)")
Cc: stable@vger.kernel.org # 6.17+
Signed-off-by: Sawan H N <sawan.n@oss.qualcomm.com>
Reviewed-by: Ashok Raj <ashok.raj@oss.qualcomm.com>
---
 drivers/perf/arm_brbe.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/arm_brbe.c b/drivers/perf/arm_brbe.c
index 073d14584741..ee096d8eb2e5 100644
--- a/drivers/perf/arm_brbe.c
+++ b/drivers/perf/arm_brbe.c
@@ -187,9 +187,13 @@ static u16 brbinf_get_cycles(u64 brbinf)
 	if (!exp)
 		return mant;
 
+	/* (mant | 0x100) << (exp - 1) exceeds U16_MAX from exp == 9 */
+	if (exp >= 9)
+		return U16_MAX;
+
 	cycles = (mant | 0x100) << (exp - 1);
 
-	return min(cycles, U16_MAX);
+	return cycles;
 }
 
 static int brbinf_get_type(u64 brbinf)
-- 
2.34.1


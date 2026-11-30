Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041952;
	b=dWufcYSLAqfsCtSIFk4aapLgsZjtqane/sETmY6ptJy1vNN7OUJT8H22ASfXxhGe3vTg
	 EuODhNyMmze0Fjgp9qPWYzbTfTdHzkrfytQYRI7bYXNvQDao6yg6KfLSjvea9D9+FVJTv
	 b6wSMUuffYzGPo5iq+B1UjxuE3uAsOwKcedq9IMu/ZRo4HUQcIilhKhQ91ULIC37w+Ky6
	 7LD08wmPSDtkZHFTb2f3f4g4dwMlVUdNkUvpMieyP1OTgqzljHfWB7vY7GMcvTIPADKZq
	 DnxWARVx0v/bsxwbn/w30+2kqfDmZnj9FBdAi0/MTRTj2Wt300JjiVyBT10AF291dcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041952;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jiLJJKfE4QurFM3q/VpgH4z0yv0TamOuz+c1YSJ7j/0=;
	b=OKCGhg7ueSSX39qBSADkNbE/5HeQzYNSUhEDUiQVY6pT1p17mrptvsxJcCm4RUksrJl9
	 n1nymRFIdzPxPyN7um+rDw5e7pIFbyLmOh+VRi/UeRiR04pCTBiGUFQankFioWkMA5ZXT
	 URpYB9QRUpU0D/N5HGe9ikdcf1nXmLeAdn9V9YCnvVKGyZhu1273B/P4g3pr7N8z7QFbu
	 K722s9FR42GVgMk3ryc9UDrt/Q++gRczKL5cVelR2K7Mf34cQ3LNV8IlzKqhEmmEb2s9U
	 X3UkTAC7wg/ivzn9v+IigoKtCStCnUiDXjGS+wSzRTgKskxfZ+mGhpJS4WNK1SsNiFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eqQ0zT2i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GkudjywS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62B1606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A62B1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eqQ0zT2i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GkudjywS
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUC5MQx2957645
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:32:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jiLJJKfE4QurFM3q/VpgH4z0yv0TamOuz+c1YSJ7j/0=; b=eqQ0zT2i6GWZSipg
	i4y+ejd8Z74gupWJurITJUPFDS1h3L4DAe2moZjXqU56PHB6IXzKqJ6b9x9rYmqm
	Ue8+5/xsfXEXyvN4TVIJ/uaG3ZcHkfCsSJ1TmHBV1lVeETNgFHnPGjw1ImaLW289
	w57jX75qjhZSEI7ngSf3Tb0w+lLM8BnVOuxgrRZSnAmqZwps8x3uDwCkGD1vwrDf
	7wfKbv6skZQ2ljvxEEWagolMYyQ6wLUEhtuVKm5QAoLyfCgN88mxzCTjNzUxuqqO
	qpjfKB8AO1WlPuiX5zmFnv/pBe6vbQ0W0yAe/HRyb6bf6dr8664NR7/KUBPnWOpJ
	Zyleyw==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud8336-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:32:30 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5eacd2f2229so8209826e0c.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 04:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796041950; x=1796646750; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jiLJJKfE4QurFM3q/VpgH4z0yv0TamOuz+c1YSJ7j/0=;
        b=GkudjywSBUJNLQoQ1SO+coCGzzLhHYoQOi4oGzKxB+P3BplpO9IiazurgKUjFyW2I/
         pZ7dwUvkDXL4N3fdy2D42Zvx9ej80XJCw1M9A/dtsNAJ6OnLmMhm+5pKmGGuoy3TJwWC
         D0jF675E52TYeQuv83DzkWJNcDST0xN4hWS063Z+tjaAv1WscyGAgvzGrzlPki7tHBeB
         pSKcEG+0CVjf6+ZNSIOMxAns9QMm73bGC6BioyquEMYA5x9fLw3qJ+dOKihoC0v/daVN
         rsuxTPIhLZwTjz1YZ34GOsNBq0iI7Ti+ETRERvAwS7KDhO1AMsBZCgtJWMMzVOKof3ZK
         DUGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041950; x=1796646750;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jiLJJKfE4QurFM3q/VpgH4z0yv0TamOuz+c1YSJ7j/0=;
        b=c2514Tt3b7QcZ/xvNv+iQceMbXnyZba+hAKnZcnCBWGRjeihbQfRo8XWCYTW2HzZm+
         mcCTIZxb8gcOfL88kt6L0we33IwOT+XQ52Lh5LZniwn0FMnT7z6i5NgBZR+H9hEdSxav
         BppAfElZw524t7FXTfLR8X90WalTmeKGvj/mgn8lV/P0xKUyVikbXoPscM20ykfh4Arz
         93xsG+b9B5UM9ZaYkKGJuWnX4kDDoeb2dwQTOPtmNt+WUz7Z8ffXX5MX0RX+8GJyO0+A
         YCgZI4Xtfics3uhoA593JEsGs9spAiqdyeiXYCZpWGntMLS6TeiS57dDyol8AQyVQnSm
         u9HQ==
X-Forwarded-Encrypted: i=1; AL+hErH0QSv8Rn1QDszKO4DzzRhTqnGPh6+QU1xeJYKCFTxVSloQaRAb73uB786aMmlhjAI3n4eosRM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kwpJy+JuFB++QnM9XUcl2rKjKtk6gNCwr3YmTMk5DYnucPBRW
	rrLV7HzvUYxoJGd/khQo9TZ9xIvnGBj35YQdGsQjSTIlnNT3MyubC4/stqC5F/4cQA7pnoPi7Gj
	WkqJC2hm7LSaQYX0yHSGvlLKg6YTv3U/mQuz+wTxTAi1i7GSuYjhMlmHr+Hg=
X-Gm-Gg: AZFdTZeb7yiHPUPNWsRWgHm+2KQRaxs6xGrDyFjM+jWniL9+2Q/gaAlWHYn+lZNdEm+
	xqdkNcPrSJlIgzA/BSX2XF7Iw41beqblerhE4eUXoPccE3ITWq6fHcLyx8OQruXN37IW1EIrpGh
	CeO771BKHYfbN5NrtqZFSQBrX9+CYUehj8ZihbwLSsDXWPLvJt9oa8UVg0G6V47o31acyr2aU4t
	K0nSf7QySTHQ90Vr5JwBqaTy+4lKhDCN80+9va7WWmEUz0y/tBDqD54+5co91MCKKsmJ0r+Ftx1
	+btHb8/kWlBFk3PGZFWHc/9MUaxfM2a2GdYhYKN3qDTBB19aC73AqDOJ5YsltPrYIz2uQ95ntKp
	g9OtmQZEla9G6xEtTWFRxUR+OEcGxlyKoENZA8iI2UHjCBxeLmiNvdLyo/X0yAgTiwRjUPYxQNF
	lSPYraZ7SBKICJrdBLW8z+lKPy7QXAh2PcmBPHdIWZySraPULJ7azEzN0fEMy4zI8GsrMltm3nY
	OagpCECkIllS+TXyE4mnEGQI83O
X-Received: by 2002:a05:6122:2897:b0:5ea:be1b:1b66 with SMTP id 71dfb90a1353d-5ee8ad10ac3mr20686706e0c.0.1796041950012;
        Mon, 30 Nov 2026 04:32:30 -0800 (PST)
X-Received: by 2002:a05:6122:2897:b0:5ea:be1b:1b66 with SMTP id 71dfb90a1353d-5ee8ad10ac3mr20686658e0c.0.1796041949539;
        Mon, 30 Nov 2026 04:32:29 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:6046:9c83:ea4b:ae9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9846sm1073894485e9.11.2026.11.30.04.32.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:32:28 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:32:25 +0100
Subject: [PATCH 2/2] i2c: qcom-cci: Do not disable the clocks twice on the
 probe error path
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
Message-Id: <20261130-cci-rpm-fixes-v1-2-45d80c6d6548@oss.qualcomm.com>
References: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
In-Reply-To: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX/IXLzC/9UdQz
 LduSuO4AaKM7wsyewr22J9jjcZeESHM4L9apwxLrnFt7imL+J/TwO7otdtZPTLv2OnT+8LqaLfa
 RABp5sX6q8h4uzFX7XF4cLP9FQJDxUk=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0d6cde cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=Tq-tU-NNrmZTVJd1:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OsSjpMa2BLxMuuoWWBAA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX2p4KwIP/jH/i
 t1nmmZChvbcp3ULDOBtAmazUxdfVdLBptC47EL99/m+gVKxbXoRMd+fz/M2Ydy4WAA9jg3iAm7b
 W4iB5IIVVKP3PKsw5cGKCmICfjWgFx8pGZiCKIpKdi9r3iIPUTtJwYocV8OAv6OPVD3s31pwU0o
 SrD8zEbPKCNfOYSBDP7PHWrt2AUhvJnAZ7nw7d11rasPYih5skcDoaBEAQOiOc/YRMJhg/ontOs
 EXo5f+hr+NQTCkNhxMRVCh+5Wi+1aT6DvO2i1PKrju/7DamEb3BP3051qXPvmRGymMLE7idPUqA
 YBQUbxxldxGQjlkolAoC0RXitBlQ2VIcysldJ8GK07/jV9KKQ9T8kmVMscB/7cIpH296VGDxNDT
 EKwRbY8EqGxQxm6742Apd6tx16wvKTtEd8Oj3dX/U085/6kC/utjEiaIe6BO+eNnsbFHgaf/b9O
 Q1hcaNzqbDQ8sGcgqpg==
X-Proofpoint-GUID: EtTs89dzNZivKxDqaUoOpsCeHGJqA0Jp
X-Proofpoint-ORIG-GUID: EtTs89dzNZivKxDqaUoOpsCeHGJqA0Jp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300049

From devm_pm_runtime_set_active_enabled() onwards the clocks are owned by
runtime PM: the device is marked active while they are on, and the devres
cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
the device synchronously and so disables the clocks. The error_i2c path
therefore has nothing left to undo, so return directly rather than
falling through an unbalanced clk disabling.

Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")
Cc: stable@vger.kernel.org
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 9f6d5c3a28e59df6d206d599a71b9c60f678c2a6..dfe8f6c712369b052f813e2ade1aec9ce5aacedd 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -805,6 +805,10 @@ static int cci_probe(struct platform_device *pdev)
 		if (cci->master[i].cci)
 			i2c_del_adapter(&cci->master[i].adap);
 	}
+
+	/* Runtime PM owns the clocks */
+	return ret;
+
 disable_clocks:
 	cci_disable_clocks(cci);
 

-- 
2.34.1


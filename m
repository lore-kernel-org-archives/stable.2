Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041950;
	b=xAmcyjaDzXDp4jtI2cAivcicxGFoDl1JIDioK4DtEDf6l9CU7FG08RduqA/Nh89/QB3u
	 3O7WIVyZKQumx462qyN+y0+yqkSNS/I1KMRWqiR4vSK/Ix+E3AkYZe7hjuXqJoSYMJzHf
	 bDI67W9pYnXkvgZT8bopBr/aSF52PrXnzdrrxQkF1162Hv2jYPOCZxQRzrLgZ0r2GjRXh
	 sGW/OvIfkPMbaxKYeYNlkNmCMGGneiqImC+SXBjJejlvY/fOOttjuMHCbmZXYK0yYoCNP
	 f/4Rk/Ex6OnDvLUGgF7ddTbTr/9vJkWpgkPr7QKsnVNbTFCL8I/wAKDJyFTBGRec8Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041950;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=;
	b=XDAqmPigeZK5Iv3yQTwvefLPx3O9l4KvoHmzop4QCIsQTdZxT/rSZOu6pq1VDsFhsppl
	 x6IoidZ0saTTwTR6HFSgxNdfDcog3FVNx1eCjb02sbtINsgrVq6S5iGqV44PsZwgTSauH
	 hAsMU5JmCsSH/w4yqMi4VMqfVtG8iKrAHJA7rRMnyQqraokr7Mvsufq0qNZRAz35ZkN3U
	 8pVyx+07RjGywWcjtnn7M0k/K8jak/Dw1Av+utT5ofi2Y3APGxDbWAcdSCHjUc8xFRv5R
	 x5Ke6qpml1xSnEEgjAb2ts7znc+0HZRZw3e4J94NK0f0yabrswBUo41Yw5oU05qF9Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZbqSJuMh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O6vij9DL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4361F606A32F
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4361F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZbqSJuMh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O6vij9DL
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUAHr6u1969764
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:32:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=; b=ZbqSJuMhXyjxbaHg
	Vw/CO6DeQ+vgzn4j/HLVcj1FqwOOIYnXpf8MtLSFMZk3zLTuPdMvnOiZzgljM2Zx
	TSmmXHVwzH8KnteLxNZmZ0GlTlGkr3wagX1o0Nw3haV/Z1RR04r7Uda1rQ52lIkO
	djLc5O8QhYWRQFeVS8RkdqpLiqS713A2v6avT4XhCCCvD1FBrOcYHLTEVlGEFMEW
	Bx3LIeHOLlYOFlKhzzBl/3MnkzhYQISyAUsr5Wit/CBEi0jGkx6+UhQ84vea9cmk
	aZyrlyhmcJ3oV93dug1tJoCKme6ljECW41LddPUQH5IUJF2x5srapOELJeHqmFGa
	fH1dYw==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793ggrg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:32:29 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4ab4f652f9bso6550339b6e.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 04:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796041948; x=1796646748; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=;
        b=O6vij9DLyCuC3u/DXNfoXTct5CqXXf3/5xErrMC/fICaj6yEqaRnB8KjuMHCffYHdo
         1iNS+ERaAIDwTFcE1LbIgPkZeNfQB9q/n6i0AcvDAQPCimN6cnoTN99lY6DuBQNBg2yz
         LxzqxpACzDC/TqdwejPswHosPfOwTcN+ksVJcIX/AhZok64vydmnKha2G05P6QyU6mP9
         R/te+MD87oB0WZUTupObPA85beQzuOjSotM+GV8gk1O9dSyBOz1Qhdb5xWw2ExAKzHJU
         bhHBoKA1PTipS3NE5Qwh5iya5EFYeCJo0WJhvfcIgv2ShaLDeCqaiA0hmSlrNlhG2y6v
         8ZBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041948; x=1796646748;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=;
        b=MMzosbjVcLQBiqABDoKmZQbMsWTtMBi8W8VTPZLHS7VN9kARYn/r+45Y03kSb+GSlq
         tY1uu65COcLc5SRufUjd04rZiJ9wn88YSCdkYFfyFmwl/EsEBuKXqMzk1w4sLTzRkCov
         pOHgM3Ln2bCbiuwzSvrbhi3y7exWRpZX2Y4rCxKvwwqEcn1q0GnMs/AObiK3ke6+oF8Y
         0lqkhSZA/onYZWWEf8uq4Q9gzeAN04s4lZaGJ19gZeBIhhh7hAw5LlfRdlUetIZXBopQ
         ykcmg66WwwaF7Pqb2MhlEw3FOBH9qNKUxD2xU8sH8ErT5F68Zwj0p77RDE3fBbYntHl0
         7m1Q==
X-Forwarded-Encrypted: i=1; AL+hErHFoZcdZKMvn+f53HCI6exa+1gz/bLtTG1r/p12tesWcfs+eN4WZZfcYuSn+Vn0dFP3y6lZV24=@vger.kernel.org
X-Gm-Message-State: APuU4Z+28qF5Vy/8dnhmSowreHHKn/fmD2YFfKtpg2V5KoEekUpgwnJf
	PXkg81IAoOfcAVLKhZwNCZ0+lMposnSi19BKaU4prHEOjSwk3PtO7gkJJ9guedqEvwHt6NN/Ib2
	+bDS5LLj8bKmRS7vIyGiqBNIGsR3IgWQsW/3APaUd0b4TCHoeKqSUGW/m+bc=
X-Gm-Gg: AZFdTZc+atyamqp4MZGi14ptQ0XbWAT3zJ9ySxh2ZX5gz8+eCv+cpt55kYp0Av87Q4K
	Bdn8grZbzWGOR/4GUguTx7+QXwvI/PsswptZuwtoS2kQDoVB+t51t1rQOONYLbfVMyQ1bIg/OR5
	8qxMM2umVl9XpLuBxM8GpLkfXJBXBVGzFhTdWaD76wfwDs7tPHpkdissLSILRLHGtH/N7gL7NxC
	Ib42p0aLh7lN2+3bihUP1GqnvsA+rqgvdlMGJyBcwEMTfoCEsMx5jpkGJc8vWdzTQLrxhEmloO5
	lPWXR93MPM3vxgN2Ydzt/L7R6zLyIIkFN+mfQ+77g6gpCHIFcYK0vh13MrL4PSuM19My9naK9CQ
	/lnnUo5S+VTQLsKHfLUhovztPzLppavOOFn+Q6V9QbGW6p1wCcwuCauTawbrYGc1ux1H6VNhOsl
	DkllvZwZ9O4BeayT9wV6cWD9BPAoV4Istx2O61t1cHVwuW6ZQbF54VLmUGIglQLflc690R0iIsI
	4Wo6yajyYEwEg==
X-Received: by 2002:a05:6808:4f09:b0:568:2816:33bc with SMTP id 5614622812f47-57a0ccd186fmr30841800b6e.66.1796041948547;
        Mon, 30 Nov 2026 04:32:28 -0800 (PST)
X-Received: by 2002:a05:6808:4f09:b0:568:2816:33bc with SMTP id 5614622812f47-57a0ccd186fmr30841783b6e.66.1796041948142;
        Mon, 30 Nov 2026 04:32:28 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:6046:9c83:ea4b:ae9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9846sm1073894485e9.11.2026.11.30.04.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:32:27 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:32:24 +0100
Subject: [PATCH 1/2] i2c: qcom-cci: Hold a runtime PM reference while
 halting in remove()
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
Message-Id: <20261130-cci-rpm-fixes-v1-1-45d80c6d6548@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX8LycxlIfhWSU
 vxZpId4YQAuWwi32HPSGzu94S2lHbXPotYX+njkxvbi8u9aCjBE7obcOunZFnQmXqbwS8Q6iMn/
 P3jYtwegZgI/sFBxSoJ136cyaZeL5jA=
X-Proofpoint-ORIG-GUID: lauthnpjq583EByoi4VQ-qcg8clB4XPG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfXzr6NF6tNSwHM
 AHmGzBlQGDD2oGolp6oA9KVHAelXMzfOfVl77xRa50E4/tbQL52t9HFxjb2sY+ZbbZzagcAHxrL
 aljjLZCNaKfvIZAhG8mSBHYj/gE6ImvmuvZGlm7fzHEN/HIRFWuppJF/AUEzKWO/Y0RV2gHcI6u
 a+wOpr0xkwJf20mGdHYgSoWDsmY/DXUGI1iilFycl4wIWYS601ot48PPs5RZvE61Ry3+o78PBEV
 lUo915xy3XpxEDTyR6fYrqK6zOzVr/mU3aANXgawhXhddV1bF8VKyp41j0RfFdfHF286fEJTQwQ
 ocstRFOkGMlVxDVdkWydBWW6zD5BsckByM6yCrCaJic0ER2TU9/yAfeL99b2LCewjjFqXdh7sw6
 ch/NOuq5Yz3ukHYnuRO580ZnzlNOifJl+icBy7WEFFsfcUvHF4TloPqsUiifJu+Oru0OBf//OLw
 LywnNZoVw9OJSm/A3lg==
X-Proofpoint-GUID: lauthnpjq583EByoi4VQ-qcg8clB4XPG
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d6cdd cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=fiHgs4EJ_qdzu2AaPLEA:9 a=QEXdDO2ut3YA:10
 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300049

__device_release_driver() drops the runtime PM reference it holds for the
device before calling into the driver's remove() callback, so by the time
cci_remove() runs the controller may already be runtime suspended with
the CCI clocks gated. cci_halt() then does an unclocked write to
CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.

Resume the device for the teardown and drop the reference once it is
done, skipping the halt altogether if the device cannot be resumed.

Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
Cc: stable@vger.kernel.org
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 476526b099c3504243fb5c9ee2031a68b8acc02c..9f6d5c3a28e59df6d206d599a71b9c60f678c2a6 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -814,14 +814,20 @@ static int cci_probe(struct platform_device *pdev)
 static void cci_remove(struct platform_device *pdev)
 {
 	struct cci *cci = platform_get_drvdata(pdev);
-	int i;
+	int i, ret;
+
+	/* Ensure the device is clocked before issuing the halt requests */
+	ret = pm_runtime_get_sync(cci->dev);
 
 	for (i = 0; i < cci->data->num_masters; i++) {
 		if (cci->master[i].cci) {
 			i2c_del_adapter(&cci->master[i].adap);
-			cci_halt(cci, i);
+			if (ret >= 0)
+				cci_halt(cci, i);
 		}
 	}
+
+	pm_runtime_put_sync(cci->dev);
 }
 
 static const struct cci_data cci_v1_data = {

-- 
2.34.1


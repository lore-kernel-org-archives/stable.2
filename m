Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441421;
	b=pHanc2qj6zS0tly9sTw9tI3BymGmc1KmKt6CTgCbib4uV8qHcdHH4sorctb0DrTFA7gi
	 FE5L0h2k80cxUvKFugiD6AS0ErQoLtgzLA4o4sJ0jU8kFbbxWP4ExpQHdRUR0uihTogU1
	 HP5MazA6A/5oUQrT2dokwC2+ArHI4/J4oGi/dj9TNn0HOlwuXUUi8mZ29VHKmePPfACYP
	 +8PgI7d3ZKgraBQIhJcKRgoKDf+GgaeR1AD3K7qY9Mb8JV9dXOx48CzDvCZWV4AulAh9p
	 L1a4uXpeiUfnkjN+vGkkrtC2c8tGOZJTRq71YY7x3l6LOGwJePFPbZX5afqM9jcwadQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441421;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SyOVVLZPhV7sWtBaucgiF0kfITj2AyBOf0ddvWhwlWQ=;
	b=eOToA8mzHg9DmUO7L4rcfzhEfjOFQ3sn1hi5sDFsTkrF3QcYNlQPqMTy4wQHp72HMZSO
	 1U3dKt3Oa4M/DijzGOWUzbWopV3M7ztVTU2lqCRc6rPm8XyCZThg0SZa+osrZGzEOAlw8
	 cBdiGZSxaLTG09UCsIjxv35vavfGnGMhCbgxV7qS9jMPWqY5am1vb85kOGdY162VaiEX3
	 3tZvFuZW8yH2dwCblDEpn4wUE4rGync4p9+Dw01T3xTbSAfW2qt7PRVC8Vw/mqalz6Fem
	 BQbbQ3kRK4RXydVBRGUlkzkpKWcv6zqJMPhWnR4IPGy9EkVqD10nLzpc2Va4Aocm+2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hwAT3ZhF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fxso0ljK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51DD1606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51DD1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hwAT3ZhF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fxso0ljK
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpKpP831852
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:17:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SyOVVLZPhV7sWtBaucgiF0kfITj2AyBOf0ddvWhwlWQ=; b=hwAT3ZhF8t/buNdR
	QP6SCT5S6vpR7LOuVRKjt10V/T0Z1a7ewNxqWc4IMwYJKIYckC9YCaI+SKHj0ljn
	gwLX9XgoK+UqPZ3gC3RWhjT898KZS4jNLQ/KzqQ9jCD6gEYyZVGAsfQj+s2Hgu03
	PptmTKWAjFyVYRAyiOyKJMB7euyKToWLu0pPQggSqiT2Mg41G83H6KglLGHzCB7P
	sunwzuAPZslj9ppFAXd9/N8TKXUXNDGpT82QB0ZlPg+WQPP4imMwXIbSGO8TRcMy
	/rHUt2h2902aizqt7kmcTdItGEzL5qx2PtvBoU4aCNHzcQQ6KhzYXqllZEuLcZwU
	A42u0w==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0hxar-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:17:00 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso2066235a91.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441419; x=1798046219; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SyOVVLZPhV7sWtBaucgiF0kfITj2AyBOf0ddvWhwlWQ=;
        b=fxso0ljKeGcdMn0GeWb+FDoMYTFCOfXYyArRtCgns+t/+zngxJKB768AMhcl9f+Lc7
         UGIbPeDtrsOyAoecVfS79laICSIoqnddfh6QRSVbG8CuRKCpOQCEzmss1GoMGybAg3vB
         vWmgsVmGxnrVcv4LVrcoowcI7zaeqkffGqI9rHeNLqtmSSWGa0SboBW6lPlJErnQMpmp
         +ssz4d0U8Pk4MYiA4+oh3xaA8eT7Kf9gQSF+ZfcvC0bzumTu6E5fdCBc2BtUdbk4sRVo
         6QN/4GlQAbCGQsJfxOzFWgX1gI/B9ZEketMHmvk/FDoMTr8Pdu075wL1NmuRYjWZdFqm
         QZbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441419; x=1798046219;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SyOVVLZPhV7sWtBaucgiF0kfITj2AyBOf0ddvWhwlWQ=;
        b=pW7GXGEVM8XUKma3Y1e4w8nBueKBqElyiNKpQhoRpf6jSvpOmIJnZCNRPtvqDTplz+
         2/jwL7+MJGR/Zk1I/p9VRWnCRPLmhaRe0098IXFYuD3DTFKEHQLPtPOekMUzYz7LHVb6
         b7WOIUkLZlZt5NbLSxrtddlL1+pLF0SPUSjVAYlsBlMK7wYLBBp2jQkGRIjFLE/Fx63F
         okvbRoCo0iyxu4MQWBGSijaO68ojoLW/AiQW9KLjk3SzG2HeKhjJnAqxCF1Xkj53Lmig
         xBVWR+oAMaVqlVWmfB64lhnA4QtMLj27qesvUVoKsuQL+s2hxMOpdPLkoujQnT6c3Td7
         EUiw==
X-Forwarded-Encrypted: i=1; AL+hErFYQXUpAGwF5e1el9xLuIcbK1dp0u8a0YOkJw+KQJLsiM4k/rud6zSVY03UfWX8TpSuayaZoNo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSTY9FVxT/UKXzQxq5Ae5MBK2kgmcxQAzkn2DILJGzfoTqcnc/
	4yPe9WPgOFX0SyLADnbH7wJc0wV/DYc8yblGuf9Ewu0i9uPRpwS0vPWESp+Y8yeuPN5fpi+51fM
	cPE8EjoKaMacHkSpPt8uGchqs9phbwVanug4yBZ19tn22RKTtwODkXKuu5tA=
X-Gm-Gg: AZFdTZfEBNp5nBQcHvLFebHOyx0QJSl1AQr96EZYd6+vvXo72bZXn2zP41cTr0PislX
	AraVgHqAeh3JvR6Es/dUQyBQ4nOe+2F5oMWt3AS0FvcQ2lJP0ewtH6kfwt6N123KqRcEdNmCQi/
	MFWFvXssIsLJmLqjxoQWtKp663nQQXDQJxEAiOxpRBnWb6syk9lfI+V0b6iXxbcboG2Yq5NL4fO
	kw5eDTdc+hcBY5dNu+/rPw2w1Dz53JkauTnyGTWjbilXSUL2KcsyPZgNHzB5QSfw59zBITpNvC2
	6oWSFzsdsjuMgIqhKhJgPfqelqigTE4c6FSi4mGfpxFNmX9/WUecRqY6xRQx2KtjTS0VWVTdpV6
	mzMl9upqDKOttIik1Jwb7EwHfcWvpaJ3U4UGjewcfFcxXe57eVYT3cQOfdWc9gGQ2rIDYZnGOfR
	3leXCitWW6FGsxlEdRJg==
X-Received: by 2002:a17:90b:3845:b0:3b9:4877:abda with SMTP id 98e67ed59e1d1-3b94c73a09fmr2730353a91.5.1797441419221;
        Wed, 16 Dec 2026 09:16:59 -0800 (PST)
X-Received: by 2002:a17:90b:3845:b0:3b9:4877:abda with SMTP id 98e67ed59e1d1-3b94c73a09fmr2730331a91.5.1797441418691;
        Wed, 16 Dec 2026 09:16:58 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.16.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:16:58 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:11 +0530
Subject: [PATCH v4 3/7] soc: qcom: ice: Fix error path on resume failures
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-3-2c5ffbbcb1a0@oss.qualcomm.com>
References: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
In-Reply-To: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Satya Tangirala <satyat@google.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Avri Altman <avri.altman@sandisk.com>,
        Anjana Hari <anjana.hari@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: jzJ3_Sf5GEMGPwbyNKG9khQh6En2QCal
X-Proofpoint-GUID: jzJ3_Sf5GEMGPwbyNKG9khQh6En2QCal
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22c78c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=XPUVvQuQpbHyghfjq9QA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfXwYPMtmv37CEg
 sblyXW7/Q2+WoLlzcTRRgiauUcKM2AozzqCgNA3K4C6vQGiZqTcyemCjXpFR4Ui9HouiNy4vrCR
 zedECveeXes9D0aMGWVk/RCj7Jluezo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX0RKc8mwqQZVF
 8Mwyxyg4Em8d50Ukn5ryMMY/dBL4n6z5uKJbB6SneHFmI+CQWss0sPqNrwwoUm9YaU2ObJulLj0
 VNahdO7Q8//7zQLX0fR/hytHKHJvH+cbXwyikHfCU78Ms9icToONQy5823YFXil28+Hw+7cCNEZ
 86VT6zMzrvJMqnQK0J6vS8aOhDpkAD2tlNFBv1ifAbxDjjpD0TK2RGc6Bes6lmO6wYRlAX3M4KQ
 n8eW1y1onciu9NCmuYF2GffKY7HRm1Vz71XMKqI/e9KnuI+MVHxS24YKF2AG5RCqjEMaiIcBw15
 RX2rdz2hguv3Df1GcYLceg6vw0CC6b+5fIh/xUx+gLidny9icWMTqUflM8QeuKkm7/aqSNLXf2j
 37zA+8uazK46idzVTF+rnZLIrS89JzEBdCINpVSkj3yQtpJ4PLIOH6V++iqASlVU7ilpfA5S3oN
 3hZB5piQji365Vv4o0A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

The ICE clocks are enabled before initializing HWKM and waiting for the
BIST status during ICE resume. If waiting for the BIST status fails, the
error is propagated directly while leaving the clocks on and
hwkm_init_complete flag enabled.

As a fix, disable ICE clocks and clear hwkm_init_complete before
returning error to the consumer.

Fixes: 2afbf43a4aec ("soc: qcom: Make the Qualcomm UFS/SDCC ICE a dedicated driver")
Cc: stable@vger.kernel.org
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index 50211e428a0b..d2e1dd88219c 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -334,7 +334,15 @@ int qcom_ice_resume(struct qcom_ice *ice)
 		return err;
 	}
 	qcom_ice_hwkm_init(ice);
-	return qcom_ice_wait_bist_status(ice);
+
+	err = qcom_ice_wait_bist_status(ice);
+	if (err) {
+		ice->hwkm_init_complete = false;
+		clk_disable_unprepare(ice->iface_clk);
+		clk_disable_unprepare(ice->core_clk);
+	}
+
+	return err;
 }
 EXPORT_SYMBOL_GPL(qcom_ice_resume);
 

-- 
2.34.1


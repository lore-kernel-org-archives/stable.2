Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734990;
	b=A7A+uLsCuGS7KRLa5mlxbCg9jcXFuIAKF7T05mHo6JlrEMKuZpdyCRmrGd8DkO8aJMHX
	 uEzRZm4IowWnp6gCKHjMbpZUiWUq08BJ9cZeCNllmdLTHKsl9qqzQRtIChcGfsL32h/xv
	 Y8ag3q7F32H6pUTXGqhItMhb9+97LrPxa6FpLUFUUgd6YS9LVmmSiJsKpM14cby2fucHC
	 CJcCrhnusiae/tQtwSCJGjiT9IV1a/i0XawmEM7fyHL3Sa1zqLt9XfTgZR5jnAOIKGgxs
	 lfciEMt/jRch+frUn11JsI8Q/JpkbeZFs1Xg7QRkZBjlphNnfe8n/h0g+47wFmNzIAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734990;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SF7xsTpUciKjSHeUq8Hbqqb2Suo27AGTEpP6wvprG/s=;
	b=5QHw+SQlHLyU/66EOIWDhSjKkNR4D8DJH9XTHTsM8fyV0r48t+mTa0hFVTm7+NW3LLQt
	 9RZCHkqpLmbValdPU0eDs+VdETumXl/3hC0uQ2NTdwuR/cFeybQpBscm6BG6Kzx8hqe/G
	 IIDQii0EjDVYPVbw2DW6EFZ6yMoTmWfcudfFmQQURtEWuJpwX4+aNf7o6k9X4ZLVfCb67
	 ybt5A2mE9ssikHpZJ6m7hmND64BdYshIqPOOAfuSYHt/vOCNZE3bzL93+mxSyDbi/OaGh
	 6WBgQB+mIuDu2tHOVdCcnkbJyJIdeXo8k08BK3yyPUGxKV+P6L24roc3dcxlyR2HW5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FdqM3mAc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AYWMXfm+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C47A606A336
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 13:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C47A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FdqM3mAc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AYWMXfm+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CQhfB2731471
	for <stable@vger.kernel.org>; Tue, 8 Dec 2026 13:03:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SF7xsTpUciKjSHeUq8Hbqqb2
	Suo27AGTEpP6wvprG/s=; b=FdqM3mAcqPXcDj+N3I4+8YK4HPA54VvU7tiYn+p5
	KKiBXxz5mHhelE8cv33Sjks+vT1FX14swdDPEBYikTKG/q40zl9m+Rqg3zNPACYE
	E4EQmaWZPry3XeBDMMWDvcDtBljlvRQYohs8q5pJGlyqExtA5T55uXPkkzfgZwxx
	pKcabj/4SsYfT1ndVals4SNQaznhv2YB56f3XYzqQKIIAfmfGXTc75s0sS15e812
	1I2WpL505v6gaM+Gopxr1qcRxfuq983gh9d5GurCXbQXerOLPbKLj/YS2k8TG8EX
	6AzmVW4jqYu69Ps+/lDQQYwc90praI1EBjJCosaLis+ACw==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcu61k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 08 Dec 2026 13:03:09 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67ede27565fso6904259d50.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 05:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796734989; x=1797339789; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SF7xsTpUciKjSHeUq8Hbqqb2Suo27AGTEpP6wvprG/s=;
        b=AYWMXfm+WA8zZ5aqcuLxhQi0TpKnmcWFH27p5cxtJkD4GZikjyq3Ry0LM75M8AsZU1
         r9ywtHZwlJ1hJmTmy4zZaQoRY2asxyKR8+HdD3sACu+HqS8atBaAfrRdT5VTcC0etc+a
         +ssYanXxfNBJ045hHso8kd4adkyCsbu1adxzJM4mpu5MqvqGAH7evyFWchAZyCI0LE12
         VE/JrU6P23MECBstEJFIzPMPeN/DPBpjX0iOa7UHpfjayojjIL+1bQHNa+BtSmpYoh1v
         kGgGUCxW85ooPdZbG+eQN/LQhBSyER8SjuO64GTifqCIN8Sp2j7Wg0Fdm++R9actB6ns
         n/uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734989; x=1797339789;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SF7xsTpUciKjSHeUq8Hbqqb2Suo27AGTEpP6wvprG/s=;
        b=xR+/y+biCUDAwwNZJzRA1lDlQCshZkgKVcUonlcI5MjMeY5MWRYeo+rfH3PfqigHkT
         URrVfR/N5O+mCPf1832sN4J6rSydZSfClEO33Thq+KPxA8FeqhRs+y6TH+JFlq7Y1L4R
         OV6hUIVOVsJ02d9JRmjha3boWwUKFqXEzTqisVNbN8hrRYw3OxQSZyMthWtYrMiSqkS6
         3quOvaC1hnmFcqxivnrIhmLj2Kq1TbJbe1CSbYe4ohJFNanlujZ7XJGz7nQsnOXfirb8
         oSRBNgal/ji8QrOxxRnMQewEXr+QYYSV5wd3P9hHOw5T8H5lZZQMrijDDlS7z6k9Rgjl
         M/Cw==
X-Forwarded-Encrypted: i=1; AL+hErHskGpLbccSQ0W/b0+cb4dC7+8iAc5pNyAa0MVATaA/HXm55DwqXsjZ4FZHC0OZZ/x354BxmyQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMjGtXOCINZT6pUU+OUmhmS6UJgcmxo66kr/DU+iQKAC4f2r7g
	MMJAPkjM2nETU/Rpw5AHqLVLQIxTmNWcGYOvtUeq/x6t9xWBu4EAd2XbKyP9wV2YfpvyhluNHmZ
	dzVMJP8/ilsZgTrX9F3S4FWquEZumJYJUezn4FhiVdZarsE4xvhYA/xihk+s=
X-Gm-Gg: AZFdTZddAzRse6K1xa5Lx4txwq6SH+EtNACE5yX9rMZpMKp56Qbm23GQy+e2p56Ax3h
	MY9hyRFC3VliN73hiryG6YbhuQkM2k8d/WZoF88aOZG31BDEk4fFtvv/K28tWn1wta5BZHZNpWA
	oD2wqlG+plJvng/4zKbMXwlkwDvLsan/2FANJQzIp1tAuoCtXZIkY+f8QxcNkpq4Im+L7rh45mZ
	We991fDL594QLM17S6lE/+BW3nII58/eSTKrvefYCMjTanPPChOIeNBUvgke0YlLbUlKx9SW3Zv
	6MJjOxvXBw7H0Xy5cXu1fiOpQJGE5pVsgsuDp5LZ8G08TRojg4Ddu0irMVNa1NyfQP8Jt0/C1Kh
	+eex8YwBZsbhgy0UCaVR20EPHK2uSR8X0+BzdLbrlJ8XO1mw=
X-Received: by 2002:a05:690e:14c4:b0:67d:e933:44b0 with SMTP id 956f58d0204a3-67f6ec87cdbmr5157602d50.63.1796734988380;
        Tue, 08 Dec 2026 05:03:08 -0800 (PST)
X-Received: by 2002:a05:690e:14c4:b0:67d:e933:44b0 with SMTP id 956f58d0204a3-67f6ec87cdbmr5157569d50.63.1796734987403;
        Tue, 08 Dec 2026 05:03:07 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c5206bsm71498385e9.13.2026.12.08.05.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:03:06 -0800 (PST)
Date: Tue, 8 Dec 2026 15:03:05 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: david@ixit.cz
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Joel Selvaraj <foss@joelselvaraj.com>, Vinod Koul <vkoul@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Amit Pundir <amit.pundir@linaro.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Casey Tunturi <casey@samaritansolutions.net>,
        Alexander Martinz <amartinz@shiftphones.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm845-shift-axolotl: Fix battery
 minimum design voltage
Message-ID: <6bcxkdck7oqseeqlmoeu5kir33lfjxv4dwoq6nf5jotv4wxb3q@vphqzxrnvm2y>
References: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
 <20261208-sdm845-battery-min-voltage-fixes-v1-2-5146981795fd@ixit.cz>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-sdm845-battery-min-voltage-fixes-v1-2-5146981795fd@ixit.cz>
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b18000d cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DUlCjFTK77gxRkzEdHMA:9 a=CjuIK1q_8ugA:10
 a=zZCYzV9kfG8A:10 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-ORIG-GUID: 2eKTTyVi_x81-NTohQNqTft-lxT2Dd06
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfXwnwyk3bApnmS
 p8AQ39cFX3XFhhJtxmQRHA07QkyMsAFmSEGR4sLd9z7nawv2VeNkVhwnGUxnA0D2NmqJC6QGTz/
 XAhhT+UyoGrR9lzanchI/cLOQDmENf18v9BuLmo+ycwpzi7eWrAWuqb14DBZgU/6IrSHVGUpW5R
 fvPCm0yw8UWwJSD9/tQqWZp82MO6fKu+HjrYhVE2gd/glrAg4chomjbFekLBUmouqgAxjjTXmZp
 TTjyP7wzRB76UARpNTUyyBISLTxxr5A/XFBEeNwwf3yaGh1ekr/HNwPp8ioB3neluIF9CKZWsj9
 QgIV2QvH6MkdDQQQIC1LRDapPvDBhEb9KkQ2xIeg4hwQnDiAGUgxRjchbOFEMqIPQPr54X9TSGT
 DM3umdgMRGLRB1snYwQu+IQKhxL6TfE+9Ith1Rp4KnYOK8B5439/sUfR9WluhacyOJyJrj1NEBi
 WVQrrDDO/7Krf9yGe8Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX7UTEVd+gaRPj
 lCQYrw8zNRQMH42zbfzVF9nLTly5Ai/m65DK/d8JCFn9Q/UqFBj5ncEVH6rHLxjIXaEor92DpK7
 MV+Rr45WggN13t0SCq/C5yewl6L4OGI=
X-Proofpoint-GUID: 2eKTTyVi_x81-NTohQNqTft-lxT2Dd06
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080044

On 26-12-08 12:50:29, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The SHIFT6mq (axolotl) downstream battery configuration uses the
> PMI8998 fuel gauge default cutoff voltage of 3.2 V. Setting
> voltage-min-design-microvolt to 3.6 V causes fuel gauge drivers that
> program cutoff thresholds from simple-battery to prematurely report 0%
> capacity and trigger low-battery shutdown while substantial charge
> remains.
> 
> Update voltage-min-design-microvolt to 3200000 uV to match Android
> values. In the future, after careful testing and verification, we could
> potentionally go even lower to 3.0 V, but let's play safe to not
> accidentally shorten the battery life.
> 
> Fixes: 45882459159d ("arm64: dts: qcom: sdm845: add device tree for SHIFT6mq")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083149;
	b=FUpzZGAsYMfxf8YHi2Zdyomi+F9TDdStjA/c9dsAKk9dy3J3iZNlQgMm+mTPeHx+OhIa
	 Yinfbl/4bg7QYon3ZwTdgoLK1lqKXvWDk8d7XS5US65Eh22JmarYtdB4Ijt/OBQxdOm9/
	 01nUgAvs/jFwFcPmxM2W6TBhWCQqvsZrUgPfZX8KkJwtisaaZMm4+KsJMgbYTDKl1Xgwz
	 jUazyw0X67EUIXnuVoWoN2+1LVfLmBg8VwU+YAfqx5L5j73n4Z28NjPUTnsLvbEsGFXpR
	 jKUfcRmDFNjuvqXN3ggwL3k1SEnyxjdbawbc/EAuprg3/WzUb17r2LA/ATM7JfABdzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083149;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ISPRZXbVZJnmxW3RIa0vjGtky6pDqaC9bsv65sfY0T4=;
	b=QA3CSk69x7TFvBUplETlRIcDRA+owfI+dGMGrjCTs8OmA9uEXw0Dqg3FivNl8sqRpn15
	 OJWBVxskDVOqrA+kYyaSJd2ASPoQuZJFD37IGySVIHmlSEB5Om/vYkMUKQFCN4EABG/jw
	 YhFrBTV6QDZrzzP12NP3z7qiEOoN1hCdNDqsM0b+zk90/wT5xAXRfw91uLkk0vcr5I4Mr
	 lVIVZBMLV+VwoZ4AYKL9qTTnhkwzt4KlGzM8jBgi5Ai6wfISPuoBZtvWvCPy8Qnc7a6M6
	 ukJQADk61GwqX9LHmrmFFrm3yCyE0G1bvv4hVTLhZch3751B8cxjx+dOUqMhdj8hR/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=edM0prFp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LecyRCZq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED8EB606A684
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 03:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED8EB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=edM0prFp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LecyRCZq
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1a4u51190377
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 03:32:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ISPRZXbVZJnmxW3RIa0vjGtky6pDqaC9bsv65sfY0T4=; b=edM0prFpb7mzRKm0
	0Vd/7wlSmCJgY5P2svdijil7OsFLsmd3R1KP2rFvjjy+OR867aeemUFamRVX8kMk
	8RszrJ2MCVpG8kxuDlQHGCA4DOIFKEYqL4u7LD7sSpPDcI5j/1G6zyBA1bHJF61n
	SUIp+o1fZzSDBZDkGm95c5dxlSZJk4ujb7elcfKlO0FR8Ms2SkW11u4N7lqOVTcY
	Oguhu5LhRh/JlAFNvGtK/Y/UtkVnBXjoSXqfLjmFl8TTLu6pmE9Ln/djRz+AjlvT
	glHxauoxnK4pi+6mxLX41NJ2Ic88G1D6W7CLjY63yOx2H5B9wvIZZuZBS9+tnwlO
	bpMLPQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yu3x0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 03:32:28 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9248b1ae184so42154706d6.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798083147; x=1798687947; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ISPRZXbVZJnmxW3RIa0vjGtky6pDqaC9bsv65sfY0T4=;
        b=LecyRCZqV0qPPfg2q3G7uRZP+cVvUN4uPX7426Or0Khz1eYq2KfAHbwBn8HcN3b88R
         rLdpmdTqng/dZdhabDKdVuZw+lHfg8Ca4w8rcarLaBXWtIwnS4d/p2cv5L8n7n/WiUrS
         5kDP8O1MPeczFV2rS5cHb5tm3sfgNXfUZIBJuKZnlG6G7eVMX3WPGBBo8arp3XPjhncb
         o/+Udxt/fITAM37vROEa9QDj9pf1gABhACTcHP6+Zh6IpyPNcIhFebuZ4ZD25i15/+ew
         /kSUOV1b6NKz2eRejwn4hTAku080XXve23FlMRkgA+nY9vyo1QkrM6FWixwjyxtyn8sN
         4jGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083147; x=1798687947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISPRZXbVZJnmxW3RIa0vjGtky6pDqaC9bsv65sfY0T4=;
        b=W5SYTvPuDGI6EEAD69K2TcdyFQwrGA5N7gSsk1EpHQFFjltp/fmHMyI9Y1T/At5LYk
         V6JLgdpSw8o1flD+/C+udH9G6/0vDSywTOAa8uZN7/IvdvyB5COPpTj4QUH4kDhGWbwu
         m8K9bdpn5DrnkJ9rYtxweo2gP9i40b0yPO5YFP/TYt3AsT/krn4Z2OgH2Ydev8xoevB3
         Nn9XEmhIvyKgzuUJn09gIavTGSglhuLlDAYCIoNqZwogmTtnZqhTT27S4Li/GWXNa/3U
         4E5HjoqFeSkq3ldAuohyA6UyRdvz1aDkm1tB625YDuqSgSOZDo16UeSrsuyWG9V1Pb4h
         LzuA==
X-Forwarded-Encrypted: i=1; AL+hErGnb3PWOkcrqXmJ0cvahhmS19cWO6PRcUUUP+IT/YeuErG3VxRm8F28co8N5RbodC8dCpW35Yo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHp76TRWNAgVEmWnRAy3nf+A+k+YHFiKQ+N1UvDfNSyMHzGztcL
	D5Dl24u48wMpTw1ete5CoNir+XTNgBEiHzvX+s3DwlD4BN3KtUIdaHUM3FXzFXcB7+lgAmDJHwt
	Bn4mdKTibWMMDznUqHsE9Rjf2PswEmOJE8D3Z9N1kh6+R/Im4Y9o5nHiwOIY=
X-Gm-Gg: AZFdTZe8A73vEraLYDKcuB63Ozz9GH+DK+iA+7d6O+n0j5dd4Q1+13DcAQaD5R8WDL5
	QrOnaI5+9LYpXYFQX1BBZFBB2f6P4coKTxuN2C24xEJmXbMmxgaQhd1o6Ai6ayaFXwnIXp1uWeQ
	jfpo2/jhE7wPAHNdtNrX8hhHBGNqMxICColgPwStJ25WY4ASPQ+ftsExHjSHQbwFPxXEo0TFXl3
	4d5438Y5RX4AM0gCAQ1jCIYLzqwwHWSJfm8mhLnGrHNx3ZzwGkxHVegPmBjSU0f7xTD+HuqFsHA
	xUy7yt23dBtMvc4dgT5LxIjXzfigkRFaMd9lHooHcBZULhP9NV4icN8rOvbtCt+ZndbSKW4wOY1
	IMMz8obQQaHM6TT3G1lg8TVC3+URuw7NXQmMmu8qO0xfObXF0/3yQ9wnt3o5iCEWOgyDMzuH5Gx
	VWpXFhH84ZbgR0mTpFpEOC1BwpV7DJbugN8tmAahR8CbFguD/ZG5vghvktI32ZZl1UTmyHju6a
X-Received: by 2002:a05:620a:40cf:b0:949:7502:697 with SMTP id af79cd13be357-9562d1827f7mr1443644585a.63.1798083147088;
        Wed, 23 Dec 2026 19:32:27 -0800 (PST)
X-Received: by 2002:a05:620a:40cf:b0:949:7502:697 with SMTP id af79cd13be357-9562d1827f7mr1443642385a.63.1798083146633;
        Wed, 23 Dec 2026 19:32:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8b3fsm2833270e87.27.2026.12.23.19.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:32:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 05:32:19 +0200
Subject: [PATCH 1/2] arm64: dts: qcom: qcs8550-rb5gen2: drop the second
 PMR735D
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
Message-Id: <20261224-rb5gen2-absent-pmics-v1-1-70304eb7c0dd@oss.qualcomm.com>
References: <20261224-rb5gen2-absent-pmics-v1-0-70304eb7c0dd@oss.qualcomm.com>
In-Reply-To: <20261224-rb5gen2-absent-pmics-v1-0-70304eb7c0dd@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Joe Sandom <jsandom@axon.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=952;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=tIvKwma+wRsJh6Y3PgfEizefjASb8jNzgHAavpx+/qQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLJJGTd/ihMoPjHEOMAiU6imOk5PHtHZ0eCNSX
 bgoXMuIg/uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayySRgAKCRCLPIo+Aiko
 1cstB/9T90DIn79stsJb/Z8z2C9vu92iyIrjkkdLZ2ISdI3088Y4hXM/v0iJeezmDPhILgg9RaY
 HlEfwmrVr2KiTEH+6laONoNMzTOz+DvpEO8lEhWQnjuUC7MWeQKriiwzuYfbn9bgzQu5MEZZSO8
 3cjyE7MRiSWvupzwgn533LyCokhUyyLAKoRrreeTz7V0Szqesp935b25WKLBGxClGubw3j9bbdV
 7YBQDC5j56hmTZ0gVbv+TZxnYoFUD6k0U50op2IyWeKfM2hz83eOMWowNvNr9VTuhFgV/0v2AiA
 L3qVJFBfudrDZ3lHiBGyxgDx1Vj/3elRA2D67ifvYr0BM1Ow
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: xlH-uMvgLVu57Tf3ogDD1jB3xm_auClF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxMyBTYWx0ZWRfX1Iytdf2nw8HZ
 BS1xEjdHy3mPMOfMLekt69R4QghD0+/x1XqP9q6fUA+7rbSGLsGqtURjE1M2ydJfSe9gr5qWeIP
 F8D/TIVeuk4oHvUdZo+DQ6Q79Sc2UVCHfWNs8p98vIoQxaizTcEYJ2LFL7hNP7e6LPh7PAjp1bU
 K7mTRWRym779D0H/THTWNl5tc+t8JabN4xrRVf+6++B3XegA8m8kYEIRQjKPSJbOx7QgnS7Ge96
 HeeLwaIzPvAOd2oUwpvoklhdEY8Tn3nrAbdfBDYhnlRNQvLR+wNzKk6QUqQepBOoT67St4aZXS8
 ZW4NTBTFqoF3/85Wgk0zYFsMjpgRc7VtAa5SY6jU8+fKMv2orWkacYG3R+TmyU0RqWZPKSkkuIy
 snHA6SfUTKNVjIF52KQ3XKoLfmtfd50agOOJRzn8ejnBwovmVyZcdt1fKLR2TELURaa6S6NSPq7
 PNGXZI0ql/miYnveVJQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxMyBTYWx0ZWRfX+SL+SGz4QA13
 y2z5CmVcUeXpFs8T34IVfhUtKZZLOcdA0FYcJavTap+BdsubWvK/HUQ+ivBE/adEhbW+6rIXWHP
 YRYHFYKLpzD6bAGgrV7XUPW25QjPEYk=
X-Proofpoint-ORIG-GUID: xlH-uMvgLVu57Tf3ogDD1jB3xm_auClF
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2c924c cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ZSQtjwXpMXXlUVmjzNQA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240013

The RB5 Gen 2 has no PMR735D at SPMI SID 0xb: every SPMI transaction to
it fails, the arbiter warns at boot, and pmic@b and its GPIO and
temperature alarm don't probe.

Drop the include of the second PMR735D.

Fixes: 33cae252054a ("arm64: dts: qcom: qcs8550: add QCS8550 RB5Gen2 board support")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts b/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts
index b7ee1573cf67..336ec6eaf97d 100644
--- a/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts
@@ -17,7 +17,6 @@
 #include "pm8550vs.dtsi"
 #include "pmk8550.dtsi"
 #include "pmr735d_a.dtsi"
-#include "pmr735d_b.dtsi"
 
 / {
 	model = "Qualcomm Technologies, Inc. QCS8550 RB5Gen2";

-- 
2.47.3


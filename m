Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453006;
	b=vdOzeRffendPEXkWcz038qZvWlUmQLQ006l5/DJyYdrZfdJR/Eg+q7GepSxdEHGTH45o
	 0aYQ61zp/y9HTF/CxatHeyy4lloy6I4aZ22/D1jF9PkrXtZSEYsIuNFSfL/PT4P6Sq0cE
	 xZNU8rFN5uAt2vIwz5hbZl3PMDmjtX4ecv82AoMhvsg0j0ftk0/+KOI3z5uHSgktUnilo
	 rpjol+cKwF45DL1aWtTlnV5v/y2Ws08BlORJD+nmjJ4ps+GeMkyN+Ec+QrMmQRAWm1s40
	 p+1Ar0l1zCiyzLVdS5TO9JdaUZaDm9qFCF74Men4wBq+SY0eCq9Ez4z0lxP/ZPeAEHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453006;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Q3kq4yIn/wjMtwIxt/x20vsdTMkzoVQIYyObYgABmJ4=;
	b=mvTTNTnWk9ImK+cpnfAz0sy3KHacU7R0DDVD9XVumlx/yUsoumumDU8wyG8Lpt+oZHR+
	 hjKduyVNpOtzVARiA9StaC3jtCC2RT/fnchuKP3O3grMaom99oh8C0mV/jMkrpBwKJvzF
	 YIfoguzbB5oORecFBpGGyAqoq4U9l5GUkpOYUBvj1pJA4+kIB1pMMG9dlySSEHi7YY8fE
	 dK6oVJrc2NV2dXp5HJgRMcKYzVW596AxZDequT39/LOwelv2L9HxwZMyaE5XeFI3LlKyS
	 PVjCq0HKOyztYqSgOWpI4/r/MnCPMSJSAWJ1oNmvZlZ1weU0F2x+WOPCQq1ZFj27E1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pyrCg1wi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842CB606A31F;
	Mon, 28 Dec 2026 10:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 842CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pyrCg1wi
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pSYc633287;
	Mon, 28 Dec 2026 10:16:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Q3kq4yIn/wj
	MtwIxt/x20vsdTMkzoVQIYyObYgABmJ4=; b=pyrCg1wihv4/oXVhFrzF7SDin8L
	6xRwqHYAIXNjjVdX2xoYq9F6I2dJxIKeE5+KsJi53ClpCoNY1N+iU6KOnJUHvNvr
	ObO0Gyl2L3INTGlW9h2pKlKL+Gnb3sQRgK1GMb3HR2aUsnkJnIMOnsdTJNkcXwKw
	onRnmkcEPQuPl7Qm1twuszcEznfwivyMI2Odia25RJERjvzYSQOdVHEcjdXprBYz
	aXvdcXUIA1yTkWDd2lwv6MYzHn/V34MbEhK3AKQP0/4MYiMdORGA1hpA8kIwF+GA
	ZLOM/i7SOASn2BjYbEoVJEHLnjKyNLqRzDVD5x2+cB0eL3TeqXQD1Dks9OQ==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp537w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 10:16:42 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSAGeHP898032;
	Mon, 28 Dec 2026 10:16:40 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-sarar-hyd.qualcomm.com [10.147.241.63])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BSAGdW9898026
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 10:16:39 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4160332)
	id E4FC163B; Mon, 28 Dec 2026 15:38:27 +0530 (+0530)
From: Saranya R <saranya.r@oss.qualcomm.com>
To: gregkh@linuxfoundation.org
Cc: Thinh.Nguyen@synopsys.com, linux-usb@vger.kernel.org,
        stable@vger.kernel.org, saranya.r@oss.qualcomm.com
Subject: Re: [PATCH v3] usb: dwc3: gadget: Fix spurious suspend event during HS link training
Date: Mon, 28 Dec 2026 15:38:27 +0530
Message-Id: <20261228100827.1165696-1-saranya.r@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207095840.3960284-1-saranya.r@oss.qualcomm.com>
References: <20261207095840.3960284-1-saranya.r@oss.qualcomm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-ORIG-GUID: wZ5dUX3--l1h4u80F9HRghPuWubF1eY4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzOSBTYWx0ZWRfX7dnh53G9l8Yx
 7FXFyWmJHR3jxoFxo42gis4lyhq2g842Yu12GmGTmcr6u3odH63KUZ8hrLO2rb9duyTCPXDS3tu
 zrPTQ2C9sOoko3+WpNweE+RyiYudPhKbUcqklpeLczrjuwaADr0PejKWjnmUqWJLXgt1tGlUnXU
 7cGia/0RTGn67fFVDo23vInYjnVaqy2UBPWWApLss3S4N92tEW3vDao8Pyssz+q/Vkk0VB8pig3
 QPCJBGbx8uT/+EF6+lh+o6MImFHyI2os0YHb+ssc+hd3AKM01PO4S5heroQrP8tt0iu8rdVswaH
 oR/QDLPTjPB5n0BsVgRHyYw43ZLr81o1fu6N5EvGAU3EOsS6TEH07wg9K1Mj+Z3fJgAhlIVrDX3
 x5mRLE3JJgiMbtv15Gx9XjP/BLfgpWxhwfJ2bctP+Lj57PpKZwdc5bYn7V7ax8XKGmWyLRVYkLn
 TtbSdYyAm1giu4pZedA==
X-Proofpoint-GUID: wZ5dUX3--l1h4u80F9HRghPuWubF1eY4
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b32370a cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=ucvMETY5tRKlWx9I6tAA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzOSBTYWx0ZWRfX6AjTJGLFQ0dT
 wPlaBKmW9UowRuLVxj62hDqdXdvUUiB4R3q+beUgZk54kHrBULeepPN+7ssqjUAl67mf+JN8iL3
 3Dhr2p1nbYwF+YLFguTBqMZcPjv4Seg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280039

Greg, 
added cc stable on patch v3,
Please help to merge this change into mainline kernel.

Thanks,
Saranya

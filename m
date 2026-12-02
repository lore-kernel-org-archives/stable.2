Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201414;
	b=UPeXsuQlgY4Yr9zwlX7fRvqFoWWMzmLEXNVy90k597fhsINnEUNySTKl/STuTNKW3a6W
	 cuaXlctmseD6yRgG7R7bELSn/bhLyfPLXhIOLzHhxH6uCkq9VdanUqOpN92eYyqLUTzht
	 9wjaZ+Ra3LLeNjGYF95Kp5JZtQMVS+BZj3dfPHOyZ2czo355GVZpokz2wRyLd5PstqQHR
	 7hZTFAPLS9tFpN1wwbNOI+oU9dT68l4txJURu4L20vWxKgmKaZXHl+6UjGtKtqpLe0Nvo
	 DoovKLNtArfx0rLatIC54rp/IgK0TKYAY0Xy3tt3YmLh1IP5tWPOU6sc3b29x6zI0Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201414;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7yitxnxLFUQ/bRLm12vXgvSmjas//43PISVUDfWs9HE=;
	b=sQbJ1m3uKRDm1vsDcUdm/JgtRn82Bw1U7CbDgCzWPS6yDlNZbQuWn2gBSLQc+qEJYTYV
	 5KgRq7crSwUH4qcJqH4tIOX0T1J8gmidaluq85MhqPBOYpVJRDOY1xjLA9eaoT0EUCvFA
	 3nWCF49uwPy3CNahBb4dbJtwb2SZjNxc5eBd7Jf9qxpxSXfF19H302dE3levkE+YDZDje
	 oDoLik8hTt5G2HHvzNn4trgiBQaJs8hnhOjLrLSDJ+g3JRR43IJoMwlLIUaBFbournCO/
	 p6YFqijhuIH68aPcRTfmzwb97So6zWu7e7qj+RjKGIEPoiQwQ+pdT2LDBzlmIimer2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j44sgTwP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="W6/eEcUd";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09564606A69B
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 08:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09564606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j44sgTwP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W6/eEcUd
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pA9F2383079
	for <stable@vger.kernel.org>; Wed, 2 Dec 2026 08:50:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7yitxnxLFUQ/bRLm12vXgvSmjas//43PISVUDfWs9HE=; b=j44sgTwPZiKPmbnl
	ueVVEYoHP1UraAdTZ7QPHiOOnnCWRjmjbGCJ8pSC3ign4YqVAOPa+kQsR4GnPe3K
	Ko6kAcTwg7Em3Iy0hfOOVTfBO8HwwB16K2IdNrcaoZoXixmV/TuzDdLyx9hrk0Je
	mq4iSkG2KxwQjoraSmSToPkSTWS5yijUqj/y5qFtmJnFCa9ofg0Ebt0H7v7bNXo4
	bFUA8HBS8R2q77BTkt4d8+0T9NwK3DZcZfnEDvwlqE46/3Cn4E6VSee/xf7y+SOp
	RMJKSqYCN8fN0B3+CfkgzVf2iBrvCsUHufFuyIqaWcP0QQApq3lqcNWMRPNjwO/7
	dnFS6w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jdua-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 02 Dec 2026 08:50:12 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94960131b4eso1326218285a.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 00:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796201411; x=1796806211; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7yitxnxLFUQ/bRLm12vXgvSmjas//43PISVUDfWs9HE=;
        b=W6/eEcUd1D5YT7947OKdwtvZYd33A0cVDa74iY8iAE2TL0i7kQQ1ukCBM1zKDOlcSh
         oz940EtD7UW5z2qRjjc3i4nAnhVZAJsRe8dU4Hj0UOPbNOb08/0KqyJq3U4s2GDBJSwG
         bJ693tk66vzrfipH1u+4PkCuqDbs8wmztAFNIClV3cWZiGruuZ4tDvntH5GraZgxUfmE
         pqGfXabk+q9dg855wAf6A1xA4xCeIP1zKZSA/YjELceQXLUaZx9kCfsxw84jfmXffTir
         YesDBGmwUPpckcEjd7RpZ0sEhjCQ0+ct6yPiMpjno6Iv3YaL/LU7DL1bkZtjiaxreOoD
         vGxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201411; x=1796806211;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7yitxnxLFUQ/bRLm12vXgvSmjas//43PISVUDfWs9HE=;
        b=H5xGYwM/IySZ+M8BFDuVYsN0qmdMTpINLm1H3xxgJrT38frMm5SQ0Foynv+iUVHnCE
         oYW6tqZpz4QUImsoKcIE+VzbOOF5tbGK5VXjY9nN1N5CJT/YirJJ5XcC8yxtexBqfVeA
         tzKvUhhPmJlS24bgMPXA6PxtW0nG4eqWxHjNnb46jMMFE7l44IhoFRoGY8ylBN0sq3Z4
         Yh0GQxb/FdRF/47vipCpZ+2rEHqb0TTYIPHjqUnpP4DC64Ff2EdjPwRVQMdLNh2fpu6M
         jmF4qCZDRsQCO4e3OGCefyc7HsrATZNNa6Y0kSKRWnh6Jja7kVfrIcvT7OK1voc7jmHi
         WDmg==
X-Forwarded-Encrypted: i=1; AL+hErGEn4KjCdHzFoqpE1MOpzB7MyNOwNVNpfnQu5XDWR804XnER++Ypniaw4qmw9oHOI6jahqQzd8=@vger.kernel.org
X-Gm-Message-State: APuU4Z938PXMd/NF7+siQ5iTDKohc72er31CfiDEwIzQyiJvDcsu8eJ4
	tYQxN8LULGv9ENAAruZlt2En9N4YmCplYQiRn8LN9nywcGeobbDB3ZTi9GB+kRyrRE1qdvPXKi7
	6pwQyxpUQCYvmoDld67uF7Mm1QnPFkxXZmJjreZ0pno6FzYSIdsbCKKHagZM=
X-Gm-Gg: AZFdTZfwVTLSYe/4ebJfTYL0oDNRu0+2qMkAeEDaz+UzOdg2+EL75yhWIxAj6/djqTa
	9543QAyXZtnTIDxdldMl1x3qeXrTZEcsLARRwaG999rcLiJBMzesuQmkGk5GBnfBwgJQlUxeTIB
	1oiC5IUwkKWLyuS+U5BbHyzzPZuxUa8/4dvGG9ayI1MagzxOLp0vdTkf4GNl/c2foT86dcOmYnT
	WCPYAzf1rnLTw01l8WDHnZ/9SdjRAT+fT0BGrvaY/jFszJ7u1uaaGhCRyWRJOclPIt5aCKSj1TE
	SGACosR0Tzc5c73OObs8jKywAhvrKqvABmDC4Sc7hBQRrE871H8fnqfrpo7D6HAXnsRt1VRxkM1
	PCtaQc98nNSfKT3dHhVwr8pAFyA44xgzJVkAjyide9paHVUfg+Ktzpr9E35QwZTkEmkEVhP2sBg
	DY
X-Received: by 2002:a05:620a:700e:b0:93b:db80:e0cf with SMTP id af79cd13be357-949bab5101emr6924729885a.60.1796201411233;
        Wed, 02 Dec 2026 00:50:11 -0800 (PST)
X-Received: by 2002:a05:620a:700e:b0:93b:db80:e0cf with SMTP id af79cd13be357-949bab5101emr6924727585a.60.1796201410869;
        Wed, 02 Dec 2026 00:50:10 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b1ebsm75148157f8f.33.2026.12.02.00.50.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:50:09 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Arun Iyengar <aiyengar1990@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] gpio: sysfs: free the chip attribute group name on unexport
Date: Wed,  2 Dec 2026 09:50:07 +0100
Message-ID: <179620140571.6479.5878144745339910289.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130-gpio-sysfs-unexport-leak-v1-1-cbee5951fb00@gmail.com>
References: <20261130-gpio-sysfs-unexport-leak-v1-1-cbee5951fb00@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fdbc4 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=0eNmO--dWUG6IiZMcBkA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfXzbuT+UzhiinK
 SPzpBJSPM0Kj5KlIhXcL/FNrPlLDKJQ6U3haCzyFF1pzAITmgHmFNee9x9SRNfmaqZk84Inc86K
 QoBw7kHpWyAIN1HgN5hlZWCklczG6zY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX118WvzIQv+Lg
 liyr4g3yAFy5VLDBmztuGUwbEo2SoERJe+R5pUsYnPqingni4RsLuiaPt7yRc9unUvUunPd2aYX
 s2yZemN3McLmJl6me4i5pGktEUKHO4v5i7pojTtBKUr2qiq9O9t3ZUC6RYw3ZFjFidN89Mbj9jV
 kLmewaFVU3Jr03qbj4PKoyQZrHSHu6BGOdoCOqnKIN8wWrCJNHcQBZF6yaZWuqtej0uDhA0felf
 6KXifGojJjCyjETt2dYMYyVIsakLKEsQMand8Iwo3rayRZWuyc2HpzMHInCtK4eZ2WI9ebJcRHF
 aXw6aLrYi+Gh2BsOFglrX892A7sAluY2iJPrsCBeGbelxiKIoOMZzcxl24KJw3LVa0EaG6BovdW
 rEqNndf48a2rsvvfvuyfIJuwynMlKk91L3SVO8tqug/CtaO65lfVP/YUAk3nWzYyeCBG3ci00xR
 UT5/T+GxcJRJZ2Ayz4Q==
X-Proofpoint-ORIG-GUID: DHXH_NVrgoYD8p3fcvLtsa9fZViDpyq5
X-Proofpoint-GUID: DHXH_NVrgoYD8p3fcvLtsa9fZViDpyq5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020034


On Mon, 30 Nov 2026 20:20:19 +0000, Arun Iyengar wrote:
> gpiod_export() allocates chip_attr_group.name but gpiod_unexport()
> never frees it, leaking it on every unexport.
> 
> 

Applied, thanks!

[1/1] gpio: sysfs: free the chip attribute group name on unexport
      https://git.kernel.org/brgl/c/e3bff42c728585cadafee4b18db9386408465cfc

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

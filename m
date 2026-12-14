Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247115;
	b=DbIhdz160mkfYyEGZ3Ta7LgaxfElQrU1yepJHobSykETsnhokFsxW1XtGb/g4r+fHlWg
	 Ke5BZqxS0lBT0GpCK7ETrftAW1ky4cNZ1BxcowXxb78j8jQu1MubzUHy12m15eMviibgY
	 dF2o3cgv11r0SqCNkETWQnYQfF3TKs1tybxd4GloOwDso65X3rhGage9WuCekVV5bicuF
	 CnFlxtaMlSaUEeYf9I1VbXMIr9WgbEOpUYWpdm3+jRhr+J8uJR4+28VSxAzxDejsUNWPi
	 c/xhXpIIJVgt7YVHfC1AW/rweS45aUbw0AwuwVvG8oeT3Mg40VFWSjLZ0WPS5XgPZQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247115;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=87jcJKuFqRGRpp51xots2AVeTCV9XelTPvbP36sDst4=;
	b=4nTV0Z5xs76W/yQJcdng4hyZrPcizrteqZimdTobtah8tJ6NrhSxtWvKhbtvT0FP+EFe
	 JWyR+oToHcpA0MHbGEJoBZCGSRS/vu4rfG6Z47jwayA46Hn8++An/4Rh5oduykiJSH+3i
	 jfj1JHmBiUK//MMy+6K+rX5mrUA5A3MRxdZlJdVEskWvMy7gOzK60bYv+mQFp59IDORA8
	 O4+c6aU6JjXiDdk8otB69zTFoFGRvDj8hx9L2gKTObgbMrY3tPg4RYFjCUMqI6plxa300
	 Enr3KdjcddT1k4jGKll6dSdbXcQck9+brERqruhWkdIYGb9iveb9ZA1rGWW1tCL0+6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfMKy6hy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ExOJjy0v;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7BC60A2634
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C7BC60A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfMKy6hy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ExOJjy0v
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHFTi1994950
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:18:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	87jcJKuFqRGRpp51xots2AVeTCV9XelTPvbP36sDst4=; b=WfMKy6hyVhZ3yx72
	7OXyPxDZjCm5235UE5Ihswif8Sxlbjt1XsI4OYfUyZCe40ioNwr5h2Mka7gf3UwL
	PNn0wLvmNL4S8j5EycS2uPkakb1SOLhPL/K9gwmtZ7YPHW03xzG4vp8mgNvVyATb
	Z+vE1YiYoRZSd6Aqa6HrSKvi89EyF79Hmqh8TveNn+DrjX8LcaVXQkqHwiOOJzj8
	/jv5RGCeGJLF4qm1/x830+eA2+7RQPCOO313Q6LVhm7W95Dkkoh2byfo7rSvZDQl
	8tqZg/w9eLrsqFLlhHmbYhuNmm95vF+QbK83KNe1SLKYE+q3RKnlH5szFBYcOSwP
	Ovy96Q==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0qrr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:18:34 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99089f9591aso1215174241.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247113; x=1797851913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=87jcJKuFqRGRpp51xots2AVeTCV9XelTPvbP36sDst4=;
        b=ExOJjy0vU5bcnrihFPLbGuzn/L1F347XMJv1Gyfu4QHlqno23cdvOYatx7OmQc5Dhi
         cNwmrpcelCJ/exqQo6KJ3i5YmqUHz3J7pON8Ej3AbDBrGulGRdh3jLD+7lrjRwmBZill
         X1vmUDwSlERXpPpPpEG/ZdqCRSrFUKUrWiNl4DmhU++METB8tS1XLVFL6E/FShbcduRr
         o+JQ3qWq527O1kbzd8TSg1GO6Gcz6u8MCDNYsMvXKmcZEZupZ7uQxHREDgRNUSz0ovGo
         Ndwtsl+1Al+O6Mb2kjLybPMfSjsW+rGLn+7mS+38Rd1AW9YuoqBr3NFHvBf2fenZF6cD
         Bggg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247113; x=1797851913;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=87jcJKuFqRGRpp51xots2AVeTCV9XelTPvbP36sDst4=;
        b=B0/pAzp4QcG0vqajr3LMvEbjcJB0rMpxVEDlb61KsPer3z7oPFqWlgiXncchSAwMeo
         tEJwBUzR8ktz8CuGw6GTo1090coAnCnGqg+RyrNSLyMgIc7KW0fKmbEbWH2HUTXwiU/g
         pBZ0PGRoD0Nh3eurXJZdWN0qolkhSEIdAZsm8Fgc5Fz91yBCCZDTIe4Xd9XNSp4o3ZrZ
         05Vmob+8SyhgliiApZLj1JrFynJiK14b9EKkOExPI+Fn+Dqb8ujcYlBcFc50lgHdB25Q
         gDs52HIWz2cdd+gf2E02tlj2VurHf6rYU47jbwttgrgucHBESiCbMUIyF/3IIO32Bsj5
         UsBA==
X-Forwarded-Encrypted: i=1; AL+hErEKXrihLv94+cpac0xDi167i5C7R3OMg7NEE+Oj+/OTarGtwTEPYDkfB5GfmVkbDuzlVmVAE8Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2ovpGYADoziFraiUb8r4Nstmp4Q2Xxwms3oooqmXibbjfSqvr
	BUAQOUPlyY7iHTTitgR9M1WrQgdbvDroTKAvPV5lZiFWNiNzIMFy+fEQ21QJrc/AkRAEFzr5H6r
	4ClvDbo1U8zOj/QU42djWg2H+NC3ItFZD79jkUisgdZIqO9VbAEX8YIDef+4=
X-Gm-Gg: AZFdTZdjcjLd9zTPdUOKgSxdluAUotzVjjn6tiJ2ccS+BgXUsqPS2MpAYBIuGzmW2bc
	uAD2ATNstCqZyHze/lMnYrPykCctSmt0blpJV4EQWMMv87l25M92UmyEXGQYP1GpAn1jDjnU3hM
	DX4iMSXJlfPkiXoJMWuN4Uwrnhh16csDEeiw1zEtrbM70EwQpOVtmOSZE2OfF4ZcZWyJFxaEYXd
	KMuq/a31c6XeqKWysUF+vyBeGq9S3UkJN+FWLySIWW38W2M7C/TmaJBvqaCdZ2fQFrlofBbseGi
	9UWFVfcNrR/rP7MiijnuACPgtSko2ACovqlLRvxfkVWtoXlRULUM6tIAyPvpeIwyKQT5FVsf+9G
	L6keEWlvn5tMlfvZo00INb3Saq9KUPa4vGk2bKlT//gnKXYdsePnkuwmV9oaazYdiQhq7r4bYcN
	dUCkvfywlI
X-Received: by 2002:a05:6102:5cc6:b0:7db:831e:8db5 with SMTP id ada2fe7eead31-7db88f37694mr3231666137.9.1797247113208;
        Mon, 14 Dec 2026 03:18:33 -0800 (PST)
X-Received: by 2002:a05:6102:5cc6:b0:7db:831e:8db5 with SMTP id ada2fe7eead31-7db88f37694mr3231642137.9.1797247112594;
        Mon, 14 Dec 2026 03:18:32 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm9895417f8f.2.2026.12.14.03.18.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:18:31 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dan Carpenter <error27@gmail.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2] spmi: pmic-arb: Fix the driver data used by non-data commands
Date: Mon, 14 Dec 2026 13:18:17 +0200
Message-ID: <179724681407.601956.6177418050728433981.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210-spmi-pmic-arb-cmd-drvdata-v2-1-5aacb99d9713@oss.qualcomm.com>
References: <20261210-spmi-pmic-arb-cmd-drvdata-v2-1-5aacb99d9713@oss.qualcomm.com>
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
X-Proofpoint-GUID: 1cJuE3Ik4RggfMjDK1l7MSa3ce0MPmXy
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fd08a cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=iIjFcUpxeKKIKpRhZhQA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: 1cJuE3Ik4RggfMjDK1l7MSa3ce0MPmXy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX6iRkGOcfP5Ac
 sPN3pEFzVORuOhCgRfB8ALQZKqBMOMR2G5Q/7nu3CnLKkyM+Zs4pSAzI+B2NQTYONKTy2hWKRZ5
 YayhwwcW+QVFM/R/fPqRtMs4k3QILMc2FflKU/1awqCYSIe9/YHEteRv4XApVi3W2srNXhQ4KfU
 KRaRgUh7AHOWHGLoo/8kxQlH4YlYANR89u+CM0uBw+DeIjyChnWvTKx65U1ZsbXd3rpfftg/Gn1
 QbF4tjNBPLSJ4yVPzfEZQ/Zs80d042DZBUtLRX/4D9o0osAPXfof4ksvqveMDGFA/FAgUHYtRtt
 HgX4OKb0MyUVMuBVhWZWjr2++jVK9MGyutd9rHb5v32edyryL02ExOfrcEkx7y8FTwfNFaIaCGh
 Djcabf+8K7A5DuZC3frondQD9EZi+pWgHinxmbzFQMV2a5ymRUS3ooJjK40UAnW6glc2SmB/9pb
 izCe6SekoFEnhS6bj7Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX7v2CZ4Rhn2PT
 eroeSz/2WeswbKf1so2pKZFx97xe5B3rxOAx6fGK2VacB3hOQ/rOR1iUktqYlB31N2uL+g8rxli
 q0ncggkPxQia41l+0b48uxfCRg7n4nA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044


On Thu, 10 Dec 2026 15:07:36 +0200, Abel Vesa wrote:
> Since commit 02922ccbb330 ("spmi: pmic-arb: Register controller for bus
> instead of arbiter"), the driver data of each SPMI controller is a
> struct spmi_pmic_arb_bus, which points to the arbiter. pmic_arb_cmd()
> was not converted along with the other controller callbacks and still
> takes the driver data for the arbiter itself, so a non-data command
> reads ver_ops from the wrong structure and calls through a bogus
> pointer.
> 
> [...]

Applied, thanks!

[1/1] spmi: pmic-arb: Fix the driver data used by non-data commands
      commit: f54909131762cf1ba95b595c99654bd9da75d165

Best regards,
-- 

Abel


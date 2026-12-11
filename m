Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979208;
	b=xnADH8nyCnhbTxTiUb10zkO4+Ph3Q1Qm27b/YjsHblKxIuLPqXb6mvledSqwtRi1c9PR
	 iRVuBlwnNDf2ESYJOZHUiM8SrcCKtP0+A5eSGPWACP2szrvYRmfpULjRZfyL2DSVdOTD1
	 ZttbnNDAsJxppKuO3LjFsVW8E0uXJ8jUJ7CtEYXbxy1UxPXoWxve+V/mWSfAHVVBB9zLw
	 yMx9btdvych1Yw7dohvPaX+Tl/W1EK4caMO7CEYJC5f9agpxUnUg+cVSHfG/NI+sMIrN4
	 CMd5cNt4wE0wuzjpUGBK/0DAWfH6xqLHMVowOrE8V2Ex1cV6JCpFfX6R9suljCg6ibQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979208;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nC3a8IkpzTzo3e1faDVi1/BU/5s6z2OdNicZ3mdYj3M=;
	b=ff+7znNrWykrS1HXOFcvkpboeFj/uZYhmoJXRYIvvn3cckTYJdStMfuJ7sDVJZC6/bKv
	 ZQujC30rBJGiJZ4lQVQYAPMnzUshDpdu2eKiUpO4M7Hri3gJ8GmhMKop99hhb5XjHt8UM
	 rQm+wXDV/enHe2i0oOFxmDpDY4loDG6tp8qraEJViSwyFwG9WtkevBWsmNITVtRVzrBhP
	 i6bglyhNTHDowHjLRhGamCIDGa7vw9fbJYrKdWbAgkrnVgY/MjDKrsmDR6996iAgJs3G3
	 eZoh8yTxYzXnVlbkaOLJYfeNlvBlpoFGFk9vn8es57JX9kiKSbNa+tI6do0EQGTBvPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nCTI3UeB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fDbFAReu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B421A606A68E
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B421A606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nCTI3UeB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fDbFAReu
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qC6A3115219
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:53:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nC3a8IkpzTzo3e1faDVi1/BU/5s6z2OdNicZ3mdYj3M=; b=nCTI3UeBuQU1Sphu
	Fsyhb41353mgeB+56+3lF87nZ6jVgJUKKo5Z/cb59kZpSflE8sFxzoPutv4/ipDr
	fOccK+do+DoFxZO5RU7k6ep2ItZXmZ5PT6eue2/1rgl1O04fxqQp0MVgVGsy3hDX
	yHOgjLy56pZ6dHMiyHbQKPaeKr8r4kMaimeNRhfg6xT2kJDdeyKE8SsAOIJ6hRJ4
	Fn3EQ5rxL1apJd264hrQnUJP4M2ZGjBnuYscmY9llSh10iydAimloDYDt/rpPHLJ
	/x96Z2BqzdLMY+DGwM5AVvnkajBvaxs5HcjEndX3mP+X9fODMvP3kYTVw9D0OskK
	X5aBIQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htj8gj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:53:24 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d2d54356fso2040401cf.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796979204; x=1797584004; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nC3a8IkpzTzo3e1faDVi1/BU/5s6z2OdNicZ3mdYj3M=;
        b=fDbFAReubrRSynUqjoA+m+lkcm2Ewdz6jk1iyKs8qM28xzmXh1Js41S/W3s+heXS4L
         NFyBhdni78aUdsy2WikMyaBc5TGYKHdecb0wsIH+XrFb9O/TdbETTd4KIB3uIxIqVlsZ
         rDwswAcCiGWFZ6ZOpaT1o7HfV6EUD3Vg2Wpg63mpjbY/v0NPvEXzs7TQRI+Uqi/yX1Xl
         UIWBP07cZDitgKRct7TFlOeWmnw3rgoO7auGhY0S4noI6HVRDYTrarWJnJAU+nUcL2vp
         dNJ1fgy0O0C0Rm709mUbMBblqEQAPhsYgPDSRWStUL72II+QdKH5PXInxhig5GnLZsaS
         +ITQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979204; x=1797584004;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nC3a8IkpzTzo3e1faDVi1/BU/5s6z2OdNicZ3mdYj3M=;
        b=mjfy/uEpkFBRyMyPvQHDOV1U54fXvyi/Zd4VUCNbL5dPYM4X32pVqA5t4Ol0hARnaa
         GoPCg4dB6rz2Bn0l90peRTaA0V+QXW/96ctlibNODAhqaU4U+eGjNVWwx2881ozHaw3X
         TnZ3BCCCVM4+nvbrfgJ0cpumhERh8/osnyCPNC9HJ9ssPrNwkfUMbLM5D5AQwrm6UNLx
         SOnVdDD8D58Dz6+0I1Q6j9oPuVPysmJUTjp4YjhvMJdC1er+2zvcgUKxCnWEjEc2Lt/b
         kAJXryBznnMVNH5VjVHUF7694CxKIrIP7ZpyYabBD4iK5GbE8x4sPshJHEXmNkg3DMbY
         O3rw==
X-Forwarded-Encrypted: i=1; AL+hErG78mSWN+RoUvdsDA4iEmkIr00nhfn2xk/CGDVZiBggqzcSmTIk9psxTCFV8EEm8MWDsEHKEj4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEt37EQqtuFGQZjTB+rykO19nRIAFo31nBE+wMNMdhRyo1DIxxl
	q7b5uJxKRzIrLINxOaHriLWTK5fLybCISuVpt1ONQoNGgTPu9HdxbGs/FUvPDEmZmc4E3U7pUBp
	eQF675CkaIWDSXAboavbuLT15arL8Pn43hQdaoMNpMX6JyAG2H2pA1hiftYgInEXD0ZI=
X-Gm-Gg: AZFdTZeBy21Fph5k7/vY+w5HUWDNEj+U4wxcC1xTiDj/xrqMOi9TmO1ZdKne9LzlQml
	zfywFq72QE9INM7X5pFeXW19bIarRNH2BKg+evsle186R4pvc9qoB2SLhcqjwJ0QvmdeadLzlgF
	jOVyXwJAtBBbqEa5ByjQRegL8SbSfy2aWzWTCeLXjW6OFYb8dO1qKZtO9n9724/1IQSeyXQ7fEp
	1KekhsMJniBVI6EOGMiVeZy/Nv3pXyIIAUlYVMQbOwh981cnRCpBo1fnvS7/Nuq2nZoASvGuAuf
	hdo7yvibxpACJlxHAinrZ5eu5373ijPew0mciWkyPtKpJ2cCmAkdwDnHQkbCReOtgEJiMI0pafk
	G5M3qoSWA087psx02NYsOlYAisht5Vj8HyOK6ReXoEaivAmkHfbReqi3stjOwHABGX34LgT4=
X-Received: by 2002:ad4:5cc7:0:b0:923:d3d1:5869 with SMTP id 6a1803df08f44-923ed037f94mr8136996d6.1.1796979203721;
        Fri, 11 Dec 2026 00:53:23 -0800 (PST)
X-Received: by 2002:ad4:5cc7:0:b0:923:d3d1:5869 with SMTP id 6a1803df08f44-923ed037f94mr8136706d6.1.1796979203188;
        Fri, 11 Dec 2026 00:53:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046a9desm526110a12.20.2026.12.11.00.53.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:53:22 -0800 (PST)
Message-ID: <135f86bf-aba5-4b7a-b7fe-294930227af6@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 09:53:20 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RESEND 1/2] remoteproc: qcom: Clear glink->node on allocation
 failure
To: Lee Jones <lee@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Uday Khare <udaykhare77@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261210201321.3595380-1-lee@kernel.org>
 <20261210201321.3595380-2-lee@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210201321.3595380-2-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNSBTYWx0ZWRfX5++XJs64DMeR
 T3URefzN3udhiHlJsTWdiOA2MN62+p0NSGB3aUBIkcNcnc0Ns8WmBIq2GmdryPhJWE2b0oUXqvx
 ZD4mEXrIoIwumwWawqLgmcOAvBHHiVQIQVYzLzBhq6JyiyrHq/xUYwmfLsiL5LXTpgAsMETXesJ
 8QksCFz0iMJpdhc9aLZWJ1IMirDa288qY39+oJpsV1sHiPooDazXVxIfJzrH14bvAwl1JIdvVXA
 V7KPiEJljY7Y2sHHEV4rnUUNGskMT6CXkaUI3nQ2frbN9t6E/UhW+5MQ8JtuM6QuvpIdiFVQh0c
 k6Ld63ZW6mLnrS7/razHeGpnDiCfcqzMk6rLTl0i5WqU3nMeSKFonQ5+Vf255W9ZqiUjldQPDQZ
 WcKw89DaBTZ9sNwfwlphXMWRU1SrleawIjP8XSNQ6pEcCEyKdWkIkFkqoTo7bCZoamNpFQ7ogW0
 NERCN6oYs8Ch9eqcxAg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNSBTYWx0ZWRfX8r8hhDf8Oy/N
 GuPl+9heKmd9ctLS+74wZjDy+qjZctVXBPIVu1Kkbcba7bLNjFOchMgqaOoG/grJRocuMPQbZqo
 4Oik2osSK57/Ppg/mdH1G3sRXJ3bGqA=
X-Proofpoint-ORIG-GUID: Su6LRRDaZQZVjGkF2ZwCOLXlhjUpfdZS
X-Proofpoint-GUID: Su6LRRDaZQZVjGkF2ZwCOLXlhjUpfdZS
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bba04 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=HD5q0vkswUZAd0UbZG8A:9
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110035

On 12/10/26 9:13 PM, Lee Jones wrote:
> When kstrdup_const() fails in qcom_add_glink_subdev(), the error path
> drops the device-node reference via of_node_put(glink->node) and returns
> before registering the GLINK subdevice, leaving glink->node non-NULL.
> During subsequent teardown, qcom_remove_glink_subdev() checks
> glink->node, calls rproc_remove_subdev() on an uninitialised list node
> resulting in a NULL pointer dereference, and drops the device-node
> reference a second time.
> 
> Reset glink->node to NULL when releasing the node reference so teardown
> leaves an unregistered subdevice untouched.
> 
> Fixes: 44f4911ab8e6 ("remoteproc: qcom: Fix glink->node reference leak in qcom_add_glink_subdev")
> Closes: https://sashiko.dev/#/bug/linux-eb8cc93d-8136-4bff-a5e7-3698dbe185ae
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320622;
	b=fAAO0fTA6ggq9b0oQ1rbHda529+Ym0kePEaz5trQ0F8hnuYTkioJP+Dg/MXLlY/sLlbi
	 IlQFCw2Ew2UI9ePAhRJIUrwFmC8j7XYLgdv5yYu8r9CKArrji+/TulJ0cPR5K3gucGcS5
	 Q1bCQ86Xl4L3t2QGNiFCiP7+BC+WDcrFk12SoXov5qoROUvBB0ONwHgEnTtvSFDqvuK9Z
	 4xOJlQ544gv+F5Kf3OJE8Ms7q6tPKXipW3IEWrK0idYOkwBuSlqe5SkfAl3/t3u7WFd22
	 mKJqnVuFQ76omhN90ViqPze/H9CajYiWypOU2F8g92LnFUb/VZUfHaaw/Q8MM2YOsYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320622;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OWnnAO3l1oIJKb6l9Gjanq+QTku11IzwIuJ8U9zMM9Q=;
	b=HTetz2frw6SuqcQNF+o4LMpBtSd7KisnNtHBfxtt6UOgbdkCoxVB1uZcNMzfIeWytOCb
	 wmSa3EMmT+qFA/ckimhf1E2hBa/y3brKfnDb8w8/E4a2/hr0MDlajJSd/M05UdehwogHs
	 eBYWSx9vkHQJ0e6//ZUbn2prCMELzyB/J5TXtTDgeQJhQNx/mzQ6MpqVyXe1lIQGwjSl7
	 BblBPtYzgVZR7mV1GPr6Jmvm9ScNnCytPURBdWJqb9hIVzy6WPGgFR3WLmbvT8j4HsfWe
	 8zZ6FcgGtBzmeamXd6hf+ufzyrjlsxHH0J1fhl36JCq3fto1N9uPf2rJu+d2zijfR3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULMsK7ia;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hDgDj/Rp";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98B1606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 07:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D98B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULMsK7ia;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hDgDj/Rp
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GDG22932270
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 07:43:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OWnnAO3l1oIJKb6l9Gjanq+QTku11IzwIuJ8U9zMM9Q=; b=ULMsK7ia9gh9XngL
	xdJnirwgWp0ioogdCZmw6/MUZ9L6hcldyDqnMsHPtUYhK4ef7l5/I4cLRIUz3hu7
	J3FY1fXWfyd7iQnDe2LiWLUAPSVszmwnafmp6d9aFOpl79c7htCKIlFwhj0jFKjg
	MA3ogi86KgFAgpXAdcZBTtN4oHLNC4BUx6Ipk//59wZhLdM691mfZwMsgWY64CsT
	pft0j1+gaN458wQGj1awSjiLZWqCkxh5BVTZPQ9q/G4GPOEVKmE9ZsoAx7tmHNxr
	EcSBtY7N6U8NuXaQbUPXy4uWgq9hnEIxsAt3HmEUaZyVpFv5OqmBnffKLjgRiDl2
	9QcX+A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd50vtc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 07:43:39 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso485253a91.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 23:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320619; x=1797925419; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OWnnAO3l1oIJKb6l9Gjanq+QTku11IzwIuJ8U9zMM9Q=;
        b=hDgDj/RpDLxCEqRYbDVCWhrvny0M9l5DkImuFwAFiQhc1zgjWquucIyB5DqA53vfeK
         kO7I9hY09gEeqiCK0RvRnNnbD3IPq9kKmGmjO7yI3X+Jk8C0gSpNKQHNu4EO0jTn/mvy
         POVUVboTvoogiDCgliRLqkDHPLPa/3ZEMcgDG7k884FBEfyl0EXrfcnFOttM8yrd9ZW+
         7p62xzTH5I9tpaJBG4YBNgAvC4AhiNThv8VzkaL7spdrO4GMqnoNYsOJnEaKOathoFd/
         hHBujxicvjhrwgrqDxCkyIBGt8lUsY3xbex8Uj98L3+uLKDZpLD32OVeHlKs8cTYHdRw
         Jpgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320619; x=1797925419;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OWnnAO3l1oIJKb6l9Gjanq+QTku11IzwIuJ8U9zMM9Q=;
        b=lkCXSIX0pQ9FBDaXDPg0EDt1sUxVKhGZ3d441y564Y4Z4gRGIKmhbrsM76lwkns+60
         hBU8QQqEn90gHjx6fXYpOHSdksUsLGft2p75JXmzHViSzGasx3BlN15PuWTBL1HS3N6L
         yJHh/YLDBw2a6FXNTXFPZ2qwHEyXWvepbbC2eVEhCVz4TP4txy+SllSBzrRIWGhg9ZAY
         ciNbaXAVl6nlEIMYZzsd9re8O1vx7zIhPH0fq3etIrRwly4W8ESw4ECjwlQ4OdNdxNI+
         Kdh3wPsDQlOJAyOi3HbgMe1dq38TLkdJjObaN1ilaLjqUIEcQicCZOdNX9XlUnKL4HOS
         WO+Q==
X-Forwarded-Encrypted: i=1; AL+hErEwf2djzVRPnYG8AbNV6z9sovivDWECmUaaSmYDoExx7/pFIga9+gC0fXmFiq+Ag6EbDYOH9M4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG14SIb/uSB/X6/sE3ftuJ7LWGdw84s00k+B+jdQUSUEIX1as6u
	eOND6h38dd1wIaJezmIc5SqtAV7oEyCxTOQdbHUx7daJbilJOB8q2a0SYN2Xbwd07e5yWlD4Zz+
	6SAaQlUuHedzcpWwv9ggVCbepQAnqYxDEsZ1dSTkNT4uA7/xWYe/pGtGO0iQ=
X-Gm-Gg: AZFdTZeFqx/hfXL7nVKIR0Nv0t0aWWPxCPyRHRy3RSGI45bd51DHsf/X5fn7ILkwITS
	PQP5fRC8u34zE8c66BZksxvrlnFUp5OM5Dzx9W1dKZMh5tSJdbXN+96NT4wqcXnxpHsOpYa+QFM
	Zw3+ja7GILem1brU+NoDy4ZpsT8sx06kdiWmYzTa/MevJQmrAB4HuVju2s2qlDv7eN+w0O+VQUv
	+sc888N3jYtPN3FMfWNZ5UzEM0X5Xp1MdFYf1HfA6+eKnN6Nklp3JRIS+KieDTj4A8QXfuznosn
	xRsWNglIk/hxOr+jksUvnCfAuP8v6Et0yu8xsGey7/xfEBtKvSnmr6sMlEESfqk6WXhlX1TQmEl
	PHQYpt+TS7PhEn7t0YT2ppMcXhpFMw9soQbMVB5jiLqyPGix8PAIFOJmjnb8ZiYDQZ289W0ehO9
	vpVibtM4cPEbA+
X-Received: by 2002:a17:90b:5386:b0:3b8:b73b:7338 with SMTP id 98e67ed59e1d1-3b931b15db4mr1341539a91.32.1797320618683;
        Mon, 14 Dec 2026 23:43:38 -0800 (PST)
X-Received: by 2002:a17:90b:5386:b0:3b8:b73b:7338 with SMTP id 98e67ed59e1d1-3b931b15db4mr1341517a91.32.1797320618193;
        Mon, 14 Dec 2026 23:43:38 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90b9cb2sm12939283a91.0.2026.12.14.23.43.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:43:37 -0800 (PST)
Message-ID: <a0dabf41-db38-4506-9bbd-708828f01aaa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:13:33 +0530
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
Subject: Re: [PATCH 02/14] arm64: dts: qcom: hamoa: Fix fastrpc compute-cb reg
 values for cdsp
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-3-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-3-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b20efab cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=r8lwFQxRa0kJsQyWaBYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX5sOwibASE7/4
 JK2WPKYekDVFqjxt3H03aNxmw5+/lKclziY1e2kvsWIXBrP0n7tHG8ED+skQDFai9/G093onluh
 LxHcdrFjWzMJBnQjrRibW8Hwyvrzczm7xTv3szg7lOe+uK92FNX81TjFHgmjDdg08lW8JcQXr7+
 Xz7LwyAuF0kVtnvudTnbWprNirGWiXYYX70S82r6i+feah5CtpVwEx+eaNgU6rFGWUQlxwTvrnM
 YLRyvnUVPTnQfzuxjypF0VrqoH1ZpnU4FTQMPpS236mU9fUR/TA5cf5tVAAbYRinYun9Cly3AZF
 D35o6eEx87Kupc91F2959xVPhLJcZJ3uDY4c403N+zbPZAkNrJitC9ytzw1hEgN3xTVx93NeT0J
 5YhaT/wndAe/VOXZiwQstfWOLxaDRkpwj5ZCtEF0BYRnjtGTCOmjmeHfFAIPwdGVFoSGZzxbgKe
 n/ruRZn73/sgwqdWhEw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX7yIrtgaYG7sn
 //8g7Pzun2tqzW4IiwZ140u2xbGw9MWQbapHfvCl4OqWrTs+wNlm5ipdNPM/yd3MKy3QeB0/EQ4
 uzgNHhNsSVYQYbUP8eQdQqWppLkjYEI=
X-Proofpoint-ORIG-GUID: 9vTZFpx1Owm4R3axSA9dAQ-V90twSpsI
X-Proofpoint-GUID: 9vTZFpx1Owm4R3axSA9dAQ-V90twSpsI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> The reg value of a compute-cb node is used by the fastrpc driver as the
> session SID and must match the context bank (the lower nibble of the
> IOMMU stream ID) it is associated with. In the cdsp fastrpc node,
> compute-cb@10 to compute-cb@13 were given reg values of 10 to 13, while
> their stream IDs 0x0c0c to 0x0c0f belong to context banks 0xc to 0xf.
> 
> Fix the reg values to match the context banks and rename the nodes
> accordingly.
> 
> Fixes: 653f0a1e7d61 ("arm64: dts: qcom: x1e80100: Add fastrpc nodes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

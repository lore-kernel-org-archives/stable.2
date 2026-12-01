Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104512;
	b=RkMXGjjOdu6GoHsRQ64thwUw8tsr2rcI+KnPCmbt7OuVUN8OSyQGuRTMXjpHhObsTgOQ
	 ATwfSSz3MtjAZT/exJnFvCSF3MPO+zem1eXBWfy39oeV7RNc70naaKJq9wv4CQ6funCLr
	 a4LcCScFkRIyGkMw91CGB1SyTAuYmSe7TC0ZtlAxC+fowZnqrXfYcCn7gO9KaK+whXHJO
	 Vc1e6WCa0/qfOVTuMq5E9vjaKRchZPl5Wb38eyx4BFjuBf9km6n9xKwjNuAwoR/dYYnkl
	 3OV9IuRR4u5HV1JktLSv/RboZufsI+LU3KqBHGXQiq9JGHcavU5rkYDZuQshEiW8kjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104512;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UMGnmNjWEx3Q2PIdxnOcZRdi4h9DlbLFtMoxwnbvIUo=;
	b=WRtompWNzz4nVcqXRu6Clook5WaU+jVwuSH6O/NNZwBGut4tiizNs1rl5/PU57E9zQY1
	 PlcsBeHAy30hBZ8WjRvf3OsSapbiEli/wLfLZ/03NcwdxJwSfm16rRvvUDofesfyvueeL
	 gqJR82qE30sb5L+0dhQoIxRs9QdVA0bmuZS8uwWNCL6ovyM70kO1FO2FVOtTN1Tdm+p3z
	 W3vT2c/DEPo9IVXR6i5dtD9+YDAGHmTtXpEjt506ol1IUi8uv3Hi+nDOdDk8/+6vKQGip
	 zJwQWsQc2BeOaNgJQbw/VgP0FNbHH7oPgeMxQk6rwcCrf0qlhpJ6c2kRZffWDpb6wlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ne4Hq+ga;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RqPOS7qU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3184B606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 05:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3184B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ne4Hq+ga;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RqPOS7qU
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B157PVL3936086
	for <stable@vger.kernel.org>; Tue, 1 Dec 2026 05:55:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UMGnmNjWEx3Q2PIdxnOcZRdi4h9DlbLFtMoxwnbvIUo=; b=Ne4Hq+gauqkllatZ
	F1W/Waj7+tjxTvM7SfORhQU+wiNlJtp1IbaenkErfl6qgrxNcYtbvVwd97IR73iH
	0PuBoFhW79Xxe1ViiZ2CJOuxJW/5kBkDaR9bXQ9cb7xcRW+4HUZ7v8NTbKKplYKB
	dVb8Rn2woT5+fWFo5H4B6mUSt+umTVoDONCQpojzq0c3c84UDpAUS0/JjNOiG0+a
	eWCgN5p4bnBeZ1vV4J98g6F+z00SJA7ve4Au8LL95eXu2Q6y0t4gfAPdI7muDutS
	pwz0ENTnLhWYHANFSrM1g6kOlEagnr1IXiQyAn+fR6L1+MxBGFnZBq4xgCdSBg7c
	A98/Ow==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth057c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 01 Dec 2026 05:55:11 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso13304741eec.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 21:55:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796104511; x=1796709311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UMGnmNjWEx3Q2PIdxnOcZRdi4h9DlbLFtMoxwnbvIUo=;
        b=RqPOS7qUhc3ngKDd534hDo+V93uWreqo6CrdRr2tofPPUildJji6mmItk3V34xJXjS
         vRj8LWOkhRanh+0R1I4E+uhcF4v5zgbkN+JuKPVI0Vp87ORIZMvd1z/+Q0NqdksqYu6r
         bW5dRK3JPTxbYlO0SVkg8w/kjohETOiYLbnNi/DnyhIq8g3aUWrkcD8Q9ekgKGmjXtrS
         a7mPlfA/TIa5rQEWfpsKZe0xj8L0jj8VlTWhjsPptqu5pbxZwIzZjMi9RXeD3p/tSD1T
         gMRKmOn0Lzn1u/lAd2yApUAqyTvEnFzV7cguPbWE2EKineo6amYzu3EI4slYgXFE/cgV
         B/Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796104511; x=1796709311;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UMGnmNjWEx3Q2PIdxnOcZRdi4h9DlbLFtMoxwnbvIUo=;
        b=w+JWCLf51FGs5OW+n6cy/RROFMKwAE6qLmGzNIbnocsCWWWDPMZypZ1Zva8gOW5YSu
         yQVU8hZ+ndFiGfVTu6q+djPCJL28CunvXNIz1oVp/8AhoCdszGAa9QOHet7YiqrZ0IQ0
         fFtrywdfONPEC9A6VmOX5tqNVE03gcbNFNS7oxyd8Tj+f+4Uz/43A20o90zFXCSgSt6P
         IFvbPCT5A2Cwq0yiXZCy9AcFlq26mZYGDISESKbXeOwr7KT9Uc9S4mT+KssSXq/hCDU/
         FIuf/tJCZlvfRKVvPFmqURTIog3hvmkFz0CfJVgVZApK+F8MR0fnpGqtH5c96sBGuygR
         pHLA==
X-Gm-Message-State: APuU4Z8+mYFzSGq77kpdVVAnYrNjFYrTUEvFSN38wYeLz/TbRir/qEzE
	SBmYFEoOuj8lDa/fVG4eqLM3Iv0JweXO0lCExOXZoxmZ19y6m4ml5Uw5ZibVQwgbXunH1e8Bk3H
	wbROZBIrSl5c1N4rh+MnhCIxQERvgoFICWEW38YCFoMe0qnel6Z5osbUwS54=
X-Gm-Gg: AZFdTZdW3SNWdhx1q8+J/x8kwKlWQj7HaIWtKONZfe9oOVpoy0Pqecd4J83JW42dzDo
	lGwRNdtmmn/+tYfyj2LbBPgIYYOQzf4srbyXXoTqOpELfSqzHOPimPMnKDV+aDJvFe6OJH8K/eV
	s6UDQpWPzZxKGLZfkGUsNZyXQ3ifsYm54ge6G/vPQB4KEIiCG+9wpSf3to++lLm6uiXZWa318+1
	2FWF7jE2mOOf9LfQhjLTzICdhP6VIFcWi/C5K3L7nnHfU4hqns3NzFDZbIXXn4mHNpoo9om1h6x
	VQQiEZxAsElrcs+GjGx6pXjOUW7MbATXmUGcCn05FrRUNaT4byli5+OXWwKTFEsmiaHU2IAvQq2
	XdGJhjlketX+FLhqYLruO8m/WsCD68YumUGt9f+A69XRI5Hb+2Agm/FttdLaqoUMCJouHg/iIaR
	4WBxfU3pCegN4krT1RRcxhAp/J+Qzv
X-Received: by 2002:a05:7301:6188:10b0:386:9ba8:2864 with SMTP id 5a478bee46e88-3869ba82acfmr28809145eec.0.1796104510416;
        Mon, 30 Nov 2026 21:55:10 -0800 (PST)
X-Received: by 2002:a05:7301:6188:10b0:386:9ba8:2864 with SMTP id 5a478bee46e88-3869ba82acfmr28809119eec.0.1796104509751;
        Mon, 30 Nov 2026 21:55:09 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm99552434eec.16.2026.11.30.21.55.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 21:55:09 -0800 (PST)
Message-ID: <e26616d8-563a-463d-8768-e84ed17d43a2@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 21:55:07 -0800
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
Subject: Re: [PATCH 7.3 0061/1005] wifi: ath10k: Stop unanswered temperature
 reads
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
        Filippo Falezza <effeffe99@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sasha Levin <sashal@kernel.org>
References: <20261125143821.729802100@linuxfoundation.org>
 <20261125143823.169938067@linuxfoundation.org>
 <c1dde98c-9573-4826-81a0-353115a3aae6@oss.qualcomm.com>
 <2026113034-hash-despite-c818@gregkh>
 <92ad6d85-80aa-4a19-8843-4afb8a46226a@kernel.org>
 <2026120159-calm-elite-25f0@gregkh>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <2026120159-calm-elite-25f0@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: oxPo4uhnYunhlgDYmtd7gWzCyckXXoYr
X-Proofpoint-GUID: oxPo4uhnYunhlgDYmtd7gWzCyckXXoYr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMyBTYWx0ZWRfX5vQZ0LXNqbTS
 Ztwv9ZfITVxVIMh9EOsFXzlegy2SQa+m2IJ4ODrsPWTxzEWRgK2ZlKuwjcGrGWAzLVkqyuz/6HT
 7PKpVP8wv4edETYluFaNuzYXTXEZ/Oc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMyBTYWx0ZWRfXz5Xc4YRQwAK9
 W7PV/c4IGSP0iaaFCg0t8bxVKfSLEd5AdFK5w2qB4jMrDO/BSth+AuTdTcVIOQwZ1o4CRAP+R+6
 AjNgB4Gn9yyVhnQvui7gWhtYTpsASRgTxRNZojrIYbjaLGSLPpLAuO7iRmbq3xvr+VuJcYEpAwC
 DJoYB+gVT8OPSG3lKcLBgvSpD9aujYu8hfSi4MwtCDBF+8ErmvcS4zwGH5sgrUgcGiqTYNW9tH7
 61RaXbhTA75aVGkgOfmwLOz8kgXxGxmA5Ihp5xr9r04iMtl2r8NpSiQmg1iw/6cYYxwXZNFlO7g
 MwMm5ILOz8HOG6LyCuq1prX4F9chtJRynLgCbj9hbhxE0Mvqh0GS5vEPnj+wrEn3CRfB8KFfNzj
 pznlnQJSiChSrJpu7bl/pVk3As5wjEVnS0n+HlUt67pZxpHkz2NA5Dr6OvwanmHsmVaChg0uTJ0
 6pzhIGU9TCbA+LBSZkA==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0e613f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=d8Ps1IzyD6xylhJNpdIA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010023

On 11/30/2026 9:48 PM, Greg Kroah-Hartman wrote:
> On Mon, Nov 30, 2026 at 09:02:22PM +0100, Jiri Slaby wrote:
>> On 30. 11. 26, 16:40, Greg Kroah-Hartman wrote:
>>> On Mon, Nov 30, 2026 at 07:08:28AM -0800, Jeff Johnson wrote:
>>>> On 11/25/2026 6:23 AM, Greg Kroah-Hartman wrote:
>>>>> 7.3-stable review patch.  If anyone has any objections, please let me know.
>>>>
>>>> this was reverted in Linus' tree, please do not backport
>>>>
>>>>
>>>
>>> What is the git commit id of the revert?
>>
>> b1ed5a45b994 ("Revert "wifi: ath10k: Stop unanswered temperature reads"")
>>
>> It has neither "This commit reverts SHA", nor "Fixes: " tag :(.
> 
> That's why I couldn't find it.
> 
> Ugh, that's horrid, Jeff, please be more careful next time.
My apologies, I'll do better.

/jeff

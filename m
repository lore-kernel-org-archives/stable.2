Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201372;
	b=KCzfPmgn0BKRf+r5G9o36PTUjCX9Bm+KwlGTQRUohJb78ACDN0wz2zgsiWOh5fOnd/0J
	 NRb/Hwj3Nb/wFRdh020Np3Q+4ZhyIChNFMCYspQgdjrELJBJmb56NrDcWuvSpIw+9+2x5
	 1AkkLw4cmdWe1p1oNrwPp3VBY6RgJ9mFTExCm4tB7/XBBvsLzK0tH8pc5duXDUMB7zR6P
	 NuW8xhetlms6/Y4/a1QqHb3PUATi7wnf4RwG6mtsi1Kc2IsbthEkGvRq/PPqojMHnpS9L
	 gYCOOqatPXD8YKsQ88MggWf5hsOjgSJ3EltNDYrdIGUeGxjoh3D+IQGTBRwPWUbsITg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201372;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fJcRN/uWqJyo1Uu2HyoPHZ1yuN9PYXsWeOb3HbKI3BE=;
	b=iMvvLXa9MIChrzvVW5ugIBuMVjCcM7Oum18lAiFgmBzt7dKUhImSbDWX962IfLOtuOPA
	 iuMFdsUOpqfqtI7L1BbV2dP+75EgnOSnEZ9Qff5Ra2fJMYLyBQnilcwDThOvITdObV4Vp
	 1bCHKSlpJX9MG/tDEwVoZoVCfi7MZC0ZZISspx0RLTNY1n/CS/7nWG8dq2QWP/KGgVOJJ
	 l42aWOM2iGpy2t4CKacrq16olpyIfKDc55izwlRWwmUS3kzcLVjBPUQWsTAMgVpyRvVxK
	 DVTe91DlmlWYYrtHCtQMPX3pOkTQvvo5T+blHRBgaa4wUFAUt2BYNVazR3dsS51iKAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kx+A1t8C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b+pYlF0S;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B3EC606A6A4
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 08:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B3EC606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kx+A1t8C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b+pYlF0S
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pAxJ018964
	for <stable@vger.kernel.org>; Wed, 2 Dec 2026 08:49:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fJcRN/uWqJyo1Uu2HyoPHZ1yuN9PYXsWeOb3HbKI3BE=; b=kx+A1t8C4R0zKnhf
	Fud2Xv407VZupyE8VNiaf+QxdralOV+4r+VRPgDZdI/eQm7BnJyqPxKWBTRCB+p+
	3xIX7ncgkzoz4xrRgpQY2Y9yd/ZN8y/2AODr/dsi/mpY4DRExTb+IDIlhnALx+qp
	K6x5lKtwVxMxqjmkkIIoa1zz/elCbnoFM6QOsRF58OB63rpnJdTOEn07E8k+zvVO
	+dcBXpmy8Za65l5a9y1SupPxz/gMi1E9XukQpZZbGheOEypegTMILduFtcmBKjbB
	I8AOpPZUCxngJmO4Ws3SKDI1qjSEnNjFHJZ/mdGwuq9VbqjAz6cIznhebHzOvLkw
	iLKELA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0am1x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 02 Dec 2026 08:49:27 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9496ff065bcso410269385a.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 00:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796201367; x=1796806167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fJcRN/uWqJyo1Uu2HyoPHZ1yuN9PYXsWeOb3HbKI3BE=;
        b=b+pYlF0S+dk2EywMSJDU+tnsdAdipW/aJWF0ORd6X8zYi2kbcAaR+WAFSpI0KKXD/m
         2W5lK/YhG3SuZTqXuJ4XxcrGpvjFXSYTxoABBLEbwP0G630nhmz5CrHuB7LB3Zj/k7o4
         iOGNNmUi1wUosd8WfYUXIoH5LBhvUrFyyKN3U8u+BLfldcXbK3fbb4gGEXkPpOkANdTn
         obhVwhA3RzR+axHNZ4GqnpDYdXUf22OwDpKsAPWJY5WubyIOLrD6RquOwcDqvpy5M5e3
         zqLsHRftrPIj+eET9lGgDNjD2Sj5pFeUwq+V2HB1a8yTV5Yr9HxB0/2+pvOBAnsNwo48
         QdEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201367; x=1796806167;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fJcRN/uWqJyo1Uu2HyoPHZ1yuN9PYXsWeOb3HbKI3BE=;
        b=lt0Y74tUuvrsPMUtMvOr726QypKrosKt02ml7qGZ1MfPO/NEtgqnDtK7cJEUoIRzh7
         MKgSqxwUsrgp6MrwXpQBUKdZkHZtJb3mhwjolG/SlLUuQWE7eMhqS07uz9CXSnR2z/ZB
         UZU0uqDuu9SNugW8HRPbMeJYk8T43nk/SSd705TprssQQ9a1z2HStWupeClx3tN2nZbJ
         ZYoJ8tWAB2gO8xidB03KIKHvZf7FRA10fDWKZXSPxg1oT0hMJgU1/9HXHT1fGGs4v9M/
         0nFSIltOqgTJESO+b8xnYclabUbSHDcq1pJ+OGWGH2yq1jRL0QCZEXqshDBKHsX6LhNx
         e+Fg==
X-Forwarded-Encrypted: i=1; AL+hErEDG7pLnPZ2fakJNa0ze4Yjf82jxmZcrC45EhzWbeyr2KDJshp43doXcxvCV3m31fs2hoDo2wc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CaH7rzCgfF520WBglntLWJTq6bPhWPT+6vxEnZu73KE1eF2qX
	rhKDbFu+UMSxg3gGMptRuGQ0+g+5iXYy7ObH7KbeJ8xj8jotBueTF1S/YwzuU6GfrWJgWSTNF4t
	np0JI05ZhSXvLmnqP6Qh0KIw6vxVmR0tihZZN9bf4gx1p6aj4ew1lN8ya9Jc=
X-Gm-Gg: AZFdTZfwhBRWbn5SzAACLbk3mz/aVlisM3kbN6TsMTyTyvmTZGkSwLrQ9dD5eBVXDKw
	pc89g9H8TaoBn1PuqEctJxRvZwK0XABT8VXSowbutC3t1nlxxt8eSRwcjftwfaJ0Eu74mp8EKXX
	F1166DxYzPE+Wmqsq8tT8/NzQoMnINB8CleqzRJZYfNNPIgyVTfg5uaHwpT/DYdfRO0mm8Zvocm
	6vmjeunhN+KTLk+x3DH2AFt+RJdMizhQhn9RXhVulUEWLMx1A8yQinIRitqJsyX6TCZ8iCRUH7N
	bfOx5jhuqUS9NA7q7ofcSgCRh/QoqaOLCFZAhENH6MwI1TIki4hBlq4RWZwNVHL5Z9zC/1lqUZg
	geQzoFlj+CvG7BAfYbRs2jmYE0COy8Xl6Bg45VEwCpMnQK2Ce2xO/HOcv72/vYEKz9o59qIeyzb
	OW3AbPYP+hRjI128hs0wPRCbqkx3BcNNrj8fBhUmW72ge9UnTkpRqvjivFxC5haw==
X-Received: by 2002:a05:620a:4041:b0:93e:8c7a:bbf7 with SMTP id af79cd13be357-949ba8239d3mr7523835385a.10.1796201367390;
        Wed, 02 Dec 2026 00:49:27 -0800 (PST)
X-Received: by 2002:a05:620a:4041:b0:93e:8c7a:bbf7 with SMTP id af79cd13be357-949ba8239d3mr7523831385a.10.1796201366888;
        Wed, 02 Dec 2026 00:49:26 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm1130456895e9.3.2026.12.02.00.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:49:26 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Lin Tzu Yang <rongh7426@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] gpio: virtuser: report the right dev_name before the device is live
Date: Wed,  2 Dec 2026 09:49:24 +0100
Message-ID: <179620136189.6287.6119785848166482195.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201142649.900883-1-rongh7426@gmail.com>
References: <20261201142649.900883-1-rongh7426@gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX9X2beiR68Fay
 VK570/X482gK4rRHmi2ArJdU54WsN4n7fJgcC4HQdNFjnhK1UA6WTRs6DESA8s2Jq04Uo+UiwEH
 WwopP7QOiON4rrnVdZV4EFaigwqCDNA4HQJzqxZ3EigR9+iqEeEd90sCR3Tzl1XRe50y3m/uFY9
 5KG/M2XTcgHXLimimTn8jBmvZDg7kI7VztUTG0dVp06lCUV893x/M0c1JquOVBzKh1V+6Panf/y
 KsfxE9rRzDIbX0a3fEHRulyvrb6sKCY6b95AMz8X94ntTqQOrlFU/pEcxAVV7zqibSBFmw/GAv0
 ylxLcppdYV620qwN0vXK1jN8NA7qcTXAbSBEKbbu6M+JrKLNDKxb4x4VVHyIFM9dr0SI8oCzoao
 qUpIWLd9DMF8kS+YagUJiiORqy4Jhodl9Mpepbe8WUFaFciJCPOejNG6IJBqpVD+4viflGEOjl0
 S3UqWee9cW2tZxQddbw==
X-Proofpoint-GUID: dMMRg6UtgGXudrIu8K8tDz-8O5i9f3C2
X-Proofpoint-ORIG-GUID: dMMRg6UtgGXudrIu8K8tDz-8O5i9f3C2
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fdb98 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=GLL8IEqGTuAPwJzE:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=TTez3qQKwk4051itXFgA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX76YjuhIOXpZz
 Z+c//ZU/D8TRgsjvKRz17TCfil4QqUZxnGPHtbBtYnxY/rv9WUjLQqQKCeth9JUR4iLdIzCj8n5
 YXDI6hA5DKgJC0cYgYW7UJsXGqJMooU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020034


On Tue, 01 Dec 2026 22:26:49 +0800, Lin Tzu Yang wrote:
> Until the consumer is enabled, dev_name_show() prints the name the
> platform device is going to get, but it uses the gpio-sim prefix:
> "gpio-sim.N". The device is registered as "gpio-virtuser.N", which is
> also what the lookup table built for it uses, and that is what
> dev_name shows once the consumer is live.
> 
> The wrong name can also belong to a real device: with one gpio-sim
> chip and one consumer, dev_name of the disabled consumer reads
> "gpio-sim.0", the name of the simulated chip.
> 
> [...]

Applied, thanks!

[1/1] gpio: virtuser: report the right dev_name before the device is live
      https://git.kernel.org/brgl/c/232e5dc3486f9aa4286579e9c490cb31e34d1bdb

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798535240;
	b=ReQb0xuAr16Rp+eMENpDCV+Mln8hbXdaarNxK9mWmyG6fuVBgkNYfMuTros0QzruuLZU
	 1W/OeuCmCtZA8sVg46WhRMOgoilkTIacRLSnFtMD4gC2xt7PU1JhOlDmO80UMB7U3/ztv
	 wZEBpNb0CSGgIaSRR911qwWUBDZXpJIx36tUxFdGWjTI2KmnJDeglHJEdYJBXt5lVGjmF
	 hmb4sfndueQQWUvoMEMr/HCKFuigMSohwp6yidU7C1HFy0K/MAI1tLEki6WuJ5izFCOq2
	 r6w1phk0//RkN5RHoa3khFxaAMBKGm+rdtz2SzW+cXy/wXUutKoUZNpu1LTzvU88+Ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535240;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xjeN34YYJdZAtiSD28nhvCIqnVJJTk+f8jRG+DQpAHs=;
	b=f4/HvAu7Lk7ZXnQWd2g0dqs6zNvsmE9QpBhpeHezNjO2tQOp5/RCWUh4wPSQveAp/9Wn
	 yLjog7v788whk2ec/Plzr0nzs4MVRWMfWM3MwcylEtJgZOszGJkgCj0DBMu1usaz8Opce
	 dvMkIb3iX5oxjRNgNSFpZ3UtHv8BbDGDm/S83DmsftyCjJG2VCkEZUS5AQkIW6qjLIMNt
	 G42Vpw2nSFzHYyigSq5aa8paUJsaNNaI+JG5HXoj3g70ennuEbwUVzKtor9JngRqJehup
	 koz2jbmpH5BMzwwVp9cxSeJFXRC4qbqsNoLqTILmQKBrivCAykdNEI4IViJhS+l/hLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="W74V/tK1";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y01LLaCr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56EF4606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 09:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56EF4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W74V/tK1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y01LLaCr
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kWmW2405387
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 09:07:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xjeN34YYJdZAtiSD28nhvCIqnVJJTk+f8jRG+DQpAHs=; b=W74V/tK19jrUcNPs
	AYlts6lRwCT7zui65sW42JcuycWW1NWHds8gDIS0muNj9PWUi5T1uzJ3NgK60wOO
	nd5jaHrS5qoAhjf4OlOtF9jq7eE4uOO2rPzJRX3O05Zh2uKKQVgbUJQs74TCBXeS
	4mF8RTaXy3EqBqy3ff7c2seey5RkucAccM9G018UbOr2DAyWTyNZ9foFGncxcmsN
	7Wqa78IjIN8cZ6VF46UfvMuSZ2E+AP3owiNgXHbwErirZ6tWF6ktnFzWo5Pijkou
	OWm24LtZlWinQBJLgQbZVhfmB0WBBAENM2N9vkffEmLP2weOMEnpmBahBb8Je9oz
	A5Oj1Q==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qhsx4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 09:07:14 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-583b64e7705so1019767b6e.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 01:07:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798535234; cv=none;
        d=google.com; s=arc-20260327;
        b=WYjoEdf/dMr3SOSgNIdrd3XeGpzwVFyvGjjx2UTZwHnmpR5F3sUvxIgnF+iTVxrsFD
         W9R2QmHviMxZ2q8g9Ws3B48CePkfFdAh/zQJ7lW31RAukNM3ucqGjqZJNAL+1GuPm89z
         nPDmUxNc4aNnGmpbTZNc406dYrmSz4p0qEgY8SZe1XVLlATJa3YJm6KD543RnMCikIFn
         Lvv5oNjSrYip0T7/4x/YiGSXiC3DiAxutp8WGk5oqyHLO2+OtH3xYhN3hggUPrwqCRff
         Zvg9Vvzyu/m+1xHM/6RevWqxcyjWErHPsDe9z5fhkyDB71Paro+0jzWVFlGMy6drpTDk
         nBfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xjeN34YYJdZAtiSD28nhvCIqnVJJTk+f8jRG+DQpAHs=;
        fh=bGur4ahlhj/BEGAD0vyi6/7xp37r4wDK46WOqeO/lTU=;
        b=n1ZnPyojEkFBip1Yt0+D3RO2E0eqxqeYv3xldSyd/2n0L9Djm5at/ftwdBKe2YMsQi
         BZNJJQWEBR1kUaIc8u0YZPDEeqGU/FnLD59Z5lB4ah8cD7bjkUyfffrhMQJl0HKDbSTl
         lJ1kavahc53vl5TQCeqjVKr3CaWKx8y5a6UhVS/XgOowGU/kvKtzLM2Q8aFRPxh6vdah
         AFiDBPxuI6rGccrMYXn+0g0UIYeuSa6laMofhchb0/6BA0xA/9MLuFX+xf+4X1iK9Hy/
         bqduO7ZL+LV8qygpCrNjpnf5zXP/389xLEPYjZXcyvnTXkBh995kPJnYc43XWw5WYApZ
         Y4qQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798535234; x=1799140034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xjeN34YYJdZAtiSD28nhvCIqnVJJTk+f8jRG+DQpAHs=;
        b=Y01LLaCrp/GpNUPurA9F2EEy1VpMlquDaNrMfZPYJBbouKlvJIOZpCyd+5ckXt0nva
         K9HTvvdzQ42ebHUrS6SlT/Yhxindxwp4ewdMCkx9Nhex1Mo0OJaiCvbOl1bTLb0C2HsB
         84vhsK6jnWtQiMmaJPjiu87Moq4KY0wsQi5F9LTIwJlw5+1OmSV6z7qtlOMgnu7AIru6
         cFLwxjZP1nu7deToQiLIqx5O7T3IpbuqqvKA8T5DkKg8qw89j3GPrpnHeXTfLKYBS8fo
         Z7J4nuwkAOBCErSVlHbJlEc05m3dwzsYX5weDwkmtbQgJXJb2U58Fkb7sd+U3BTS9la8
         adUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798535234; x=1799140034;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xjeN34YYJdZAtiSD28nhvCIqnVJJTk+f8jRG+DQpAHs=;
        b=Zwg50MzkrzUULrvR9KFudHABmgMH51FMJ52O2reT+XedAkr3DtuPUjOAlR81/gqiGn
         H+ynfDiC0pRZZTqGAz08WvGFHiIrzP/qIdXo0KYW+ZiGWKioBl0DXLz8N8tb9vheh6L0
         WjbTIwworVNCt2u9Wh9Qs8suWLYAouMqMpL1LiNM8+He+Ef/vOI09oRFXRZIezqA8VC7
         maPLNC/KKZ20EhvlG949BJ5CKgVSLyq3bk/25hM0nZjUJ7kvdrAmW4U9qkXmtwobbmiL
         O5rbPeJ26R8ZgAk4m4LdFmnCpM3ACOoLzgkG/U6uMsa43MrXyuSsXYhQwPNJ3xsDrVbq
         6gLA==
X-Forwarded-Encrypted: i=1; AL+hErH0Af1lyQ7PmgSeIssTWR3GfKg8d497xdaFwYIedsuMpgFyGSzEeAkFWMXGdjzfksivKUkpldo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6NiObq1VSQwrzXEeFnz4auQkXPs10MBERzqK17107EhXqqiAM
	v0jnc8wofQgAuBoDUeLkRTh23ELfKBIFMD79ic8Lo5tq80dYt3KTxDuPaOcjjxM0O9MDjTGxQ7r
	oTzvFiru/4CO3ogN3leML7oiBvEfTh7k2jJe8NRA7qLKd8ybnteZdKU+25kcfxKEw9ArwCv6LXS
	vBUV9zOfO2+WYDaBMNeXjo3TQCb7JCarSvIQ==
X-Gm-Gg: AZFdTZc52Pw+B1IWmNedRpvLe4w6lHc/BaPjY4bViZ62aErgo1T4DlqjuK0wj1uFwCQ
	yAogkYjCihr+dOuIPSnnOJmUuX8DqbJptfEgT7ULGNIW1pA0GuNEMhwWwkzx0U3LXO6aLW3M7Ij
	YcYWy7wy6H0BFE7HMiliJlgsSDYJSfJ+Qjpa9XNLDFr/ar3/TYQT7HVOLWJXWcGRe1W+KTuw==
X-Received: by 2002:a05:6808:4d0c:b0:4b5:7880:14ef with SMTP id 5614622812f47-589a494d862mr23112962b6e.6.1798535233642;
        Tue, 29 Dec 2026 01:07:13 -0800 (PST)
X-Received: by 2002:a05:6808:4d0c:b0:4b5:7880:14ef with SMTP id
 5614622812f47-589a494d862mr23112936b6e.6.1798535233152; Tue, 29 Dec 2026
 01:07:13 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207095840.3960284-1-saranya.r@oss.qualcomm.com>
 <20261228100827.1165696-1-saranya.r@oss.qualcomm.com> <2026122850-placard-wreath-eaad@gregkh>
In-Reply-To: <2026122850-placard-wreath-eaad@gregkh>
From: Saranya R <saranya.r@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 14:37:00 +0530
X-Gm-Features: Aa3M54qyNnPeNVOQNpjstsUZDo6Dfw0mjo5FqpSxATRhkfcDxaBts-p4FuAxwy4
Message-ID: <CAAw7ZUfpnX+uoxP463bdipKGsPjypyn0FqdF+ZLPav-Ktco2_g@mail.gmail.com>
Subject: Re: [PATCH v3] usb: dwc3: gadget: Fix spurious suspend event during
 HS link training
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Thinh.Nguyen@synopsys.com, linux-usb@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b337842 cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ag1SF4gXAAAA:8
 a=TQ3UMQNWF-3TvaPsMRUA:9 a=QEXdDO2ut3YA:10 a=efpaJB4zofY2dbm2aIRb:22
 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-ORIG-GUID: EVldxXsFjKWRATIUfFU4DiL7LoGKj7fp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAzNiBTYWx0ZWRfX82hliONZrM7p
 VRnEtSQGPNogrxhImX21msVga9il3WTivnoiDU5/Nxq3c0f1QygBfScJtI5V3ElIqcW36M7EgCV
 HeKBOwXvsEEPMXO/O2rw4TM7OFRdoaq3CgGjgsm1xMYQSVZdyRBXUZzyPH94aWOymwi5cIKVctl
 EtPh1yHPOiB1pWGvY0GavAbKZgerqoV8Fk7SYq+RFmjoG/Qnx1xup1CODi9hrAinLRCzxiJpyfv
 bTIMuPzW1WFI2f4W6oLxPE9bzy0SZ1n2QXL1eEGDP9hhXcs7sCJXT3VHpO4zZmWqODE2W2ZRtqV
 Kydtcwa5+knqjurj5rL7kBZh7VEjyP/UKTp6H6f2qX5cds3DBAE3JnKAS8WqC85pMoTsDQYDmOR
 LVycRw8IOfPTe/SnJcGnhpsV7J8hyZ4XBgJHcNWeMCwwZFdKKUzpUn1S0VQWJx7wH5XPd3kvslZ
 J2+6JODh5YnEadcfJKQ==
X-Proofpoint-GUID: EVldxXsFjKWRATIUfFU4DiL7LoGKj7fp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAzNiBTYWx0ZWRfX59GSGuwWzAYE
 N3JeJ2UnRa1XJ7lyT0UDntTsVqfRrkxzGOTMAI60WsmhcD39+hf/mQTIVVGGra4epoDxnI51txg
 BYekHRd6aZnL5FccOV6rh0S0i4zRRlM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290036

On Mon, Dec 28, 2026 at 4:21=E2=80=AFPM Greg KH <gregkh@linuxfoundation.org=
> wrote:
>
> On Mon, Dec 28, 2026 at 03:38:27PM +0530, Saranya R wrote:
> > Greg,
> > added cc stable on patch v3,
> > Please help to merge this change into mainline kernel.
>
> There is no context here at all :(

Greg,

Please find the missing context - This patch fixes a spurious suspend
event during HS link training in the dwc3 gadget driver.
Patch v3 (with Cc: stable added) -
https://lore.kernel.org/all/20261207095840.3960284-1-saranya.r@oss.qualcomm=
.com/
It's already Acked-by Thinh. Please pick this up for the mainline.

Thanks,
Saranya

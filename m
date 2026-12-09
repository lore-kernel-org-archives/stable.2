Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826035;
	b=JMd+3T1I5sKvlG6tpWcBeyhOZMj3NE1SlG+rt4aq39llIkamJ5UqW2z/AQbBCnT8wvDi
	 YRc3y78xiQk7ndzsRRm0NCrlfqk6Mg2KnVjGiAlZn8e08PFtkG6pF6Q3qj42OwB2mOQvA
	 QhzSMLvUXsD8QTiir9LnZ1OehqO5Ss2SM9AYfxB4YEyxeWbLB4XtrMqSjlMsc6TbMAm97
	 MX1xU1ZtHllugI+bCabbl3HQYi86qZkvGcv/2CJjJblm7QT9X/Z0aAadGf61lL8bM6hlM
	 jHk6K2fc1uNngtwsIoX2zAvbZyBGfnFUhD8graYacJq8x2HfFqZBEx2/0VswKhR+f3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W6Ibzy8rAvscyZT+t5W6szvgYABkhN3Ytrxq8+qo59I=;
	b=CEqhSQ+vvYbTbowcrA3HZsSISM6t6aReHX0otmGVE/ryytu8sxOnTYNAukwBAEm76QHj
	 0dOiXS7UpeBPIe5/URZOIP99ImsXmsvA+gqSUI7Dcktf8WzrLqOmFERIDd3MMM0lX1hor
	 gieWHSHOiQHDuokgmRfEp9URGrDa73wt5/1WC9MXGIYq6pisuvLCWZqB7GgS+7DgcEfft
	 6Zg82g6Tq9X/8M959l27SZYqlXGWeCTTrYlgdEoP4pG43CAdPMq/L/7rcoR1t5JgUuPqD
	 N7L1tLuvG3w4qtjSr7zv9SBZCHoJlNF7Ky3TM8MBxWkqGhedWXlMzt2GT+qljFSSDdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b0Hx5RZO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GrGflcL1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD49606A6AE
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 14:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD49606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b0Hx5RZO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GrGflcL1
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkc03088312
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 14:20:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W6Ibzy8rAvscyZT+t5W6szvgYABkhN3Ytrxq8+qo59I=; b=b0Hx5RZOxvUuBtMw
	/9jv448nIcxdaJoDtY2u6Vh+xqSquwpW6XShDNy2JbU6RCeKT0rzGc68xyyFfKKD
	CnG2H6y33/s+oBTVhHd6FxnlC5JUlqfeFev7R+1vNBxkus5x8Bfh/Ggr54nCl6D3
	x/xfl3bMO55zoqZhTcZB8VbMZbuxzy3Np23eSWGhIGrjn12m26lMYJLCWeez+ghf
	M7JxqWEcHkPaxQOaEwgTg1LTXgldAzcrSDHxAfO79VsL14EHt3V0Tr1WCc6M+Yp0
	s6NySAVUBK4MQoUiCWjRa2WdI+EUYhc2ary8YwCneG1CAHewJi13fXZtHHPxm9Tl
	w2zUrw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173syhw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 14:20:34 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e411381aeso17932801cf.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 06:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826034; x=1797430834; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W6Ibzy8rAvscyZT+t5W6szvgYABkhN3Ytrxq8+qo59I=;
        b=GrGflcL1ykwzjq0xDEDv28ZjoKwO6HSdl/9sQXWRijv2hT4VOp+VobJyx/aFDwHmzH
         pCTULAama1pE/EIM9tozf6AErEUaDXe/YJmSnD8a7aAepnFnrXQtdAw8V6Dc2ta2LyuM
         3kb3E2aaC7iMy+0GTBfuGy2gqrLsZaqXmKzWCem5LvTFqNyPZyfVBszISBmQUPUiJRSP
         pGsN3DkZHhteymefPyY1gP0wDVBfbMw7aO4e3c76yqHpnsy5TNwZI6Vq48ZZ4wZGTASr
         mNwxSJ5R6BCRKonxUxXZTn6iDfE1APk8g9UcNxjAfnF6LeIpjf8G5TxbTGOqTRF1a1jw
         7L4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826034; x=1797430834;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W6Ibzy8rAvscyZT+t5W6szvgYABkhN3Ytrxq8+qo59I=;
        b=GoBfWAEw7zFySTb+rNjV+U6iNVrIXgeqq5uwmUky1rT2pfVoQEwNl7U2TM7pJEujHL
         3HxQ4hS40qw8BfYt+ePhrgC5Cxq03rrNeBxj/HQZBanyQ76a951uB1rLEeIh46Y51UYa
         HzptrKMGi9ll4VWf7XzgSWwXEIwk2FsoG0bMYAzOqMk42U1QNXJpUcHOm8FZkm8mfiPb
         nfjuWB+/UBdXpV6oUKVOCU9NKD9blAGUC+tMh+oSm0PRNXIR15FnocO98qG+l4L1TTmR
         daLh9CssFO/PEi7Rk55THbD5F/yqx4YBLjkcJl95eq/comn6M/VlWRJP4RsYkWZHED/m
         vm9g==
X-Forwarded-Encrypted: i=1; AL+hErF4Rn9El5mbyhhZ0M0tehnPG9NYjXzdM9uKuWYHctygsKHfGDZbIb/38Ex9QfdDi76xUOWNeA8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9WYTBhZWO7pVOmFUHtsAKL3aZXJ5HGqVvRaWUmHTQU6hQZy0l
	8AIocta8x9DP4ZCy23ZzM5UKhcB0Vj1jsaB1zXccjmeE8bGtnVxrcMSBA5GfDudoxUNnYdgreo7
	JKuqs0jWiU8MXaCsJvJCRyn0uQUQqsu5PzgHKqnB8TDWCHEIpi+7rl7/tAls=
X-Gm-Gg: AZFdTZd9NmzYCi9JDwePJ83cRXTJfMTo/SY0SYtTslIuQS9s8gALF4encGBs2vLb2s1
	4WtUO/eCDpG9wFRvRTdl8y7hYuxRvGn4YIskO7+1CzE4FiQMgb+iL33YSmviuZd/TtHyu2QY936
	ZbzxpdkqwXqkse90Sdj1BqR3VdnAlEgurmIIqx5sBPCqw3ifAcKpGSE7OGYXVob6uXgH+COx2v4
	4Lb15PbeagYal1SLPBfODF4lKzCUv/ju3NkvnS8Hshdyc2OCmV+e98XGV0FUPHiea23A6EAzlmk
	Y175ng22kcZ+FTU85JeZng0Us4SYn8j11gIWKp9kMKgy3K+6EtXw4X+bbPvO1Bt14erXNQzL25b
	/s3qxP3vD0fUnhvSEgS5zYkE4I9CfUDIsGSY9ilbGgBzShBymTU4MkQ9qCkF/BruYkT4aw2q2Dq
	clf62jHEah4GVE33afQnvs1MZb1aKcfP32hbPtaMZ+L9wBsfJmgvZjTXTanx2wsA==
X-Received: by 2002:a05:622a:124a:b0:537:af9c:1538 with SMTP id d75a77b69052e-55e7da915a9mr37255761cf.69.1796826033454;
        Wed, 09 Dec 2026 06:20:33 -0800 (PST)
X-Received: by 2002:a05:622a:124a:b0:537:af9c:1538 with SMTP id d75a77b69052e-55e7da915a9mr37255071cf.69.1796826032801;
        Wed, 09 Dec 2026 06:20:32 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm41398515e9.1.2026.12.09.06.20.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:20:31 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Mary Strodl <mstrodl@csh.rit.edu>, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Bin Yu <byu@xidian.edu.cn>, Cheng Wen <wencheng@xidian.edu.cn>
Subject: Re: [PATCH v2] gpio: mpsse: return -ENODEV when the USB interface is gone
Date: Wed,  9 Dec 2026 15:20:30 +0100
Message-ID: <179682602795.61446.6697370639702954588.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206163150.3310-1-25031212351@stu.xidian.edu.cn>
References: <20261206163150.3310-1-25031212351@stu.xidian.edu.cn>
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
X-Proofpoint-GUID: OWku1VvdsZ6ehvIwOT5EQWZKEKh3TyZT
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b1963b2 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=zHFEvKq4NLa2QZ3oVoQA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX8E8dGSism74Z
 db/U0+fMvjAcctMbx2red5pfNp5h+2LKHnnK42Y+mcv+BctD4k2n0omrr0fYVJJHhTLLiJaVGhA
 QvKoC9YEf4R1F0+jSCBOSqeeVpa8Gpc=
X-Proofpoint-ORIG-GUID: OWku1VvdsZ6ehvIwOT5EQWZKEKh3TyZT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX8JwrzFqedEeC
 V7Qdb69azzxh+oQ29wsAKxzvAr97nmQ1saKzJEBvBv2RAxEiI7mlAkJN8PnDkUhwcqsuFBBV4As
 uGmjd5mUDZqSQjX6NFsf5c3WtN23nJHN8h4Ud9B08IOJyX62fZAbMlvfIFOsXh/bVx3e+K2CamU
 6j39q6XSWAGS3i/p4b2h5O8Ap/W4tYIVZCU+oWTmpBDr7Iu32UqQqjytDDgXNiwbkuOnPqd4JP3
 WRO7YNp0jAm570zVVaHtlj8bVS9YljMhaXKIaZAIAX9lK2PmFVmQd347p9+vF68OE5BhUIbjoE6
 amqmiQPLUcYlKcXs7qnC633yL1V2UKYcYWzsEzHfdbqROvFC1e97xFC3h3IvVjaqX0Zke1Hxplf
 75hL9mOPlh7OkLzwT49Kxlu8GoIGjZBRhAHOtVdkSckJynPOD1BFkPeb0cy/l7eRioH2OKdHyyd
 adi5UQP2xKJkeI1aZdw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090053


On Mon, 07 Dec 2026 00:31:50 +0800, YuanZhe Liu wrote:
> gpio_mpsse_disconnect() clears priv->intf and the interface drvdata,
> but the GPIO callbacks keep dereferencing priv->intf.  A line request
> issued while the device is being unplugged reaches
> gpio_mpsse_set_bank() after priv->intf has been cleared, and
> mpsse_bulk_xfer() calls usb_get_intfdata(NULL), which faults on
> &intf->dev.driver_data.
> 
> [...]

Applied, thanks!

[1/1] gpio: mpsse: return -ENODEV when the USB interface is gone
      https://git.kernel.org/brgl/c/ad0efeeaea17057249a7fd126df141115fbcba2d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

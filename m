Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635240;
	b=fZ5pwcN5tZfApYg3UuJhzQzhChFxZari27sc69TnjCReIHjlSPQW2zo9u3xkVNaFxHqA
	 H7I4ZLmV13XI3QnC1uEofrxCXnUI9m2NyK+eTnmUddHaBLkRiUa8rIMxFL+4Moba1xI3y
	 mSS/rsdHT5ESmmFvyeAU3uyfm+gZJhpsGEwOJvrjjGmQ1TvkzaPyuV6KGzDfJYvKOIRAY
	 83YCWWzbY81F/pn77845LQS7IAp0SqZGZDeugiIWSTkye7tZLb85iyfN8Wnmj9hZttJTE
	 CPVtGDQWt0+UN7QO0uXggsyWx+2dQ6p4OGvCc9eLyoTLauUCpm3Xdzuk6LG9i6l7xVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635240;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J1IxQKebQpOwi7L9THCsAQwjMJ/+Y4lwV4zcTYeB97g=;
	b=suYOCZNYHr3fvskkEPdMzn9K0+bvJbY6Cy07sYJVTXWy/janTub4AsXa/hS78/zjFFCj
	 rEfwQUGsrnNwpwtaTAtNYP4hzdJMeoRYA0gUSROkhP1Ofwc3omRU00CsvJrsnd89NL/lJ
	 p/4zsZS6JY2Pk/3O4U+zwGuJNJuzkSDDAlZThXHArmLVmoM6HQ4zIZ4SngS2E5eCSH1Tl
	 LbyEt2LLv+naYhKynxvwrc4EMX00VXhh8smOVoHsppofAZwYCB+sn+F/4ZWxtKR/OjgHh
	 FEIwDm/7vQtT9Q/n+cK3ENfw7wSuuoPl8i0SIGUyNklG8Dtzhz6FoLLbTC6fx3ida1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KDSaN0Oj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqsJ05b1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9C2606A326
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 09:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B9C2606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KDSaN0Oj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqsJ05b1
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jusG2321806
	for <stable@vger.kernel.org>; Mon, 7 Dec 2026 09:20:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J1IxQKebQpOwi7L9THCsAQwjMJ/+Y4lwV4zcTYeB97g=; b=KDSaN0OjGfcmaWMo
	82Wkswihuv22Cxi+e9bw8efAMopywyr+B/gMzhucuOLbGyL2EBy1ERQPzTjLuPjD
	Ul36HzOnpBGjuqN4ufc8th2zXJO2Rya3HnxS4erovGbUEZkVrPmfF6j8X96ZQ1vo
	I/gy7Ofz3GsFwtzdII/fKm6QO89z4DBDqjTf7Wa+JTeFPHJ0361ISXNldpHui2tP
	mfBvnjNQU5tHFdBHWwZ19hScJf9y0E95k8EIDSch3nH2zAI9tlpkCE+M0yagisFt
	P74NP9cG1sIHbsonYCOassvaqDPcP2B90vO/XKI04etQQ80LsBf0kpTP8l9t2Sa3
	Ox696A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs6qa8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 07 Dec 2026 09:20:39 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d3232fso441787785a.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 01:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796635237; x=1797240037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J1IxQKebQpOwi7L9THCsAQwjMJ/+Y4lwV4zcTYeB97g=;
        b=gqsJ05b1UoL1tcRCFvujxHcJP8Xjsx/+xRvjWcS/LcqJqSn7pPDhT0EgWjOUDiR6Ei
         UVVbxSIJxtIj/6CeXas9fHcAulARZfObZqRHvhXoPbMfOZrlh3STjub90dmLZOJE6Atn
         YqfrIO5nSEZgaHHo3+RBAduq+RWRHPaqjecegRwEti0XkP1FpioXy5qwc9YlMrnCwX0A
         7mHd0qHWjwb3u+ZJ1LMi4tMyc6lNfDT1+apYUUBJtbbBFYWI6ZUAaVbPaYahVQ2+DpQR
         4of1jsH37px8liLT0jBzWe1ChrXChvYV/JLft3I08X2GjR09JzGf8vp7ecEat3D4Ax5K
         6yig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635237; x=1797240037;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J1IxQKebQpOwi7L9THCsAQwjMJ/+Y4lwV4zcTYeB97g=;
        b=RtOoFhU2+lTrjf2HkeI1NV6SRF/eh5H8zqBbM22KXgcz1Vue+VzGK1LhoOGypXCRxj
         imY9tdylEvQo/eLTGBLxUsIJBiTuwXRPiLrRh1O7goChlPAS53VeXgATYiYk5BQ45x0d
         6VYrU+9OCD8g6DAw6IN+U7VKVKng0/0lf+R8p1WGq4Ai78KGKeZXMICxCDLjRBmUE8mM
         F6p5xA2h4+ngNT61LlLJtsNUKHvoyypaVu4Pu5dfqfu/muMKUsQ4HUG7H0lGjeN0Rn0v
         bonQouTRhEnYtVHmyHmzR4yDK6RystK/QfOdvb9l1SD8pAIJRywOweT+uprDHWaybZQn
         6UAQ==
X-Forwarded-Encrypted: i=1; AL+hErHNX2U7kLQrgR4X/vWgyCRXoMf7tXt7Z9vU497vg8V96RgtOv82sD/qEquAD8goMTA2JLoNsdQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yr0qsrSQfwjv3OAXpy/Fa2ikhD+4+pMtSFk+jrlMabPGG0YiA
	3Uz5EgGHUlUTLyiCPoA9j+lWf4C4GAdETGElzcL93tIXghFyzfnoK7KqLA6LF0S06MCDilyTgwL
	CIuLVsFXPgW/Y2tAuP0lpDOPuJ53nQrlOCnP+qGEgqcQaJdr/MxZ/wb8UAzY=
X-Gm-Gg: AZFdTZfPvhs4haaIHWBB2EXcxpM4xXZHcSgR5WkvSiPAYwGexlsEyzsJgydjyG7MJGD
	jBIshqmgajTXzY7m60/0lZVXrOkITfcMkoIagms+PUJnN9NhHaD94fmeL656sqacYopv8ewoRe9
	CigndHO7q7NyQBj49AOatv2PfEi2xtVZl0cmH6kYP84tvnN1RnT5PhJilimOQBW74Y+4dv8CpHJ
	EOSeFpQbeBY6XQeR44hOiPwYT7XSwErWTV9wPRu7ColZKQQ3ugCtU0N7488mBEiYXV1LRRpsNZo
	QH1b3myJeYBdl7kQNR176e5BNkz339a+WAbac76E+ynY8FF/g+iyfI+2x7DEPXz3rzp3dO/bXZ0
	/h9F+Vir9ZxcpitCwygxEIXthwQdaKjHjBep7c4zCV4f9KNYnLkUERuvtq51rk+VZVlBCWQSVuw
	JRQ3xiQLAbmmGlme9eQZi4yKUCVre6hCrpNwu9LE2yeuWt1pbINBpCoYRuxjxYAQ==
X-Received: by 2002:a05:620a:4503:b0:93f:2eaf:64cd with SMTP id af79cd13be357-94a82e06d1emr1330042385a.50.1796635237504;
        Mon, 07 Dec 2026 01:20:37 -0800 (PST)
X-Received: by 2002:a05:620a:4503:b0:93f:2eaf:64cd with SMTP id af79cd13be357-94a82e06d1emr1330039085a.50.1796635237018;
        Mon, 07 Dec 2026 01:20:37 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm414718865e9.15.2026.12.07.01.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:20:36 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        "Maxin B. John" <maxin.john@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] gpiolib: fix kfree() of an error pointer in for_each_hwgpio_in_range()
Date: Mon,  7 Dec 2026 10:20:34 +0100
Message-ID: <179663520849.10240.7190331176264017051.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206192201.389134-1-maxin.john@gmail.com>
References: <20261206192201.389134-1-maxin.john@gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX/QF0n77EF13k
 r221842gd+BuEfqUtWS9Ga7xQlt597F35KSF9KhTYv44m8y6mUaMEzJJvSMkoj8QarA0MRR0iB+
 p4OFm0Pjk/bLGspoUfYD508aWE+cSXVYCasajg208kLmvZaKLLBMN3aoxmgyI8nmwmUEzO9X+ez
 CLc0Hpvuir+JpyjBv2PcDiknQ3dhSW6cUizDOfRdsBXHzEdFxsPwvyYCXNMsWkbIjddl2NROtEE
 VLMZQoGCgihVbsfZx/At7e7/qPveYIXyeNzb8e7wQMsIags8G40Zk0/VGntDGowmrOP3Vw8Q+B2
 DBPXk3NxoXgCYyeSpx7KGrfa1QRMTLN0VH1xuecJuMlLF6htwrsNA7y2idASWLCk2syzi8g0Q0Y
 nNQk0R6hlSMAzulZym86bAVS3OqpvfkC5qW5vrcEiL1+duowSXA6lEZ4huTKWd+SqNpgWhhd64W
 HtQPg1TQM7ldBe1fbYQ==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b167a67 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=dYhnL3_TdsOY0o5dF1oA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX6R+kYvR2v7Xu
 M+cSSMoOtm1a/iOrjgsjjBYW99ceTS+E58FGTezOjYUkC5rTYBJuf5A+bQBOhw2bnNxatlqWRaq
 ns519X4QUm5SqOHty/q2gNEmn8OrMXM=
X-Proofpoint-ORIG-GUID: 4mzmfM-_2RrNoo2VbObEYP8EVu7i62At
X-Proofpoint-GUID: 4mzmfM-_2RrNoo2VbObEYP8EVu7i62At
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070026


On Sun, 06 Dec 2026 21:22:01 +0200, Maxin B. John wrote:
> gpiochip_dup_line_label() returns ERR_PTR(-ENOMEM) when kstrdup() fails
> to allocate memory for a line label.
> 
> In for_each_hwgpio_in_range(), the loop increment unconditionally passes
> _label to kfree(). When an allocation fails, _label holds an error
> pointer, resulting in a crash as the iterator advances. Because
> for_each_hwgpio() and for_each_requested_gpio*() are both implemented on
> top of this helper, callers of both macro families are affected.
> 
> [...]

Applied, thanks!

[1/1] gpiolib: fix kfree() of an error pointer in for_each_hwgpio_in_range()
      https://git.kernel.org/brgl/c/a507e6f0eccd40263a05b2f64f885050836c81d6

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

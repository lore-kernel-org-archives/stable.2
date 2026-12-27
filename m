Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798340864;
	b=YOGwJ78WonnrtkKhKwWuCSb5FcmNiraezpQMcNYDUYCGscgc2KWwm6tMDb8D7/CB59FY
	 AX+Y/PJ6/IHXCTjXk7TMjWPc8/JufUyYqwjX8lHD+r/w6XEFCcX1a8pUSN1CNb9E2mSj4
	 Oan2En9otY6ycQ3nQWpUsNy2O7s0VcPcMRqzQhseP12dRLuBwMnVVuGMCFBckCQHC1coL
	 NFF4LXHmOIFAmMpN+5aqaFh7qAgG3WaYtD2/w27V5x00tTLcV1i6Z7Z3RZKviEIc/54NX
	 NnayJVMwbL25iohsepCjAROG8WENr5+PvZHWdyjVb5Sr56qO1T0UIefCHpAOJ+ZXkyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798340864;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=k/RHAfdkkQeklOxtjnpqPQM+LZYScpyGekN854CYYAI=;
	b=GwFeUvqZR1dJYfIIfiT1twNYsOt0DGH9v8WYs7ZKL22nRjpAgkoDXvoS8JNK4A0YNqNe
	 NBxOre4AeUoRjon1BrAHr5zdf1YsZbzYbnC8oT1nwM5bEfNEk1n4lCWGD3Qscqmn/VKRf
	 LgKtsWGGwX+r9371l9B7VwSug/umK1dWIIdDWGgEWsQJ6RZuj9sGcAntNYgLrPKG6uWkf
	 7WDo7Yp3Ax99ZXf5r09VuQS3wKBUd7xXJmOUhnBdOhs3FPt5lYA/ZBOOUU+2Qm8jgDIjL
	 5+BXPdgOhkl6jmXKpoNB3dmYj4D3JjxoGB5L9N0Hi0o57uu/Ff9hTexi2EQzzeKjP8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MieidRMW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Edq6z/3c";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E18C606A31A
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 03:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E18C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MieidRMW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Edq6z/3c
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR0kLig3873441
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 03:07:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:message-id:mime-version:subject:to; s=
	qcppdkim1; bh=k/RHAfdkkQeklOxtjnpqPQM+LZYScpyGekN854CYYAI=; b=Mi
	eidRMWnWatzpWRj0qMlZTmsLsn6Shpt0riz/bQCTnH8bd11WU64BTWHDY3M3HXPv
	hIVGTfPJw0ATfna1Jorl5TbQwb5E0txQBz/ts+yUpa5uw7QUG3korje6S4H3jrAf
	RwUejG+Rbet2um8cNoftlpvgGfc+eGDBKCHtO3GRkTTCzsYC2MCgmLnGamhNvO/q
	QqwFkKV+D5OKN7RSO8xedDp8WjJAm6MVASw1NW0jK468u5AK29fpAZFnCFEFSFLl
	UJqGXwYy1yt6+dadI4UDLCx3DlZ4AC+Dl6KuNdTjfrthOg92CCYWmL4wx9BU3kWI
	yCgOoIiExlDwctMH3cjQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k69uu5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 03:07:42 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95452706a02so490985285a.2
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 19:07:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798340861; x=1798945661; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k/RHAfdkkQeklOxtjnpqPQM+LZYScpyGekN854CYYAI=;
        b=Edq6z/3cVyMZLaDNKn8O4DQcoaKQHdellwFLAvj7s7cKDS7BuT5Q+BJHMxfWjCqB0L
         enXm3xqbII+l/w+DO74PkD616vC2NK/qXD2+Jklxm1W/VOi5JTJVN78P1wvNFV3/T1hB
         YEGnXK2Wxhc5jF+0yKPm/FhfPjebth1aMKRDX37AJyINMHcgqTMSf+qQHZtv3zpu4N8B
         1n72LcCnlaoZmte0+q7LgxM9QeqHOoo3K8PEGnAKBTsruNJyycs99OQuObfqH0lQzFOt
         s5feK070AQRNn6lpQcFryRcbSTJuvV0tJM4XF8OQbgFxwxYGXOGdBItCNUyoynghmB3n
         hNAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798340861; x=1798945661;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/RHAfdkkQeklOxtjnpqPQM+LZYScpyGekN854CYYAI=;
        b=XBJn+2a7P02lhj3KLyzyvlYzbTCjwPR+0nIb9uu8JGWY0ZhyO22kSEPHbxopeXKcQ8
         9yXnIBvXl6g636sicMdNzN0HemBQCzne3PFZ+Bf4l6cXSlxV+PBZfWm1aS7qzjuaZOkR
         r4ZozblUmv88ePwup+1QQlM5jH0xG9HnzK2kOihS7GXj1O/mtNXxI2Dxob25CHQQPyY6
         ze7y1Nvb8hl7HAFeT0csnN0mWW2qLraaVM5AHxVisCca1cCftYliV+JE1edJ6n8+kgr5
         dRQRWqjt+xNwgnz+5TTBrDUgUwsH0hnSWHrVqEJFmNp8LJGvoUjgnI3Wjj39Yaqnuvgf
         Sv1w==
X-Gm-Message-State: AB4q+uFrnfPsKbwa85XoNlGe6VyfJ0rmiyYXdgt8gqURiwVd5HAIVyKD
	p1HoIec0NQiVbqZj2c+oAPP+hhSOqf/ipVZjrRWtVnFQFzovbPIc9WQq4gATanFcNoZet3cGAMy
	NEHUE71SW/h4dUaiC7tgdEqKfg6vIyUkircnRpBFRTUPO58QtHwhNzjAFw2f7VvPLkndPEg==
X-Gm-Gg: AZFdTZcAC2LJ+37KGwCDUSXUD6u0AZWTSmfhgSX6q4d49yCSxtk7dVoDK17+Iki5TEK
	bGBjjwSL8PsWNybQKiPJn1MTAelmoqbaCsA6L59dH8u5VwMNpFZpdubUZvla18TuXoWhggFIxf4
	xYjn53938jAB0mFKrQ5E5UnlDWX7N0SPWtfkGlDGHPzSjqbVtP6rAskw90y7p19fYXx4R+wtjgD
	qythKqFXI4oT1cO6jKikI0vpB95oDQmIDPMmaO5jbd+EGjfRom9fWdIdMM5Als3DyvST30fvGUW
	uigpkx/UTHLdBojZ/d67FfScuMZ+We/3SLeD48ajtdS9L4ooCdz0Vy8aOZDq5FCBRueDkzFNqP4
	/7MoVeFZUUMfOc//ajwOAlIkRfhtm5Brm3Pg79WorrVkHWT32Xzk2qHBnkAGkF+9i21Ucl+KVI/
	veen4/Sn99aEwvUK/P+x/NAbXzcFJGRY/s3/BZ8z+rfdRJERraSujTTzBQAXami03wcgl9cVER
X-Received: by 2002:a05:620a:469f:b0:949:6f9a:c049 with SMTP id af79cd13be357-9562c5d1905mr3146781685a.32.1798340861380;
        Sat, 26 Dec 2026 19:07:41 -0800 (PST)
X-Received: by 2002:a05:620a:469f:b0:949:6f9a:c049 with SMTP id af79cd13be357-9562c5d1905mr3146778885a.32.1798340860946;
        Sat, 26 Dec 2026 19:07:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d6ba7sm4425728e87.3.2026.12.26.19.07.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:07:39 -0800 (PST)
Date: Sun, 27 Dec 2026 05:07:34 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: stable@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Request: Inforce IFC6560 ADV7535 interrupt fixes for 7.4.y and 7.3.y
Message-ID: <wurz3mum7v7e74ps5idr57owcbmvso4y24dflpnrroglqerfpy@6pb6db44om6x>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Proofpoint-ORIG-GUID: a8xGZyzW13zT1xoIHfJezZLkXP2W2vtH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAxMSBTYWx0ZWRfX+z1/cX5pn7UJ
 WwnU+WBmI637y2GMVuPU9EiDBjgC8GsezpgFkrrVZCYHiwtHX+tePLeP1iqH4BKHIX09ER2VFOF
 TJAtaR7AjExSxD4IsQ/f5VlQuz/+/8Q=
X-Proofpoint-GUID: a8xGZyzW13zT1xoIHfJezZLkXP2W2vtH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAxMSBTYWx0ZWRfX1E7k/QZT38sG
 LgcAmYBgw9poYenZCQjYGFsDSZLEtlrwmxZq+tdE3pihzqBkJG0/0QiWGChKcSfxGCokrnozkhi
 4ADps9bgNm8OXocjBJF9XIuze4mGXlucHKuX0s7QiWjlBpGaXT3RQYPWyOCAGua7KD8gQsPgMN8
 Py65l2Kxzg0AIDYFneCZ9OnFd+fdqyFnL+rSRlSfXOS9kRU1RK88dMxhYl2rgRnVBbWmqq/Hiu9
 +ymeZC4WxTL730VRHH7iFXdw90Zi5k+C39ADSM9LBRNAon3xhyDD7Cj/TeJY94dpMCN4jZv9s2n
 ZDEEQ6ERG5vIRhiNwvndnWSC3xnqQOqhW1JMnqGj8a+ir8zaNW++GzvZGSui1e7pqPssCjcXE7v
 qulHA+SZ9+LeYJj54T/Jk3fBvNygeWAjQ+bpkU4LE/19NVt7LB9brmZ0y2f0xLZjNkcb2fxi+YX
 iEOR8cCqagXszcu0DWA==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b3080fe cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=QaT_UA7f3qNs5YvuDo0A:9
 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612270011

Hello,

Please consider the following two upstream commits for 7.4.y and 7.3.y:

  ce13924a93f2 ("arm64: dts: qcom: sda660-inforce-ifc6560: fix ADV7535 interrupt parent")
  05329d94fcd4 ("arm64: dts: qcom: sda660-inforce-ifc6560: fix ADV7535 interrupt pin")

Since the board was added, the DT has pointed the ADV7535 interrupt at
GPIO11 of PM660L instead of PM660. Since v7.0, where 263447532463
("pinctrl: qcom: spmi-gpio: implement .get_direction()") made the
kernel see that this pin is an output, the bridge fails to request its
interrupt and doesn't probe, so the board has no display. The first
commit points the interrupt at the right PMIC, the second one
configures that pad, instead of relying on the state the bootloader
left it in.

Both apply cleanly to 7.4.y and 7.3.y.

-- 
With best wishes
Dmitry

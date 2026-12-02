Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228573;
	b=nZDmoGVwRHbSonUv5LVmoiOkluFrcTsVhKBXsANvyAXS/Cd7moYQEp60bg7TBEXHXEJ2
	 yZ8fIHauB32sNf05FMqUB3U7KJG6daJH4lOFlqJhk7Lm6NL2wVEai6oYaiLZXFie6w0q7
	 BW0bZdENY67/vJ79ec46TL649vNyumicdgMW3BZ6fDcYt5l9Yf8kNDHelmlUaeJTlZH6D
	 VxJNPPqgnlmBh4Xn7DdQes5AZADaa/jdsHdA4YAoxHKTgGqJ2Y0bra2I+BndB+RjGRXtZ
	 0ykjorr1IB/43RL8kh3J6LNx8J/iTMEj3JCPimn5hrAiW4MmNtnzWiZ3WwB7PrYaSsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228573;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7GJoBzQi3CJN78dAYBeJxlqQlOHGM+thXZwJOKA64rc=;
	b=Z3Eqw21Zrq7XGYKbmEKLt3uUnH4U/kVtgCZ8NqU3F8P4pCWAFXw4e5e0520B9oYm+7po
	 P1S0ymuM9vk3h+qwXyKW80mS+l88TCjoYhSb9LXbklHRctw5UPGl1Ewc4nA8lZ7tr2SsD
	 sofF833YaoMtjO9Dkd0K8TMUWRbNxn/jD6efybY+QAsazQkQIUlybz0ZDt5VQA6M17gqS
	 b64wi0BmKuVwwKbozAk2Y1tX76K/U1CIT1kQup6p8TDpP0ZVnppd/OlbWyknGRV8OTPTQ
	 fNdqRp137umFslDvAsG4q2rI8xnGMyddG3/ubiiUksLNFkHbAoOFKwYWgpeqwWzWQtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XTpNpQCN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="P/Dnyoh4";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50AC5606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 16:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50AC5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XTpNpQCN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P/Dnyoh4
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQJGJ1304911
	for <stable@vger.kernel.org>; Wed, 2 Dec 2026 16:22:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7GJoBzQi3CJN78dAYBeJxlqQlOHGM+thXZwJOKA64rc=; b=XTpNpQCNNpRKShGj
	ZTrOzhE71KWd03i6BbIpD/EWAkwKZAib3ZQTGgitcsjlXwGBy8IKufPPvpIiFzir
	aDf1ync/nZ1pFo6Co4oVmUelelx5FM/tlO7C2RBLKjGpsrK+8BFLsEdQwYTf+Sav
	QsMEvH4Rr9cBRcrr56S/knDlMCeBqHHAFyWQs7qrNEODz+jPcWyAF7zT7HoVgJ/3
	W0A8O0hJ3Ub9MdNbDyvBrhq4DemRAQNiSV2WMOhUgEsSSWFjLepLdjGCwX1Sm/t3
	Fgqd0QU2KvL2bmUGIx5aqp6So/kZjxkd/FKoLT60gZWhRnp0WmgYY3OncZ5ijTjG
	alqizA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj4319us-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 02 Dec 2026 16:22:51 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5eaab6f56c7so817327e0c.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 08:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796228570; x=1796833370; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7GJoBzQi3CJN78dAYBeJxlqQlOHGM+thXZwJOKA64rc=;
        b=P/Dnyoh4SFqElC9oUL/c3T9lkeuL5lug9/WQ80ftdEgQXcPS7hu2mprtxOhZplUudH
         JphnXBp+GznJT4LLN+YQlAYXHbHzqdmYrfDgEjCfb20tWMe1Tco3DFNd5WyZg42qn8pn
         M+nF4CMRKXOZx2Hs9Cw0hRD1N2zjuN1QGDT8jwLL+dS43WwQ2RsB/bx1CNb0/bY97ihD
         Gyy9xHLcIJPvMaNQrvDLeij0jBdi4N+ff+FgYT3tAGYlMnoaknHBg7jyosBP1U5Z+0xT
         GDxjukZzTqgo2eBxm/wsyl//a3DWejAVzCn9Fh3oUblHxhK3VnK10qpHx2XH6R8cJXp/
         oUCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228570; x=1796833370;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7GJoBzQi3CJN78dAYBeJxlqQlOHGM+thXZwJOKA64rc=;
        b=1TsqP9w/MmHYFQVF6f5Pwkk4J9nNe+7PvkLrFQOjsPKCkaqSpOzPiBbh+oDfKfzHQl
         nLAVIjsOjnnPD6VxLB5LmawuGIGNMcBHXqiqkBV+ZDYU3MDAtajeIQQ4WabFaJ4nCPHJ
         dCBn7ajVZutFUJ3kuQ5ionAn2ZdTkYAdKivNj0tdzfqyI5LsHGvZKHFat5+mW1WmcExa
         bb4UaSN9fNIZSUt7TtahEVIBtkdNCcLPX32Dz6n8hJJpUjghzoG3LuNqIgkJrpEAFa1g
         KQM0Qzxgmy0HVPu/a4GMClxdCnySiN2UUlKcYOU/gVySpj0E/eD5fQX5VZi5mWxl+/ad
         mO6g==
X-Forwarded-Encrypted: i=1; AL+hErFUSoRr0JjUtPa+eSzpZQAKC9G7Xs687dk+DtJcrFamZotffPn0rVas4waUApkbY+e3fgVIDn8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dOxjdiC9dEmWiaRcBy0VB2tbsG6bfph8JbaLA1hcrvgFvsG1s
	Z+AjBUs/reAxNgnuZo3x5CoU1LaNgZF7tn336zaVgQAZqNRAhbM/KLoiPRY2LHT8OCV1q7WZMw8
	tYFtIJeArOyLdFFaqBNORwwVLKkjoRJijKKgprMCRLPXN7/hGDy1l+/lrZIc=
X-Gm-Gg: AZFdTZe2iZanhEVvXPkT1lNKRyXjAuf79wK1oliczxTj2vJfIn8SiYOqhCAz96Uocji
	JloD5FWG/znme0Dv1Bv0myhrouCOKbhQVOahexJ2oCwOmdIw3c1bYkCn1XTMgcUFas34C4IGaCQ
	EBG/uOUBzr4gvMukHzvU8sFX6pJbv55B5oV0WpDK8JosT12Kj4/scezfUVN6naXQBfVcGr1pnku
	6Poxb2AwUXQ4FNwrl3oHsSa4JyWeCrNRCfZ2hPQKS5q+jL7uHtZG1Ua63YbMw4MIDKNLckiTQnw
	iMC91FCv0T+Pb7RH9l9MJnPlPc9HZBwf+VWrvUAXn4bIY/uiDaoFrlhS++6Kj9E1VXY3ZGJX5SL
	jRz2GfR7w/W9BvVKc2CwX1nUcKi5C1xmFrR+Maty5bpWIN3hL8ePZ/N5xXJFg3O7EHv7jzA==
X-Received: by 2002:a05:6122:4a01:10b0:5ef:d97b:2867 with SMTP id 71dfb90a1353d-5efd97b3b39mr15992668e0c.0.1796228570563;
        Wed, 02 Dec 2026 08:22:50 -0800 (PST)
X-Received: by 2002:a05:6122:4a01:10b0:5ef:d97b:2867 with SMTP id 71dfb90a1353d-5efd97b3b39mr15992628e0c.0.1796228570047;
        Wed, 02 Dec 2026 08:22:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37109c58sm16106660a12.33.2026.12.02.08.22.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:22:48 -0800 (PST)
Message-ID: <0e5d12e2-2c96-4684-b876-2b12ef33f292@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:22:46 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: msm8937: Fix CPU4 thermal trip
 point type
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Dang Huynh <danct12@riseup.net>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Cc: Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261106173719.276668-3-krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106173719.276668-3-krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfX7lpxXxKm5cNF
 74nAw27JFJCI/cz1UEER9wjcYVXvE9k/+LHGEbCJUOyuDxGJ1dMm9vu/ijabCQEusHxDkPAsAGV
 8un8DDbEJJa2uiaD8cA/iy5VvmYxTxNchSHOktjuTOzaEQoKnxjXQ3CaDwVIliKUuQXf0G+tkjl
 sdQ/tPk09spn6ngxGLa8DPGiz6rNtZhne5usMmC2XXxstfRa+FB5dZKaQR2zP+ehiC53wU5CzzE
 Etpr5BRBfqJ0U1sGT9hwefelKCtef43//UOzHSZf4mA3Nr4TRYZclpAZVzjilaWlFc1N8iKKfZi
 rfmt0dswcaVaKlrNnIhpw7qMyNLVgE020v0Hn5awAjRzQSQXSn0sKQruJ/pXITLuog+SqUea5qq
 t3ACMR24e/28vvMeFKKMzsIqb9zrKUI9XBS9QuHZZvZXd3VFKlj2VM8R/OY2G7lQOV28YkWuUNh
 W5Vp0RbG1wYFmcskO1w==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b1045db cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=a6sXKgqrZAVWfV7ot34A:9
 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfX3ChmCGExcUzr
 ictPjr2toNHaXuh1b0dlIl3WyDSwUUKCxru7XkVTbsVtNU0FsTwERXEuB+4Gq+/zXPMetAvt+aO
 tppYpOLnHWNo0i3TuuJ2Slv4ls0lM1Y=
X-Proofpoint-GUID: m0smJ-zZhJzQoFlHtno_2SNDVBlHKi9P
X-Proofpoint-ORIG-GUID: m0smJ-zZhJzQoFlHtno_2SNDVBlHKi9P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020065

On 11/6/26 6:37 PM, Krzysztof Kozlowski wrote:
> CPU4 thermal zone, unlike the rest CPU5-7, has reversed types for
> 75 and 85 *C trips: the "passive", not "hot" should be used for alert
> triggering cooling device.  Wrong types could cause missing thermal
> throttling of CPU4.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-3ae74c01-648b-445f-9a65-114b2d3b2ac6
> Fixes: a829f6f2e8a7 ("arm64: dts: qcom: Add initial support for MSM8937")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

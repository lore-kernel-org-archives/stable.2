Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342026;
	b=c3X5aAvaU6VFb5DfUQHy7aUWhhrKC0Pu5w36Z+jOjw+pM5+FunUCZpGsJp1dnmf7WAMw
	 UUm4NLL/XFCQlUasrMdYTlj6li0LmQeKtQWHtipRjyYLF4SxLcLMxIS9EF2g0Jx8PS8p/
	 v0yOLBKOuZ+S55Rx9oXQ/NU8uCfcTGzNFlHxB8DYIHhe7ECUYociCbx4SIK67hym931j2
	 0ouEhOXcdSySuV3E6KX0TODADkuMfEWrV/vtrPqkafBKIs2mzFcK4296cAvIY/5HM7czd
	 kWKSUyihE1PlycLfxuB/mYIlG0qBOV5whfZvS9atXmntDRbe/vq+uPsTrfY5cX7tN6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342026;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pJtMvApwEZBN9BLitooi3DbAee4xcrFJxhOLRmt5gYw=;
	b=akFXbL5h9EXXHgaM4kLLq8OcLerxjUQBKxm7luvB3lygEWh3tZt9uXUIrVmVzwGG6IdP
	 Cjfne9FxCJVMNqBn2/xVzYcFFEE3DNiTI2L21fbuSzjyXXWzGt8Jmn3JIDKzXt7tvYkr7
	 Q9CEE5C3l6C2GG5+zRZo3Rv87N0ThInfne23eNC2zLGLXenyIYbzc6UvKG2yqARYjIScQ
	 Qo57GLpVY689+MvrWV81htnFjZKcPjEvxbU7CW24tEX/T43xdfBNwkHS6tfQq+CQdvHXG
	 0uUFWVslkqWyxVmK/ZlWqDF3aiX5tOwkRDNg0cuDwGejrzKAvDp0TdokHr/tfe2Atmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fbey6cCL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i4wHosbZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BF1606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:40:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78BF1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fbey6cCL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i4wHosbZ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1RAP351298
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:40:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pJtMvApwEZBN9BLitooi3DbAee4xcrFJxhOLRmt5gYw=; b=Fbey6cCLgay/9M8w
	P2coFU2qrv7e0QegjTT7pxlheqZ6cVZ2A6lpYtomaRLyoAXtOputawplSVHkBiax
	106jNqaftvJgIv2xmY1KOtTlE0l83lEKdukXP/lN0sdV9uIKPGp+AOGKPy+X8Ya2
	pKJPAxeshd/Jn5ziiVzgfe22rUVCZazT7cwsaMkK5HsNXv7peNpvabVvHQEOOaK7
	xtlzBGvu7vm7b2ZFKhtAczeQvY0SRv3M+zkNKhSSy8CtiHcJhfJ9tF+VwyL9zcoq
	oQfEr27GCSZhWTZEGVSr4f1Y1Nxo5wGV8n45DRqI1U9stQIkTAJdBS/35xsp7oD1
	YhPSCw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gumj3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:40:25 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536540909e5so1587101cf.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 05:40:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797342025; x=1797946825; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pJtMvApwEZBN9BLitooi3DbAee4xcrFJxhOLRmt5gYw=;
        b=i4wHosbZgwdkjtHQdHLSQNn/gAQSpoxrzl3TbCLHETWh94sUNUOs+EkDAi/XganNlh
         hbclVXzDYs/FzFNpTSK33Y2lNwxXLGeT/EaZCH19ZlkL1gYk3ijStd56gnCWXxDLlZvg
         QvmmSqZQqqcUSVs7HKhjZIm9IGGr2ujzEIU0EJI5Kw2Nir6Lj+oyOQZAxR9Tc2a6lh1s
         ZYDGVNlZ0RdR4h+zBGx8GMRGVA2BqRKCsbVBspuVx49I+LKTLliQRi2+JMf7J8mMpUsr
         lAB5BQWH/zQIoijPbsyQj6BNykQd3320CabtyxGKu/PxwdqC435vQ+S0SaIHsdr8MMPj
         UThA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342025; x=1797946825;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJtMvApwEZBN9BLitooi3DbAee4xcrFJxhOLRmt5gYw=;
        b=Q7dNcTdvWzpjfU6tLGis/1Npttf5E9tB8jm4xhaJvzlSvBWURkXNFh18GEj2a4oI4n
         lQkCWOpSnfalnnCjQM4A2+T3MfaYjBhiI5VOmNfzt1PU/0pB4LULLS06VQ5WqizIC6km
         +KqPmAiZGE/90P9aF/bMSjHSHO662YBunvdAB5DtlSkeMFn37tzW6trcuoQPAQHHrUK2
         APwOAjMJtwGOazZqz1pTcchbqkWkHmXdZ1LdFcyEyxgzb/ryaHF9xBAer6Ae8Iuj/oti
         a3ifIAPTmbghPjyvvc7nXN8rQVjza805dUKXN4gqAPX4m62p1yxEG6Rv+ubGc/bFj3QY
         VEKA==
X-Forwarded-Encrypted: i=1; AL+hErHzj5r5lb0o7CHgPaHw8ZRkh9zo/qXnVIYtsVGe4J+qoOkXS4Bi4NGvnKzuRm5RXhaFkr2WVjY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPAcMbAWYYoJ+vwt8IpGzGhBys6Ifq6qKV+bN90fvJhJoNkQqX
	3yMnFAtJSUOcvxmT9Zk/K73K22y0+iLlX+zOGO87KaAxR85wXxjNk37zl4KFeNCr4LqK/T91qkA
	pHN3A/UKkLqyOOZIztkIIanCPqNXbgj9bUn02/zlg0q8ivm6X5aiqlEK/E7w=
X-Gm-Gg: AZFdTZfEYHbl9EqP1QYbEDutk38ihtfTmAk+n8rkYBPWLSMBpe3zHEkYo5/hyovbSaD
	KqQIO+u0bb8C0tb07FGrWQ7nB37tjXPvvWMqfVN4gltP9fYQr2fiwh/aTgpOMPqXLhDgOBXuaeP
	wVKhCtyWkp2TktDDm6xNuyAHKN7b2eNZ8Xpwhg7IRaELKqn9r36Z/mJenfHX7JB4v2h6rY1rlWg
	0T77HCEv2m39PyvfxbyvnO84vfePoNhEnHUB4nL7xVNzh9wTkjaiNlY1cPiEMYzcqBlPK0oxgnd
	lUa4CUs9+oboRRAz+SldpHXVXyvxT/zIS6YMFpRKC6TzuVaTdrdya68qiloovVVTiTmRdStEkRU
	piJszB84Z0SBxnlCys+ix4pLqMLU6LNIZR6WNVZWh+3Rxu2ZVBQ48jnR3nyk96oLvVKuBatA=
X-Received: by 2002:ac8:45d7:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5602fa29c80mr42429981cf.0.1797342024683;
        Tue, 15 Dec 2026 05:40:24 -0800 (PST)
X-Received: by 2002:ac8:45d7:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5602fa29c80mr42429421cf.0.1797342024120;
        Tue, 15 Dec 2026 05:40:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f85d0sm61842266b.25.2026.12.15.05.40.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:40:23 -0800 (PST)
Message-ID: <311c2706-3e59-46cf-9e98-66bc26cef3eb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:40:21 +0100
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
Subject: Re: [PATCH] pmdomain: qcom: rpmhpd: Don't clamp nsp before sync_state
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, Oleg Keri <okerixx@gmail.com>,
        =?UTF-8?Q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261213143151.99447-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213143151.99447-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX54ziuaw2EOjo
 faS3bcqwjwhvcC4oLs2REoO9P1zgZZRihASXj29stuOtWuIaYuZO1TNA5f/+OYDFAf31Mi4AZxz
 OJXzWGmEyALMHVtvoKDVe8GYlFMv1EY=
X-Proofpoint-ORIG-GUID: iDOFdgoSBtEKfnOfhWmOqBDZ5IESfm-8
X-Proofpoint-GUID: iDOFdgoSBtEKfnOfhWmOqBDZ5IESfm-8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX3GGK6PVfqyYb
 4HTLgwhPCaaskyO0hp2CUx/AGRGZGkovcMaUCuYHM5T0ikqeub21IcZTQ+Zg4EPRQmhXb+R1IqO
 iKbXxnHsQC1FlWkj2FMoRDCSOsT589yodOfQyFndtFUsYc4FFbSJHjqa1ERNRQdyVg6Np+SilhW
 IjQ/sMrxIdUX0L6VEmHW+gSoAuy+Zq6hEG7uJI2TEt9JQQVTeNAoiksoUQ2A1TA9ZgdGh9k6LGs
 2Xlp/uRQs4kdZAi3PKJphei9WUmouX5w7LhxXMVWZm2qQWpqA+bbHX5YlkqmSoepSDjRZPR6Rp1
 M8W8R/KiFOfPzK6jyyEwl+lBsKQ0YqfoY/ge6RALv5Jx8nR+FpRXAdlW0F8hYl1NVKb2Wqs4o8d
 m7l6H9rPnko7UObUUPLWdP10P4sKRza4or0eQ1sf5sgYAdS72qCMmfnzZJP6O+NwS/zw+8pEm2+
 RebJZAn9VPkvyRbMJyA==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b214349 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=z8aoAG0Qn0cvlr5a_1AA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150054

On 12/13/26 3:31 PM, Shawn Guo wrote:
> Until rpmhpd's sync_state every vote is clamped to the highest corner,
> for both the active and the sleep set, so that hardware the bootloader
> left running keeps the rail level it needs until its driver takes over.
> Nothing the bootloader leaves behind runs on the NSP rail. 

I hope this stays true :)

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832850;
	b=pX0bOB7JMS7slqWSojCDq/6fS7s1h6Ug4jh5ZWzZa176tAIMdriIQ46f2p0DBMEGQueR
	 JjWxf7Xs9tfS+vzA30p+VrstVI3i0vEFBLySa6u5wnHCfO9hEbBqHRdVKsYWhpRbbGsMW
	 h6wTUtP3VTZyxbFoTb1xdqzs1BwcSFvhEEOno37l4PwymNqROORWWQEloNBBCyDASXiYz
	 3qlplhVKROksb1dWahushWii0Xu3VXRSo4AZP/Odw21vyDXtC+GNcquMkXPDdpBhLp3bw
	 Hf2PUiWiRQDGIVU9/hE6JGkzZfzgSUO5nVE/nnwozNT3S5mbek4F2biW43SXyugZ7uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832850;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8i+ACNdCQ5CWmPiQZzw0+lsHhWUF/w/jt8P42bYFKCo=;
	b=B8/3PTEfn20KZ+oJN+dp1cUCIRZ/XPS0kKMpLjNO1dgvy8GJxlWnHzMFy/02Iw7VGqT3
	 XMdk1H9eVXtezPzzeWVlGVOJWV1rxWro+FJ3McdYESt+266rcDkWyZO3zfotsxlBLEXL+
	 EJG5pfH3Ek6lTB3EloV+QnfGYvdAK0e8wf/2HF3j/FulMaVudRoNckRUtAeO2/MYK/7Fu
	 7iEmmF6ueQ12AJjtdOSh5r5xu0811ywBLovKw047p4VSBbCtM00e7h5mzBmFQ0eQlqAS1
	 AM5cho7spSJOH3eIRsbTN9A6KyY7fARM6WfT0w0K8uC0XmWKDbNqwdqkbrKlymotuJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VgUBZoXL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kudmdy5p;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D094606A338
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 16:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D094606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VgUBZoXL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kudmdy5p
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FsvAK725434
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 16:14:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8i+ACNdCQ5CWmPiQZzw0+lsHhWUF/w/jt8P42bYFKCo=; b=VgUBZoXLI7TRr+QD
	GSb1ubS6Kxg7ljsDSy97/TnNH4A9XOyzW7Ug+rr83XQLdVgqBXMTHg3vvkXZqKPF
	6WUOgCS5eLP1LoKxNF0DUiqmDLYNJRyskjQfSyNZKDe5Vekfz5ya3JV/Eh1YvjKr
	4xDuujSpZOI+fzmUDIpb2LfgfE2jmKETz8Lh1JnwjfLuxyL+FHA+dyVgdbmsKGTh
	6V1SrvVkuvYDjXrKT5QPJGDTsyJyi8nTmtYZmUpmdn4Q7BgOy07t4Fp2wSjHQO+8
	GFAMZL4RvdKi3EuYGJhaGmXfD9IWjNEJgAETNK8DXcjs1tooTbShr6wsZVEDLisI
	S+4VDw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5919a27-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 16:14:03 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94993a54a73so23480285a.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 08:14:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796832843; x=1797437643; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8i+ACNdCQ5CWmPiQZzw0+lsHhWUF/w/jt8P42bYFKCo=;
        b=Kudmdy5ptFMUx6DmKhBn4VeoVaLNX9iaogrslpIHV5w7j4859bQ7U66F/Y3QCmUy4v
         Goll9u9hCImVi5tDMgLJu6ZhAgC98riQBF4AKyO5P/u/fMReZxnSeHqi+GWbF3TOthUE
         2yqRqpK0PKk0pp0SJ1HEa65nIXCwelDFazYEJPy/F954WjRFH9zx5JIhuN7AqBNVQ1SH
         f0TWdObcFKR9SVOjaCLkvLyQzv4sAWxezGA6UK2UFzY9GwYDvlN1OJaaeVPQ4Yms52MX
         7SSgwPGVUmJd9WEWztM4bNdOu2ge+KB1qS81hnKl6ovmS7gcVkb3lRrc1DamQgmg4hNT
         pi+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832843; x=1797437643;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8i+ACNdCQ5CWmPiQZzw0+lsHhWUF/w/jt8P42bYFKCo=;
        b=INxnIWUAUigeGV0L8o1iYENHggONv7akgZHUtjjhSbflsYjtp3Syfdgvw8gQ5nPtBx
         ZCbcL7rFRA0Dx19/boLzB37fmbulggiuD6LTBCsaORJpR1EGsyn9+JX3AfUfu1B4myCi
         sZtZSZofQL36bo+WXaYGzoY2WjY/u3r2BbF7kW6J2RetohELgfsqFQYCNhM3KLxmIZIo
         cWtaj+NzkfpRYyZfz+x7UK21alrzY0ftHX+tXxjn3p8udtNtUV1mp7j33JLcv+ZTss7i
         hJqKo3qiE5npjLbNnnvG92vJFaFjxiBv/ZBPcuQ0VCzEhSiX8Uei8TsCMmXuw/GF2duQ
         6JBA==
X-Forwarded-Encrypted: i=1; AL+hErGePCnL/fJjQQdTq3lcDXJLh1T216rsdOke5ePFWXKeV+6Sw3M2XPKAblJLg/0IVSoUDZ7HTLo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RnqwPqKzD4bp9TVysPD5NA+g7+SaxlymzzyptJfoyeIIprCty
	ogRoG0I8B6TSNJLgYDYvv8DtFSKZIBm1Vj24TPisvqrIcER4yPDeifqwl8IKNJpChZksZDNWyws
	/D3XWWwNUqE5hFCe5IdrQ06cG1yTI2w66UO6n5zFtYWy5u4jAbLL5k+04Ev2BxOCvNUQ=
X-Gm-Gg: AZFdTZfi3CgvwPg/mqtbx6nxd3LGLt4dG3oB7q1GCOJ1vwqetdA/WTChMLxuIRLPM6l
	Ww4O6rOIom+2ThirajZbJmHtmK3p/67IBxEs3fe4kDYBFhrN3kxMdhl5X2+56TN9Vth7cwNOK4R
	G9RbFS7iNx9lw1QaQktSHy5C21HCf592FeHmEUxUaH1pkFcW5z/sAxwv0LHstprH4StrYjWpXFz
	wSJB/xMLpk5Lx4nnKS3CAhMV20FYc/JBCZFq21rkEPKhg4uDR+OL8J43stogDPmnwcZbqwIlfec
	s2aYuYMWa/x3ApHGlXEMyFol8n9QDo2RAPZ/4ZBQtM1uQXRedlZCBZBJ3cQQ0qNue65zu2YgVoS
	m/gdq26VWolN93kaO0pefZchgdvL6/EYdiBK4Y324SNWQ/GPl0+yijEBi3vzt5zb2KIhj/A==
X-Received: by 2002:a05:620a:a7c9:10b0:949:6e6a:e85c with SMTP id af79cd13be357-94ac9473482mr274103885a.4.1796832842598;
        Wed, 09 Dec 2026 08:14:02 -0800 (PST)
X-Received: by 2002:a05:620a:a7c9:10b0:949:6e6a:e85c with SMTP id af79cd13be357-94ac9473482mr274097285a.4.1796832841875;
        Wed, 09 Dec 2026 08:14:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e252c1sm893665a12.2.2026.12.09.08.13.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:14:00 -0800 (PST)
Message-ID: <b5def3bd-4028-4758-bce1-f619ff8fe922@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:13:58 +0100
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
Subject: Re: [PATCH 1/4] remoteproc: qcom: Fix bounds check in adsp_da_to_va()
To: Atul Akella <atul.akella@gmail.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
        quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-2-atul.akella@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106184312.100-2-atul.akella@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: -M3i_zcOKFcgrpZ7rzcDKZAaD-cKNdCL
X-Proofpoint-ORIG-GUID: -M3i_zcOKFcgrpZ7rzcDKZAaD-cKNdCL
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b197e4b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=E4ycadI1TCjYcBWHacUA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX9B7XFv7ZD0RW
 Q1PlE5OV1/Bgy9AhXoe+fAi49960Oni61viH2LAY+Sr/lmul8mVWeF9n/YLJpZOIUeH0259zchL
 Q6Kk3Po6C95/1FNJCA3MNbeAQI70WC4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX5dK42dKGHvL5
 ehXE/pv3/qts7GehTL0GBnG8GPfsYnOI4wUBhHwc0k7st0EA/bqbkG7xGAaTVnYbsJT37LUH1Al
 mnXRgmIGfue1Qs/dfvbt8aZdUGFj0PzrGlx1iE80qsR0ARmGgxNNlGzAWS5cuLQDFPs1zH/Sw4d
 PClaoWlSqG3OX5lw7tP32Zc1QD+jYNbhQfMxwX0GwGb3UCfbR7LJK3SoDcNOLJcDqj39JPSBncY
 bMlM2CEdAon4LPfFLr1v1yxlPzB3hSDDqlY/hipGSkuMjjm2ReB3bzQuoBzIHVyf81t7xuQXmPV
 bYZ50TDOTS9/2P178c/+lAHyt2YOY7uEzNkkRC7f+hdulGnDzfCJ9HeM5+j9DOWAuPRz8w2v+Ky
 TE1RHVEBTYV3js2WgcRvhNd0KRdDn6PIMNNcu82kryRDrZmbrgR5Uq6Gt8X9VpZBJISUQKtuSsf
 GHlpKlJtI/KwqkAOLGQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090060

On 11/6/26 7:43 PM, Atul Akella wrote:
> offset is calculated as da - adsp->mem_reloc and stored in a
> 32 bit signed int, while da and adsp->mem_reloc are both u64.
> For a sufficiently small da, the 64bit difference is truncated
> into the 32 bit int, bypassing the offset < 0 underflow check
> with a small positive value. Additionally, offset + len >
> adsp->mem_size can itself overflow when offset and len are both
> large, providing a second bypass.
> 
> da and len come from firmware's ELF program headers via
> rproc_da_to_va(), and the result is used by the ELF loader
> to write firmware segments, so a malformed firmware image can
> cause writes outside the carveout.
> 
> Rewrite the bounds check entirely in u64 arithmetic. Reject
> underflow before computing offset (da < adsp->mem_reloc).
> Replace the addition based overflow check with a
> subtraction based one (len > adsp->mem_size - offset) so no
> intermediate sum can wrap.
> 
> Fixes: dc160e449122 ("remoteproc: qcom: Introduce Non-PAS ADSP PIL driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Atul Akella <atul.akella@gmail.com>
> ---

https://lore.kernel.org/linux-arm-msm/20260921-b4-q6v5_address_truncation_fixes_upstream-v1-2-f19b4b947bba@oss.qualcomm.com/

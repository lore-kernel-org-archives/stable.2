Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138973;
	b=pIvQX5XeJk3bWNkS6i4v0D2fSMkgAVpWsqzvZ6gd61FqaSjpGj2JjJ83TchEaUUrVz+V
	 9iAMPh0YPSSHVQM46lLPHKVQ6qWKkMw5pebuz/p98NOXS8eITb5sseo7HBCx7vD+FGjxl
	 yuAQD2UFlTXRJFaa5IFE1qxaiz6HMGv3Qc2siykdbKCrs+GrCZrwIuFD+88HLrXXx/Bxb
	 MotgclfHWVw0iDrIYD7zzuz5Nt9l6AGmRhCoVB9Xw5Vbm+Nj6aqv/icFJUz0EqNTY4cHK
	 6ra5NuqAX1Rv0QPwGB8pu89Cx8f99jJ8FQKGKZx3CO2jlLEeBhURiED7IYIN+OamNDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138973;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b+k5IcstV32kygMq3H60loQimai1iGxbehHAisxXKKk=;
	b=htDC5IEwFET5vjRVnHmZz80q7/rATKW/BM2I2wSqqgz56r4EfCZysIMKZpbcq082K63u
	 AFPBYbTb9q7qJX42IIqChoOsU01nrfeM9+3l1SY2JzRFIW2WnPX4Suy64/XRu7wwHRrE9
	 s6DhRosRr/Q8dznSasOPw5FX0TAkP3iKSYRBrO4EaUSaG9k3YsEQZsLuJrK5gkeyM89q7
	 oTdBAHzx1gaq8vbN9sSN57Y0Nk09WEFb68KQtg/3fToY+JJtChGvpqydPy7GIVTu56tXx
	 r++/OmPXz3lPhuunogTlS8FGg6g3Y0A/NKe/SnPWQWsNUcKpKnqUcHIxI4ZafyIwQkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lciMmx8i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFWo2FNP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6599B606A32E
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 15:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6599B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lciMmx8i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFWo2FNP
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7Vnw283846
	for <stable@vger.kernel.org>; Tue, 1 Dec 2026 15:29:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b+k5IcstV32kygMq3H60loQimai1iGxbehHAisxXKKk=; b=lciMmx8iIe/lvSDu
	dmB1y+pelZ7FLb0epaO3ZBGsFyTeO2SghcuiqYXpZQ6D+H+YyQ/ozZX8w4y5yfaJ
	LGrr1NWPkL+3XtyIar/KpfKN4C/nEz+KDxSBVFXU1sD4H11s9NJjoOwaVabQ3vKb
	h8B+S650Elga1UrY+FvkINkRBjT4xIpnCTRJJTC+pir/VmKmVd8TcnIzbgirqDN7
	G1jwQzNMGZKZNgC+hSGWBJjmfYkTkzNdq3P8rPjE867cV+FpY07t2U5Ti8RcrI0w
	s/uKFXpomwKWvetels1uAJgtEYCYWOjssKFxCWWf5OkFP45DaxHvfNCXRUlolwbC
	dEn5MA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng1ssw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 01 Dec 2026 15:29:31 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3847a8f4e77so1565024eec.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 07:29:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796138971; x=1796743771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b+k5IcstV32kygMq3H60loQimai1iGxbehHAisxXKKk=;
        b=GFWo2FNPFb8evjJ0hZY1MzHCJPWkQq7v4cTVgQQvZk7Ud1+BODkIDGZkw7vtdl6qst
         40JqWTVS+pKOw69EulSt3/9SMjMJ0HR2tTtM9pVwnB5tdr2HEr+eAuFy7dtaNuwGiSUz
         q6LIpJK4peOVEIgePSHqdpgND4/nLKRbmeLkSBTgNp+Ex3Phf3zO/0YnLf3ts4s8kXwE
         mJ2nocusloSIDcvqf8yF2USGdYQDCz5VrtpPrljp+Jc/GUpYCbUhoxi6RaL/Ew1HgwWg
         WGK5xN4Wk1NFFctEUgFPyJHw0UsaTRuGKSBRNKv3oRNon32qhSQLK9CCrHxLBf6rkE6x
         QiIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138971; x=1796743771;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b+k5IcstV32kygMq3H60loQimai1iGxbehHAisxXKKk=;
        b=ReHT7UnIFa3YCg0Re5GjfTMle1COotteJA2z4336W4p/4d1Rd9EY/vNSlY0e6rQ1rY
         xjVNXewxLJaxDn8mDM/Hg8YlnWGkcv4+0IzrnWXkhVy/ZWy8MexL63HQv6IHyUAdXfht
         Cwwx55Y2WPH5aQYE15PI9xpNJUUUJxvbsQp+UoSlZQlT0gZtPVaiVC4VKg1jBAT2tHVg
         l7DZbxtlSo9yBxz34wvE4K/KNd5xn+OVyfzeuEMZzvU+QMpaJ/rjF66eKL2nTkNEIraR
         u6+2kluyvd8reLMqrhH9dXhXlUsOh5F3exNs2vC9prSbZm28/cszTfpZRFJUU2keQFDC
         od+A==
X-Forwarded-Encrypted: i=1; AL+hErEgfpoblDI/GJoBbLQdGzS+1fD07EfEsdrISQ2y8EcvDklj43BuRz/2QtIHMld+hlBS238adLc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8X6ofH91Qgn4FCCBz19XH6N+EWBLcRyDWP9E1f9e86Z/GI5gmC
	s+3pAw7o9WJQ6k0uFnDPLcnFRDMuM1tFTB9krc2VBVw3EPJs3a3RaYlbZODjsdk3xVTJnuqK4+r
	/Fqem1YCccYkCng2IiTfYPylEko9sMFURw5Xpu0/R43pO1iIqlXNfpuAMkmI=
X-Gm-Gg: AZFdTZc+Eeo3Ogq17wcGw82gcZUyp4AqA8yPy+ECvR/bYqEnd9SqiE0ToAFa135pxm+
	mxjbiNDIPvde8lXnJn+HuVhQgsvFBZ8dSHomGs4yTWvChg38wys4qPQvoPplT8zl3y3h15/Q+03
	8hx3/0ZE7Nd4wxYSb70R+a/S9+WBxmUCLFOamtpV5HBrvLLDxMUYgsYN28MCQVmCHkeqGhCFpUS
	whlF9l1RZo0SZiY+kZzGJnDqQFdfPdXSrQgj8326WMgzxVi2tE4Tkjj4td0VtRK9DlcX6umQz1h
	3FBN2fEaz8CiI4NkO6lz3MKSZ1hjaFKBzuZcMVdsgMJQw8Vwmp9HOBSE8DvL/xggxSxBhXDmtAX
	kss71sWKQ7CkDwE7fz0Y5ExUf8xVYpv5e+1/fyJL1Ouj+ybLten6lO+aCdZNPyuHV1mEH5t8ZSo
	MIlHhPaK8mNW8gVlP5GoRO4BdzLg27+Yb8O/s=
X-Received: by 2002:a05:7022:7f12:b0:1b4:fc41:3b2f with SMTP id a92af1059eb24-1b5568a1b89mr51902898c88.2.1796138970546;
        Tue, 01 Dec 2026 07:29:30 -0800 (PST)
X-Received: by 2002:a05:7022:7f12:b0:1b4:fc41:3b2f with SMTP id a92af1059eb24-1b5568a1b89mr51902795c88.2.1796138969551;
        Tue, 01 Dec 2026 07:29:29 -0800 (PST)
Received: from [10.110.62.177] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm86463837c88.8.2026.12.01.07.29.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:29:29 -0800 (PST)
Message-ID: <32426ce2-baf0-4b3e-be11-ca7fa382123c@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 07:29:26 -0800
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
Subject: Re: [PATCH v3 3/3] media: iris: Use firmware reported count for
 output buffers
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org
References: <20261125-fix_dec_seek-v3-0-66c9889def2a@oss.qualcomm.com>
 <20261125-fix_dec_seek-v3-3-66c9889def2a@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261125-fix_dec_seek-v3-3-66c9889def2a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: HS2fUVN7EKymUH41GSbXu7v0JTsffru1
X-Proofpoint-GUID: HS2fUVN7EKymUH41GSbXu7v0JTsffru1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXz3bJ2jWKCr6k
 FWI91Yso5KLvdWIXpJYs7JscxS0oqolEngUu9MhulHwwwC/BZjhFSFsOvnwP9RPYFn3qVdFPyXx
 3bpKJzY2EnL/qSEbWbN1FLJgzkFFQkpcNkuvwQxHV2VOMxYwSAL2tWYSnYjO5pvasE/YMITNt0c
 0tBYZww1DFigNT1BkioG7fGs+ocFrm0gbQSzzlw78rs1tIKNV0x9HXWo2sLxc/JU512AygWZ1GJ
 KXOEi51dmgJZCS/TE9qyiLYWA7wKoWW2MIMGuUtG+gwq5S52WxtoaaFYu8fJBTgukyyyk1tbcA1
 yryfqztaa9DRA6NNzewxgsF+EPWMrisUbrJkmTSkdz8EU+zcI/EiR6LTqncX9MkZ6rrXCBUwl6V
 P8Ad/Absc0RHlaJaMr7WMm4rZ7JDnlxNpa9gmoGVbgdg9PkwbGsvAsVxm1+xGXR1hZAhYXeWRyt
 zgDYLSl7TLN3KzdnXUg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX6XthTWvmtr6g
 6UXwk29f8eEP5oc34UuShnQld2Aw9duBxadGqTALFU8xfYuI8PSqnFHupBCshBJk/7tpfPQw9PT
 QZpIIBbe/M2aDf/iTndw65DWeamDWDU=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ee7db cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=9EQrpMpjZpN_LU763MwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061


On 11/24/2026 9:40 PM, Vishnu Reddy wrote:
> Once the firmware reports its minimum output buffer count, the driver
> still caps it to 4 for VP9 and AV1. After a seek, the output buffer
> count can be lower than the minimum required by the firmware for VP9
> streams. This causes the firmware to report insufficient output buffers
> and the seek operation can fail. Use the firmware reported minimum count
> without capping it.

The commit message needs rewording: ".. the driver caps it at 4 for VP9 and AV1."
"The output buffer count can be greater than".
Current logic chooses min in case of split mode.

> Fixes: e1f5d32608ec ("media: iris: Add internal buffer calculation for HEVC and VP9 decoders")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 10 ++--------
>   1 file changed, 2 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> index a8170e5fa9e6..57467c952f42 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> @@ -2375,14 +2375,8 @@ static int output_min_count(struct iris_inst *inst)
>   	int output_min_count = 4;
>   
>   	/* fw_min_count > 0 indicates reconfig event has already arrived */
> -	if (inst->fw_min_count) {
> -		if (iris_split_mode_enabled(inst) &&
> -		    (inst->codec == V4L2_PIX_FMT_VP9 ||
> -		     inst->codec == V4L2_PIX_FMT_AV1))
> -			return min_t(u32, 4, inst->fw_min_count);
> -		else
> -			return inst->fw_min_count;
> -	}
> +	if (inst->fw_min_count)
> +		return inst->fw_min_count;
>   
>   	if (inst->codec == V4L2_PIX_FMT_VP9)
>   		output_min_count = 9;
>

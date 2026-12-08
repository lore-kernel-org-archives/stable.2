Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720225;
	b=LEreaMGXYFaNABW8ZapQRuwX1O5VTgHk1Tfwr4QbsLKj3AYQOSSv0s+NkQnCMwsUoT46
	 S3HllfvCC89Z7Od401otWjpvVdj4mQeJT/S2/078aqcF3q9xOJLKMsYAePMhUzlRsO9au
	 F52TF/+EYF61HcDMigAlH4kPeH6tw2WKjzjlIjnvAMAihShidOWKQniZilzzY4fqMzXq8
	 H6Vm/bsj1yLY0aOmLjqWCd8d6ObH7BP1zB4BU1zNxEpR3s0bV+gOiEvHXobTy/JfADQFq
	 e3ejk23eCA3UDJZMOU5Z7iKKwUFXe+LRkHGbb0+LG/0rhNygzkvz48eYYJOs4Awzpcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720225;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F/Y8Yb+m90hnFtu34Gr9YCP+jaSQZd7N5BWI9iLBJWM=;
	b=BhplyHIzjO2HE6Oj55D4wz3EdE1AzNXC2xqirNtcqpqTbRt24RIZT8Tw94hHsVNUk3wG
	 H5jHGxlYVilLATOKHyYT4mjdoJw98vqEALkoW4pZhKkzK0P7uarjp6vAaTgKjy/2MeKgm
	 TBCBQT9eL6Y3fkyfHHbZp3zw5BF6acxymvA8V8XrjrqtMylC8aEPj3jZGEwYt32pFFR03
	 q3+DRUTj5f5CGHlRP7W1s+wKdPe1q5JZVF3Erxku0856q7uDeKGBI+PTmv5ouRE3qel6w
	 ChFE5CxllFycIbLWCypBVsCVzjHab8NAi8FXTHR7r0BmGT7XrUjBCw4OJ3xKFQxAUfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PzyLVBXW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IZ6ovG7K;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74AA1606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 08:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74AA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PzyLVBXW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IZ6ovG7K
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B854oir1189726
	for <stable@vger.kernel.org>; Tue, 8 Dec 2026 08:57:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F/Y8Yb+m90hnFtu34Gr9YCP+jaSQZd7N5BWI9iLBJWM=; b=PzyLVBXWiCGs3rDa
	SLgPEqvfmenYCCuphAf1GIW/zunGg52Xw8dt+6c2rfwHcc81uBTifKxs6zUXJjqt
	FIB0B6f8lYvWDoqXQnnt2jR6mk24W0jgeEmtBErnnlXoC81QAVjVJoY9dVCt7/RU
	8722bdPLXp7RJXFvSVhPNNIP2n/ahlVIZxr9d9UCD6wn+H3EkMSrJssjR3zFTp35
	8PhHSfpIxsIcBk7poWeA5I4kZZ57HLv19bL/NGx5OTijOA9H297Uwa08ssRBc7rJ
	TIBgt8tJ+crJEp7gxI37haP9LCs5N7gCMKj3Rp6ozx19AaTP1jdp8PdRK6RvTOm4
	NmUpuA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea8ug4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 08 Dec 2026 08:57:03 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f20dc236b7so24596215ad.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 00:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720222; x=1797325022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/Y8Yb+m90hnFtu34Gr9YCP+jaSQZd7N5BWI9iLBJWM=;
        b=IZ6ovG7KyXzTT/AiWLI0cBLM9zmQzRoXEac+DGkSnz6IFDy0Bd+oTmoxSwwsWXK2C9
         VUrVmEHS+6gftGrVQ3cuITCEoCt1KQGLmIcGQyjCkfTOmRSULtk9W9zW/vVzTISe8E8i
         Tnkdcv7FfT76IjGzk8YcJXCihBilCBr9yFCDdmkbpK995bmp9vbdGO4J5M0iZDZ67iLK
         v8RK9vfBfRgfcm5mAV05fElC6MzdAHFPh4YgtPCTpIcDgabP4MFUGgA8Y78FrOdcb/q4
         8S6byc+9FFugB4slfhX7ELIzZOCtnONPcY48OJwVkBi/sVeE8I0k6P7bCxLXB/L4nMej
         0dDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720222; x=1797325022;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/Y8Yb+m90hnFtu34Gr9YCP+jaSQZd7N5BWI9iLBJWM=;
        b=Vu3YH+dKdJi5qaZum3m172CB5JKmkxCu/sLCBul6TpnnX4ixhlT2zgRCUBrvuk7Yn4
         9E4+vjNYYLHebXRVtgilQm9GZDGeYrQPzM5C6sw5xLYSdP6w86ahW58eXsLbXqDb0P3v
         aKAjxywR/Szl4/LwbEdfxCgqwvgP6L2fD/whrRZc5gujyCD8HyYJc0XYbMDchqaj1e+/
         t11CWISzedZb23SAqiOA4rtvEBr58ChX7ETUvelI9UtnexXfShheo7Fh6QrJr5imxP1a
         lV1LfybwcPfgxML/eMXyob110MXnaXY8ZJ0lBKT5iHJzPLynxK9/QACqx2dlGB9uWptC
         ti4A==
X-Forwarded-Encrypted: i=1; AL+hErFySjYy8aahS2bJk+NoxQyHfIOhWoOwx67fiVOrCAiYTe7WuFrlMkpGWZI4zhgXtPaESeOYhIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCdWuQn2sprZMahfDzrtayxgR93xgWCD3ZYowc7dAmcknf1vP/
	yIBfXYRp+PO3MiN6UZ9uEVQ2s4eQcHgHOyBCPrR0zGJM0Cr92RMxOObN1ByzEvRtI9Kv/4qa0DF
	YM5iZvFw+SmGOW1E1Cjxm1qyo3dY98cetYPNLJRe1NnlbNub4D6PIXTBPANk=
X-Gm-Gg: AZFdTZfHV1nN/1lOjuSHthrdnnIB5pIxznOagAribAMI8cr1dT4HktMFbKiylaD5tJF
	CcPzBXKWLUq+scmg724Qnh7qaNfGQLxiiD4E23j/i+ZCLa+LW/+QNIe741nkoly66c/Qvggqx4Y
	S3FIV3DrTpSYousBCG59qjxK1zMd8ZvnGm4sGq36mqbm6CvzxdCyxM+urrmuOs2Nj9xekDBBT5y
	iGcEQgXanNWJlUoVVmetn1X4mWTSG/sISg4ZEmYoBh+++zC6qKfuzhHtDKLeiEOBlRoSwSsKV77
	8zwu41Waoz3dC/6AsW2FRfX39jP+qNsFVx2daeoCV7xZ7LTpc9xET8k8zMB6NxgU//gHVCtrYo6
	+XlBc1fea4UoTAdjliYO4VAzXgFmyfrIPoTj19GW2wSZHCA5VMhm7nfuzfE7pTbKLFKWSpN+WWa
	3b
X-Received: by 2002:a17:902:ea01:b0:2e4:b37a:d577 with SMTP id d9443c01a7336-2f1ba1e4332mr130788695ad.43.1796720222261;
        Tue, 08 Dec 2026 00:57:02 -0800 (PST)
X-Received: by 2002:a17:902:ea01:b0:2e4:b37a:d577 with SMTP id d9443c01a7336-2f1ba1e4332mr130788435ad.43.1796720221624;
        Tue, 08 Dec 2026 00:57:01 -0800 (PST)
Received: from [10.218.7.34] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c609sm64007695ad.34.2026.12.08.00.56.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:57:01 -0800 (PST)
Message-ID: <2f8d8810-5bbd-4f88-8619-340877a10f41@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 14:26:58 +0530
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
Subject: Re: [PATCH v3 2/3] iio: adc: qcom-spmi-adc5-gen3: Reject empty reg
 property in probe
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andriy.shevchenko@intel.com>,
        David Lechner <dlechner@baylibre.com>,
        Jonathan Cameron <jic23@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-iio@vger.kernel.org
References: <cover.1796242847.git.lee@kernel.org>
 <d9bad47b19f3a0401f3a9c460b385321b711686a.1796242847.git.lee@kernel.org>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <d9bad47b19f3a0401f3a9c460b385321b711686a.1796242847.git.lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX/m5BCBJBVk6E
 ZKfAI6o/Ai0t7TshXl618kpvyqtOAVALTHoIGrVxuz7wnXEWCD/jfjAxICOLZ0RILhauV4IJEGj
 +8Q9YtBnjh/Nz+LW7OpBpV/vKxV4M4cV3W/Qrz8zomW1cOHq917v9S5Hx2zyX8wCmOM7oJ42xYi
 iGCjYLBSh1Fawl20h1pFY35euiNKOg0d6f67S8blEto6fAYeozmlpPzT0nS7REV55BFzB/AvDG8
 vP07+nNCk3ssnGxVh59yv4LAFHSic74pmIdPikDlfOgxb/Hs5h+Hf4qS6V/HA5LGt0KEAB7Qp8g
 t5DHHlp4EWIbzv8VvgF3bQ/MDcWBUgk1+G2j0YYkDvwW2J2j7ltqHh6Jz6/fdqbTl4jIbiaVG1v
 dyU14SQ4KnlxK5UggbvjVcXH9LIaqwuIbMrIXRfY5F/PluxdpoMLdVHg5PbLhrno/sb4F12BWcP
 HvhDuWRxSgNGCPbk0Ng==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17c65f cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Pw5YA6NbrWedUUOgHvEA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXwyK2R8Ue1jnc
 huzgrqITGZojCyWyRml5YcKeYtvJ+MZ3JBloOdIOK9HM6dZY1Y91q2DVYpyiV7OOSEUrKGz6u1w
 MaOpXP3VXa7Sy2g2l6hWgnnnVGiQgIU=
X-Proofpoint-ORIG-GUID: jSKxSjvwX8v_sUMjo4L5Fi6uTNVjhCpv
X-Proofpoint-GUID: jSKxSjvwX8v_sUMjo4L5Fi6uTNVjhCpv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

On 12/3/2026 1:51 AM, Lee Jones wrote:
> If a firmware node supplies an empty reg property,
> device_property_count_u32() returns 0, which passes the negative error
> check in adc5_gen3_probe() and leaves num_sdams set to 0.  Subsequent
> zero-length allocations return ZERO_SIZE_PTR, which is then dereferenced
> when requesting the VADC SDAM interrupt, and num_sdams * 8 - 1 wraps in
> unsigned comparisons when counting TM channels.
> 
> Return -ENOENT when device_property_count_u32() reports zero elements.
> 

Reviewed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

> Fixes: baff45179e90 ("iio: adc: Add support for QCOM PMIC5 Gen3 ADC")
> Closes: https://sashiko.dev/#/bug/linux-d8ad5868-82f5-4c97-bc67-84ceebb10a1a
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
> 
>  


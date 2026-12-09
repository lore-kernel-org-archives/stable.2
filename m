Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812442;
	b=q03RBM8tACC4R6a3o5wcsq38IeJ6iwRqiBunDk7dy65PoSjaGuKLUJP7fL/7y0zQgxa8
	 B9U4kahsu0VV6F8bRSNSDk8pqKXHleQ/aRuTsTRsYRAY1oYSl4izDOEG2VpZ+OKpo2Nw7
	 dK0VVrRs6k2qWSUniSUewr7Zmz6BljGlVLn2GM4txZZ1PfeecCCEDjlduy+Ekg/+UIVe5
	 sYF2em7oMbnqG0esk4qSi4jXjwPBmhL4+SP0/fjCjuHxJvywxhlP1v7vnGG1nDR+ey4Fy
	 dJYu9veTzNiPB68sse6d7bkkpma7tHuKBTgeQbJPPn+4Gkvmba9yrtnneVZpnn726lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812442;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=muA3U0nGVltEWubT2EuHXHrwHTyFm/bGQZAR7ZAsVlA=;
	b=zlZ9ieP4ZWNOP8VQUQT44Fq9XLLoWHI7XbHkJZ6EQX4gGqUUqSEy5X1FSE20kkBZr8CT
	 gk/VaoaLBZjVi58LlCao1luSqO6AM8DTnXyBLdaUCLMaIWgqsJc9/Igv88vXd+UyQy77o
	 P3kiA8T2kpi2ckecldIiHT82ZMgmVlTFWLsZB+EwJA9pnJzNpBaVvhS0Bbcm8UE31+k7W
	 cQ+2gvOB8SUQ4qNZeqKwFb87//oyw60/pzcW1kcRM9SGtqK0XXzszQGvfH192lAtQMtMn
	 sOLchHbqgW7Z5lRjTOz/xEBCIAd2GeRUgKv8PwPLqflpEJwdbE/W2+ox/cEkiugKvOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="a/rBIFJB";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C825g3Ag;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A2E8606A330
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 10:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A2E8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a/rBIFJB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C825g3Ag
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASYTG3721563
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 10:34:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	muA3U0nGVltEWubT2EuHXHrwHTyFm/bGQZAR7ZAsVlA=; b=a/rBIFJBKMqG2EDL
	4M+uuBHq4tu3RZb8DeDqHR38lSqjG56J/WnN809dJyupTOFJKxhwEemHk3WvjvZY
	Y4HHkMF6clzMCStsEpVJMdV+32X4j7sLiV2izaaSubDIljEHb42wf7nCn84uujJx
	5sv28VxkRCAv5ScYPV2udRQ+4BXlt++tqxAPWXwDhU4QQf/9g1yKXgLUAXoJRgL0
	f4O2JWGlY+h2/W5FaeWElAwNNBFTO+eJsuuWWuxsp9Ia/p3WO89fUOBKQOF6OAkD
	jGaE+V105hCH8F1BEbZDCeRpqM0utwh2N/M8Fbbj5/pOyLQ2A0ZcDE8h0Ix2vtyK
	SX+D8g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf22x0n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 10:34:01 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53635fe2335so1554411cf.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 02:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796812440; x=1797417240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=muA3U0nGVltEWubT2EuHXHrwHTyFm/bGQZAR7ZAsVlA=;
        b=C825g3Agsx3ISnNVA9GqHHolA65LIsG9HXXVF/Tnc3w9iANwHI664Uw7/qK8Xpz6lD
         BjSYgyU4lbLpP/Gpu/+/zF8E0+9I7+0RXL4fc3DEUHFrsqRzpvkP46ykIb4tzVR7NzeQ
         HM+AcWvDuLD9MnO6wzdIlwc/ShXTNcDOyrxLsbCQpFAehBt98KVLNI2G7w2rkJTGjPAm
         4kU2DeRkyRmcHU0KZOnEtdKfberm5ARELXSqQbZ6dmB6zWH4I7Azpb0udhKURgsm9Miw
         FoYYQgEd/8IGq/smM+YWxs55kkFIIb18i9eo6PyAF4Cr+p2q2wh9b91aEsk+28fAGBRU
         39UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812440; x=1797417240;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=muA3U0nGVltEWubT2EuHXHrwHTyFm/bGQZAR7ZAsVlA=;
        b=sNHbEu7qeNLZGjiAA3/6RCKp5/ubuUtp+ugkB0w+rLBAQpVVmJybRIdbbmeREzt8QE
         sl7czRIu8d1+PerlsCuWTHApOeOOKJyzIcH8MdwlDRLXQkaR0gqtuObvW99LJNy0Bkwt
         B6hTeOZvWB/I8BYa4fsUNIXB9YCQmc8MTinzJ36ubylQO1p8/TDKhD7eD2zJgxFypkNK
         golFvXQcehLTKjSKMlvpKimw0t2AXLJPF3xBvcEMe0QC4K2AAnWmkMWIqv5tXdPOwqHA
         aS2erjFn4d+VqQpqXIYCuvmzFDrhFm6oCmD4I0pYpFKq0VrLe6/odV2+DfvAtS1y/6Ng
         LrZw==
X-Forwarded-Encrypted: i=1; AL+hErERqJpn5Mkat+ALVihp1kJHn86E1T0cvJJ9zNYCt1v8ZF+B3xNkk2hd7th2jFAf5BqM1QruhTI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YVy6bui4NzYzHSRlMxnTepID1TDc4Bgt/MdisDMhelH61rmPX
	nTAlP1WWNBM3m10qC20nbiV4rp2K/Nc28tf6Q5t3T1WCQ8YfX47HdOFJYDJOHgPinOZtob26VNW
	ZL7ctHeWch1Zmg0IyPCOMoaDCwLAhvFdYF6BBmKh9/4Ht/kxa2fv2Q/5UPBY=
X-Gm-Gg: AZFdTZewZ2+K9et5SHViM7DN8RWwZGrSyn17lGaJ2rm13f+1/QLus6jRXTEaOYeUxki
	+9r/V5SRBknPc3zHwqI25uaw7oPMTuro6X52Qjy2FZftGsKX8OcdG+hctLAVYJ0d9SxwQsSSjvf
	YzrB8Yi0WLPLUSjFm8yCc1leHLg0ePvPqLwBLIpeTrk3o5C2YQjZB2v9Wf2d7/PJsH9NwVtJY4G
	60Epn2nwcPTbS85aTrdOCGe3HCe1LN0MqBHGC8Il/r9RmaniH63U8cXKwRyUk4NJAzY94zo2Qix
	m7695kGGs2a4OclP8BCXlx0AiXpUWrp+t/EudxLMYTllO/6El+KGzIYYbu0O/WMiIUbu5R8gkcC
	0HPp7QL319yWEzvMn/KEnGXinKPj3O8ZgeI8IKpdozvEkn4pZiarsbFVYNGGPPYsAzZ807g==
X-Received: by 2002:a05:622a:e48e:20b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e8505aa32mr9418651cf.3.1796812440180;
        Wed, 09 Dec 2026 02:34:00 -0800 (PST)
X-Received: by 2002:a05:622a:e48e:20b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e8505aa32mr9418311cf.3.1796812439617;
        Wed, 09 Dec 2026 02:33:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798102csm67444566b.3.2026.12.09.02.33.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:33:58 -0800 (PST)
Message-ID: <90669b75-4c0c-4d00-9791-36ca8d21d798@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:33:56 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8250: make the ADSP remote heap
 no-map
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <6b18147a.0b417f4e.2cb6bc.e17f@mx.google.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <6b18147a.0b417f4e.2cb6bc.e17f@mx.google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 44f02RC5ZtUUb-IlWM3ZFuz1pkFf8bkD
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b192e99 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=WgsKx6pSzmChaL6fMIoA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 44f02RC5ZtUUb-IlWM3ZFuz1pkFf8bkD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX89HdVH9XDD8o
 bbmnfNSYdPBkFMTBeAnj+frvzV2q8NmEF+ZI594t1HWsnAhmWgr633X4VU82wR2Sg9vYcieKM2J
 jhNVkT+6suD2xACnRcUq0uMgrlt6D74OZVQuBSr5y2e4jDlABFfxmzeu9NKqGn1Tbp1qMAhCatZ
 LO06EE7pWVfAL9zWs3ZVr3tpOcT7Fyk4e1m65kGAoxITK0wArEDhkJ9XMr84PN5zGLSn1UZWt+s
 lQ5/sfIBwaxS4se6eGexhslMCYVM1bxFfxd4iG0D4zwjuCkRuZTRt2H8AIVSTlhWV29lZmiYlnM
 7M9QZ6LRdKjrStduE7YQEHJbVNWtkC1AtOvnoaRuAUUtdELPtE6QCTil4qJpkrn/b9PtyUzKHR4
 XwwGB3O0LaJBSnIg6ki8fVwzHLx1TdDBT+MK0HkVrgX8WqIBuy5qwn+dGjFj1BNG0L5frKyKVqv
 SK+GB5ihSs7746qHI/w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX/IcHM5/J6ewQ
 UL9Ymw2Ep22eg/TxFrNv3BQY/mT513GJ2BylMqCQLOvGrOYmC16qvLBXeGx3BHVZsQ/zYNPEpsZ
 SsQD9HpKWIKpJC3fkeZjFGYEIoag2Ns=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090038

On 12/8/26 3:30 PM, Vladislav Poplavskiy wrote:
> The ADSP FastRPC remote heap is described as a reusable shared-dma-pool,
> but fastrpc_rpmsg_probe() hands the whole region to the DSP VMs
> (qcom,vmids = LPASS, ADSP_HEAP) with qcom_scm_assign_mem() right at
> probe, without allocating it from the pool first. The CMA pages stay
> available to the page allocator for movable allocations after the
> hypervisor has already revoked HLOS access to them.
> 
> Once memory pressure makes the allocator dip into the pool, the first
> CPU access to such a page (e.g. folio_zero_user() on an anonymous
> fault) stalls the core for good: it stops taking interrupts, including
> pseudo-NMI, and the other cores pile up behind it (RCU stalls, "SMP:
> failed to stop secondary CPUs"). Nothing reaches pstore.
> 
> On a Xiaomi Pad 6 (sm8250) this reproduced in 1-3 minutes with a few
> browser windows open. Bisecting by disabling DT nodes: all DSPs off ->
> stable; ADSP only -> hangs; ADSP with its fastrpc node disabled ->
> stable. With this change the same load ran for 2+ hours, including a
> stress-ng vm/mmap/madvise/fault/futex run at load ~55 with CmaFree
> down to ~2 MiB, without a single hang.
> 
> Make the region no-map so it is carved out of the linear map and never
> reaches the page allocator.
> 
> Fixes: 531ce288b6dd ("arm64: dts: qcom: sm8250: Add memory-region for audio PD")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
> ---

Already fixed by

c5e78d1c30a5 ("arm64: dts: qcom: sm8250: Make the ADSP remote heap no-map")

Konrad


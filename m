Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914785;
	b=3uCF0SS7T+NBGY7/bjycXldwCu3gPqJaci3SVGawMOLWj0zZKJrHCgXQsWHogxSDeU+w
	 fdPsdGiypdiP2qYSkzyBncJ7xBNqYqklHsOTvKkGd4AoK0xGXuJW73gZTW4+emQ9NsY5h
	 srWpKsaWYrrKihd9rWUjzEEdqSIgee0lfTtzPEXxyyvpWjOBM2ISntYbZf9eJJ98DLyg9
	 AnNYGPtuXHVK2PsII66qpMs2MQX6HHY1PgCpOdUb2VZYwnLMgsaR0jF5h5x712M+ewWIj
	 2aVhDbAePLNkoSPPEA8g3pC7LhjaYjgQQEcdPtFvrKHotBO1t9kWGyg3gekb66Cb5Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914785;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k5i4aBTKv3SN9imYB1OlYeYKzDxkagEW8NcQWnqPwh8=;
	b=KkDMrH7KT+jYCmdiKEqrRSHVPJWi1rpUf4S3KA6qoeWxgbo7DGr01vzNQ5OOmt/3Cd7V
	 EnRFGDLZFfbgbfVEi/ISh2ImtCTWq5KTZDrV1GuJEfkjOSs+ZH7pnf0Jktn6mN0JsTv03
	 5KykbhGc+PMZPOvS+wCqktfvOod9mfXe1mHlOZwk4dDbLBksa/CX8pRbCw+gduAAiSx0R
	 eNwuK5xAzVauSNEDoFGMSjXbd5akcP4bydmLqqPTC3SnWwoSVG4doCiH2GBE12Ke9ws5j
	 JNQknUlZMJBJWdzm7FGkzp8emIVzeZ8sPXg/MzTadtY7d/pUBrt6mg1gHTpnMZjToNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRgUfdmw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cJ8RroiY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2337E606A696
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 14:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2337E606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRgUfdmw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cJ8RroiY
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADVEXt1284907
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 14:59:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k5i4aBTKv3SN9imYB1OlYeYKzDxkagEW8NcQWnqPwh8=; b=nRgUfdmwBXPFQTpf
	zTmATNCveA1WiE6cvwvtAoM9mqrrovsUyE+KvVdKSXZA1LgC+c3FwUY0d+HqMxf6
	DVcpq4lfSIMfgXQDHiCFhWdwoi8TMFxxgNXHhuk4DAsTAkRvAzWY20dpeY+mEyk9
	uoAwFDDRh9/gNlqUqAMrVOKaz3R6Faf4ebak89gd+8BCXDk2ho+ffu4FDxdF5cWY
	u/RFSNlDoWIF6DWksFg9wfgUkrc/EKRgQGKhGX0wVjnuXLFnhSZ7xfHCq7dG4tf7
	Zq98rfJ6N2s0qaTJuyaG+qtSgbPl1JjMMbBjZLsKe6SUuD02xXIcjGlFK+MiRMPF
	lYO4Pw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw168bns-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 14:59:44 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869accaac2so808663eec.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 06:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796914784; x=1797519584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5i4aBTKv3SN9imYB1OlYeYKzDxkagEW8NcQWnqPwh8=;
        b=cJ8RroiYtIdCBSBVYSrN6tuBs+yvST9SX/ayRfWlloBfeMm8bmTHfqUx6Sl2ktRMlO
         Fu4+EvNvQj7LI4700JWfl8FMVo7IN9B3TbTFMmwrgYr8xAvIabAiP3qTWJACODa4QYZP
         G11kpN++Cr4eaWECIum6wM8tTBc9009IwjOZ3fhCG0cKF4DvWqG8IfanimXoNh912/H+
         v/qfh906JajQc3XhVLcLYQt1HqQEobz2SbKwGSEEILeg/wejqPtjjKI+9SxVa/0yTC2T
         F9AqZpWAMWnwC9I65Yiq8Os+alvb4FDuvQJqIzgwfaji11XGiuODP5TuUtw7TqhdYQDM
         5pFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914784; x=1797519584;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k5i4aBTKv3SN9imYB1OlYeYKzDxkagEW8NcQWnqPwh8=;
        b=0NTtJaI7KYZACq6X1CF6gWMovuwCSogTALCBb1X1arUbYoskXs0JlWauCpo9Z34dKL
         BrAONGEplj7DdyqRvU7eeuLeLMozFmdVzwvFmO4rGdrkSP1KVgxmv818VxcjjPUZA+eC
         6t7O5BGsIHm1uhRDR+41/P5dH3+eyftE28ozrBKkM5Eyh8dOHC8VVDNHA/8uPkto4roE
         yzCdyYTtcWlR1Vw4zCWrN2YRd4gJhp50h+vsauuCGCgqSPPRz9RKjQzrJUd+7I19GMQe
         Jjl4bOjTOgXzbxN9wdPfgYpXPT01+VSPXU9pnS/AoW4VrS1BwDPMQx/KOcL9oGHv4nmb
         GT9g==
X-Forwarded-Encrypted: i=1; AL+hErE0tRibw2wwVeKfUGW/ntl+vRWwgvBD0GqarB4z6kf4nCqoR/O5v4Dgq+cjihAR93pckaXAhBQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaMw5+kvayKX0xfQ/q54K/PGlz18uLBzQud0ZYkmaPpAunnZuo
	fVt4atLh9B3q7QjuRylwlHyvE1D0fuGEqWWwEKIxNw+fu9igqxOCmnASzZl5pDZf75t5M8v6jFH
	nmE/JcpeX+/8py6CBVUH8E/dl4h64B6FCuAADXVAA2fJaO1shxg9Ou1QjePE=
X-Gm-Gg: AZFdTZdTKv7B6AihGNAos+Ys2nF/rW4gLORhAmxvX5jJtgKdI3pP5wpP0WeYkGRdQ41
	Vf3PfgjBJ1Xm0jfxzGLfBMr88ZGiHtYe5JWlfmKkrZwaxKdUl1h26q/P8KuoIhH5bUdLelgMgqx
	mJoJKmKpS5XFdfvIUnkQTzvWxYNdWP+zm3MxVM96TCRuhz6CN8k6XilrUFeibPWuqg04YpI/0U3
	xU7tKwc268blZ3YvaR8ntZVWA4uOygjK1WI5GPGpImoIZcCYOLuCIxnuy3wH99s3v0OO95E+JaL
	hTwJ4EpHCyLDeyezuoJn7/poDS9YNNJuzgYOBqOWSMehClL/T5Vcd1dPnGZOhzqUXzs22OQb3Rw
	Y8b/Di1D2RGoobDhI3YiWbzlN6tfUuYmRdkDN/3eRqHPun2G5Zv0nUb6LdQL99RXFpbVjvKYV9j
	9vbIJ4LNObImzXwGGA9akL1o08c0or
X-Received: by 2002:a05:693c:87cf:10b0:386:6c8e:b4f7 with SMTP id 5a478bee46e88-389ccb28aa9mr2865346eec.12.1796914783729;
        Thu, 10 Dec 2026 06:59:43 -0800 (PST)
X-Received: by 2002:a05:693c:87cf:10b0:386:6c8e:b4f7 with SMTP id 5a478bee46e88-389ccb28aa9mr2865313eec.12.1796914783065;
        Thu, 10 Dec 2026 06:59:43 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98d97sm21220775eec.18.2026.12.10.06.59.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:59:42 -0800 (PST)
Message-ID: <5d02177a-7636-44e3-981c-262fc03fd8d5@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 06:59:41 -0800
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
Subject: Re: [PATCH 6.18 319/588] wifi: ath10k: Stop unanswered temperature
 reads
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, Filippo Falezza <effeffe99@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sasha Levin <sashal@kernel.org>
References: <20261210134031.977578958@linuxfoundation.org>
 <20261210134040.210902359@linuxfoundation.org>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261210134040.210902359@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX5K9PETO+MayT
 pFdQ7UhYSPnhTTVOqYulPDDTajmHpJgXTC3KQxypaLLj2VHC8LdLpuDn4URruO5IbawPuR6sIPj
 /agSqD/iT2HV5jlQBzkx7kpPveoVGRo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX2YlPTewCZQFT
 Lq+frXdqAkBv64bZDE4TSEFpFTUnP5WuphSOYy9wUbKhJHDNHyfulaojXgyN/whUwgA9KctQy+R
 yqH2OCa1vOz5rFmFgQA1C6RlJxplWdrJ4kZbgsO/2ogdlniluac6JqGRaE8unDT5UseRCMLY0qC
 jK3HuqM5NGP2MRvs5A//RWhBPtHXN76bxrXB/+q1Qn496yVgEBeqFWPmxuAPS/YAyUmOVBj1cAo
 JVuvATrIKlkpbUW1swL9Oa3105q4l6KPysO8raBneJloqgWbGPElvk/rPhaX9SLDTMESitdBKwA
 JA3v2OrejQ3UsvRInzILJJL0PEtrmObf7/8jTo9D2l32vadSSgbDP6ureP+KkMxybqlkttCoqw9
 FrFU4MBNDd7MM6s8NmKPtSWCdY/Kockxqtc/MYv/CGD/hrwh69lmNVoP0fP0Ce9tXANfiRswvNW
 d1XAmqsifFiilOjHz9A==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1abe60 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=GNVoQQIUiimSRrlMce4A:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: aGkKb-j7fQNIwRPFf4sdWOCuzwP0qC1i
X-Proofpoint-ORIG-GUID: aGkKb-j7fQNIwRPFf4sdWOCuzwP0qC1i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100059

On 12/10/2026 5:36 AM, Greg Kroah-Hartman wrote:
> 6.18-stable review patch.  If anyone has any objections, please let me know.

This was reverted by commit b1ed5a45b994a6473ca1cf34f35a1bf87f1d8e2a upstream.


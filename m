Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812760;
	b=ynwYc0QquHb4SfvTploEIxnFJQi8o6W/m2I8iIM4AlfpbUxvqXpbGRKil2U0A+vz2G6w
	 33HhkxscoNvcS9dlUGsOlgAfgTCgrwjNfYTkPo9xn5eKxQNQMJaVsElL0pbHysyllneTG
	 Y04e0kzPuamcMHo9sa6mhX8MsmRBoGI8uerZtPmY0rIvaPAumk87gXwj7XsvGKxgdqNwZ
	 6+P7SbnHuJJBsmvbLZKBELNywKeYpZDqhlZ8szG10HIqmBH8/AhXKQWXi7E6f3Oncz3tq
	 9l7SZD9iQYUNATrAIlyfV10ie+hNSjmuTcdyoapwaSAhqxYnZV06qtdOdViBVazq5eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812760;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qEVyzaLmtFXq1vAC9zsH70QvHWl1R/EUKa1imniSmMs=;
	b=TDzP32+Sx4T1AIdQ+Z3g1XtYlVtNKZE3CiHh1zDuBDq+NtpraW1TqfETeP4/egXX24TE
	 kEoJZTZL5QuvWrpi1z2xd0Pj+QZ456VZ5z6DjzViGpHJ0FY0GTW8Rc+K5Ww1N4L7Gbgn+
	 HSkLnwWpLLoEyaEj8jUYiv4JKeo2uCbkIre/ecIn0pwIz47n49g2WzVA+Zg3bAmDZIEd2
	 F3fKv4Jo0TJvUrHWGk8Aa7xYblzNpDrf/SiODKzyLNCuRCPIDBBr0essEuPw3yr70Vfr+
	 HE/m5djnU8R/xY8Tq4H3YrPKZA47b5okUn0rK1dUm9m719VyFVgfj4Eutl+BkIi9NYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="UbYuKM/M";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hqTo4z6w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE84606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 10:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DE84606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UbYuKM/M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hqTo4z6w
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASJR12324518
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 10:39:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qEVyzaLmtFXq1vAC9zsH70QvHWl1R/EUKa1imniSmMs=; b=UbYuKM/MfgFqrvkY
	UN8q3VYF9YGdN9ZyEiNFNqJ2+E4jKLcpLFyGKCq7INCg4s3kiXfZpcS4J5RFKpr4
	o0a+YuASoUGtpHWKSrx2eetOlcYcTIElSwwRGvzeGmfjqba2KcINwIuw+7Qka98f
	VPiq9gVUZe/VSdTUA1gzthZ3+mn5H8+UpSZo0sis7AW5vvV49UNyC7zGTbgooEsA
	JeZMZu8oQq7nBm+tyVZmgNWt9bJGhwskw1pVjy24U7ahx6qn5X+m+KisyM0Nci7Q
	TEgQtwE4jB14gzpREqSRw2QK+eKhKwv5ZWQnL+d88dBnrUzwV0u9RFrmfdGgxyWz
	heb2zA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amgunn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 10:39:19 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495e11a684so9259985a.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 02:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796812759; x=1797417559; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qEVyzaLmtFXq1vAC9zsH70QvHWl1R/EUKa1imniSmMs=;
        b=hqTo4z6w5L/VEryn8Yn7v+mB3vfMxBE3D4GW70iWV+nEEPdddiGCC7/SE3zaOAAVss
         E92Yv7JEJYme1g+3IpF8R4EpCObJweroBBYdVRjTu+4o2Gku5HHth1oxNmDXUtc1xoYb
         OlNADAt7Rh4EoV13r+Pp2no+GaHx2jobPYYg85tmkfdGIQvA+onpMcebYbWMpuPbHwmQ
         Vv0V3kh7p9gmwOzS+yLBT3n2aaMyePnFLkOkagHSMPDIqWmI6uJWceL7KjrkwgPPI7Ej
         59b6zfMf7cFWdoMpfBmHZhzqyVBqJRnOXDPAX1Wy8uUL08DeqwKiME+4o/NKJdO7CjPx
         91PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812759; x=1797417559;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qEVyzaLmtFXq1vAC9zsH70QvHWl1R/EUKa1imniSmMs=;
        b=uVY4HbcP2Gg5DMf4HZ1JMBrOGLmnusbErbAzawTxEMrOlHVpprWYlQta5dk5bxv/3I
         1h+g+cIIllSQf/2f7kvn6uV4RBmkd4uhkwnW6qRtodr8DWLrS3JSQYpqHuaoxILE9EES
         Qzh1bl+/0YSyU3GxctkHkdFxZnHoMNN2vQCeGbT2mRtrU6emUzNRKTDih4e2FSkyyhjd
         PQhwIjSx6LGYPwalf6Et3awxtL4dZReBq9FsXU3aHjDyGfZuZObqHbctLDFx3tXOjyXh
         DYYN3QZBE+Q1PgOn6OXjYDhkN+VFRA0saA8TEbRMaetkcPs1LfQxl6AvjK+3bK9Vw+dd
         tZ5Q==
X-Forwarded-Encrypted: i=1; AL+hErE8h5m45W8jf1ukYg4Ibs3V/EG3z4/PUnQm5EmsuTwjtdPWPR6d/2tb3wLrOajYKYZi2R3GGqM=@vger.kernel.org
X-Gm-Message-State: APuU4Z99bnaobqOXKmU4syNrKKG8NCgVhDZDtf9SS3DhUO1uAqh74kHn
	+FBzImGssiuKY2o3mSoNf7GvyskQLwnaoPSs9luXBcp43MPGsxRMAPxVc6EQPtbULhZU1fSsJjJ
	GfZGRjjsHhbAxbwjHo/zZyipBt74cGj/mboLEyVuMwY2v19tg0I16KgRwdnc=
X-Gm-Gg: AZFdTZc2h8j6fhNCdHo0Fs1xnNaKcjl93oJ79nKGnklyxCPWuxSaZ52+aj00zaN9Ec8
	NotQe9E73XvBgewwF2QwBezQOErZEVj+bCorDl6uNvANM+ncii9hI/ndJughzZIS3xd4vp5KrrF
	HxtuuVGvA71TIjuOtaSF06x8njRWqQxLjBHKvL3YWkVKLHIc87PyiLo6WokMbLmRFKVKwYyD6NM
	7XDwf0wL/UoAGT5M6vUfN1DRf0gXChk2WNsQUEWQec5g2WoZ5D18iDONtzSj28xWewhRtEZmcGU
	BkIIAA0a+jdRSVJecjMIMeqUKz7yoSPxH22a9kX72hh9d7dnx6gXrMU64Vt9UER8veTnmw82oo6
	2D4mwZu+SkQzkzp/hL2A9pv7NGDkjtKQuEFSukLaz0nh6vL6GX6wpHTUV1grZ0iF9Z2yO1g==
X-Received: by 2002:a05:620a:8b04:b0:949:821d:98 with SMTP id af79cd13be357-94ac9481d78mr128995485a.4.1796812758641;
        Wed, 09 Dec 2026 02:39:18 -0800 (PST)
X-Received: by 2002:a05:620a:8b04:b0:949:821d:98 with SMTP id af79cd13be357-94ac9481d78mr128992985a.4.1796812758222;
        Wed, 09 Dec 2026 02:39:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66671583sm570189a12.32.2026.12.09.02.39.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:39:16 -0800 (PST)
Message-ID: <189b1f6b-f07b-4abb-bdcc-7f071b88e017@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:39:13 +0100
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
Subject: Re: [PATCH v10 00/31] drm/msm/dp: Add MST support for MSM chipsets
To: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Joonhoe Kim <26rote@gmail.com>, stable@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abhinav Kumar <quic_abhinavk@quicinc.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: nX6PJlIcOtP-so1IUNCUrJAtFqrDa9he
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfXxHrwmGPovgq7
 5px+lUfRJU4AVvk4VsxUgAXSvHSeeOi8L2MGt/vC6Uh/vGEiORyYU6dSbG7UrNT8IFXhK8sEc0y
 kqfmj7Zzor9rsnW1K3sxJXCaxIPkeLGHr8efOYOl+I0XgB1UYR2KshQRNDmSvCGiVRzNKZVr0o8
 s/DPFZ1c9TFEzbtz1f7rn/2ukZFaP8VkS7/KzI+pdR25e2XXtk0M2dcSDO2JfUvTH9SBAwTjms7
 RrmbylWgCPnU1NmHCPtOozmYjNA2TUW9lKXHWvvw3OKb6XdhMxAn5iZJ941WiTsZYAtuxw7dpa9
 ISf2Dec/ZIHDL/Nabjay9OLUQhuDZNPD0FttmDwT8OvCUO1zW66ur0HQsZy1Jz1aak04jm4ppP+
 iUndze87rHPJjfctvhhLaSABjH7/eqR/0nFWlrEix56uTj14JSFuoYRjpJDkdLDiDL4/0fxr2+D
 yPp9TRjy7S3Sh9MGd5w==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b192fd7 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=fp1PWjoqImtvLkb4UGsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: nX6PJlIcOtP-so1IUNCUrJAtFqrDa9he
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX76Oo/PMpvDCR
 EKV76tGqS3t4M7OxKsWiufxssX6gbAMT4hMgr14M0EMUGRioau0ZcTQof1NtEgcA2llfzvNdCXy
 tOSz6VQLAI6AU2IQsBuWNuYCmi5ZtzU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090039

On 12/8/26 12:05 PM, Yongxing Mou wrote:
> Add support for Multi-stream transport for MSM chipsets that allow
> a single instance of DP controller to send multiple streams.
> 
> This series has been validated on sa8775p ride platform using multiple
> MST dongles and also daisy chain method on both DP0 and DP1 upto 1080P.
> 
> With 4x4K monitors, due to lack of layer mixers that combination will not
> work but this can be supported as well after some rework on the DPU side.
> 
> In addition, SST was re-validated with all these changes to ensure there
> were no regressions.
> 
> This series depends on Dmitry's "drm: handle IRQ_HPD events correctly"
> series [1], which adds the IRQ_HPD propagation infrastructure required
> for Type-C MST support.
> 
> Overall, the patch series has been organized in the following way:
> 
> 1) MST controller support (patches 01-07): low-level additions for
> multi-stream operation — ACT/VCPF packet transmission, payload slot
> allocation, and mainlink MST mode.
> 2) Driver refactors (patches 08-11): replace the power_on flag with a
> per-stream bitmask, factor out panel-accepting bridge helpers, and
> introduce link_ready for explicit link-level state tracking.

Patches 1-10 seem to be in msm-next now, good progress!

Konrad

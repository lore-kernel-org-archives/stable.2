Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803684;
	b=X2lc+hxgsfrjtHoDO6BSu9gvRmStfrpOHgabVA1jlu91ZOzcJO3/9z7fjEtTOujjXMCR
	 q2ScxEYaLqOi1+rPNsPxbu/vAnHXTTXI6siCujvc4JbNHqq+MqxO1fLebXRYDRD708yco
	 Za8L4XPeWmuEmsI0gaBuPwgz9MqqNLu+3QqLCRbOsB5SLeTvd1j3A3PPCrqbqW/nSgp9M
	 ZO9TauZODzryxWALUmq4FfyHIaA8u7R8/x3Rp6pyesiUyIdp4FqdzDtwoLzcRoZNailqz
	 WfYsUbO3HP7GXgfOoHO8pLYYxA/L4J/b+FnJmEA5o2ymDmPh4WuG6afoDALkzTIKUjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803684;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3K6yHTQK0bBQaQRs6m9VdbrtyeeQ3RtLZOldbAeqp7Y=;
	b=fE1p/b56P0CRvSMs0MftY6KaDWb/AILqcf7HriJr8IVAGTtK6I6V5YkXrJmZNGrEzhu/
	 p2shVbO9w+4cM5kETmkSXQxBIO9kJP31K+dcrAx/OVbgxk0R4+ybNUym4JJO9MG9JPEWC
	 jzT61vrRW9hqPuJFRnmAHjtjhodaDuEH52RFmw1Cu9I4r1iWVXxzLcipWlC4J8qG1jAT/
	 S7pslDsKXJSgUpMp03ruxJ3W7zgT7eDZPEccEdnq2vuDJz9+8EL6gTxShB/pBJX2HJ3vs
	 rTmyq3lYZmv+Q7ZigEa3qpdbtUCEvuVNawZJyUfGrXguaWDjWka2ZCD3NKNqNvVcESg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V3C+Q+My;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtwfBTTu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBC1606A330
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 08:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BBC1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V3C+Q+My;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtwfBTTu
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97ZqAt1929008
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 08:08:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3K6yHTQK0bBQaQRs6m9VdbrtyeeQ3RtLZOldbAeqp7Y=; b=V3C+Q+MyhjvNSy+x
	UZn4xSdl5dhCpKQyMYaMjDehH5fNDmZiG1CZ544LcA6SW7zWHMvSjZYc5D738SP3
	dpyH5ntoPmTXZZk0AnK1IkgNQ2BusCLUN6lxVHbT+hjMGR/lJwbXVv7w0J6GwdBW
	DYl4OwvdxW6zyxABs9UTnRO4nFXajEyIoREUXEAwkHxEr8d/4YvrxrWwpSB6fkfQ
	PA6Llg6Z0vjePoIPR39UEJqNVK2M98ORIjH6KPuamOCYr87GEb/VdBz+sJBocfcu
	W9QV4VrGng0lv0QOD/NNnlS4EQcIRIvLNfxuz3fycY7jNedZoje67YNdLYUtddSw
	/F+MlA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amg72x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 08:08:02 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e7c8ba388so1488651cf.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 00:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796803681; x=1797408481; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3K6yHTQK0bBQaQRs6m9VdbrtyeeQ3RtLZOldbAeqp7Y=;
        b=RtwfBTTu/wPTrzSS5EZS3G1WRBUa6eJiEscqhMuUP28bRJ8EqbsE0J0RbI5Q+TT/XW
         DQI+0rjWNeCoThFfuPdAGGE3Dt0On6Sxs3K9nQihLuqNKPV/TQJLTv6hK5EGe0cToTh3
         9NsQ6hUDp+n0x+HvFGdzSh+E4puWarmUo1soxaoVSmVmjMVN/B8uSkunJyquLDtVgr4x
         9dOLLObgpwW81xr6plO8NGYK3fUUSl/US3qRdHDxwAKwHCWsiUa++sa6FeyDYGmxKcVo
         DZKydcAWzd0BM52zq6e7GXFNZ7t6WihP+GybNR+axa5emtla2OEBt8QLMf629Sm6Chxf
         weFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803681; x=1797408481;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3K6yHTQK0bBQaQRs6m9VdbrtyeeQ3RtLZOldbAeqp7Y=;
        b=V4OPy8g1sd+Al01P0oJxzRWPd4Pq7f0w+bRZJf1OnSFW2I3P2bi4BoGWZO56y7N3f1
         L4dr5QAyb53AhyFgSspiAMCBUaMhUSVE7zRma7JIzvyBApK6sWKgRiziGAGzWp1eOZVE
         nNgJ4ss6GVif94Y+iqmPn2/8Ap4G5lICSwR5/jBMIwM/sf6exGv4PHUGsrxiYfPY0l4f
         0X8FI+wo7j05r0hCdu6Zwj5yx7ndMvAQ7IqkD8VdLVIIcYMdDZpQcRTh1iXf+KWWgpAp
         fzR6aMnK/tCuUMeBSof1nW38pxSo0P69Ffy/3vfj2zbtlzjPx4quoFnlsoKpf8lth0Vd
         tLnQ==
X-Forwarded-Encrypted: i=1; AL+hErHEEd/N0wGkKyeBfTK/8ATBfJQ7n/+YgzUCmlfPy8SdjVskF8Nc8185Bh1HPWMy64pbdJ8WSY4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cKrSFmIfWBljCNkDlF++MjGHqBrHfGDbEnd4jjrqhSg/gJ0E2
	2Gu5B3rUPw2mDm+63OaXBIQsbEZsadrPK5ywwe94qQAbyWvvDcuNKcdTC62Wkaon7hMVwO6kGJM
	xbm5NIUHqXbpsrIcEBO0GmtYTjvkHcfpWFyrzpYzTBU+WgWGMKAy4tuvI1j4=
X-Gm-Gg: AZFdTZdjf/hNgnBYlr1+Ud+zYLqgW+7A0xbSd5kox/C/h71TagCeyixkFiciM+BJuVo
	7ZNGfd2z6fRBBkTKRW5Toq0slhjopMcRh3gz2aPa4QTUjivrRSftxow6flz6OeXzPSJfoXG1VdW
	9hLdtjgB/Fz1P/GFxj2GpQAozAPOW97gazE3J8IkTtCnubX9ErYO4iICpcjzHoDAJmCxStzo9Kb
	+Xh4dMAltmmZBtp15cxIF+cfYOOqIEc2w87FHlvmrBA8BIayU8iXriYKkg52TSW/Dx26qO0xCKq
	ux4m/RzhXv7/sWRpOaFBAM4nLt8NVlBFxth3UnamCOxHnqgyX1F1FlkNSNinNe+q9NPFQoblfRR
	OXnHJhWYd/g8fWMfQ/fzQbnTLQR6ZQauvoPflbU2aSonvf87C3mUDErvUuglYKwy0x2Dvaw==
X-Received: by 2002:a05:622a:e495:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e7da65863mr22073581cf.4.1796803681341;
        Wed, 09 Dec 2026 00:08:01 -0800 (PST)
X-Received: by 2002:a05:622a:e495:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e7da65863mr22073071cf.4.1796803680673;
        Wed, 09 Dec 2026 00:08:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7ce1sm56963166b.39.2026.12.09.00.07.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:07:59 -0800 (PST)
Message-ID: <575a9f20-c473-4c34-ade2-55869b61711c@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:07:57 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm845-shift-axolotl: Fix battery
 minimum design voltage
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Joel Selvaraj <foss@joelselvaraj.com>, Vinod Koul <vkoul@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Amit Pundir <amit.pundir@linaro.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Casey Tunturi <casey@samaritansolutions.net>,
        Alexander Martinz <amartinz@shiftphones.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
References: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
 <20261208-sdm845-battery-min-voltage-fixes-v1-2-5146981795fd@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-sdm845-battery-min-voltage-fixes-v1-2-5146981795fd@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: z7LAQyJDX4yw_961Do389QE8Z_CrOGS4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfX/uNfQRTOmzps
 qKEOEpNvkPAa5jkNCWRvLuNtKcbjzFBiRYZBbs+kFDNvpFgbKdNINDoU4nZYXEhy7+cT3MSmlBt
 K06fUYBRoaN5eIdy3/5UOBMw/HlCnhaAJddADJ5etQeNBmIMB7ScVS9EvDoSlFJN5web7l+Jc18
 GLebwGsAq11C7mvJUfsVkPwpkxxTpnlqaOBbwHADWge/R/LEc2rKkJ8PvYOhn123iko3+Y7YEVZ
 3d4Hfzkdl3XcvSjeIxfmuG2UO1CrvYjFhuaZUz5tRP2yq1V3WxlEaAVOt7Wgl8oeXvcTBAV+sSU
 inCHBN4L4wSGeYY15G324hn0rfGQcLDc8UXf1vWpXNYUeHWTOlbC+xVkyzR6dQP5cpi4ov5HDpW
 GbgT0vp41cfqOzLTvbxfXNXa/D2WB2H2zDmOr+Z9zT0cP6aPDNkmRZbBzJauhHKq7RS4zStKwkT
 FAcELaMlS8OyxIPBYtQ==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b190c62 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DUlCjFTK77gxRkzEdHMA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: z7LAQyJDX4yw_961Do389QE8Z_CrOGS4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfX8tJ06KRB8TGn
 SzANjl6sykzUbbtgKpUHsxl4h4+728D2qrdKfOtqE18isZlspi6EkG644H2qqdWv6qlL7KfapsT
 kINuE7b6ghDkKR/rOkS/GkYjd2QsXvA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090029

On 12/8/26 12:50 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The SHIFT6mq (axolotl) downstream battery configuration uses the
> PMI8998 fuel gauge default cutoff voltage of 3.2 V. Setting
> voltage-min-design-microvolt to 3.6 V causes fuel gauge drivers that
> program cutoff thresholds from simple-battery to prematurely report 0%
> capacity and trigger low-battery shutdown while substantial charge
> remains.
> 
> Update voltage-min-design-microvolt to 3200000 uV to match Android
> values. In the future, after careful testing and verification, we could
> potentionally go even lower to 3.0 V, but let's play safe to not
> accidentally shorten the battery life.
> 
> Fixes: 45882459159d ("arm64: dts: qcom: sdm845: add device tree for SHIFT6mq")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

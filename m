Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480561;
	b=GvNn2b/aYXOuoXPEJ+KW/FIK7SC3o44aUk34xh4fOMVQX3vDXKuaJwWu+eS3UMlWlz3I
	 uh4WvLLwxL8yyf+GfNMtwNx9MOBz8IPNYLWS/ckPZz4iMP86jhrPah/V+xNzV8e5vIp1K
	 GftW9BTiM4bIVil43y3vYxw9Y3eqQ8SyYy0i8hlLKA2YTyVmP57KGpBg4ou+jBrL6ZfQM
	 m09P0lQN2vbgEg18ZTMDf6eR9e9QLZhrB7mgCzIvcWv5Exoo33YyX09WlEFb/ddGw7P5P
	 23z51josLnAAIM5BwNlRUBkBHPuduUM1AqyzwdnDhFSegLYbG5cByz2wc34Src3rAFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zOdNK/JmuychbpUul8qDsqz4AcJwc2CzRelQgW6PsVE=;
	b=DzPfJ1jvR18hdnKW79n+DedgR2BukZ4IuuQonggjm7WHYB75hCnaQx/vvXzNZ8geVVGK
	 rUUfMVktRN66pSEM46UicPmywC9C/Caj8WODr2VTL6lFVYelp3OumTCqlNYJFWUf+2J/r
	 herXpOe3zaALtDmp2RjqL2iZ/88jvYvywkDMkPl4g6wDSsfCynuaiz2sXM0S7b7PDQpHv
	 1FguMwxh9uc0c82CbzCVpz2RLzB2heWUPq15S1Lejq503EN6VP802ua48An9h7EIoIQZZ
	 NqipcQbu/Gbsh61BXPT4NDRyDr6c2hyNDQS9JP+dBPIyVOgzl8wSKyczv7W63Rz/EMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TkmnOuwR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eNhZWwb5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F58606A335
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F58606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TkmnOuwR;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eNhZWwb5
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFl7je1426042
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:56:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zOdNK/JmuychbpUul8qDsqz4
	AcJwc2CzRelQgW6PsVE=; b=TkmnOuwRc+InOxHNiHEhgKe6ieZ93Vi9mmWlbl8D
	guGCO+4fd+88RISkduBQMJkPBVFul/190TN47dY99hpAsttgN2IG9nn50doeHLbx
	CwOgbzAqk+zhPtvsObGu+y40mr+EB83spWFcrf3Cwj3tmut9/HLFCQ7SPo8FjQHd
	/tzLPKcNGZQzT943rSqvyytmOsRDEcQ/Jm9DnHzHFtmCoqXG06lfoqf9v+gbAe+s
	A3TFrxnMUv7IiL9EykBvujDEbrUj9+eXGi0f62K3TF95dND+msEf1vE1WgxuGPWF
	f4ho2heyblzoqbv2d0Avq6zIIb1Qf9VpYN1HfGn+z1L55A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4justr8hnn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:56:00 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9523d235933so711280985a.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798480559; x=1799085359; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zOdNK/JmuychbpUul8qDsqz4AcJwc2CzRelQgW6PsVE=;
        b=eNhZWwb5Az/FuETUrQGlPyr8a5vXEfi5DU1Z/ncgOPCN6f4DOM5PgU7fIKmm+gf3T5
         1TgkP4/+obDuaYu502Iv+PFqbaPY4pEd5z2JveBnXQOhfI6EfdUF7PKBsEg+NuZD6I2D
         lEDI+mSXjkL3oP67l3yEU3KIR4THa46U9E2nwrEQZvlbsnENrwRA99aH96ju7g92yUvN
         gTFmE1gaYrCR8nse8PnOTII/M5nqvuJvyMWwb9vnuGY/QLgKk065GQesAnJTer29TJyv
         McoLWzmfDJ0t7VZodB1f3YFy9bTh7+jjUZheLF2+iRMqtQn8f1vpEGFa+pg9UNN+MMea
         RwNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480559; x=1799085359;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zOdNK/JmuychbpUul8qDsqz4AcJwc2CzRelQgW6PsVE=;
        b=OFO97LwPOta6JUmwXW8vwSbDstv1ZZOgYtX6qH+ancWHzKJlkf5TY0yTArsjhqgh2P
         C5vWGMtnrUzgEAtrSCatW4HVaNrqhHhy+xb0zf/sbk+lMUvPIKRg6owVa3xvaJawPUFb
         1lWmPJs+oIFk7zVfg8/BveCOTiGRzou7EWhkvdqijCVs7CxxUn9tASpQy2Oi2IGfVto+
         zeSErVXwVHZX66ZL13OXUjifLX6+Ut07S02T5fYxsQRna3S/Nd06ANkkpEkTYq7m4uWe
         9kIoFVEWoUCOZ2OGWt+rsfSMVweVrftTYC9CK7Vwe8rAacLyI39MEKnV6e+MU7461a/T
         i/5A==
X-Forwarded-Encrypted: i=1; AL+hErECTPUBzIWlPOjzB/0x7wrsMReMaTp0mEz1zFcnGP18FmQ377TAOeA1EW8YQL2we1f8DiylUbY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLwGJLXdw3K8+ojYS1gCPaPHisRSAZFlZSmGwnejbumOaAps6u
	tkpUN0qxsrtF9pBDTHGlcKtK25y4TkBuTmnOVE3d4hz0D4TebuFLHxYO01bvK+Ym0TRgfqIY32z
	DWIrGdbuPjnMr/N1qgryCpKXgS7qcA85fLeE8JdxQwA1Bp2MaKsd8JssGEh0=
X-Gm-Gg: AZFdTZdkaIz8RvqamJaYUfG7ZycOhs/nn+GkoXThoBob+QgmirOlDIwxDXZ8pWkL7Z0
	DlHKXDck7Xm9NNGKT+Hy2FY2oXSUFgC1N8sfIVRfFnE2ZL51Pr0+8l3wArA4H9s58RhitTTgGiG
	pQx2uJbHOiCl3yILrzGb0PVJMbfpgPeRSt4msaHwmmtce7z/cUTeH3dMcyHBMzN6RL1imtq71pp
	SvB64fGLzbDpymchZXWomrJ8a2ZYjwchZX0vBtpn+WDY6BM4m8WfX+uJJKfk7dHHEdmMiFc3apX
	jxktbuavNOMEIAZgnRGUxevcpYL6pv2OQe1ogyVlGdlIIZelD43PR/rCfg5tCXUwQuEtiJ7hPIC
	eBPP36ugofOfK6IBUnvkfe6H100v8coJH2VcN43rgeIIf8bFKEOlcQmSvuUm5jnwfYHi0/ZyZ3W
	8hgcs2doQM9IV0zd4u1G8ieae+NTDdKHikItdt/NrbyCTbWbDULW/Wl18umg08YgjfVtnC/o4P
X-Received: by 2002:a05:620a:4712:b0:955:bda3:56cc with SMTP id af79cd13be357-9562ec8f610mr3816852085a.83.1798480559443;
        Mon, 28 Dec 2026 09:55:59 -0800 (PST)
X-Received: by 2002:a05:620a:4712:b0:955:bda3:56cc with SMTP id af79cd13be357-9562ec8f610mr3816846485a.83.1798480558876;
        Mon, 28 Dec 2026 09:55:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a7c5sm5314548e87.74.2026.12.28.09.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:55:57 -0800 (PST)
Date: Mon, 28 Dec 2026 19:55:56 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: River Zhou <riverzhou2000@163.com>
Cc: vikash.garodia@oss.qualcomm.com, dikshita.agarwal@oss.qualcomm.com,
        abhinav.kumar@linux.dev, bod@kernel.org, mchehab@kernel.org,
        linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/1] media: iris: fix SM8250 HFI Gen1 decode EOS and
 add VA-API
Message-ID: <lvbrzf4dhbqshivswqyc2j3rleyutcntxcvlpyjrs2kjwwkefs@okt7yzzfwqqb>
References: <river-v2-08-media-cover-20261228@163.com>
 <20261228162350.6602-1-riverzhou2000@163.com>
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
In-Reply-To: <20261228162350.6602-1-riverzhou2000@163.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA3MCBTYWx0ZWRfXwIFyCOsvXRxc
 XHKy1Ud/lsuBE7Urh1ydnWsya6XyicSU/eEtNKg4mADZ6S3Lsq2vlMFJDErQQsYfeVYFDtmnOFW
 giibnErgfKjaHZePS5WDcD/zhbhp/oU=
X-Authority-Analysis: v=2.4 cv=OojaWC/t c=1 sm=1 tr=0 ts=6b32a2b0 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=Byx-y9mGAAAA:8
 a=cUwr9a_Mi5MtUGE6glEA:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: NuJY7sNNhl9ggSFB9LtzEabSMo4GsB7p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA3MCBTYWx0ZWRfX8fJlWNeDWDM8
 LjjZsWxnPJ56QNeeh4Ugdl/RMl2yuL0X5EXCXt2muu5DJ1UgHCoRG8/K+O1zi4QC5mSeLu/2s6L
 9/R+Q15mrXfzLV7kQcoaJcxOUjlKSRcEDFzxqQMm3GHfjgVyeoXtmNserHFFp2q0nbB/byvPlj3
 wkkY1ZuTRS72j7QrzLcoPf9ydT3D/4lI4jv7k8k7ZWxu+yz/lZb+Jm6Ik0zxCvk92vKSTV0PiL5
 tN6GmmizlArg++3myBRVQLqxl2CNIuVejsZ6yEpJiYKHSYRxxDL1qmvRRDDLOUSLU0EqOUczjEs
 F1pMujO2HF10rUxrO6XR6C/Say0xn0QnDz1kHGO7LvVNV2jddwxqUhk+61oJgsMjOtvBxQd704/
 yRRJoMaNU50qWR8kqVnxDFQEVzlXZWzqcNl06yKjx0JgRfNCUxmI9c1a+CC/l0p0z56w7Pu57Re
 Q08gD9nJ608wBjwNwjA==
X-Proofpoint-GUID: NuJY7sNNhl9ggSFB9LtzEabSMo4GsB7p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280070

On Tue, Dec 29, 2026 at 12:23:50AM +0800, River Zhou wrote:
> Signed-off-by: River Zhou <riverzhou2000@163.com>
> 

Missing commit message. For v2 please split this into logical changes
and also write a sensible commit message for each, descirbing the
reasons for the change.

-- 
With best wishes
Dmitry

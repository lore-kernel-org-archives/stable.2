Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026144;
	b=URECtFcepbpE4+XsjU+J8rkuY+Md2vgPVHkxWzexPAVmEb0vELrC95dQs4skgJBcU5tZ
	 guoC100+GCSm3GvRX3aeICfupi36sbt/e02F98tBPin1P2z0C9/dAmIaDqAjtJ+e45cay
	 Ki4iyT9bh945wOQLf7pJKkGQo5D7AIn4PWGOAWggXPen1GHKcFVlzXyLf0+PHu9BHqiHG
	 sVb/r75is8okCu0Gv9EQeCNqY2fUtJJ5WvxvTVyY7maE+zyJ5QP8B7H1xu+LMuAsWkw/T
	 gS1CFpZf6bwcbqtlroN3FOA/QGAFL5D/cUd/ZL6ikF1WCJNoFw7s+/SUsmdIHVVnfKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026144;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FgC8gp0E4/zzeQdSbGKtaQHE6Da5NVYrtPPJK4HGfJM=;
	b=LIds0ZHLtsNNdprHtizEeuQ+9XgjCkZTsVOuqamgpWfWL44u1KvXROpg+tD+DdtCE+DX
	 N8bha3JCxjfKN3zOl/E1S4D/YhtKIaS/if1jHOs9hwINbquaRUGmyMvT5Arq2haGPUwyF
	 zmnwluyFiv1jGZvBFbTycpfM4Aym23L5OZABntZBE0w7XfDO4SHsacPStXybzlX/msmJs
	 //nZFzXSYBjXbs80KHH+SssSnZQvVC2kZosKNJJu03BKDNI6o8fwnncr4RObGfK9mY4o7
	 ZiHcOTh13nSLJ+qfnxUJkpxYq65s0wXuZL476Xw8Zljx2O9HeqnUmrWTQ++JcJ3CxhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K5QWg0xX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wv7EGKiC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 669BF606A329
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 669BF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K5QWg0xX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wv7EGKiC
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GnA61714158
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:09:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=FgC8gp0E4/zzeQdSbGKtaQHE
	6Da5NVYrtPPJK4HGfJM=; b=K5QWg0xXpvXyzezGIjA0ZVC0G+aumqLUZmeEXdTM
	KmjxMN0+TFfBHdMJqZKfGpSXPGMCbcTjuc6yQdPSyqwkv3RVng49WxHFaGm0RRaz
	RD1M68Vp2/a3lNO6zHGgwtyKeHqE43sc/bknCzBnsiv36pipoejlk4IEGXl4QTrh
	339IzfBzyAJLlUUif1Dwwe4Jcv/ZHWWWQcJx8VkLaQKszoH9DvNU3g5SA/XkGa4f
	RaYu42W4sRBGZDE3mK7LBBr8IuF9awqpKBKGeZdpKBkj4G8Thtd0NGO8ywtUTpRO
	n37KV9TaK+UpjlYNTxHV8akeu2kGVDD8WqoNlzslTclAwQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q635arw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:09:03 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0381f07a0so103698955ad.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 00:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796026143; x=1796630943; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FgC8gp0E4/zzeQdSbGKtaQHE6Da5NVYrtPPJK4HGfJM=;
        b=Wv7EGKiCcd2jrAIrSTK4QzZHvUDM8Yh/JnBDpxTdJKehDZwmGTo8g0BD0MKrt7LLy3
         1fuMLyo7ZqgvncsS/OB/FB1l8gVVcb9YZV1ctDbBuku7dHmxGrSrIukjWwChxdlhh536
         JdbPpBdZXI0wKKCn78DCBF0r8BQofILyP9sS9EWAbpDcTjUWp5EDZbHPZ6t1SBthoQ0N
         bfJz22Ofj6K1umls3EdMUAimnTMUrl8xFh7WplU1S6oP4umiJD9BQiXgnmU41S4FQQiF
         gocZxDsN1IxbWofhPN9a6f8d2Q5jjBMIJdtnz1bkaRwWLMlKvFCJSL4dMJcD4B2OfIYR
         0mDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026143; x=1796630943;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FgC8gp0E4/zzeQdSbGKtaQHE6Da5NVYrtPPJK4HGfJM=;
        b=LxyBtZaLQQ/+JogUiyv7oV1+U+0RLY7RRc7R7dLAxNYWmTj9ox6j9F33BWetBHR9j6
         NH7/rCB9ihTAthdiXbnkRNmweqHHfg79xtIFxMjQsVTKNgRc4k/7x7vXQ2TJpQH5JgXE
         rSGCVaq/O6jwTwZ5uBIieDn4jVq0UbdGlVMH4Hv4jEYfpVsEBkEjCaNBH0tOzgxtp3CQ
         fx5UpRZQKRYoS7SfrhsEI2+T78PmWw62IfDTsfLMeYnmLfpdJ8iencS3y4Go8X+u9HXn
         fms27lJU4Kc5cf8e5BDgracAi+YUSy6ORy6yRbom0VA+qVjlNwbXcMr0hBs+GfP9UXTS
         qsVA==
X-Forwarded-Encrypted: i=1; AL+hErFdBt/ruPY8j/gy9d5xfFbD2Wy2/yJXWia5mF7XAQL+9j1b82/kIGBPKgXB7aNLvPAogITNHjg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8d/cYCd1d7uYZ0t04fEfzwgw9hN2xaw2D6rZPZ/fpKVgMIKZUT
	rGrn/FK7odXNj2xILDY0CWLpLbUB7CqWAihtDp26Wey0orws8M63Mmfn7T9DOTSRVd5q6AiENFI
	mdlC/LTQlZ61R+lFMb+DhzUOqUwJDOdA0lLYVx4dMhbCktp4eMUA83NjWP64=
X-Gm-Gg: AZFdTZdwKHguLkZL1fF9cY8wQuByfRNmAoqtchgE6zE7+kPkj5NWrb16fDQji7R8pPq
	RKze2oC3YDdjM34sHng2AvlMbaA+64SCGoirpIFUlBZYKBT6kb4hBlFT+rmUleM3H7ZgymFfLXj
	nOPVM8faxqfFVcSeazoihwkGudwy0H9Vz9bYK2KTidORw7jQNONTtNqjZZtzFwy/PRJLdbP9fxp
	8qOv7/fPk2UvcBRSS0Yp0UYGoKicO6rHhtOMgNcPOmUUUSMU0xmvqeJrvisttrBjjdbuv8YryAL
	rJDIoPdpDkyuz0XgsPRms0yPUjizr607hVkQVFNemOMK++mSXBH8gakkI877ucREUiyhMshkQ2M
	9QisZw6wWHcJI7OoRKWi1H0UZi/VyrXRAnRDC4/HAzyrIUV6qbrVs9eHrX9U2oSeGkhinSTV2bx
	sA6fj/32lhyV5e7rmq
X-Received: by 2002:a17:903:1aeb:b0:2f0:a586:81da with SMTP id d9443c01a7336-2f0a5868268mr172896685ad.0.1796026142708;
        Mon, 30 Nov 2026 00:09:02 -0800 (PST)
X-Received: by 2002:a17:903:1aeb:b0:2f0:a586:81da with SMTP id d9443c01a7336-2f0a5868268mr172896535ad.0.1796026142258;
        Mon, 30 Nov 2026 00:09:02 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f07877d6afsm132657865ad.42.2026.11.30.00.08.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:09:01 -0800 (PST)
Date: Mon, 30 Nov 2026 16:08:55 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mark Brown <broonie@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Liam Girdwood <lgirdwood@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] soc: qcom: apr: Publish GPR callback before client
 probe
Message-ID: <aw0vFxVaZ4Y0eRYU@QCOM-aGQu4IUr3Y>
References: <20261022144130.2443667-1-mohit.sharma@oss.qualcomm.com>
 <20261022144130.2443667-3-mohit.sharma@oss.qualcomm.com>
 <bfd794ab-7c62-4627-9c96-44a8a3bf5d3e@oss.qualcomm.com>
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
In-Reply-To: <bfd794ab-7c62-4627-9c96-44a8a3bf5d3e@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfXwAdCiupXPXW3
 ZclSBaQEguTFalhKHec+ry/a3HaggWMQ76S8oE4PIDmHENvCGjIx/sl9cM8IbA4tfogM1cRZI5g
 JX8IWibWBc0hDerfR4qoWXtxxqqqmIQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX1Ysj2ATQW40r
 0W9MfKUKnYe5HGxNod4Ld6zKmbrguc2BbHYBfnW+YNZfVVVnCeAPopeo7x7Y4Wz66Jx+ZA7VBPH
 GJMv5Kaqdm9+utYa2a9Mlr9Ltxs0V1l3PrXARg7ZlgrAIrZAkuuAMHIEAmxleedOufNWWvAtU+s
 fbOBIsYX/slsaECfFm5kQE5zso5lGFWBKPUsucOvEZYBIKlX8KHFhG+VpVJMPKcmZkOByWhGhKH
 ToB+5UBcjY/BuugqwHuB5+T5Pi7mIGJiqhGskXS2qIOJDwPDB0codnHAG5qlFvX3aZ445XmZJDu
 bAHx9XBCIHE7IZfi/ZD7enhXrKUlwSLbCahoNJjUHx5v1cvwLKM4LckoVEMS9/C4zxWRIJzJRcN
 vtyzNHswk2eYyRMQH6tFfqXzh49JpwhRVKpwwl8m8gw1fjd4MELSLf1sOIoMi8LUDx2Wbp/l/GD
 xN1qM55pzc3iLqlPGvg==
X-Proofpoint-ORIG-GUID: cILSNE8rge_zeguWKfjTXq5LeVQw7j1W
X-Authority-Analysis: v=2.4 cv=WtO+otfv c=1 sm=1 tr=0 ts=6b0d2f1f cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=8G2HQ0P9srmf_d4daVkA:9 a=CjuIK1q_8ugA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: cILSNE8rge_zeguWKfjTXq5LeVQw7j1W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300032

On Sun, Nov 15, 2026 at 10:00:40AM +0000, Srinivas Kandagatla wrote:
> On 10/22/26 3:41 PM, Mohit Sharma wrote:
> > A GPR service driver can issue synchronous commands from its probe path,
> > or populate child devices which issue commands before the parent probe
> > returns. The APR/GPR bus currently installs the GPR service callback only
> > after the service driver's probe has completed.
> > 
> > If a response arrives while the client probe is still running, GPR finds
> > the destination service but cannot dispatch the response because the
> > service callback is NULL. The client waiting for the response eventually
> > times out.
> > 
> > This was observed intermittently on Qualcomm Lemans and Monaco platforms
> > when q6apm child probing sent an APM shared-memory map command before the
> > parent probe returned. The failure has the following signature:
> > 
> >   qcom-apm ... CMD timeout for [100100c] opcode
> >   q6apm-dai ... Audio Start: Buffer Allocation failed rc = -110
> >   snd-sc8280xp ... ASoC: can't create pcm MultiMedia1 Playback :-110
> > 
> > Install the GPR callback before invoking the client probe so responses to
> > probe-time commands can be dispatched. Clear the callback again if probe
> > fails, and preserve the existing callback ordering for APR clients.
> > 
> > Fixes: ec1471a898cc ("soc: qcom: apr: Add GPR support")
> > Cc: stable@vger.kernel.org
> > Co-developed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
> > Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
> > Signed-off-by: Mohit Sharma <mohit.sharma@oss.qualcomm.com>
> > ---
> >  drivers/soc/qcom/apr.c | 15 +++++++++++++--
> >  1 file changed, 13 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/soc/qcom/apr.c b/drivers/soc/qcom/apr.c
> > index ea7f83916d8d..829e5c8fdf98 100644
> > --- a/drivers/soc/qcom/apr.c
> > +++ b/drivers/soc/qcom/apr.c
> > @@ -365,13 +365,24 @@ static int apr_device_probe(struct device *dev)
> >  {
> >  	struct apr_device *adev = to_apr_device(dev);
> >  	struct apr_driver *adrv = to_apr_driver(dev->driver);
> > +	struct packet_router *apr = dev_get_drvdata(dev->parent);
> >  	int ret;
> >  
> > +	if (apr->type == PR_TYPE_GPR)
> > +		adev->svc.callback = adrv->gpr_callback;
> Why do we need this check?
> > +
> >  	ret = adrv->probe(adev);
> > -	if (!ret)
> > +	if (ret) {
> > +		if (apr->type == PR_TYPE_GPR)
> > +			adev->svc.callback = NULL;
> same

Hi Mohit,

Do you plan to address review comment soon? Otherwise, I will just send
my version of the similar change.

Shawn

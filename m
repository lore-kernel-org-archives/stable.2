Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851714;
	b=FlkyhtOFWqahiJIU791wZDmkOd++SzpL7QvPJ7TTSIhrEKrzzj+gU7mOcRY6mrJxIWR5
	 76zmXGX4jmIzZzFyfXEFDWfSfiOt2/593eo4cllBGqikiXw5Pzpt4BXPjw7rDlix0+Cd2
	 ki6mbwgbfZgnES3fNGtP+/4Rsr8KTUiEp/Np5NwGz7GeFML8I/mA4QNc//RUo8J2SIbZe
	 DnUKfpJs41i7f8jR+RYPuNxp+znLm6CU5JgGjAPpFV9Q2NETzA6a2N+dekQ9xJGo0OBH7
	 nr7Y0Tt0LLhlxpxq0jQ/Mk9lleuYZ/NornO537/oaAqf2owzHuoAZcKmVTZxwS6vw7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851714;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F+vaqfAPK88pWefofeKUwPyz0GmGiTgh22wlOYGbJrI=;
	b=C0y4dZN+WBttceD9lekXVMsJO38VbpRu5vKWtVhnCMwS/REJezuyP2ec+n+AWMOn3xOQ
	 slZKbagbxF1pvTNMTcxaDRlrS1tnYyzp2xsqUIQdaq5JgkzOYSzMYOUyhP9Dbm+P7xeF/
	 /swaw99CQAjD8C0DmbD5ugW0GNqWe3dB00K2uUj7FjfBomf7TUpqfquzUj3YZaJBWzRfp
	 yyRccOd+WVphsgVf9zWop+Sh5st/GNv81kZooEwLFHazfV/DTSE8Z9omHXsMr8ANybklU
	 SvmGaFnSzNURkqiVPsKueC+qHxpg72qcLy1qDhPuF8YJ7CBirXJ7Qrb6RRM/i37I3KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=glfdxJXl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ns1DNDuf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22CCA606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 11:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22CCA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=glfdxJXl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ns1DNDuf
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nd3X178629
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 11:15:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F+vaqfAPK88pWefofeKUwPyz0GmGiTgh22wlOYGbJrI=; b=glfdxJXliz7cxQ36
	dt60bcAHvej5D6huUFajs6zhaW8Nugx4n9vdy2ny8pgkEAXE7C4shtsCXeFxAmR9
	mPDzmioKTYoN3/N7Gzt9K6sbUoYrI9txP7pybg8YG/ISwmfqoZEuDYVVzIEbbuRN
	qJMwJwNx4H0slw5p2QHKarp8/UvxSfVUtJb6oY6x4wRPkI3cnPaDYRjQOiJozSDQ
	TRCIh2jzEUpqh8Fwq4EOIuxONMNTOQrVzblORJ5u5EtgGUXdBSzejYYCSeS62JHs
	RQPFIiaJhjlJOYRMTReyzqoNRiOYTFYw7F8JzhsJ9aEB5PeQlm41WqP9qnjLEB/K
	te74nA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpyuj0t2s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 11:15:13 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e8dbc494bso123493985a.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 03:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797851713; x=1798456513; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F+vaqfAPK88pWefofeKUwPyz0GmGiTgh22wlOYGbJrI=;
        b=Ns1DNDuflInwXbyQjQ9MJctKu3UH0GJaSskb4fgSH/F1SvGsDWsjDMTqypivrLQ1RP
         QR1HFEjFhiYzob22OD4YaH4KOMlKKH5y0PRaDYpjFsfZcGCp5DI9tenkZBfqEURil6yI
         MCpTnRKH+bm/b5D0oYjXUYtS+4xWSabUaxUPEeqJxxplvIPwiVs3u4y5i4MOjEFhFQLF
         Ul5AMv2MBB7EWs7di6Ew8ZOzeBkZGvVWnUTvuu/BGWhkmKPIfGIbe1BVtK0IkApVpC1g
         Cb7N5YdSHZuTH+s1cuMzTmQInt91ZabElNOg0RJXLf1gbF9RPXaWPZ9soGXqoJn5zREk
         whYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851713; x=1798456513;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+vaqfAPK88pWefofeKUwPyz0GmGiTgh22wlOYGbJrI=;
        b=GwVy4hsarVv2345jRC7/s8iF6ZOCEOVRPm7YRM8fWi+e4xPO/BCQ2I2Xcyp/pG03c+
         KEG2nKKIi1Vp1oHGzm+BpPdBNDNFpj3xOoLgnSVdSxn/C9vcSFDCK/T66heuTaU0aZU6
         VaZAdMMfMroWokAjRYyKmzf108hinQNSen4vjxMxxEAdEriFrN8fuVEtEjM8AtHHiriq
         O5i2K6SLzlrDSpuTO9te0J0W+2gaVs7rVMrPHzD2/bJ7BGSzI5EI4G3uYaMlud7e+Xk3
         ee+zvsi169DSbsed4V+EWaqLkSMdmNss7BzP7wp2VWV1y9SEGRnpIE0lLWCwMJs8oq7U
         hneg==
X-Forwarded-Encrypted: i=1; AL+hErGxtTCdDKMwsTNzFIWAIeFXccSrvI4M5JSrk+gOAnBDfDNduD96ll9KObI6MiLCTdwy0HShJdY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPilVdToMqqkxWz+viIqXMmiB+jHqWOcscVfPHEETRBB7MWm1z
	e8d65UMjyf4AJo+P0xYYQlpyOkSqhk1OnaZKlSjck2eMBGhuGwPOkiWu5jzOnrJfOnA9rgQSDxZ
	eiU6e/ou2re+S3vbOPyEGfgrzwLzPViFS/fCJKd7swQJEeke51bChrMstk80=
X-Gm-Gg: AZFdTZeC0ofm/VVwoMGm9sMVLUdda8MYG98cfU3dtW+iExPldZdrgUJ41G1rG4GolxO
	cR49oN9ulrVwFbYLbzZ3Cc90oCiZ/7LhyBe5VYiA4FHbIh58xijZCJSex47My7ADv5Crb/XMEs+
	o74y05iYN8AIh3Ut/PECSnDZy8QHO3NqvoXwmUHJYTiAx/8fQcu3RAUd/dB8JEMzmBXP1kQJF5W
	pFOgy9eMxWaUlms+trppYLeYQPSOFMTR4dGqozY0s98Au/4M5qSkToa7BAWxhyl0AFDPCy447iB
	9DfbPhKTNzyaZxzMfLV7lHwHz8QY7o3cX+N0r1lhTxn6PZ609diIynwFzzD/41P1SHNpbo8mncu
	ivs/s5xqo+4w4aQ9zX7+UqXPgJ2zw1GU2iqXpc4NB0x3F9CNqBZOdpmjCEKNs3zfdO2OGuofv1q
	69oA3BeQ==
X-Received: by 2002:ac8:118c:0:b0:55f:df53:2577 with SMTP id d75a77b69052e-5606a6e12afmr122904371cf.5.1797851712331;
        Mon, 21 Dec 2026 03:15:12 -0800 (PST)
X-Received: by 2002:ac8:118c:0:b0:55f:df53:2577 with SMTP id d75a77b69052e-5606a6e12afmr122903711cf.5.1797851711642;
        Mon, 21 Dec 2026 03:15:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f608b1sm1893642a12.13.2026.12.21.03.15.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:15:10 -0800 (PST)
Message-ID: <b5549bd0-c894-4450-9b70-c923865e3ac0@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:15:06 +0100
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
Subject: Re: [PATCH v3 8/9] drm/msm/a6xx: clear the GMU TCM retention on
 destroy
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
        lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com,
        sean@poorly.run, marijn.suijten@somainline.org, airlied@gmail.com,
        simona@ffwll.ch, konradybcio@kernel.org, akhilpo@oss.qualcomm.com,
        jordan@cosmicpenguin.net, antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
        stable@vger.kernel.org
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-8-edc3853202f8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-8-edc3853202f8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A4/5rKWG c=1 sm=1 tr=0 ts=6b290a41 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=6cH_ks_9R6XxXeiha4QA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX/YwwMKELRvKS
 BqUcS7GOKG4JBeUFAmg6r4BDpMpJs7Yqte3VwEVEFmgqtD643RMx2NISXbvfV1xMWEOV4uk4/Oz
 762uBkjRjf39fu0FwcL0hjMpuLxWp3q4KAJtuVx+VZQWFmdnzwR3TLs4x0Hpi5VUA/FgV/gJvN8
 E+Xo9rqQ0V4N0+7dDaMywcd9FTV73FuK6yubDPq8kxy3Mb34slLEOwuAJlvWL6YkxUWCmbOIfAg
 IQuC2cE63MnMfcymm+srqUzsDElYBuhBtYjTK0a2vrYVehii8nGQjBduRJF5y5m0dPuo9cXdFXx
 WcUdx/8C4JMqQSlL4l00ixSlvHxXTwJrXIbtY4K04EP1R3u2jQwMAUDTdGggEkV+Ob/IJwMc7Ts
 seMho6ZFmTcnf1eX8qXyizoZ0X1UaviWtqnT1/26yrrcHT8oVFGaTJazajxFNWPr+DaDAwpFr43
 KdS8Zoj1wgr2+OSVuWg==
X-Proofpoint-ORIG-GUID: x2J88LyC3P8oTZS745kUr2SHlkFVRnCM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX8yAUTZi1XaZw
 E2BFctGl4D3mtdXfESN8u+y8fkIFO4Fy06gggx4QFq99BceMl6291meMi+fsyuWDFWwTQSNE5SR
 2xW9+AbflV+Md5vg1P80zCtiIcvkFTk=
X-Proofpoint-GUID: x2J88LyC3P8oTZS745kUr2SHlkFVRnCM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 adultscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210029

On 12/21/26 10:11 AM, Yuanjie Yang wrote:
> a6xx_gmu_resume() warm boots the GMU when the TCM retention flag
> (CX_MISC_TCM_RET_CNTL on a7xx/a8xx, GMU_GENERAL_7 on legacy a6xx) reads
> back 1. The flag survives a GPU unbind/bind as long as CX stays powered,
> but a warm boot skips a6xx_gmu_fw_load() while the icache/dcache/dummy
> buffers of the new instance are empty, so the first GPU open after a
> rebind fails:
> 
>   *ERROR* GMU firmware initialization timed out
>   *ERROR* Couldn't power up the GPU: -110
> 
> Clear the flag when the GMU is destroyed, so that the next instance
> starts with a cold boot like after power-on. Skip the GMU wrapper and
> RGMU, which have no GMU firmware and never use the flag.
> 
> Fixes: 4b565ca5a2cb ("drm/msm: Add A6XX device support")
> Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Sashiko is concerned about races on every patch touching GPU..
Please check if they're real

Konrad

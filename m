Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387560;
	b=R61CUvJ8bawsBCwvIik9JbOnZxwuIP7e4fsIucUJVI88BtYu/seUShq8HD+I0wCXp0Mo
	 95e59Jw4KJilXplYsDMFax4RbG1IE5trHmVMQ1hHFKxfTpYkgw3r4NJmWfZhD9+dIek6Q
	 fkOYzJqHylKuPWaYoTNtmWjLbs0MgURhkfcI5GxY+onPPJ85Kmpp+FACUYr6FeGrRqwK1
	 LQgqMLZ2IdVrGmko25msE92hucOudo320mJWg9J/eeiMjfxMNRc/6vEpmTC7wXu+p2oRG
	 CB/xTxsiCktfANDu6gZI7oZo8K7OOUnCOeVQ3OxdcgQEJJrzAMtF4igvIVnW89oCasA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ya48ocQmU/OgE0/JjO2X3qJQfwDdOrNGe8esPlaqy84=;
	b=LgspilJ7fpj/Mj5Jwph0y7J6siuV4HRHspgqpTzTPKUDO1K+2lLTMCSK7X0exRyZCSak
	 83cBRU3qSAK1dCQOziURP1NP3yAH/WbDvtVCLkcIu8SnVJHFVJknMpSh0/58BYZSOz2n0
	 jA24nV7WQ7oCEMIA3CGHGXCrAAGo6qOVXsEvqaBrCKlfoqR1e0NIMjYhNxnRkl9ODdGM4
	 4UK2mz1gGvCeyzDfuBAnaQg1/hLw/DXTObU0yVSbxanUT+3IhajNFtmotb9HK+/wYj5Sr
	 MqUjkpQ92i/zFCHy+z+9UhCQ6Omj7ybqG5/GpZBinOZUhdIQ5Jp4YAvaQvTTzQYfTXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PxfeQP44;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WVZaDmMD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74E0606A324
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B74E0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PxfeQP44;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WVZaDmMD
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bT421573751
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:19:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ya48ocQmU/OgE0/JjO2X3qJQ
	fwDdOrNGe8esPlaqy84=; b=PxfeQP44aYqHCQ0T20nZ85f0bfmQitztHb52+QeM
	VNWL/OsorwjJZ1dIdM8mNHiK1fHlROWbfVEGjItM2lAAPVEQcXqCUp2K7AN05ACL
	fGwXy1fcEJzUN5/kMQW4001H1LoFOn2j2eS45EkhNBvl0jEglQ9YknDxZKu9kT2r
	E+GkrMnnjb0u+No3UAErp1w2jmZCCaF5ybQye2D0p97IwJtw3IxM1Yve2sx9chII
	lXQpy7YvEt95kypbYQmIuTOU69vNKbgQzwU4cdNrjwyDMhQCyfF4r3e7a2C8h7AY
	UrDksFyKV1tg01gAJbVlrX1VsvLJ1nB2MZ8QTM50S4bl5g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8td1k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:19:18 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a4824d836so2679650eec.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797387557; x=1797992357; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ya48ocQmU/OgE0/JjO2X3qJQfwDdOrNGe8esPlaqy84=;
        b=WVZaDmMDoZEvnfYFJoMdoB5zxzIUc3xRVoUVnzFrRVMJtLDWrseYvuUnF7HdQBMGNo
         1HoNW9gUa5VWalj/EA0jaIkolglZAsBUB53fmiLI89zcwAp1vY5DF/XTH046rNZ+noIg
         Ali/YfNOdn8BERb0y6za1ZN4aWLte07CvBkCIhqqimGO3HGf6yHRKJlDwgMjFOFVCLQp
         sZhUJ2BBr/6nZTQ6va/GfVx5Kmbt+A0p0wYeXjULjoTNDW5G6hm+N1/2q+Lu7hV3OfSf
         r2Y8CTdKUvybmLikr1LCWXYMH02q77n2Xf1795tznyVOyLZbbv6sEOzFjL0hK9dsMUtY
         kAIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387557; x=1797992357;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ya48ocQmU/OgE0/JjO2X3qJQfwDdOrNGe8esPlaqy84=;
        b=nenn4utjMJ5JDue0ETkB5cqEt2S+uZoTYdMFF7XDhOGJrccFbr4vIxV0JpNO81H6do
         ZDBp6JxsT/deph/A8M5jPxTl4AEj9XHArLthwXA7pB4+BnSnn45g7YLCqUKNq7oF926t
         XasoIiOBtd1TElX8gS3vDq1RQT5md5GkWJaIm0OgUEax7FpWOiiQUgG5FIenkszWqEW+
         CZlxPqKGDL/Kmcm2g5ojI9ES5YbToOZ1+wkjle8D894p7uu3eSDOk0SSbuREsFl5t2LL
         RhjK5D3hDNNgjWI5hQbLVqC5iu7pca0BryJ37u1RyvKicGhHxXBIzNLt/R7HPAR96sys
         Nirw==
X-Forwarded-Encrypted: i=1; AL+hErE9z0pOVU7dz0KJmYtWPQpy/10p484Za+Fal/oDYrhIZ29wLYJzn7cU3dan2UJZxXQ8erPlzYg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4x1OPpuu/98dX3FyUbDcmu7EHEGmKauJ5ZZuZx12Cx9Ibb69U
	OW29rEQ0YE38lxDO8SsWGVbbaalajCYIqZCizxBD0F6T9R9ZRirU2YXj3Y5fs5rDEyA+DGfZbl7
	g8X1bj+7WOSQMzGC5xRUgx+3PBV7a1s56aoF1qFJ2M9Ibf4+Tdo016pl+DW0=
X-Gm-Gg: AZFdTZcy7bOdptc15vV/qhTszU/X421ZUFcqFPCm8+akKUaUFmE+Z2MWSld+o/Tk70F
	KQB73+WptbxIBiIJbRnYo6KwtxUyof+uv72T9roGH2eh7WfjFxb/HfSB4kiRm4SKtF43T0K9Nr+
	m9QhiyCjpXu/wReOyp7Anrh8CTzqX/ie3r12Nb4vZ0lkbGen34ks1No3hPEnbslK921keIyCCd2
	F77xbCS/N06WgQJPNPEyMk01fdUQXyvsNBeDlzzgEBb6tssx7ez6nJGvj0YMjQHTx0k0Gy1B/oO
	ZWUSZs7Bt4Wa3oZVCEye/974tCxmLXXwV6kXLbbmtGGTlgZDy/9CGaXZX8jV3KqZw6IqWxAvFL9
	AyxGz4V6yclcAS5anFZ2ReqVFPLCKiJbW3Ey70gqdrpzIw0a2hxbjJPIJT9lV0bLzTBh767RG4p
	UJOjKS0HKXC7uiP1i+KW7w+wDXLdKFk0srSJBLXyQ=
X-Received: by 2002:a05:7300:3b24:b0:389:e910:b742 with SMTP id 5a478bee46e88-38a57807183mr809989eec.32.1797387557299;
        Tue, 15 Dec 2026 18:19:17 -0800 (PST)
X-Received: by 2002:a05:7300:3b24:b0:389:e910:b742 with SMTP id 5a478bee46e88-38a57807183mr809959eec.32.1797387556726;
        Tue, 15 Dec 2026 18:19:16 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3cf81sm8229673eec.20.2026.12.15.18.19.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:19:16 -0800 (PST)
Date: Wed, 16 Dec 2026 10:19:06 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Antonino Maniscalco <antomani103@gmail.com>,
        Sharat Masetty <smasetty@codeaurora.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
        stable@vger.kernel.org
Subject: Re: [PATCH v2 4/6] drm/msm/a6xx: free the preemption and
 pwrup_reglist buffers on destroy
Message-ID: <ayH1GrUIoTm8thzn@YUANJIEY2.ap.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
 <20261215-dpu_unbind_rebind_display-v2-4-c54133fdf882@oss.qualcomm.com>
 <e362c7df-0622-48ce-b830-1f897ce38e86@oss.qualcomm.com>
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
In-Reply-To: <e362c7df-0622-48ce-b830-1f897ce38e86@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b21f526 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NUwog3nIsQywJ4i4n-QA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: B6BOTXhH0qyZQmZl36iUyDjiktFrktsT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwOCBTYWx0ZWRfX+jeRu4rIIQct
 LQoi/0MexH4Gjbjv6FoxsiEGijgg2tsWCn5Uy8jUMPhkukVipwu7wxvofwKDfNNVt+rFcoMnCtZ
 itzbM1UasssLhEuAi/hfhjsPqlISr88=
X-Proofpoint-ORIG-GUID: B6BOTXhH0qyZQmZl36iUyDjiktFrktsT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwOCBTYWx0ZWRfX/O2wjJnwambj
 lVoun/pDMb9BD0gYZ8x4YwY3cGgFpgotAW1CjSQzqi4HAZ2bfJRa4JN6ddfAB5q6udLxuutD0QK
 M8mX6RMmvuVOLkv53jy6LMix/VOU0ebauBnPMHM59eGMTP5J5hxWTBua5xfgxoSxs0Noj3nYSxC
 9cr8QEPwBwXnUIkKAxJypR4ZWChYS+0CqBMGG/lS6o1LsN8+nEPZljcciIMF3uGRXXpOM69xrhm
 Kv3ByBgULAXdyeT57q+lr010HF5eP7LHcykvvkJ+D3ldHZGuLN8ldub4MnB5CgB8GyUH3SQAnRB
 OMRJADDt57JNm89zlUB+xwkxtzWxJmPnPRftTb/JbJuPK41Wl4FA0euKnmDOsfnxrQTipyElSFu
 jtMXwWRdQZaQBng2tu2HuLLdCO1AxFo+v+RMalohUVHfHdRC5B6ntwimCueho5H2W/Vu/SNr5/v
 AZ2PHOwbfcdz4agBzcA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160008

On Tue, Dec 15, 2026 at 01:13:09PM +0100, Konrad Dybcio wrote:
> On 12/15/26 9:19 AM, Yuanjie Yang wrote:
> > a6xx_destroy() never calls a6xx_preempt_fini(), which only frees
> > preempt_bo[] anyway, and never frees pwrup_reglist_bo. The leaked BOs
> > keep gpu->vm alive, so its SMMU context bank is never released and the
> > next bind of the GPU fails:
> > 
> >   failed to bind 3d00000.gpu (ops a3xx_ops [msm]): -28
> > 
> > Free all the preemption BOs in a6xx_preempt_fini() and call it, plus
> > the pwrup_reglist_bo release, from a6xx_destroy(). Allocate
> > pwrup_reglist_bo only once, as a6xx_ucode_load() runs on every
> > adreno_load_gpu() and would orphan the previous BO after a failed
> > hw_init.
> 
> Can we cleanup as we fail instead of a "if (maybe someone allocated
> at some point)"?

OK, will fix.


> > Also shut down the preemption watchdog timer, which would
> > otherwise fire on the freed a6xx_gpu if a preemption is in flight at
> > unbind. Do it first in a6xx_destroy(), so that the timer cannot trigger
> > a recovery that would use the BOs freed right after.
> > 
> > Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
> > Fixes: 50117cad0c50 ("drm/msm/a6xx: Use posamble to reset counters on preemption")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> > ---
> 
> Sashiko is concerned about a possible race
will check this race, and add new fix.


Thanks,
Yuanjie

> Konrad

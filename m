Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387359;
	b=IeilxA4H7jfPq15KoNAjwPKCdB5nDTmr0A+24JzqSXYtoeMBi5Iy4DDC/fxiJ/dKOR6h
	 DKUtfevQkrffhsnqjGZiEW3XSBWQet8/vlFIrp7U93vlCTNgC3fcOvYQ065WdcIucWY3c
	 3R/B/G7dCoWkUMAXsB4dylJR9axpPZrYfzoFtySoBxPWoK0vhDFWECkOWhL7FmC5G/mAn
	 CShtUhWVDOMmW1IZrpLawaHxGOVCVyVJAK7bU6Xg+jupuPrw02hX7H3d6HIAdVtZeVZS/
	 4gkMWyoEuPxgfuCXr7fVWWmj7bg2AKo7IYYOuUa8+sad4Z6E4g7mxHkXcRSy8xOckAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387359;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ke34CG32U3YkrK6BSd/w63ZZMzdeCU4y3s2//svT5g8=;
	b=cXEIq850TXQk5TL7+sulrWAUbwOWgy3X1W9Y1hP//X40dH4Dl8Aa4B3ytqrhFO1t7KDU
	 Um8vKVmqRDmBlohI4KEGYpg4UavQPLcedAqkT9+i4XoW7HjEK78t0ixamem9QXKN6Kula
	 1gb0ZkAwe7Oq9CHfAhgJu6Su/OQPwWw/0FCxUKIpC+1kVc5B8ivDntJ0VG0vycNZpELsC
	 GeeJu6NmcbUbehxRAm8mwO8eR8k7QWd2IhO/5xjVfNV4e27xgEdor+tG0X1iZCMUJz92f
	 sAGswDSneSt9n1T9vdKKv4CtS3slWMKgxfVY5Et07uK5nsw7OIdyHy3Jw1lcPZm8Qtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CkqsA7OU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hpGj10SI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07400606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07400606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CkqsA7OU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hpGj10SI
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1niTt115235
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:15:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Ke34CG32U3YkrK6BSd/w63ZZ
	MzdeCU4y3s2//svT5g8=; b=CkqsA7OUy6rl4DJyEmNWS+MZtphJtIQR98rORPIY
	NihHcnQlnQojcsqN1npsFxRRLq4YxB6DO5mVmslPQjHU66x0N2nUexkjZtRcDk2k
	9PXaH3/MreCTKvCvsvlPDm6hxSCFZYMEKmKu1bFqnX35JqZ0HR2PL1A7puz2cRne
	ZMVqCtVZCH2sS85b7mxjdZu4A+XzOy8ulEH3ZipW11MTnZX634uGjl/1MwrNp0X5
	TOHU5hVoZT50Q2UCNPS8LdxVcvWsC5+5Jq4OqeoNE/WpJuVRtRr0QzeJwbv24phR
	rRKSSHAvRF5i+Lz00i9eXG7ysfFrbdtTgTZMW29iPiiM+A==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvh9bn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:15:57 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1706196eec.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797387357; x=1797992157; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ke34CG32U3YkrK6BSd/w63ZZMzdeCU4y3s2//svT5g8=;
        b=hpGj10SIv7NqoSv1ac+Uk8V9rfC1QEsobDjOxS6lUBmaPUVrO/Rt19x5uQdboSFmcE
         WOzdti8KzBVc/FQBk+/JSvxWLj0Cq1KZOsTktQU8owPU0uQlvOP+8R6VGmAhwgtLRiaH
         Roe8KS25FAJIUQDrp0KIlNvEyHvikPEu0wQHM4b38yjLmXHyFVsyN2svSfaJ6yOgvran
         Qs36vgmlUQRR5vA9h76JzVLDrFhCsFW79YTxOTINueq084MJRB0pO/f+XZy2/vcrYcFK
         kEe4OXozemtaEbIPqv1GZjRS2wED/eAJOzschpF3WmCvkppntXUmhND0CyyA+dg+u5Wo
         pngw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387357; x=1797992157;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ke34CG32U3YkrK6BSd/w63ZZMzdeCU4y3s2//svT5g8=;
        b=O9IdhMJE9NtnRerzTOT7rJHycoafL2xGcnyrFvv+IrzLf219FL6jff/VCRp8f2p5iX
         YjWGKh6/DBBb1gzczKKoq2cXo/2UOAQ7IaZguBxrVw4A+Q30s86rcRVxu1g5Hxj3T2y7
         +k9+aqptUvYzzcRa4kjl44XP6Q+9ReEuPYgzhtPUyULJil/9bIlaLwloHEthLny2aCdB
         Ho4R/JaiC9r6WpoQgzoOIW37BY5ycqHFu+UXpW4E0keeEAVUOQqSo0ACDbnoNUQvI8RP
         Un9zR1xlwdxWgEePQPjsCvk1dFW4PUD9QLZll5GdgaysOuN1aU4CWjvwYcXCxOiUTpDp
         CgiQ==
X-Forwarded-Encrypted: i=1; AL+hErHM5i4fbXOvbUrnuSPuM5jMGSaAoLl13emnEdzuZpfrZT0r0H1D29YjjCWehJTcE2QDcCrRWYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnm6qgDtb0hBtRn+8g0amnUmXITtO0iNvZ/CCj9g57q8goGEgf
	KTd/c11XaY5UZOLj5JcsDIwiNu6A90R5fZiLzD0fENB64ilurQ/f3gvNdDoGue2zJb6K90tVa3w
	pIR813QBrZqUt6WTUby90fwYw4INzjoiLvG2B6PZJ3gUflfXiTrAAK/uwY54=
X-Gm-Gg: AZFdTZdVlGYikUHr0CqUn+mDhkadSxapV+MiHPES18W0CYUC8/WoDhDtfyHL88UNn14
	YDUtt2HgSTf3PzO/9Bvk/oZBf7g87hQTEabR1ClKpplS+NieHRkPWJroOfSEHHnIBXSMSETsEWG
	E3mzhjCvuvx7PUSKVXiYM9Qwntk28hfOVuqV1ezwtDgr+B5yNWnqrtB/BO2C157Ol3j6MgKZfM5
	c45XyFJCSY3y/niXZsamYl0qPVsrtj7LYMWHBQCgR8gKTxxlyaFJj+ObEu56j6cJKEth887ghyq
	0ZeXbCMsYVktKECQ4cQQPAY0hNyxG9ItsDe/y4JG/dlEMrVm398q0Yc1CMHz65HNerQTIsCUI+d
	lAwg85KBf9oIX7nmyW3d4OFE2XjgRhaNzNQHyTsm0DD7h7ynHGoVKweFWU3jhgC+0s19Y8yurPS
	CYqMSOSJCuhCsXae7ZhO7ZILRU/iltk6+jJMjlDBBn
X-Received: by 2002:a05:7300:3241:b0:386:b745:ac60 with SMTP id 5a478bee46e88-38a542d93c5mr1946843eec.18.1797387356716;
        Tue, 15 Dec 2026 18:15:56 -0800 (PST)
X-Received: by 2002:a05:7300:3241:b0:386:b745:ac60 with SMTP id 5a478bee46e88-38a542d93c5mr1946804eec.18.1797387356150;
        Tue, 15 Dec 2026 18:15:56 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm9553729eec.8.2026.12.15.18.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:15:55 -0800 (PST)
Date: Wed, 16 Dec 2026 10:15:46 +0800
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
Subject: Re: [PATCH v2 1/6] drm/msm/dp: don't depopulate the eDP AUX bus on
 component unbind
Message-ID: <ayH0UjF0h9s9hcIE@YUANJIEY2.ap.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
 <20261215-dpu_unbind_rebind_display-v2-1-c54133fdf882@oss.qualcomm.com>
 <7c6305d0-9018-43d4-a290-e81ca944352b@oss.qualcomm.com>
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
In-Reply-To: <7c6305d0-9018-43d4-a290-e81ca944352b@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwOCBTYWx0ZWRfXwlB995pJPiyR
 TN1HBVzWjw6HytkNDdnEZE7IqSWr7ETaQPsD++KFxHMuyyuQu4sv/l0klgkrlnY/bz2n8KpDVad
 H3uJKgyH6qarAthWVuOiiEtU/UMuvwI=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b21f45d cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=TmGwjh5yp3_QmprumyYA:9
 a=CjuIK1q_8ugA:10 a=bBxd6f-gb0O0v-kibOvt:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: iwdkZsDPQZV3VUdhMlseS8mVuADLySpn
X-Proofpoint-GUID: iwdkZsDPQZV3VUdhMlseS8mVuADLySpn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwOCBTYWx0ZWRfX8apjwNoIqbyo
 dxHg/WUtiNv5pmZy1g/aj+Hr4D/AZZ43CuqtkVvFSFE+5JsuTLlNt3mPK5sE98rKduSnBqfv1Rq
 TfL4zCAIA2SqxxBhCi/c1VfJC0DmfC6VQXHUfagusQH7hdHyI+XVsy+XVY7l9OyyNRZrOf9s90o
 5JwC69sO5Qb2GTiKny1qeSxmJs/fxRjvBmP4eIrQP0R4dwZ1s77Mqsxr61SV87sJARCgI6j+TPt
 IvDj6VzwzpC4HNXJrPgZqdFtRos8tYm+iOD3z0ydveT/SogQt8XaHKcaGMbBwmjVNRPGhxfuASz
 f1mKLVzrfm9CSY67rHxoPV14ShwcEnGh8hNJmoOCLOsaK6GNDrcgoDv9s9iIBAN+J2eA23M9P0P
 hgYiAueG+0TXXNJC+R0p0DrY67d0iUV24yxjjR/W/RwbSGompXD36j0kiIcP33Tp+QWAWpVPePx
 +O7on7iMpnjNiJ816dg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160008

On Tue, Dec 15, 2026 at 01:05:55PM +0100, Konrad Dybcio wrote:
> On 12/15/26 9:19 AM, Yuanjie Yang wrote:
> > Since commit e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to
> > eDP probe()") the eDP AUX bus is populated at probe time with
> > devm_of_dp_aux_populate_bus(), but msm_dp_display_unbind() still
> > depopulates it. This frees the panel while dp->next_bridge keeps
> > pointing at it, and the first connector probe after a rebind crashes:
> > 
> >   Unable to handle kernel paging request at virtual address
> >   0000000800000000
> >   Workqueue: events output_poll_execute
> >    panel_edp_get_modes+0x1b8/0x480 [panel_edp]
> > 
> > Drop the depopulate and leave it to the devm action registered at probe
> > time.
> > 
> > Fixes: e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to eDP probe()")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> > ---
> >  drivers/gpu/drm/msm/dp/dp_display.c | 2 --
> >  1 file changed, 2 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
> > index 3493cffb989a..bcbcb1aa013f 100644
> > --- a/drivers/gpu/drm/msm/dp/dp_display.c
> > +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> > @@ -239,8 +239,6 @@ static void msm_dp_display_unbind(struct device *dev, struct device *master,
> >  	struct msm_dp_display_private *dp = dev_get_dp_display_private(dev);
> >  	struct msm_drm_private *priv = msm_drm_get_priv(master);
> >  
> > -	of_dp_aux_depopulate_bus(dp->aux);
> 
> Sashiko has major concerns:
> 
> https://sashiko.dev/#/patchset/20261215-dpu_unbind_rebind_display-v2-1-c54133fdf882@oss.qualcomm.com

I confirm this is a issue, can reproduce when rmmod this module, will
add fix patch in next series.

Thanks,
Yuanjie

> Konrad

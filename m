Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032584;
	b=g952qxBaL3YdcFC6DoHHMSyyWa/9Y/vO6oJJS/tfJ8mdkGCqn+MIEOZWphMvd/QtHswl
	 TgK5qxTd/Cf8/nMaIXGLOZZ+TvtgMSfj3LA9YkkUxDVrjPq/zGtmHuoF3UzKqsdTSUiUi
	 49SIJVTJDy8o2iKb/2jSGEMIeFMy+c8PgwIQNr43hi68aKPaOTf+MES9DQhZFtWmdqSlO
	 8b5wATYg6vtZ4Pv8B+oTM6YtveElPLiRg8BYXYlrKZBiqCGT7KHNimXc2jn3KHIjJ0laN
	 j055+qtz5widDyvAjMEIknpX/gdnNk+UjPqhNLCrtErjGtn85vJFtLf/KjF5F4XHDFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032584;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OhnCoNigJqzadG7P7BoycsvlXroXr5cZJgxA3vVfEAc=;
	b=v99owlhHxWBWociLChTOl7AnSUAcz/qdrWWlZLoYeg70mxclkUd5sgJzB+yTDFYGGff+
	 GFfACJeCm814uuKv5RMCP6Y1EQNWmBEV8eZ7+jjlDoo2AZCjsIEJU+gH3WGKICQFkbg9Y
	 OLx+PNAi3jUo2FDCMLF9Kbb4+xcM7M1wOowONKJRH0jBZO4H5975LCfzmhtt0w/015kPe
	 8iZekL2ATbkYQxlQEAJkblWKHW2kBvT/ABRXe0vZY9cB9V54W11mfmYwt93FDNg1tjCZs
	 8P3c9RK+zaN7gNO32s5ntvDyC94yQUq+jQ/bOm0nlN8eP1p4lyd9OXpwwwQ9PaUt+bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HO2mvhnm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fjXEPgjP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51341606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 09:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51341606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HO2mvhnm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fjXEPgjP
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UrgG576003
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 09:56:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=OhnCoNigJqzadG7P7Boycsvl
	XroXr5cZJgxA3vVfEAc=; b=HO2mvhnmwsEJ+PAMP0OdgEfwFOc0+gVsnSZfASPH
	f+cWaYooW4jgAmZuHRn6EkKI0P0nHTh5nwvg4b49Xq+W7JwXE/6ex7yok4Us+wxC
	Zufl5Ysshl+X8JmbI5weNfLDzUyi0yrL1j5hsJ9JNBzAyOBGSFvIogY24OPSfv3b
	4rMzJoh70X0S/gdfhPr/5cv52QhGu62szCsl7EkXnpEpytaFC1nloapSLZRFidAa
	+RSVVNT6R30YVMXP1qOgCcFYQyTb6wFF6/V+lhNUIXjCeRUdEVxDoy2AvTxMj8aW
	8rwHWM3D/q7XRmuMKdANhO870bLWqicZ5rkBadeTGGsutQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrgnf8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 09:56:23 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869accaac2so6592694eec.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 01:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032583; x=1796637383; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OhnCoNigJqzadG7P7BoycsvlXroXr5cZJgxA3vVfEAc=;
        b=fjXEPgjPgOgNxVpajQ1dxX4vWUzJwn7QHx7wT0jXWQQewhPfqfx4AUjlm8yXvHscEM
         b5XCY6o//M2eQDMV5nSBz2SWGb+1v2WAQUBTQGPNCdhkxvuPJbMuoJ5uagMfdVi4F7HD
         cLy1jTPRHVb1sXwjndAbjcbWCavdhRptpiyZlA3HOYWPJmEI3xxzkqXz3C7HwDVkWUIo
         L6qCRZx9XYI0QsGhJ0BvZwphcj8MBBbU3S2Zz56XJ+EV6GOtVN2aveKuWL8lm5H+dCNn
         HXAB/ghWTgyoScDVJJnTkOTU3RRVZXLr0q/KaaQzx35DmlP+WP4isabYtuNKSfTS64o6
         n7Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032583; x=1796637383;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OhnCoNigJqzadG7P7BoycsvlXroXr5cZJgxA3vVfEAc=;
        b=wSqjRH+4p5o2dMyot1WV0Wgs9qDTNljguRrS3k6EiSqNQDIfaheMplmzmHJbJGbQlF
         uZ9JdZ/ZNMrBluY674Sp0bm+Cts/LEsdA8mVqYqbz9VF8n+N3EFNqGSRmHBLXas/pM16
         lled7TCRzG0b6S2p1weIOmjYUWMz8rFL79SwWvDKfUblK/Squq9ayHTVgpxPi9ztWN2+
         Xm1WOXipNOM+g6AjYCZcI/JfN8cmaolDEMepuuaOAX/FiNrNmq5yoVqPSZ/Vw0HUs6iZ
         COPNMY50zMsAJmGmcSSYDTXQrV/q/rdp/d16gfBJPg/lJDtzxy5if7gYlUXiGZYbrSGn
         toVg==
X-Forwarded-Encrypted: i=1; AL+hErGjX6ZvIyGQkPhJITFiF53wDMfdKXhfI2zdaE8gIc+cu/oY1gs5+dDPycmQS91IFPd3nlC42yY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RbqIiLT/n1kVHBhTVHjfk7j6JuhKRst/bVe6XMXyUoKYCcCvr
	ezUsXrcKel8T1SNEJAb+rere6J1fRJlFl85ozDl9pTo4sGHLBhLhDBa284E4m5Axjv1mcH/ozsr
	+PUXC4+N6292Py7s8PVfFCiPD+c1Sl9M951GOXJdTXxc/gi++Lero8klXtTA=
X-Gm-Gg: AZFdTZfAUAAPhfgzOQzRdT2rN1DCxSAqxT5VaZoZ7VIlIS+Edm3+UU5BqeDAggqOHqg
	3bTmr6U2FXXEriD3uHKJNBvEeGnnMSbjc//TgM6KFTLfjJqpwb0K68EZmHfOKLiB4x+Dc1JXAjB
	C332PXoJTI4s53DEbj7M15aigjF18bKavEGsTBFKQX66I46j6NBI0N5nO3XeGkPQvr5oCB/VCxv
	IWsmmtjMQ7hfwFfX4e9UEsknuzpfwDvynxfakcJHS/WClkBj2fmizgD+qcPIJqMDt5owaTHIc/c
	EcLOsHhXW7ulOBaqaw55tEwU8QNr0hm3GoGXw+nWw1TK4Lx3P/Opx5HtRPOAlvhAo88iP5Va6al
	zD6HdL8c/v68JCXxbpYP1QdxblHYI+g4rJi7LJpg4EgsY1p2H18Kn8DNlQfxBArk48gYJ3SaElT
	VvsgmiJ3tbe/aWGhccBFs5tn/bLdtbzg==
X-Received: by 2002:a05:7301:5098:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-3856c6b010amr32533286eec.1.1796032582524;
        Mon, 30 Nov 2026 01:56:22 -0800 (PST)
X-Received: by 2002:a05:7301:5098:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-3856c6b010amr32533252eec.1.1796032582007;
        Mon, 30 Nov 2026 01:56:22 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm65503259eec.9.2026.11.30.01.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:56:21 -0800 (PST)
Date: Mon, 30 Nov 2026 17:56:13 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, quic_kalyant@quicinc.com,
        quic_vpolimer@quicinc.com, quic_khsieh@quicinc.com,
        jordan@cosmicpenguin.net, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, antomani103@gmail.com,
        smasetty@codeaurora.org, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: Re: [PATCH 7/9] drm/msm/a6xx: map the GMU rscc and PDC regions
 against the GPU device
Message-ID: <aw1IPUCawKfwR-NW@YUANJIEY2.ap.qualcomm.com>
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
 <20261130-dpu_unbind_rebind_display-v1-7-c335387de1bb@oss.qualcomm.com>
 <7845a147-a666-4c50-a58d-da39c3bd46a0@oss.qualcomm.com>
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
In-Reply-To: <7845a147-a666-4c50-a58d-da39c3bd46a0@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX3+tZOgebP4ST
 m3FO+J55BDY7zvpTysvbUEu8KbxfR0nu7UimTZ0oYFT+O6n5g23C399/iMXlruriW3WKFQ41Xfi
 7lh+ykcd8QAklTBYa9hkpM4py/Tqc5wqpuhWPe6rd+pKbMnPbWmAzADVVGtafnl8MUefwRMt8xZ
 04uRxIXIFdqtLZKgdi4Jciam6I/E+nEuCL/BddPsi9pOgc4fOijucE2zFVD5czrZ4HqEE5AM3ar
 R0VQ3lUdnvRmXLvSC2u2AutS+skhkFuFYba+QEWTTC5u9Vo55Ziu506ocjFcxFZO7ijwC8qwnRE
 rVtAsMSkCvT8K+KRxBufaQXrZT1xLCV8O4/RGfkE/7HNrzmeWxvB0FJDtqwjtgvVgdVUK8wXnCU
 PCQES9TR0MlRyp0u08XowF7g9sY4XwY5CRz1/LAWYQx9HN79vjWBcg2gmKe3CjVsUsfIXLXooQW
 LQO8CmJjGa2Asbrv0Rw==
X-Proofpoint-ORIG-GUID: EumGhVn84OjzBzQfMQJOvhxh1c-GV5Hr
X-Proofpoint-GUID: EumGhVn84OjzBzQfMQJOvhxh1c-GV5Hr
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d4847 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=D8z9pWqjR5CYu2CifgoA:9 a=CjuIK1q_8ugA:10 a=ZXulRonScM0A:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX7lhEG3VxMhSX
 5lbPwQ3S1bGaxIUPCHd7vUaV4RVgmzzrU1BtFDRUmIUn0hDTy0BSYMPds0T+viR2ee6Ia/ImCkk
 Bjfv+CC21sVnrfp1kDcUefIaFeJj7hc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300039

On Mon, Nov 30, 2026 at 09:29:49AM +0100, Konrad Dybcio wrote:
> On 11/30/26 7:55 AM, Yuanjie Yang wrote:
> > Commit 188db3d7fe66 ("drm/msm/a6xx: Rebase GMU register offsets") maps
> > the rscc, gmu_pdc and gmu_pdc_seq regions with
> > devm_platform_ioremap_resource_byname() on the GMU device. That device
> > has no driver, so its devres are never released and the regions cannot
> > be requested again on the next bind:
> > 
> >   3d6a000.gmu: error -EBUSY: can't request region for resource
> >   [mem 0x03d50000-0x03d5ffff]
> >   msm_dpu ae01000.display-controller: failed to bind 3d00000.gpu (...): -19
> 
> msm-next currently carries a patch to bind a driver to the GMU

will drop this patch in next series.

Thanks,
Yuanjie


> Konrad

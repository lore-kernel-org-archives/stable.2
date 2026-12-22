Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903476;
	b=fQ9sPFXzl+K/1ajbr2Vo/adPO/Yg5DQV1637vBs/HPIm+f6yKnkBmjsFSs8XlbHA39t/
	 RBFxErVRS16V1h5TQ0k6Hulva1LzBqB0ZJB0ia8kQAAv/SpmmV6XanIb4GDymDZdJ6V5L
	 zP5DeJ2SQzDDFuUFHorNaNFHUXCcP4p+X7XBB5us0QIAhWiLq7R8emk3oi+0clMEPyO+h
	 m+Tz7zZpV+TcXPBa7L8+KwMb6yNh9/US3SjgVeCyD/WV252YbmQPDAhWmF4nh1PPT6b1+
	 7zvcs5OitwGRIniPVy/g6Sg1Tj8rWMDBXDshfP1WL6lNsoNHj5NPeK/FqLSfOb6cCKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903476;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JViktNUq7LeondKZ7GFCAdJWlAtJLg7OwFNPK02Epa4=;
	b=UX3nfJDMyYWaYf9pKH8uncKTO01DF3DPH9hO3PjqZ25ZuPt43QgqLQ/Dxf2u9COvdVr4
	 qIczbe9R+tLitxfneCWLmaUa2MT2hx5AndxME3yT6HystiIv3UIDzo4H+qGI/Xaw2+L04
	 oswl/vlAAypamNNC+iUuGuZxpqZFcBdEubZuzJSBrX2jhHqVsC1idUdZzKRgqN+dPE4ew
	 d5HrXAHJVtgy1qjOcZQqId3hg1mtZm9M3Y4/WSTw2u1qx2RD48+g75QWnnl1nmWS4qEU8
	 gqQ9wt7Pz8D7oEOeJHJ0NLZnYRtK7bhHtIbOrfw4MDLHdos9Ve3NAtUyHWS9kKdJr3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lfe0O5iy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ml/Wr8q4";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60E6606A336
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 01:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D60E6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lfe0O5iy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ml/Wr8q4
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0kVxV1045846
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 01:37:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=JViktNUq7LeondKZ7GFCAdJW
	lAtJLg7OwFNPK02Epa4=; b=lfe0O5iycbrRqmYOBUGehcETxeUbDTRdzYfI1P+I
	ZcgesA98HL6Lxyi/b+82FwFard0tnx8Y7x+SZ4ntiyMuQ/goF0U9zdmcvnJBRxZ/
	u0zZ4GsE+gn+l6+k6qioPloybJrYmjYEIREGvZdGIoM2O54+b1BdGJ4g1g7fqxEz
	c8GL3hcT7ik2j+n+x4q1UDMnZc91mhHzsIRJfiEhkS491XzPBhyoOFvaNlJdJf1J
	kRDooGJtFjLNtERQEom8x36Wd9WmfZ8TX0Er9Vbimt6iNQkvKYwq80qxF0OtlY7N
	0GGZNslGxNUil5062HdTT/KQKHQKdgFtov9E7vPGssNnfA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyjsku-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 01:37:48 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso525024eec.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797903468; x=1798508268; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JViktNUq7LeondKZ7GFCAdJWlAtJLg7OwFNPK02Epa4=;
        b=Ml/Wr8q4681qB3zotO+remqy+vLQ2Y4A9TbimlpvZqxgmt+hXLfvao+P6w4wEuaUFD
         FSxk//uEUOet17IHEZC+sZ3vBAq17bp3E8NnaLQIxnnyGVRcGwuIGcNWh4KLcDcFa4cV
         GIl09TWUDLYVomMvFd/nL6wCmdAS24jBBUbUBUCF0T03qHK7Cb1XKHOExzQn8nr2lJG4
         ptEe6gzoBrDr89e3mi0M13LePEDfW4aPskTBn6Xr0gJgeBQw9CkuV/8QBvae6kmOde2I
         PmsxkyW+5BqeLdjy0XkLnGsrseZyJ4rpToKzdXB0wYPdEUjZhpDy2c0wB71qjyLSfxk2
         xSIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797903468; x=1798508268;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JViktNUq7LeondKZ7GFCAdJWlAtJLg7OwFNPK02Epa4=;
        b=snVso2aB6+hMdMIAPHYLvqvTw7ZlrFkVTUJMnsF8eU/jG64yC22bBeyYjtL7gwMIhQ
         KhcoZvA1u1YY5PW8x8L6MegPL61shVaJefEzjIFctMEoLHeKPES5POEb1d4krKt7Jy6E
         M6DmKKAVmmoXlruy3+b/gmYOtXAMshYytyHmcNWLUXf9d7+IYWNFgKDytQfkzTgttUY3
         Hk8a2qA348jGkYW81LORSoXN5T1+0gwIBL/9iuUQJPH/1uVJaoiiBMpG8SQqYkV1w3ao
         p2o2Nfh7Wsp59zMR2MmpJZCU8u1dfN3bgksDKc4eWKUol/zGIHM+Ud+H5LH0dEnpX4Kq
         sLiw==
X-Forwarded-Encrypted: i=1; AL+hErHTdlmDQhM7eQUN/QHkg7X78oAJFtWTqye4gene3GAJk2Hf4yoUJJX3uvXLTQzNzes4fXCaLeo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOOcALZueot2v+1HMl4xrLhT8S6Si6vfDDqW+nxNUKWvWjkWBn
	ypTMAWJvzEJ5YPCI8hFXmx23oPrOSrGXTAyRleTGHu0I9Ujc5eV+eKS7hJu3dixBl91FtQTkpfT
	U86TLVn+3zWrwSeQG4YsAt5ajuBewvPzA5xg0OEUVB/PyxnCsTxkCCsYQUic=
X-Gm-Gg: AZFdTZfyZE/ovp4mA0ajw2P3lLZx3uybvXhPdbudcGyMFTWx7vpiZGHLM5ZPLEBaVE/
	n3JSc+kVQjkN1Y33DuAuGhvp7AWZWwTn0HcQVVsd6JZ6CCqGUtfTstZxeFHW7snLEHskw9ako5s
	BvlsetZrKvlke2x2VAOl4PB635qV9bc6QXuk/j1Hrl2zrpmaEPoOZui6fz1M85CY3+pkJ2NJJr0
	H2Jn4luDA2yn5kNybOId12hmBgendIMiUisH4V+S3t8aKPlpanJ+gPIOouU7W49k31RDt6U368P
	31qwo/EGz53U+yMQAk7Pczhght+Odoi72wJyoirzHQkiboCO7MJDmV+4TQT76KIHVlPwr1NiZ52
	xfIDFGSw6/iSacDIIjJuxemabUzU5led5y3J9u9UImyYDSgK8uJqOv4vkaaoIGnuDI1t7tQ9eI5
	mOrcNauA9zGyNNdlPyGjzLLUV5e5NGQ26+bv3/hr7R
X-Received: by 2002:a05:7300:2d06:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-38b277ec329mr569915eec.22.1797903467670;
        Mon, 21 Dec 2026 17:37:47 -0800 (PST)
X-Received: by 2002:a05:7300:2d06:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-38b277ec329mr569878eec.22.1797903467115;
        Mon, 21 Dec 2026 17:37:47 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm28865447eec.1.2026.12.21.17.37.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:37:46 -0800 (PST)
Date: Tue, 22 Dec 2026 09:37:38 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net,
        antomani103@gmail.com, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: Re: [PATCH v3 8/9] drm/msm/a6xx: clear the GMU TCM retention on
 destroy
Message-ID: <aynUYjbzSmFkGFAQ@YUANJIEY2.ap.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-8-edc3853202f8@oss.qualcomm.com>
 <b5549bd0-c894-4450-9b70-c923865e3ac0@oss.qualcomm.com>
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
In-Reply-To: <b5549bd0-c894-4450-9b70-c923865e3ac0@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwNiBTYWx0ZWRfX68P5o5WTSLzU
 oi+Z0KJejtDqvgpnBrqR6OEZsrktVnrG9i0h5lHLv6q5dW+in+JkGZpvClURXpRSw7IVgTaE/YI
 5w4o7oILfFGOqdSzP3q2+nsEtCXIvI0=
X-Proofpoint-GUID: ONd9Nr5mpEP78-TVkfiNTFVc5JN-ecFg
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b29d46c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=M9-P3Kyzolqt4rZxJNsA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwNiBTYWx0ZWRfX8i0prcmc1RnJ
 KdZG4lhJnV2yXN53nfsU1JsKJ2QecZtU3fCvzK1qAkUy1Ic+3mzx5xP62u1rpgRN6RfghotLlM9
 GHWQDuel6cYbH0uLC9P0i2OCO6jJs/fg4QXxYl0aiTNBLWH4l1bysEHW2JQn5uhaPsfWUvaoR4m
 yyw/tiGBQUuNKODuHzYXnp7ch+csXMv8d2hnoUXScql69V5UK0XQiADvDF783YOd7iDLQAQnpiN
 7WQ4Is0cdD1hp+uXe6y5uzwaGUnyeF5LNCESxFQeAXZ4zlLmfrRYeSGWUeVT0bFo8JVGKcPople
 BkS8ccla0JfFBNrz6f46CL1yBZz94IrfM6lJzBT+m3tRJ69dl8FkU683+J2Q+2wDdQzxhX8VKbL
 qjDRrj89QF1UyOHB9y4kvMpnbbngYp0SN+ulpAwqTroVfLatypJ9deqnQgzNlkBG/qdMZRyzkqz
 dzvYgSUsdpiq8+0cboA==
X-Proofpoint-ORIG-GUID: ONd9Nr5mpEP78-TVkfiNTFVc5JN-ecFg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220006

On Mon, Dec 21, 2026 at 12:15:06PM +0100, Konrad Dybcio wrote:
> On 12/21/26 10:11 AM, Yuanjie Yang wrote:
> > a6xx_gmu_resume() warm boots the GMU when the TCM retention flag
> > (CX_MISC_TCM_RET_CNTL on a7xx/a8xx, GMU_GENERAL_7 on legacy a6xx) reads
> > back 1. The flag survives a GPU unbind/bind as long as CX stays powered,
> > but a warm boot skips a6xx_gmu_fw_load() while the icache/dcache/dummy
> > buffers of the new instance are empty, so the first GPU open after a
> > rebind fails:
> > 
> >   *ERROR* GMU firmware initialization timed out
> >   *ERROR* Couldn't power up the GPU: -110
> > 
> > Clear the flag when the GMU is destroyed, so that the next instance
> > starts with a cold boot like after power-on. Skip the GMU wrapper and
> > RGMU, which have no GMU firmware and never use the flag.
> > 
> > Fixes: 4b565ca5a2cb ("drm/msm: Add A6XX device support")
> > Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> > ---
> 
> Sashiko is concerned about races on every patch touching GPU..
> Please check if they're real

I have check these sashiko races  report, 
5/9 (SMMU fault vs ucode_unload on a failed load)
6/9 (sel_worker vs pwrup_reglist_bo)
7/9 (adreno_system_suspend() returning -EBUSY)

Look like here are these are pre-existing issue, need to fix them first.

Thanks,
Yuanjie

> Konrad

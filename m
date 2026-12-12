Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117479;
	b=2aVAp0KPwBGmau9h7Q3n2OxWcZcZpW1C5AQ9nsOZq3BR64l7gxvzY+HI/FKNsUDrZlKg
	 QJ1oe1qU234DA1DsQC2JZlJl22e0mFvqU4+F+kZ0jv6BinOdEmcwKiS5Lgvm/d6lfRHvC
	 8Gxo7jfl37Mfg+zBSPkBLaTThxkxnpECJlVGmv2mcovB5xaRHumRtgKp8Ozm50tnewjbQ
	 uSk/19/+XsKeqAAkMRroeN/kEBNi5nXPJdLN8EWgirgtS4sg7iLM9lkjfQ9ns0jN258s/
	 7UEv5lRNp7DmJ/FX0eiuUDpeW4sclB9gYwYBQYe0yGkqRFAkTEj3bXqIwL44+vQhYww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117479;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TT+CaxSqn2Mr9S5TXAoZxD3ErdPwFQkA3Dziq5WgBSY=;
	b=gpmBC4iE2fLsHzSXsdbKABvbtYvaq6Nm8WWNit5vpdj7sm02jOgbj1Y4h4LPaCnofRUI
	 E2Y+wZgNbiVRO258EF5zYWh5BmZECvbrTzYYuM+4ZMVwaxPEnBxQgqPZbh68LKDixLPi6
	 QKwN3uFughOpStk/0YETftyZ7k/bXQw4DN2dVX/+J8foW6LcnJy8RrNYl4Fof5+JnoXZA
	 aFZ5ugcho/akc54TgIXg0cziHEiu8JYRke0IF9NV56IZhQ8KrOwaJCdeKfbs2kj/VHN5y
	 kQMNiJ3cn0vlnws2x+MXLSXCaiDwk7FiIYA1JIuRbIxlHSQnKMNw7grRsPiWsy/P91w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ar3n5Pm3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EpkrWd+w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4601C606A32C
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4601C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ar3n5Pm3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EpkrWd+w
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIdQ1A451211
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:17:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TT+CaxSqn2Mr9S5TXAoZxD3ErdPwFQkA3Dziq5WgBSY=; b=ar3n5Pm3E8FxTmqr
	OsrguKneedwq58WjSE0mKENurOWiU6zU3Jal7obomW0jvLpVH44YI6AB+Q5gT6EP
	rYJXEakgYgaEi+CgdjbN1Gy+1cPMG/V9XW5cABwJALT3VVIAa/yPG7gjy9CPEY0F
	5QYHhQkFKVoQSm7HvNcQhxGrtHQ0NjusQ6q1fZgX74DL1fyNj+wn6KFxhS0P4uQf
	9L79SqOTeJay22IixSKveZcuwpk8ZzhR+JPIFIqqf+2LtMTEH/KzmbTQeNmcAG7+
	qUFM5vBHI6FIiNHCd2Pe98CKSLKsat1nNZF5ZaCKHCQYqQc6g9HTG7qtMkemaXPu
	lA5WrQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt1m9d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:17:58 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dbf67a45dso26661091cf.2
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 15:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117477; x=1797722277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TT+CaxSqn2Mr9S5TXAoZxD3ErdPwFQkA3Dziq5WgBSY=;
        b=EpkrWd+wvA1Bi20x1uESfdI04neKt1V20O/esRUg/GCGPGcwRPNWOIGz/jYZLIyovU
         TBbq/g5bFgNYOzdp9w0FhKc7FqXrNMc5OzmPPEiGEk6DbsVk+B/+zST6jCicBzPkuCZ3
         Fzu+mtt+46uB8pulHkVcyuZyt4TIKsiTxeMB/W7JCajmtyK2/cdrIDPCodDp4GTVaevS
         vt/FSLNron2TYY9FVcLP+DlyOyDz86tdh+I2wNBKBKxSsTe4I9zvfCvSjZNHt1j5V/bs
         FNR4YworSWaxyEKFdwbatAHW0j3jiWw5Nj5K3s/r4g/bZErS8fVumF3PpQtD91aayL0k
         zBhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117477; x=1797722277;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TT+CaxSqn2Mr9S5TXAoZxD3ErdPwFQkA3Dziq5WgBSY=;
        b=NmapERbACoEHZCS0TYYwThx+ZvbQpsdTy5Ys3jOQyjKugov4bafLQ+vvib05iSObc+
         lG/N03IYZ7oh03Ad+87vJbgT8yO8BEwgnBbgRcIJL3gfuMo5c4iYO+dj1DY2yrGPaOUN
         4yziyO2CERYAtSehj/kdxC6fYdWT2A8h48UbG1ycSM6BEM9aaE667+oPSeZc86m1bIaz
         13jKuPD2fV1tzPiUC4xYErk7yGxygGpd3qQovAEyxAr785Cdty1rA0HeoX0JSQKWQ6kI
         Pc6E96+1A2FkbgYDgMtg1n679WyQ0iEEHu30t6HMO0xaZw+nLRfEorr37X8623nVoUwn
         hRTQ==
X-Forwarded-Encrypted: i=1; AL+hErExecTUDn/wO5l0eg3uGP0QVDQudrGFC/HXAOxlDOz8/rZym8XozFe8tNSreuHqxwXFcXWPF1U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EjpbJi0prKcVLexcmcf9svORlo2mAW6fRX8RaGML63XRyGo4V
	OXJ+iwN6taUnFnJHJuHhDhG+3acgcCYyNR5KoLCfOJJSuBKoPstqV06sUJIWeQx55splcXLk9qG
	eqwaYgC/2G1knsyWE0AyQuwGS5Q3kQ02CKWFLbybO1jywQW9CVBvifHiBh9k=
X-Gm-Gg: AZFdTZcmRzvca4rBJpHbjy2E259lnLDogAxY5/OBOfMbmnfpYh/5ivwpenPZd32TFyV
	aAMD4XthMnv2go6UxgIAs3+qMdx04xdlP/4yHRUV5TJ1LNHTtbxdBWuIqarKI4TT3uLFDcyJ6L4
	uONQ0n7e90x+kaAQS4/LIFqrbMUAD3u+0gS9nR7nnB1gfl2LjvfreePXt0hRpbh9Y3pwz65jjxX
	KpxqBX6ozmvv1FtfWo2DqWfehWUstNiYeoa/WcTr24uT2trnWKnn15IfPK6p9GLUHpiyW4nW59S
	Dp5MAIJOS56O7dl/OS7AftfKqGSoYu2wx1vqjxVgrvIrDaOI9y7jR0yfHCir/09GIP+BIEVrI22
	OSdR4mIFr7ZU+zPehDmsxgDFLbBP+fXTb6oF6uVp01ozsQSm5P1+s2ne0ZC+xLO9cBI53ypqX1p
	3qAzCklnfHTU8vgG4UMj83h09y/QyIcmiT774W0g2bdTK1OeZgQvFd/4KX7KNXKg==
X-Received: by 2002:a05:622a:3c7:b0:55d:3669:e065 with SMTP id d75a77b69052e-55eab59835dmr38532371cf.36.1797117477487;
        Sat, 12 Dec 2026 15:17:57 -0800 (PST)
X-Received: by 2002:a05:622a:3c7:b0:55d:3669:e065 with SMTP id d75a77b69052e-55eab59835dmr38532071cf.36.1797117477000;
        Sat, 12 Dec 2026 15:17:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Jesse Casco <jesse.casco@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] drm/msm/dpu: link Glymur layer mixers 4-7 to DSPPs 4-7
Date: Sun, 13 Dec 2026 01:17:33 +0200
Message-ID: <179711279307.3092400.517920434993027117.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127210857.65336-1-jesse.casco@gmail.com>
References: <20261127210857.65336-1-jesse.casco@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1dd626 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=e5mUnYsNAAAA:8
 a=CdNp1lbvjaq8dpN0bTsA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX93EUdkUAIu3b
 uuu/1h74MjgE5RpSuJqujsQnq8CzSLNM7cxGH2YKOsIneVwGgw9fuVG8iLcih2qQnCfZ3DHaiT3
 Kfm1eniKwwyfM5JmHohw9LtZZB6lHb5dNNZErMY7QTS4TKBuj20P6tXpLyWjaYd4bShNruf32Wt
 WDVjU1s96ETd8QBN5cotVf82f3i864KdJUSKpNQJOhIzPyDY029L5mDi3an9QDtPHim8ZIYgX7X
 WmE47waZYJUkVHV8aSJl2Opn/mwr1aXP4xH6PPMW89yWUv98yX1yyE/ytDDxtMNCMTOTbf+MxRr
 plgC5DoICUtiiBKw06Xt6Y+k8+xH8bAOAj2LFask++S7v7gKjjUIpp8LtDmYPFodiFlM4JEDSy9
 PL5wksMUa2t+LhG8LZ8M7ky8rYRcMSkei6pF9WqzFtBKyKBt3yWXEwxz3WiEDLYFKsUrwH8MEDb
 0AbJe3YMvWrRSGmdiTA==
X-Proofpoint-GUID: UFrRXGtakTs9FfflI6rq6sVdGe_rbSTy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX2I8YsObt3v/4
 ZMJiq1Q2dLgt1DcfRhXrDKNHE20YHkEPeRH7bYezHk8fuCaJ4QDXCCgfkC/T80JSPmm6ijMfSpT
 0B0Thj9j36qk2ZJar+5acU49fDC/WKc=
X-Proofpoint-ORIG-GUID: UFrRXGtakTs9FfflI6rq6sVdGe_rbSTy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Fri, 27 Nov 2026 16:08:57 -0500, Jesse Casco wrote:
> The Glymur DPU catalog defines eight DSPP blocks (DSPP_0..DSPP_7), but
> only LM_0..LM_3 set .dspp. When a CRTC requests a DSPP per mixer (e.g.
> for a CTM or gamma LUT), any third display assigned to LM_4..LM_7 fails
> resource reservation:
> 
>   LM_4, invalid DSPP_-1
>   failed to reserve hw resources: -119
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dpu: link Glymur layer mixers 4-7 to DSPPs 4-7
      https://gitlab.freedesktop.org/lumag/msm/-/commit/b8c2f7b2381c

Best regards,
-- 
With best wishes
Dmitry



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117492;
	b=t9ztrgB83BRNW8aDEW5j3FtN0Oo3jjkq81tLEUgIxGGadZYHWVmO5CkFphBc6Z9ffYpr
	 h8TNhRC3tzoWW8lgSPLMKXPqrGnXXfctoVd8+d+n5JagZ/pMK/rwj5hOs4yI7vSvjQVqb
	 x2U21i9S//o1K3PY3NdtdnQ6ZJ3rC8UYNX+9rWr2ob+ZISAd4IiNbx7+JUlkJPbMluTf5
	 LI8cXJxFmI1SFswnlVIeGi0gD+aN+lIHNmwOWc304GawatH0I9DBZh/Xt4j54d/mEz/Pt
	 nOP+zkUQeekyT53JtNOdJd1mTGX9G2rEeLDsLotBGBIzPMIwYB4wJ7e0Tay3KBf0dfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117492;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7UeRCKdory1HQbzOqtu41LKzJWlYdHw2ehrsZvbEkUo=;
	b=JLMYHZ+oHvUaHmG+Rs5kPWzcxF+gjQgkt6dKEx+VNjhh1DxO5yv3RukniJKMGldxqj6t
	 mnjJrl1GT7XvQml9YH8GORqDDYr7a14oaGRTJD9tgIqFkC9QiAvaSdy6tmlbqZopcll0j
	 /9GEl4rEKvyRRTZF8CtxJpovVSVii6gmiWGwZ6dh6bZ8eXUmTKRihYhURIXa8chcddwQh
	 G36av5ZQkLWwcOl49X9gvD1FXr+9dkQVXniVqHCCooEsvznu+MX9YHLef43Z30yp+phm1
	 TsCepF5DJqNdU9RJUI3v9Xee0uZIYxjFkde+TtBtnY+LTY35tL+laLRJOIBHxwUxQ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JCDMeS94;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VPnG3ffN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A80F606A336
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A80F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JCDMeS94;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VPnG3ffN
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbDOP2226394
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:18:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7UeRCKdory1HQbzOqtu41LKzJWlYdHw2ehrsZvbEkUo=; b=JCDMeS94fqOSGBK2
	cmhWOAmW9SIQdrn1zleL0y7HnoY9Kws6rDcukOgJdmjihmvjymHpEvemm+m6N0yl
	lYVCOAmbJPAmx3Fv97TwbOXYUs7S5829PR5bgul811LSXlmRrELBa1D66cl2UZXo
	BbAbjwerFcQQRIchCuo4JanolzDe//13b1fyzq23n7HucwSaT5kBp8GiIp4IKLF0
	WeVE7IJ/uQoJ47NDYZXgaaRyeIUGVyRurrW/mp66QtWFrygy8ChnXyx8C4/sV00z
	CD8Q+fgTwssBROIlpHNG7n3aE78TUElOSRHSj8bq0BDAlHj/cSFD4SHRqwgPoIVn
	/7YAOQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrhmyw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:18:11 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55c950b47ffso35902541cf.2
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 15:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117491; x=1797722291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7UeRCKdory1HQbzOqtu41LKzJWlYdHw2ehrsZvbEkUo=;
        b=VPnG3ffNJZS9Ukg7ovpLthcbEf9iWKDi0x6ieVkkskM3dO8iqFh55BV0YhJw/J8EOp
         AAErq0LJWu+q9FAd5iFJ1xyJ0ErUPn3ZLtvB+ZdWE4b3tzV0zTCMi/qPNh5Q4AmVozet
         HMG7j6XruXQuy5kUvRlPvHBgbIyIZKskWBzpcvLT4rJ+/1FsVp0kb2qQVeGvG36J7lkH
         /nnHWziP5xAB/yHteOKXrVgCwVyABh4+De/+RNY6pOu7p2grvKfKub0AFeDQUEWMHADm
         +gm4lGbGncz9sy1ElVG54N/Qky7pFMV5M+kWbqHKaEmqgLYy/Iwb5Se036ZnhjK1cJfy
         o2kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117491; x=1797722291;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7UeRCKdory1HQbzOqtu41LKzJWlYdHw2ehrsZvbEkUo=;
        b=2yRgdbufmVHuRBXmpeBNfCDMo7RgTHgLlkYZwIKt+z5MHaJx3PDvq+2WVljbsea8Lu
         Sx96UBT+vfBn592hXJIc/NFAYsdhzEjIDGzlx5J/2f6lnR9ATtgVnLkq0pJx0yQ3dO0d
         Tlxpx4dXpoIwrueprzbEuFEPerbEq257u+f7df6vOC2CZxzCNKWbVJH1ubwLNr8fmVbn
         bKAa3RcxhyS2BLYp/mDCZyHN6SHcPrLu4mkbF98mjs5lyjq8OL7oxQpm035DM4S9tWqU
         NiiPSfUTI/c8q8y4m6RebZZyY+CFMuLuNXB6spUj6g1/zA5R5BZVOMnzwbmpjZUvAl1n
         si+w==
X-Forwarded-Encrypted: i=1; AL+hErFWv/upenBD5FCfuhH17KhAHjVu/3WIDogLPO1sPRRbsv5qX8qTVCuQvo8oUQqcR0w6Rpw7WsE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8d/XV16ODmdQlOgohev5KTL/pRMOPY9y4d4M5Ctvyur2kcLidB
	YCQoKXzqPUFdjRR5sJ8dxTfp8sGQhyFjfv6QtNN/b96Ci97EuiSyKfuFC3ikbQiyEcfcKgt6u8v
	PDhbYbKYW6ciommr4bSIB03+RAVY5FglsEb0HW02/T0zwckAJabmXWcusscg=
X-Gm-Gg: AZFdTZcDUralBG5/FaOj5rWkqZTg10ejCELK6T2i67RpkDofBm6Mv3lk8Tnr9G7qPbf
	aPt4D2tKUTcZ5muK8DldBc1JccLGbTr75gqDGAqgUv/6uRJdpOZofyWF735LsQV/tus26IJaHPV
	dkLHjPuNseF/SPhgU4fmNNnyZiJNRP6kYwMivBYTHMnFm785O3ww4gqK6qOIk7+Y2MlwbU09umP
	KN+MeKP5Vx3wnp0Z8e+qfVLB5fZGwLaoTA82/vnysYPAwn5Rdx2CoaiCjmFjjDPuUhup52tNL6K
	v2jIMDPK8zm0rjtoAZBqTL5/gjb+NDlrHqJAJyXupSI0B1kYR88YZjo5RasmYieD4WX4VjTotB6
	kYNrGpGndgs2CAf1SUZVfLmOxG9AFf+ko8XYRMDMDVopFdA79P8EjMmYIvBqq/F5BSctlUll9tC
	wzkrYOLN58XcikhZVYr8TdF7zTIwWlnfViT0F3hOzwMeMDsutRDLtAINFJefz6iA==
X-Received: by 2002:ac8:5e08:0:b0:55e:a821:3914 with SMTP id d75a77b69052e-55ea9de20b5mr44169001cf.36.1797117490719;
        Sat, 12 Dec 2026 15:18:10 -0800 (PST)
X-Received: by 2002:ac8:5e08:0:b0:55e:a821:3914 with SMTP id d75a77b69052e-55ea9de20b5mr44168641cf.36.1797117490267;
        Sat, 12 Dec 2026 15:18:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:09 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Michael McAllister <me@michaelmcallister.org>
Cc: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] drm/msm/dsi: clear the DMA buffer pointer after freeing it
Date: Sun, 13 Dec 2026 01:17:38 +0200
Message-ID: <179711279324.3092400.7708651581086411150.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179458248277.51880.11276326781897812340.msm-dsi-double-free@michaelmcallister.org>
References: <179458248277.51880.11276326781897812340.msm-dsi-double-free@michaelmcallister.org>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXykgynkOS2tec
 pfSi8ZvFIMeuRk8AD895HOd0SL1KO/oe3bXTkK6M2Lp9k6BXc8uFF1tdYzVzym3QLKDcPKLV92g
 7+MARJv8hLjJ34/HowL54FHyjscsr0Hz8bau7c7CnEmO/WL369kvxqjjh4LbgGl7sBvn1W/MT+/
 eHqVvJ260mFNWQ3JKtIjr6whhgXkJlFhwFofiPSvg4aticxVw9HtiH/PVN7wojH4JY9dKw16rQb
 hiafK7KxpfAgl8F3+Ol9hh5e0fu90dEb+8ZEGoAz8SY9/Uy6lqwnnUHLolQY843cQzEX5qtORoa
 pZArL52lqIDgZjDTIurKX0whBKYVUvX2zJ10zeq+SI1xa8SjtOFtraweUts4TT2j6kR6HPtZzLo
 Hak457kRGwNBrlVXEbLDBoY6PLVAC8e2GSO5gZdz79PXcu4XqP5dpJfM0DARv/BtyzLRE82ChY5
 57hXOuwCv3aniRpZxUQ==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1dd633 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=e5mUnYsNAAAA:8
 a=pM8hvCte8YNCTZOXfHwA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-GUID: hd6iIgi16Ej4csR8-Fx2IlHvguMUrN0G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXxA0U9unT5RaD
 ovQuKlASERbTZydouCnOxD2N4ibk9n0R7r2YpNQAIGIpyyx8cuKVrU9WKudtooIDxAohmuNCz64
 3kNRnP23bDekMuAv4iIJOB3Vzi5zmnQ=
X-Proofpoint-ORIG-GUID: hd6iIgi16Ej4csR8-Fx2IlHvguMUrN0G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Fri, 13 Nov 2026 15:08:02 +0000, Michael McAllister wrote:
> The DSI host survives component unbind. On DSI v2, freeing the command
> buffer leaves tx_buf pointing at freed memory. If a later bind fails
> before allocating a new buffer, another unbind can free it again.
> 
> Clear tx_buf after freeing it, as we already do for tx_gem_obj.
> 
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dsi: clear the DMA buffer pointer after freeing it
      https://gitlab.freedesktop.org/lumag/msm/-/commit/96534b514f32

Best regards,
-- 
With best wishes
Dmitry



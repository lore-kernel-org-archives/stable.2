Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796206561;
	b=ymF0V2qk06l7++8msy69wRI8K+eAD8Rtsy0HCGyiwpceMhPXk6FzUevwAINqWq2QhN1w
	 ExwbpqWEJhhpZsHVzv0YWGMdh6XMU7UPaCE10IaGR+3/g8qusQvH6k7zjdNecziK12lSB
	 o8gg7A91P9Y+jr4xhgbShEOh6Qz4D9RlH2kOZB5+nTIrzrGnWKavh69L7PNtaojdwsmiY
	 QnJztopvyyRq7/IKaOvqlYozOC4ffW1Th0aMDG/3DRj3gfLchjX2bZ9NkSmGdMczKnm/H
	 tBPaXL2QZw6oRZOH7Yfzu9XJs4QkqUWTXRkYFzs0jI0E5TdSTvY3MVibKynNgGEZVVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1Dk+rxp5PjbYIIFd/7tMxRFQh0keMVzt/YNwwHTXxUc=;
	b=Vnfkn1aFabU9Bv8giozWPjTFD7AKZgPqE/8Cd77L1IMQXcOG8ABYKIFo32fmeBfcTEFi
	 2pUN1t463InaitBC0J1Q/Jjiji57r2zpV1Z7TCYQDqQXKEknCQU3zIVmz1SG5bSPXYG0e
	 EX9d/PH0rOUcpMYkHb12mRKhnBgUvBkMs7onVFQCcMnbSkXahtOwYi2WUnfTp2lVd97lh
	 0aRoW0aAmklcPJJ7kWyRA5R66hGUxN3jAvvX/5r27lD8uombUcT/NDQJaQmWIfzmK79bX
	 TMOdOPihiYkTL59WHMrBLZhMuMGsvSLtjbSdogCqd2bNJkCCCZFAjeA16+/vU1PE+xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="aTDt9/PE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JldXiQNq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA990606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 10:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA990606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aTDt9/PE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JldXiQNq
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pGse3829943
	for <stable@vger.kernel.org>; Wed, 2 Dec 2026 10:15:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1Dk+rxp5PjbYIIFd/7tMxRFQh0keMVzt/YNwwHTXxUc=; b=aTDt9/PEbA7goA89
	KGyrk6woyhLmPSW3yZvcXtnnd1xCaONSR1MSmh1CcUuwHlWR6c0eccl6EKdmcD+5
	yCUdUTmK2X4JWMcikdvDfFTdlh40qljZWs7Spoxzw19P7PsAhc1sQ3bJ/oEEwNXi
	OJONIDnBgS2NGT4jVqXXKhqZITZLmJuu8VjfxdyL3UQu7geRalDaEuHDPl5rQQf+
	NgNdFWZnRLud9mcATYsVeAPsfO0SMTpHWa07AVj7Kw9z1w5UsvUfR5kA4X0zcY0p
	uuW5LvrrvowmomapVp3r8pWBI/xz2/lnA2oW/O4ZEpd+US5LhZ5bF/lsRIHFrKnz
	RTFcjg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9k0p4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 02 Dec 2026 10:15:59 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495dd0f07eso2216046285a.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 02:15:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796206559; cv=none;
        d=google.com; s=arc-20260327;
        b=h2ltdlbBcRH2a4XP6Jyp3dlI+vXKxs3bir66N5x9cBpi3ZFkPfkCUeHsmYaq3oMN5V
         dBMiekvDVFtnjpu9ylHfdmwxkpAuLH08aPEwb6hPOOPLs2nR5PBmDWrwYsDhCVTxdOGp
         rn6qAcw/8RJPkSrzG2i1BkrDr14IKnO8OQfpLxMqonDIiyvsYJT8TgZpEAoTmIqOW8S6
         xloKS/pksuIdUvMM8VY2DcOO/ZrWugf3ZztJ8P+IOmaTC8yfk5xbaZCr2Cw+LjsawRkC
         w6h5OQ4dzthSncnIqnIzT15dev4AEDARqMpzLcWOgDcIbSa64BMGJ7l3JHKSfpd36dM5
         hq9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1Dk+rxp5PjbYIIFd/7tMxRFQh0keMVzt/YNwwHTXxUc=;
        fh=6qRYng6zuyeYQSLU/zuArQDcJkGefxME6vPVvmuG4hg=;
        b=s3PrbrT81pkxetQmc45KE8Z7vZkipw+r3ltGGP/tDRA4+T+RgyJ/LEN7vWfkbE5/1x
         111F+vsVFeoKCiXtbpEkn0tT+5t3HtITUD4gaIRwUw/UoKxlMDk+RKjt4VtH57X39h/T
         euFTToKwhNoeRFZI+sboj2NW1Zl+5L36l9aXKJW/WLZFR9dSDAaohASYA8V74PE19AE9
         oCD7UYGLNepOOBUcnSU4OqBATce409PfRWW2SY9qtSQu2vvFWilNWBRXeFMDg7wfGe0n
         W1XU5J7vkhnziya1mVy+fSioBfP9+VRCpmUKNMYIOvfLp52LyCosha2OrWylVUZWTAGR
         EZFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206559; x=1796811359; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Dk+rxp5PjbYIIFd/7tMxRFQh0keMVzt/YNwwHTXxUc=;
        b=JldXiQNq6xM57EcUH5VWTO0n1YGRHYTwFHtXQTJQUGm1WNinXipfJqMJ3K8xnD7CNe
         WScVBHN5vwwwIXCn7G24ZolXSaA2/d/QBSywePRFfxYiT0VbsSSWY0XW8E15JBgndnDV
         g/Afs4m+YhHzPG2u1PQD+vzNDXpPiHH/rlk/bYK3P19G1s8keLivfmwVvBGbbmvjcHMH
         49h6zdCozJvGEILcyhoL+l+6zke599J4At3x+svd83HUmg4aDb1bPmOQ4oQosznPWjiZ
         CSR1mD13D6Gqwuh77Vu3LgLWfE3v5e04SBHSzDPLlNmlDcZsXHLHNBE3U5zqss92MM8k
         IuMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206559; x=1796811359;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Dk+rxp5PjbYIIFd/7tMxRFQh0keMVzt/YNwwHTXxUc=;
        b=tJctmxVCNMFxR4xzpQDF6YnoT/teMXyCOQTKqF8a4IuN74WcnGSv8CCrH/a7DuTdlU
         J0L+8rZt7zxpQwRi34qmfg1CKOm34abnT+G4PZwbaj+oIsGlga9uU/CNLa/Fmvn4RKfy
         IXW+g92w/cw5rCZ49lX0tCQCzd0X6c2A+LsnBbg/bPzmZKgxgY6xLhI5chWWAuoRA/0l
         K9HkVuBTWsTB+ELUSkzVmZLAwin6LjLCKepneJrq+67MBdOA5n2YebSPL9ZfMnMHExSZ
         cCflznk9+oZ7K1Pc1c6nQuSqidalsDlBpnk6SVeDPLz1sMwRxMcY6zPx3pukOK+qvNnY
         ZyEg==
X-Forwarded-Encrypted: i=1; AL+hErFue1MMOOdYX7mul0LxyK6WFyIk2GqKc1+glY/T9LkusEo7pFyzFINMXtmuNstl9v4F565y32w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iwvRiUJknHGZavtqIQD7KPcn3eIl5bfjer9rwM1nmoTI0Syow
	kgz4Fa5CDVF7O4KOO/Rh4SWE5mv3xscsSGdxto1eI58Wq8faaOSyhw6uXUsnTqrTGtRHMKSoDNB
	QBFJ+54dcsZ2RQHrg60TKuszVYoAwFkubfNa6WM4aWBynpyQQMcfybx/KasdNWQQ0a/SOcpYfQo
	bc3RLD0fIMgkX2KP00/WYpz69DpLaRO5BTdg==
X-Gm-Gg: AZFdTZds1U1FOWA06zcPNSM5co3I6HobfCnuNzd5ic+Q+nm8V6x5zd6dMriGrZEXtav
	Doh5hl9Azl8CYagL6OrEWEkVDoBZmwQcRL5Ug4j53umTQAjue1u/UXKyFpOwpaUtaYKqN632Z65
	1/UxGftQc1H3qAAFU5u+0DhDUal0u64LCuJLgLDuJKqybiIhj2fIWvyBnfuat/DYhLplE4tdYgY
	OTrUOza4EgWYPHgZjk5EZfQvtUV0ChYEzOtiV5gS88+KDmQYpEFRTY3Urxc9rMiXL1qxsv17to=
X-Received: by 2002:a05:620a:1725:b0:93e:f931:a886 with SMTP id af79cd13be357-949bab0ee9bmr7581146285a.57.1796206558898;
        Wed, 02 Dec 2026 02:15:58 -0800 (PST)
X-Received: by 2002:a05:620a:1725:b0:93e:f931:a886 with SMTP id
 af79cd13be357-949bab0ee9bmr7581143285a.57.1796206558379; Wed, 02 Dec 2026
 02:15:58 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com> <20261202-mhi-suspend-fix-v1-1-451bdce5733c@oss.qualcomm.com>
In-Reply-To: <20261202-mhi-suspend-fix-v1-1-451bdce5733c@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:15:47 +0100
X-Gm-Features: Aa3M54ow0lTccGXG3wcPxKQrQeKYPmodzDOZ6lDkH8bfuLAaEE95zmgdpXRuxfU
Message-ID: <CAFEp6-1xoB3j1QEXZJHe-1ektFxXdg=cr6=mwGbUuX0XB0dEvw@mail.gmail.com>
Subject: Re: [PATCH 1/2] bus: mhi: host: Add mhi_pm_suspend_force() API
To: manivannan.sadhasivam@oss.qualcomm.com
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Len Brown <len.brown@intel.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: NHm7PgTk_kqm2OH_7SuvUkgk2ZZteNWt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX1z2u+/riHahL
 neMXghiX4F2XYSkEyoPcCrFcW2GJaFJgMAKkjF8C8Zb2RC1cdrNJob0YnOWfuhMBpHnGMouCiMu
 Uz6CQnRkenV3i4RvAZ9kCXKbHkaO6Gc=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fefdf cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=DRiT3I104j46ApGga5cA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: NHm7PgTk_kqm2OH_7SuvUkgk2ZZteNWt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX7YGlJBWWT3t3
 5Z5n8RsM7g3uVnLGO7GdkxVZe/2jho5Qo+QsRvczbLPonoftANmlDaR6tWxHJB5JvRgZCHcboxZ
 1dlYFnggQA5FhuJsESmXrfIV64UpguH3atOI/z1hr8/s87wn6EMDG9n76Kwr3Sn2AvbdWEHVXMb
 gddfUvDKlAZVGr6QYWJmXNZUdv2IUgpK9l4fR9PHnzCSfEDQkEaWYGWGB++/9583AdP+fmv05qF
 nz1EVJc/sQ0z2Vy7JHFpcQwaCAgdDiGS59LHpJdfMchdwNQmmSh6s2De/4e5zgDSWTF3ohlYaeU
 1unO6vWioSGcme4/m/mzEnmU8jxFMhtM6IVBeCqUeKFTjxhYrfv7DHLrupUptc1Wy6gfdh2CJfN
 T1CdANWec8bnsxfrzjqZH5wbaezexbksrjKN0Cf9Kp2DlwHuFo4VrU85wRla0NiU/J6L41RkxXU
 C29CwM7vZ3gflv0wrqQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040

On Wed, Dec 2, 2026 at 9:44=E2=80=AFAM Manivannan Sadhasivam via B4 Relay
<devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org> wrote:
>
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>
> Currently, mhi_pm_suspend() returns -EBUSY when suspend is not completed
> due to device asserting WAKE or packets pending to be transferred to the
> device. While this suspend abort works fine for runtime suspend, it is a
> disaster for system suspend, because a single driver aborting suspend
> aborts the entire suspend process.
>
> So to fix this issue, introduce a new API mhi_pm_suspend_force(), which
> forces the MHI stack to trigger suspend instead of bailing out. It does s=
o
> by waiting 100ms for the pending packets to be drained and ignoring devic=
e
> WAKE. Even if the device is wakeup capable, suspend can proceed and the
> device can wakeup the system later.

Why ignoring device wake? can we have more info on this.

>
> If the packets are not drained within the 100ms timeout, -EIO is returned
> to the caller and the caller is expected to handle that failure
> accordingly.
>
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>
> Cc: stable@vger.kernel.org
> ---
>  drivers/bus/mhi/host/internal.h |  3 +++
>  drivers/bus/mhi/host/pm.c       | 38 ++++++++++++++++++++++++++++++++---=
---
>  include/linux/mhi.h             | 14 ++++++++++++++
>  3 files changed, 49 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/bus/mhi/host/internal.h b/drivers/bus/mhi/host/inter=
nal.h
> index 7b0ee5e3a12d..a11a00b2eda5 100644
> --- a/drivers/bus/mhi/host/internal.h
> +++ b/drivers/bus/mhi/host/internal.h
> @@ -292,6 +292,9 @@ struct mhi_chan {
>  /* Default MHI timeout */
>  #define MHI_TIMEOUT_MS (1000)
>
> +#define MHI_PKT_DRAIN_POLL_US (1 * USEC_PER_MSEC)
> +#define MHI_PKT_DRAIN_TIMEOUT_US (100 * USEC_PER_MSEC)
> +
>  /* debugfs related functions */
>  #ifdef CONFIG_MHI_BUS_DEBUG
>  void mhi_create_debugfs(struct mhi_controller *mhi_cntrl);
> diff --git a/drivers/bus/mhi/host/pm.c b/drivers/bus/mhi/host/pm.c
> index ced83fbb1a51..847774f19161 100644
> --- a/drivers/bus/mhi/host/pm.c
> +++ b/drivers/bus/mhi/host/pm.c
> @@ -9,6 +9,7 @@
>  #include <linux/dma-direction.h>
>  #include <linux/dma-mapping.h>
>  #include <linux/interrupt.h>
> +#include <linux/iopoll.h>
>  #include <linux/list.h>
>  #include <linux/mhi.h>
>  #include <linux/module.h>
> @@ -856,7 +857,7 @@ void mhi_pm_st_worker(struct work_struct *work)
>         }
>  }
>
> -int mhi_pm_suspend(struct mhi_controller *mhi_cntrl)
> +static int __mhi_pm_suspend(struct mhi_controller *mhi_cntrl, bool force=
)
>  {
>         struct mhi_chan *itr, *tmp;
>         struct device *dev =3D &mhi_cntrl->mhi_dev->dev;
> @@ -869,10 +870,24 @@ int mhi_pm_suspend(struct mhi_controller *mhi_cntrl=
)
>         if (MHI_PM_IN_ERROR_STATE(mhi_cntrl->pm_state))
>                 return -EIO;
>
> -       /* Return busy if there are any pending resources */
> -       if (atomic_read(&mhi_cntrl->dev_wake) ||
> -           atomic_read(&mhi_cntrl->pending_pkts))
> -               return -EBUSY;
> +       if (force) {
> +               int pkts;
> +
> +               ret =3D readx_poll_timeout(atomic_read, &mhi_cntrl->pendi=
ng_pkts, pkts,
> +                                        !pkts || MHI_PM_IN_ERROR_STATE(m=
hi_cntrl->pm_state),
> +                                        MHI_PKT_DRAIN_POLL_US, MHI_PKT_D=
RAIN_TIMEOUT_US);
> +
> +               if (ret || MHI_PM_IN_ERROR_STATE(mhi_cntrl->pm_state)) {
> +                       dev_err(dev, "Could not drain pending packets, PM=
 state: %s\n",
> +                               to_mhi_pm_state_str(mhi_cntrl->pm_state))=
;
> +                       return -EIO;

That would probably deserve a dedicated flush/drain helper, but
otherwise looks good.

> +               }
> +       } else {
> +               /* Return busy if there are any pending resources */
> +               if (atomic_read(&mhi_cntrl->dev_wake) ||
> +                   atomic_read(&mhi_cntrl->pending_pkts))
> +                       return -EBUSY;
> +       }
>
>         /* Take MHI out of M2 state */
>         read_lock_bh(&mhi_cntrl->pm_lock);
> @@ -897,7 +912,7 @@ int mhi_pm_suspend(struct mhi_controller *mhi_cntrl)
>
>         write_lock_irq(&mhi_cntrl->pm_lock);
>
> -       if (atomic_read(&mhi_cntrl->dev_wake) ||
> +       if ((!force && atomic_read(&mhi_cntrl->dev_wake)) ||
>             atomic_read(&mhi_cntrl->pending_pkts)) {
>                 write_unlock_irq(&mhi_cntrl->pm_lock);
>                 return -EBUSY;
> @@ -959,8 +974,19 @@ int mhi_pm_suspend(struct mhi_controller *mhi_cntrl)
>
>         return 0;
>  }
> +
> +int mhi_pm_suspend(struct mhi_controller *mhi_cntrl)
> +{
> +       return __mhi_pm_suspend(mhi_cntrl, false);
> +}
>  EXPORT_SYMBOL_GPL(mhi_pm_suspend);
>
> +int mhi_pm_suspend_force(struct mhi_controller *mhi_cntrl)
> +{
> +       return __mhi_pm_suspend(mhi_cntrl, true);
> +}
> +EXPORT_SYMBOL_GPL(mhi_pm_suspend_force);
> +
>  static int __mhi_pm_resume(struct mhi_controller *mhi_cntrl, bool force)
>  {
>         struct mhi_chan *itr, *tmp;
> diff --git a/include/linux/mhi.h b/include/linux/mhi.h
> index 65e8a397cc50..63823214f3fb 100644
> --- a/include/linux/mhi.h
> +++ b/include/linux/mhi.h
> @@ -674,6 +674,20 @@ void mhi_unprepare_after_power_down(struct mhi_contr=
oller *mhi_cntrl);
>   */
>  int mhi_pm_suspend(struct mhi_controller *mhi_cntrl);
>
> +/**
> + * mhi_pm_suspend_force - Force MHI into a suspended state
> + * @mhi_cntrl: MHI controller
> + *
> + * Like mhi_pm_suspend(), but instead of returning busy as soon as the d=
evice
> + * has pending work, it waits a bounded time for the uplink transfers to=
 drain
> + * and ignores the device WAKE vote. A wakeup capable device can still w=
ake the
> + * system up later. This API is intended for system suspend, where one d=
river
> + * refusing to suspend aborts the whole transition.
> + *
> + * Return: 0 if the suspend succeeds, a negative error code otherwise
> + */
> +int mhi_pm_suspend_force(struct mhi_controller *mhi_cntrl);
> +
>  /**
>   * mhi_pm_resume - Resume MHI from suspended state
>   * @mhi_cntrl: MHI controller
>
> --
> 2.43.0
>
>

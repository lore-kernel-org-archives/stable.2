Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117491;
	b=CTIkRAZNKExLFbYNmQoqWxjPY4xZMHbyTp6+/inbbsSAyIf+ILH0EAIk/y7jhjj4kEhF
	 NNDVXNg36ars55P9XySlIRd1RxRwG913TyIW6mpnXMAp1yZ/OrF0Sif3v7ebgwfYagAMn
	 /zWXHoh4geVV8jHrpBHBLT7Pf87YM+mjSJGTnV5gs/8kC4OAAPxVbArafFynSmmzdLsXm
	 tEOpOx63abWOh0Umwmxy511+oAx/fGXReyG65eKNH27/C/4ouvmdKkzAE9um3KlQ+ebum
	 iYlNz6KRKy7GQRzwnA2dU9FRL1FHpEDFpCNaWqxWmpk1xITB9Nc9vLX1RQA3DkIJ4tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117491;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+0q207Akv5VZKUKZYfanZXOQJtFafKZTp5RzLiRIyw8=;
	b=XbucIq0ldOLzYHygy4r4rRkiEEoZBn96ioH/lmQWaOr3anyfIeZ/aJ6P78zQzMJ6LXcF
	 VAN90lVwPnQvlhvQ1DKzR4kobC2q1RSeoUwCZYRG3qbHBlsI9P27gL27H1TlTaAZz580x
	 FKNktLJP1Fuo30MQqiT2QTRfkdBN7RD7vgEYjcRUA5qxg8H8Xs4HGPLD2lNpIDMIeZf2o
	 cmtxP0LGij9KrCb26wUE8Bb/m1RwKlrugOyXeIZJbLzjDTy/sChgLrHkGxJRP30ra7L+A
	 92YUb+nqZLzYTCgIWZtHKfDPooqBNAHeMJ/JtRK2JIeaeYzhr6zMBHJXKy5GAyzN2tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QPLScewj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mhwn2hnS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6C2606A327
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D6C2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QPLScewj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mhwn2hnS
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbBo8829880
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:18:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+0q207Akv5VZKUKZYfanZXOQJtFafKZTp5RzLiRIyw8=; b=QPLScewjt2odRdRl
	sUABCwauszpFT/NobldlbJh9EcjWkPcQR5g6JidiOCJykXf+0ryD9TUOD+10kRhT
	XtIKllhwvoPx33rtxO8064UzDD2VuSwWQTZuJ8MoIRqORAhSi+FzKyNvKFKoGMWq
	DD8lYWvc1LiLOyDhyWyp2BvusT+R4felNO+YK34SXfWEOw9YTgsK65qMf/Mkbdp1
	IAH87qcvjJalqWY2lx27vo9ggpr46laOdv9XrSCjgrI7+MfPZAkU23bHnb9LHCOo
	XimdC+J6psBw+DHpURdeDGi0UgPdIrvb7VLzY17Njn8U2lyn3MlgrCtqH5IHms4V
	jgqwhg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfh9nq6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:18:09 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d2c49c3d9so32066771cf.3
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 15:18:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117489; x=1797722289; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+0q207Akv5VZKUKZYfanZXOQJtFafKZTp5RzLiRIyw8=;
        b=Mhwn2hnShKNYPa8L0OvZdXAtk2iOcfYVGlcrZpNO3+5lW16XMNCagP3ndDsqEhr74J
         QZilPm7Y4ECViFIvqtem5k1gwzPeGau9gklblTLcmxejXqp/Axu4LA8EvaktbB26ME/v
         PhLB91jkXDIlL84VUbIgjlUGNMg6du6MHjii/FM+/h0ZdVTl1XuS1nHrFDC+ltLXe2G1
         D6Rx3yl5vE3ctcBpGJ/Xrflh4RBt1UgdGYy/tsdLNoVhpJZ7sfxWZDq7nHOor9mnsuFO
         Km3YFI0TUIa8TSbJlfpYicoUxPWLzQ3P8mvYoqXhAorx0TdAMmzIY+zBzGjft64hrkfb
         WFog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117489; x=1797722289;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0q207Akv5VZKUKZYfanZXOQJtFafKZTp5RzLiRIyw8=;
        b=ZF6R7NXKGEb973Nj7lk7bnEV5vbNO1tY5e9vsI3EXiDgJZ/x/xIsLxn/gDFiYYKv2C
         bFxL37sLnwctrjKJ+sF5g4RAQTNnPmkoPDyU1qJlvFzYDaEkPD4taOezvw50VnIZXNu1
         NNpXEIudeJNixzvl8QBxe3rGGAOVvyBxBxqycvhraG3EgSRl6FDWObWzfaYf7bp9EYz9
         U6oIIAY2SeeqW/b2J65PJ2hd3lcYwv1zKoLSA5UJc4RlS3oMwvR+/Bf34kR8LtbthXNC
         nnhhpgzf4gAoHp808Lofe1v+OJoBc3P9MW3r7pfShVsO4pb+sRmVv6DwYwuz75b5/rFE
         UyyA==
X-Forwarded-Encrypted: i=1; AL+hErEh5PABhlxJOuAHrr8v1tYNWkEGoo4OSha87y4YopPfseaRmBfBilGnvwpk4ynqCNM9srIT6TQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/B4mVuQwIXpq/3/K+UzaP4Bm1bD8av9Kd682zxkfis17FE85RL
	6c4Ov1+pMG/e+oR376wX99XFXTqUq28NOc4aGEOTz5T83FBqvWYV+cjAoMrbSVsYcuBWhcTwf4J
	W2ewhI25iwDI7flp64SVk1wwY4NxqxYWkdjEoqIlSFp/qff62UHigCQnt2cg=
X-Gm-Gg: AZFdTZd7oOIotHqd3bKjyeAMNJ5kSRmaI716IFGWW7wReH/U5EbLDZ+oxEYnJ2WMFkZ
	SXmXMGEMyiPDmuYwIdZiK6g2ji5id9+SMFOAwy12zGarp2KhJ79s6AKmqy4XQXaMn6oIqF3PMYm
	EsEREzvQQMdxmcCXhfA+3jaww6g1dkEaPo4BvEZXA/TcsV8c8/be3R7cYzznFDumQ34NZldkrkR
	kOplMsrBBQs4cIbrwfM2fvExaZ+ne28ZDwA/io+gPR+XMw7DzcD/HVkl1U4vMgt8Kpw4CIyH+1W
	pMlG/+VeyLTWBejHuTbxxcgyF1U0XsXtYYctIe+7BU7SxE1rq6S/SJwLrKUCNLUYkpxz+W3FIMR
	k1qk4wVFej89/+n/holxwPDG92yqhqXRMhQKDLPhRwtz/OET4Wgo6ME/8APCFG/ZGknrTdT97U1
	LK/UZerYxEHwWvgwwQPEDCD+DFGAG1wwHbK/y3RSqW9ih0p+gSzqumwJQGxQE2iQ==
X-Received: by 2002:a05:622a:1a92:b0:55c:5ebd:8824 with SMTP id d75a77b69052e-55eab5e141dmr37266831cf.71.1797117489140;
        Sat, 12 Dec 2026 15:18:09 -0800 (PST)
X-Received: by 2002:a05:622a:1a92:b0:55c:5ebd:8824 with SMTP id d75a77b69052e-55eab5e141dmr37266351cf.71.1797117488711;
        Sat, 12 Dec 2026 15:18:08 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:06 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Michael Burch <me@michaelburch.net>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jun Nie <jun.nie@linaro.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] drm/msm/dpu: count the pending frame before kicking it off
Date: Sun, 13 Dec 2026 01:17:37 +0200
Message-ID: <179711279326.3092400.11752584656679931505.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261013172703.12273-1-me@michaelburch.net>
References: <20261013172703.12273-1-me@michaelburch.net>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX8nOa/x1frOSa
 NzYTuqM2dWbUYXoieI85aBmvodbSBXMEuehUyM6XjQpT1zfgqwpb1b/OnP6VWQuLGz6DlIJiOot
 ET3/f2LTC19LxaZHCgilVZCGjlCBnFxHEXEkQbtZMhLz2BnhnKEUVr0gjZBLhNUapY/faJwVAOS
 6gfGGkMbVq10MSH5q4oLTY3/aiWznD9iHxxpkUnP6qGZugn/5dp3JuFbyTirs5SC2QsSRvHEjKy
 tSS2QFHei4oKHAgRxGUbEAnP0kzEU4hnYxVPwllcvPrJ/j08aq/hnhmPuhwUvlv+uDP04TiQByO
 25v0dia0nbLCYPpo+67niU/fP6w5eFZumsRiRLzxc2RLlu2s1QB+LOi13z5oTHEBSQ3yWWWjmQv
 mdZQLBzXvXeMMQhOqxCw/1bPZ3NczeqK3oyh0firFwyPed1SNmzZql4xEpijm8+AlLKXF1LaDyK
 z90zNM+XlUYymG19xRQ==
X-Proofpoint-GUID: ZAsWYHt2Tq3OVp5J3mXw-tCyfT0suuxd
X-Proofpoint-ORIG-GUID: ZAsWYHt2Tq3OVp5J3mXw-tCyfT0suuxd
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1dd631 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=e5mUnYsNAAAA:8
 a=A7Sr8COCatPcUnOWD_YA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXxYXtyaQE/jPT
 H3EAfYLkbOyDdMiu6D0kl3IlHkzJCbNFT0iEiwdHUqzS5b0NK8kEQAk2qQc7Epsra0QhBQYPZO5
 mSFBO4leE6p2S2oWJHbPgurlTkdPBQ4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Tue, 13 Oct 2026 12:27:00 -0500, Michael Burch wrote:
> dpu_crtc_commit_kickoff() increments frame_pending only after
> dpu_encoder_kickoff() has sent the frame to the hardware. If the frame
> completes before the increment, dpu_crtc_frame_event_work() sees
> frame_pending == 0 and ignores the frame-done event. The increment that
> follows is never matched, so the count stays one too high until
> dpu_crtc_disable() resets it.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dpu: count the pending frame before kicking it off
      https://gitlab.freedesktop.org/lumag/msm/-/commit/656e6073024e

Best regards,
-- 
With best wishes
Dmitry



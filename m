Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733256;
	b=3R61eN0MU2EVcKPKsMoqSGpYEphiRjVu1xocA948On61k5eg9hPZ2dIdJFKK87mLm3qA
	 2jY2+Kz4Rq/6+DRFjBBFumNv8aJ5I+6zPss1mcUQ/4WUPjpa1z082wKWF4i6k9eV1VTf0
	 sEiLL3ci/DqsCSFW0Yv2NyHlA2YkxC12Or0AifKBYftQHeA3OZiDvS8klRYJJAsuyESBu
	 +305WR2XDEQ2ZHKKaYXfIt/efw3tJ6DwEWz5Zl2VIyYahzUxcA+Fk2YWeZAC5GEwpmwHh
	 CfD7cfjv/vGBfaGp3Lh7f9EMbhGzMpoMt1BGxOmYXYczPGjElBvVggbGivElwLzEz2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=M89cKpCfx7fJeTK1ZJeF7Kou54q/agSh1dh2SFenpnE=;
	b=eDrxEJGhdicaxzLRhxX2gKL4y/ccyhd+PRoXDWoBrhve72qN3gkQ7gseASAh0osL17w0
	 s6ubm9J6nap+2K5iHOqUX5b3HVqbpnSLyjoYUKF6i8kl0VUXQXQGxVHJ/wZJLtWiWM7fX
	 aw98cotQVCTjrPzqjPhcOdU0kfZVJWVFs7Sqn9ww7BuFGDEmgE4RC56rR/ovxLCkTI+T4
	 44cxzz7cLEFcMzJu57vITYWMasNMY7VQxjC2PzCq02FoxkurvKBrCHFigL3KI0dGLQ6Rh
	 /21QcOc8/GZfjm5lhLTmrNXeDWmTaQNk35VaHXY01ZyGkDwEhkPUbUrf/ve+iM53YSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NZXHToMF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cTk8RHtL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2810606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 12:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2810606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NZXHToMF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cTk8RHtL
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CQYfs3553896
	for <stable@vger.kernel.org>; Tue, 8 Dec 2026 12:34:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=M89cKpCfx7fJeTK1ZJeF7Kou54q/agSh1dh2SFenpnE=; b=NZ
	XHToMFpb2SixlnLdhvQIsXeQ/tjJj9VklcOpKnI6yyXWxgzSCPKzWIVXxWXHxR/O
	SYLtpYEpXPDVlEEYsaWTuCS3upYx0NGZ/UPaeEsjHv8u9X0R2BHWhyioQu29JppV
	uxydGzoM8GyQebaRyikQ5jMcqu35/hv0FTd7f0YDmbk4qmGL50BNqSxe6+Mh/WNz
	eOOMT8cx05g9AJ8oqvLu5dM38bw9gF15caaW13W1/Q3QR2WDaKYvdLZNzLOZjM6x
	B3yUX6KVTY7mJJReYeDiTKltXa8oEpMkEr8ptHQ+1Bik2qAJSzCnvH36zV/kQ3Za
	KIurrRvmy+S5gv+bc7zA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hmb2t4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 08 Dec 2026 12:34:09 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5fa8e99so12028285c88.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 04:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796733248; x=1797338048; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=M89cKpCfx7fJeTK1ZJeF7Kou54q/agSh1dh2SFenpnE=;
        b=cTk8RHtL1GSVZxDp45QFAYVWkZJ5J0ia9W8MsevBP/k7cMdTiZyf41Lc2fml6/wKmg
         zp0H42v89w7BfLU0HO9Dw9rL2F/9IyXtRllAAADfS95Kn0DM6JmIv2tcyRit4Gy4kEAJ
         PFO3fLpY/KohqsZBXN83DkCfARsP/ozTnXhtvMffcMaf0UuhuYNF2zGGp1vSSg84RPqL
         xBOuqKDqS0WJjXIs39Yt9Q9MWDGROTmte30VTf0GNMPW37SjP7CVye3ARUzXq4ZnNvG1
         SWabWPjR5zbMcwz6CcdrF0h3p/x8jKHhRwsaacEm6umjtpf6ja+uX72bhP4RXNrh38s+
         9CXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733248; x=1797338048;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M89cKpCfx7fJeTK1ZJeF7Kou54q/agSh1dh2SFenpnE=;
        b=f5wLG7Rr/zQARWh5GbXTRNLG1ulnANKMg/gep435muMl77ISD9oRw2yaaq1IgUj+lz
         lG4mxLn+MEjk0+CEeq+erjEwQ56sAc2B7v7fggJIuq8PTCSh3k1vOvPXp0r8L49Su6Xi
         EtKp8/bZYHF42A1gxc+cmYJNTbKbBrn2wMwvhKo5fFBu3zOy69fgN1BMfdImWpi6K3He
         8pv2djEgwWrXi2oIHQb30PtqpQ2QxlOMmU/jepdyJdfQIJoRX9Ak/VTB00JOhzx1hC0u
         l6EKD/oHHYBi1Mw6JgFJIRkRDfOLTDcpxR9WUqV2/lPttkqHqx0m8UlaID5NeT+0x+V0
         keYQ==
X-Forwarded-Encrypted: i=1; AL+hErHqRtwU89mZ8C0+xOquFUsPcCaBYQ+nqgLi/1SDoeX27brsTBW+0epOsata/1FXUdQbgo6U8Ek=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0YfGBCr/ayeLuvPuuLST5gU1ZXwop7+raOnp17mYsYzuZhhRl
	54ief/EMB9b4AxcyhWn77qDszMEiJvQ5XtnftzjySf0dM3EOndfWTF7aH2fyKHEaccCyRg/mnCQ
	y36hF6J4eWt5Rufy6ijcXhqVvx2c1jKc93G8NU+0rkK2CwZ0TJBP+WH4Px9N2b1o1F6s=
X-Gm-Gg: AZFdTZcPvvuIF8pbRAdMoV4b7BrL8D1mq5P4gqlv3bTdVbkXQdypzjmXf8/ckpQYMKI
	87TWCEDQPn/tCZMeTW1EJ8sX200WUwI1jBCFWbl83/HdKFaAFst777mh/GA/sTyCDFQCDRuVg3i
	79l/TGRK+em6/q+J0C22Vmt53ldCwxyXi42pa7oRQ8CpWQ0Q3LjtKWq/fY2V3j6H6DbUkEqFlgj
	e63SjdD6B6Qpy8sSCid9nwhAOPw6MGm5EcLkQ7BJcS5B8eyp6CicSt2hXfo5mm4bgvQvGXXishM
	KWd9IojkK8q+uiYxGU3QBGaGfqK7te01UEy6AXiW6msra44ZBSOGAZeqskZdOrSiFElIwklBNdj
	t6rE7LL42ZxkuAOHIzTgAwxU8acxgeMRRhgzeALD7ag6nvpYS3HmSDfGJxOWjkJqkLYeTm2PxKM
	8ZD53nXOTPeul08w==
X-Received: by 2002:a05:701a:845e:10b0:154:e9d2:d741 with SMTP id a92af1059eb24-1b5d70ccb32mr15377572c88.8.1796733248511;
        Tue, 08 Dec 2026 04:34:08 -0800 (PST)
X-Received: by 2002:a05:701a:845e:10b0:154:e9d2:d741 with SMTP id a92af1059eb24-1b5d70ccb32mr15377544c88.8.1796733247892;
        Tue, 08 Dec 2026 04:34:07 -0800 (PST)
Received: from hu-hsreedha-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646217esm39737844c88.11.2026.12.08.04.34.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:34:07 -0800 (PST)
From: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Len Brown <len.brown@intel.com>, stable@vger.kernel.org
Subject: Re: [PATCH 0/2] bus: mhi: host: Do not abort system suspend when the
 MHI device is busy
In-Reply-To: <20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com>
References: <20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:03:32 +0530
Message-ID: <179673321262.3664265.778272182013958146@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b17f941 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=RVTm2-ItYQUtVzha:21 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=clapZQLdMtV72h6GJrYA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0MiBTYWx0ZWRfX4gHuMcpl5GXO
 8goQWa5Q20zwKuDZjKz35HV7VB5PcG1R8ZrG9eY+/QSuA4v/Pnk8CHRHdQ2dATMPy+PsdZssfiB
 XpTHJ4yI+Zq4q6xPtOffYZRj/ZnyQEY=
X-Proofpoint-GUID: -anqLeKrssMIzJYQwF4ITLB6cL-y56Nk
X-Proofpoint-ORIG-GUID: -anqLeKrssMIzJYQwF4ITLB6cL-y56Nk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0MiBTYWx0ZWRfX+n80RKZO7S1O
 x8q3Ci4vpyf6saAmjYSMV3iwRRmyxmn9PvljorzQYHSE9clfi0UMyRr4jU23BS5k6hzLT9UcoWO
 qfVLu4CdbndYT3oto+Nthye4e2EPHzJINDzL4xr92HhhfcgIbyBJBQ16W3d3L0fu5Y638CFOIxD
 BO8RDd4VfRNtp1UR1yy6xkxW+7Nwb6604O1iK8nKtXqH3RWHQrMZeiP+A9jeWmE2hDWegMhdja2
 MVPvgtNIiwZH0NN3tDKcxlrbSnI/4X+JjdYyK7vgbaSEhNF2k0b65TkzQgf8G0BqSC5BKOp/fQx
 ByM52/2wvPwv4q5amOxnVl/WSyZRAcZmAULkL6yWjDQziQYKhhduKCdk7QgrJpL3i79UZZujxze
 f6YHE8ROIs1JcoFiJnvNaAzqRS1YL8H0Q1HLzPuqN5aEfwT+JfXoAPFhmtXE/mWv6sTW4IL6ca8
 W0QsA6QWE0K1/psBtIA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1011
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080042
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

Hi,

I tested this series on the Glymur CRD device.

Tested-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com> # Glymur CRD

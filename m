Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251739;
	b=k52GJwGZNR5jiFB82sRzLf+2N7PGA+RZPPadgjyjY0HMLvbQNhlTFvTjwLFaYAQG0SBF
	 M+AuiVWkXdMfpzHsr+6I8J+cMeOcv1M8RxafYWMKURzPndL7RbIEH8wk9iGDr9FPaPODn
	 9hIxUZeyh12VFUsAGldmb9Rb4y6DYmkfQsNi8xNuPRstiv3IhB8lI82w6wfMzwQdRb9Rz
	 nGxEKRbmCcOpPBvCXPFCK3WLWO4AamrS5vE1yjiOhL4EsBVM3IVJacVbgyeyrrOB/mNV9
	 9bOc3Rw0fqzbmo5XmSk7uBeNyPxUdta0yu9dQkxRUIpDs6LevOQpScZ+tSYdlxhXPDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5EAgtGFVRR11Mmtp3lfAOFaU5Krdfldq4vd5dAPIFYQ=;
	b=Xit1EgmZzDpYbb7/Xl3O3tOo+Ji2Wc4bB7qLWtpOghVzK4sxm6guTVLdnis5NxDqd6ZW
	 LQQSJEE5+pL/D5O/Zvnq9+YUl0SSJDfKDsWgk1OroKfc7cvLQcEOxG2E7KxaJGRluZ/6I
	 HXbfO2u5La6CZ4ZOJHHn9cGSDBbfISRY+XUuAZbRsg1cYqghXaAXZEHRwT3UdSz4jxzzO
	 b6jEdNmTpimsBAkB48TrKeLF0oC3bCq8pe4xqsMioxboUISxzSyW1eAR7n5jr347f2YpI
	 x31Ey6wB0xn58JUK+6pv7UQMoOPZfdV1wbh2bHNOz8z9YLhksUkTx4TevVA1pFi9aRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WO3iqkRC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LyZtaOFp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1110606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 12:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1110606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WO3iqkRC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LyZtaOFp
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHDQ81586939
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 12:35:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=5EAgtGFVRR11Mmtp3lfAOFaU
	5Krdfldq4vd5dAPIFYQ=; b=WO3iqkRCc6aK4hSRze9aGQCwZk/EaIBqwVg2x3d1
	tqpzcakFP8Da2ZLzSvTJ+AOaV4BCbMAz6xinX5WZDC317w6eZMx/XWLezVjqtbZr
	G2FGxOpkTlmbrfFbs8ac1lc7Pqas26RsdlKJpuowy5jm5JaeLCvn5texuTh2yp0s
	TFeRUgwn5EoBKnMXipbbhuG/xWVjgMb0NAB2mTehX4+fMCUkPSrlvMAGooXQJb2z
	fCGVfnnLh+Sa8ZN3QcsJnpcflFW4vncbPaXlDRBqKIASFIPOFmMO2c1ge6l8InsY
	BsD8V6teOl4mCLqsn1IB4vCOJq1HNxeW4tQJls/R0NhLRA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988hjb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 12:35:38 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923c1fae708so45288756d6.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 04:35:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251737; x=1797856537; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5EAgtGFVRR11Mmtp3lfAOFaU5Krdfldq4vd5dAPIFYQ=;
        b=LyZtaOFpyUmsIZRB1p/FPGnyT3T/FxvoV3TollGAOEHzev03pyn9fP6oy7xDroQKIZ
         lyk1sVHEQO/t+MLhFHpRnuiOV97at6Mfu03pByyFyxnIfPXvx5fBzwouFSlcSQQ1pCZE
         w2ZbRLuADXoAa8wnRezrwVBnCeAlTuqj2QUNK+BdgV9zc08bzTRtG4/MBapwdjoyJJQm
         eLqYydMZkZywm9+hjSZN1ZpmYFREj8HTyYAvRtZ9xVKwsTinZk2x6cKd5636eikSGKUg
         toy6kVVdxp/Kqq7Cnp03gtRs/b9UpEjEdi+ROLmU6UQC8BqRKxAZ+woGOew2zpqom7Gc
         qPMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251737; x=1797856537;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5EAgtGFVRR11Mmtp3lfAOFaU5Krdfldq4vd5dAPIFYQ=;
        b=mUe5Q5iTv31nX3WBbmO8ERpBTXIrmLz1+FrSaKdZE89sk/KVaZB5DpX/BqTCuoGci8
         +JuKIgNKg+Z3YXcYr2LNaMJAwDQw+kiDgvRHZejtQQnfhVREW3MR6CyfgNCPRoFg+yfs
         60PwFlRPgPsNy6oL8zp8KnYbiavEyNC1TrTzuvDUys8HDsoN+fho1szaGDOJnlJidA9D
         3LMoeGYmB11bKQRKRmt9xAE3jwbyjDt9xX6QbAYteimutTWjvFWbkPL16Kr9AwIiSHYk
         4fO3MdKNJy78zr0LigRNBsuVREWuhfvqQxe/dxfoKSgUSLhmVFrNjQWrhA94094icXpH
         1tcg==
X-Forwarded-Encrypted: i=1; AL+hErE3CJ2Rtj1h18cpRv/jjADywDnODnmknuwLAYxSN7AVeC+GuR/l05nGROZh2vexOjc5ng166/E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GwNBCKyQpnsSd9X2b4hG8sdoCxQvX88P+K3gASiz1ZDb8dIA8
	OvK6M8N38LXcpk384uuwz1suRmE0dUhIyyHMoZxOSXmwlDNnRvAGVK2jmZORBjgebRDm3vBYB3F
	qSVjCgffY6A03TtRM9hVPr0K6+y3i+3P3a5UtrN59vosBKGtzxnS452kxMiU=
X-Gm-Gg: AZFdTZcL5i/r0hy4Z7Y7y5606edqCnmp0THIOG29pmhfzcA2WRLarQgZx5utLghP49+
	CzTel9MMBwfxE76xDtP+nxb4cGKMCfoSVkg6UmAzVsL1VHtaI0r4zfxJ8IgV4sSnFlRUEMdGUmv
	ohXZhoYEpSrCIEK22gp3pAHiyWI3/fk2S+/WRjQdf/4VDA4ctXC8FR+NXbGI2WZ/cE09oHXkTrR
	vAYaDnEE9/lFcY1hlEG7LVUt9Cg8m8Q92xrHisDDlOc+S1kYGgztBMu4T2CEucrA3hO6qEPbN//
	QHrmytobYUUlLlqMpkkx64Qp5lDVjSvKYQRhAM2X5nTngHGympAfcFWaajZJ3WuheGvVwcws3cJ
	mXu5pv0jNnCHIbkfnit9mXcetRUpp1Z5TqjUFE+3yyZzf1l3vPzMo+KrTGOnUZnQHN35kmC2T
X-Received: by 2002:a05:622a:5e0d:b0:55f:cf8d:7d42 with SMTP id d75a77b69052e-55fcf8d8936mr61543841cf.32.1797251736864;
        Mon, 14 Dec 2026 04:35:36 -0800 (PST)
X-Received: by 2002:a05:622a:5e0d:b0:55f:cf8d:7d42 with SMTP id d75a77b69052e-55fcf8d8936mr61543301cf.32.1797251736242;
        Mon, 14 Dec 2026 04:35:36 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbc9sm9833311f8f.37.2026.12.14.04.35.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:35:35 -0800 (PST)
Date: Mon, 14 Dec 2026 14:35:33 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 02/14] arm64: dts: qcom: hamoa: Fix fastrpc compute-cb
 reg values for cdsp
Message-ID: <q3zxjxsgys2hfhtjg6dwjioobko76gmphkfk5mzw4eg7li3l2i@2qnso42aqod7>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-3-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-3-shengchao.guo@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fe29a cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=r8lwFQxRa0kJsQyWaBYA:9 a=CjuIK1q_8ugA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-GUID: 9uTl1I2NP5LkivxxceCH-hNuQmeAtjWB
X-Proofpoint-ORIG-GUID: 9uTl1I2NP5LkivxxceCH-hNuQmeAtjWB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXz4XQ8S3Q8mGK
 Y1dBit/DeXPEE97FP3kQkbrLf66OdT7CGKOwka4Ucc+QpoZB5BuWfKA0bTr+r3vGpiD5ltYZ6zO
 QNLlr+WH7xz8nmW/OTev3s/9Agp5au6lvYWdbwopaqJXNphGtpemEhQ7PNtKqfvPr5YCas4IQ+S
 6S5Zg0fkO8WG1NMwqmoqxkNd59hoE2BtkM0KSzpQESWIg7hCLssVLsZ+Ug3+xttipOUq6/hHw1E
 Tfb6EjD/ezHZxocM37zjEYzkTZ5kmoBXKQqX2GZQKeHnSsOGXbdQWvlYjPUuHvuVtZbXiLZsQfF
 7ONIFYv1soMOEwXXOxYuk7bWU720vNbFwk9q6R0fMhOq77fLUEhUkHAy6C22WPxu+3Tlsgbjh2N
 BOqkp8ckOgQMmGkMnGCSf0b71u4d0cQISigXTQj0UGzAqvA/AAguCzlX1rU5hjImXGRao07R9T8
 vK2h+IElm3rI58un/qw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXwLPVoG9pbtjD
 DEKZ+mP49cdeNql/ffHTKYDjEQVY3Ei+WvYEgM6WyED0YuRUYQ9FysIEzfjrEJuFie/Oye14Iau
 B3CbjIfZDI8BCNgeRhGb067veH2APdc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 15:54:29, Shawn Guo wrote:
> The reg value of a compute-cb node is used by the fastrpc driver as the
> session SID and must match the context bank (the lower nibble of the
> IOMMU stream ID) it is associated with. In the cdsp fastrpc node,
> compute-cb@10 to compute-cb@13 were given reg values of 10 to 13, while
> their stream IDs 0x0c0c to 0x0c0f belong to context banks 0xc to 0xf.
> 
> Fix the reg values to match the context banks and rename the nodes
> accordingly.
> 
> Fixes: 653f0a1e7d61 ("arm64: dts: qcom: x1e80100: Add fastrpc nodes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

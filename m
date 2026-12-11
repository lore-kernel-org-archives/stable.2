Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994507;
	b=fROl/+xfaHY8XOuBqFaNleMPFdPjrbGvCsiN2zy8iGf+AKQ2g5uHvQO7ZL4j8Az1h4Jg
	 eBVZqDqIZSY3MVH0dIkXFwW7kCWaIsEdl72AfaojNmSv68vz/thuyqeOAdtcsmC/jpUZr
	 wfkj3nf+BrSpMJ82feQ1KP3bYzet064sdommeLN0wIE4EAKs0uj8OUCuW1j+bSjJfWzh2
	 L3gbkpUs2xEsCkpbQlaE2rFTBhKbHbGlrPv+73Za6KnhYtxVD9Z6RztAjr+ykHi/TDgT4
	 GIsIRfg7eWnci79UWun1kjMesPFG5iBfCnlJnS5urBBr8nkLvfk7kHIUgHcmp6rDfkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994507;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OZaaOZ4vnPYDQPZuNHNjzTouyHV6Q2kA51pgluPWaa0=;
	b=3e45QR9suL58iJNN+VJP94AIO1LUSeOz3knvvGSa6quhpf6sS9qoSv2z6s/4qQ+ap7ID
	 DcUm9524Sv2jfMpyY2EBZVQJraKSmmb0bemoHK+/b4fifp8JxBFxy5lJ8x/TvmPRbv5Dw
	 TqLRMv7Lt6YYFY5kDwP96oExzvpRYelww5yH6sijcr0ODj9ZDH8BFW9+w36mfoLP/hCUq
	 mUTwJvjItiMbvl9CAeNZWOY5SPzCi1YRe4//oUILZ266MVU2BZ6evTQejWMrZh7cA6XCf
	 zcoj9zlwLHR0/zVKqq/Y3wJxptwfP3DfjjYXm8EZ+jAkITeYFy50lg46Aav4nURG/oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pmC2OBMK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="iMZTg/kR";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB523606A329
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB523606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pmC2OBMK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iMZTg/kR
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pDa52380375
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:08:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=OZaaOZ4vnPYDQPZuNHNjzTou
	yHV6Q2kA51pgluPWaa0=; b=pmC2OBMKQu8vFUXuKQn6FI4cTqKteYNYM1ZZuAqO
	gx+MVgYjavq0pQm7+aMc24xYIDxfx7eAnuby5H+WQVsS+K7NgS64f4SyyJNpNK6t
	gYznKTyl82XCfz5P+jhgiSzU0GG2bZSbuvA/FRo2jnwrtv1s2tCH9uAX3bQpyOOJ
	CS3uYFS2/Tk+Bb19Gv2mXbaB9QXI1eZ4AxK35vhLmBPeg8qFxppYIt/8y1itrAu6
	kImB8w+sZahxdZM5fwu4Ulo6wk+WcHfK6omq31lepbdANtA38Ubth2O+2MEUmjFG
	f6wzD9gUtahO2qiCzjcfoGzn+7QhJq6j3Q5xRDfERketaw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbafv3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:08:26 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db0d4cd685so837110137.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994505; x=1797599305; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OZaaOZ4vnPYDQPZuNHNjzTouyHV6Q2kA51pgluPWaa0=;
        b=iMZTg/kRr1bk9OaS8qpEoQ7zdawlal6S0NfKF1OaFLtOk3xSt2SBcZf/8W9CqvXIJD
         oIvax0ts/RPaqG/XzogxCJGv0ESRHvWt3bc/SZam53YoYkLPO3T9bM8yXpI9nTxYlo07
         R3rX2D9Dhf3jHPld+GaUHp44OnUeZnmrWW+VHdwxgkoF48bAJRcHYPFfw69E08W9q83F
         wJtzMq0MFsSTjKaqC2mQ2DZD5tvWef65+KP47DODpi5/L6dmsOvR/untfr2QJIke0pff
         m7gXyOOPQXrcnahIzeyzQNpKteBh2cJlTzWA0MIXUoNZ+7LN5l5FzoVTcV5Db/srWLpE
         335Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994505; x=1797599305;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OZaaOZ4vnPYDQPZuNHNjzTouyHV6Q2kA51pgluPWaa0=;
        b=NmPX/M/fP0FtvNLi8rvmqE/nBGIVShRtWL3d2iTUKn7OZ+mvOZdFq12lAL0HHeeaGw
         ZKXqavEr0KLW6Va126pOoZTMwgLoM4G/IC41BZW+uOweKDL8Xu6VHh2nukSygIglDolK
         PjfTO6BFmdM5LIbRN9F5F7fIL2FnvtfEYI7tO4Fee3/H7nuon2nUIWVoXdtkem5m/J0p
         HXFRDKUC7qMHfAzjYD+mRB+OQRcnIuMfxNCTBsWq6BPkBPcVNzFDCBzIzfTFGHtX6yC1
         APoTeAr9mEWMgwk9CPUtPAWN8yM1KG/IK+HSxvkCkCbIuHxryIf703IScW//PEUquZ/i
         nSXQ==
X-Forwarded-Encrypted: i=1; AL+hErHSmqC30FAdDIzUPvsFeGMmzpd9Fb8r+/iTpejzj1lnXfMhCRjRnNAnh3WqXrhUj2wUtcq/g98=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLGQ3+KBF41X7FMIE2KtIl7cG7b2IG5k6Kek7pp/NdjrN/lx1P
	n/BD4v2eLjJ2P2xU7G2GonXEAoN6doxzFT2QZtPNUfkGRsq3IwIvUPQknZb+1L8LSveuCoSc3pj
	uQmQt0HM9ttRuwRhc4JOqB5/+SFHGipczj2CpQmRZLR3DdAcvIF0wBNAyu1I=
X-Gm-Gg: AZFdTZeHWd0MZxyqBm71dSfzs1yZeOc2OfxgN5FPaCHN9t/YwHEGtXkJD5sZppifSbd
	gt1kLOcAMTFkzpFVb7XceUltbRMwVgCzzV9VJGi8NQnZ57fVFmh7qfe4faOhRmy2qzEYLDX9uh/
	4XT6KYRLMklwp41UaQ0gtrROBgESskM0sqwHOCdFrEMZu7lxXqCBFWy+OP3ea7UbnIRGD+TmuWo
	+ResKF97Bnk5rzCfmUezRgpGOJOvCvozuxKbeA5AfRWZF02JNbd/GPy1/gvAGT4mpwFG/rmpD2Q
	0hDcW312FIkuhgmHeORIaIvpbAC7eX/ViTrq4hZEKOFFncyk8RqkRiseYpwb4p6xonkUM+MTBAY
	AxpnXQQ0vQ4+2EXsuzLFRMVlW0oVQnejq2NZ/LXeRljWBVTi7bBWiZeb3iWbJ7yocEjp9wDFyCA
	==
X-Received: by 2002:a05:6102:1628:b0:7db:177e:825f with SMTP id ada2fe7eead31-7db72d91e3amr1973604137.3.1796994504872;
        Fri, 11 Dec 2026 05:08:24 -0800 (PST)
X-Received: by 2002:a05:6102:1628:b0:7db:177e:825f with SMTP id ada2fe7eead31-7db72d91e3amr1973578137.3.1796994504259;
        Fri, 11 Dec 2026 05:08:24 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee118sm4853629f8f.8.2026.12.11.05.08.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:08:23 -0800 (PST)
Date: Fri, 11 Dec 2026 15:08:22 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: david@ixit.cz
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sdm845: DP output must have
 sound-dai-cells property
Message-ID: <ssetah476mj6vjm53odp7foduawtjb5jf427lxkwmd5j2cabkj@smj3s5kgdl7y>
References: <20261209-sdm845-sound-dai-cells-v1-1-10b05e531979@ixit.cz>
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
In-Reply-To: <20261209-sdm845-sound-dai-cells-v1-1-10b05e531979@ixit.cz>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX5v11RBKbmoi6
 NfEAx4ji6BrFJ/zdR4QXeY0YfmCQQR26UszbYvOD2d26I6hroJqpr67QhXCU6+g+R8V2Yz/s2Lo
 ToVnakQgP9iZG4R78XmIZgpmbYiYGhI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfXx5wIS2VmFZlQ
 YCm6TQkE0uAgctNI6YsCMSE6H4nmIW9bm2XHdVmF/bDzZT5Zs7RkOhnqUKpQbiQ0uwsBuAV4bH5
 exQRbZ+TyV6YecyJ+I7sHWk/AKg8gXC3ntuRf3CpieqUd78iMsQjQ+u9M9GXk9fXoACp+t8BZr0
 1Jwgz3Oa/wuUP6bRsxfb8RHRz+ipQNeS+d74OC4sVrrUooBFGgkF9Z8rWpk6Cdmfmkp/Vgfig/o
 ODsvji/2PkH+kNlwFZouQ/MWr/N+KuVACMSBocWO9oYM7jBaG1FGukpFabT6uU9XaoU6dq4EU9G
 d3nFs94XQP0ycw8y6sFBXTt7Xl9BP5Jt7ipCfSOz7ODflP2qGGSfHp4VP29Jkfj5Mw0HhOs4Ro3
 GHamNdJfNcCnHrAH4/7dCtjM2JF+i1LJnEnyRquQPUc0MSMqeTgW6L6GFTGSJXOXEaYemU/cmuO
 oL7ejEHusuv9uh4zdpg==
X-Proofpoint-ORIG-GUID: cCjHL_gfMixDkl4F-jmRV4GrLx9O8wwn
X-Proofpoint-GUID: cCjHL_gfMixDkl4F-jmRV4GrLx9O8wwn
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bf5ca cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=mEtLixGp2UKio7_-EUUA:9 a=CjuIK1q_8ugA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110052

On 26-12-09 22:40:53, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> As documentation says, every DP output (excluding eDP) has audio output,
> thus must have #sound-dai-cells property
> 
> Cc: stable@vger.kernel.org
> Fixes: eaac4e55a6f4 ("arm64: dts: qcom: sdm845: add displayport node")
> Signed-off-by: David Heidelberg <david@ixit.cz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284856;
	b=VC8i4ofcJpY5IfSG0LwAhtTMm9kuHeANc5fdz0ldS3vfSZ+r63HBid+/3Xhsf5gaosCe
	 TQyRJWUZvjQg/AQevD9vIgBIobZIlgEmC4vN7KkuOy1QvEhdsqVRmR+LEfaIGKfCT3VEr
	 7ecfPRHlt/kB8scfdB2Exm+8C8o5qCMNUokQc8uWBcYIEZK7KNbA5PRNx7vltNqWP5Fcy
	 yYqG4kw+drtt6pGd/SBo1Yr7vTb+/Gfp6vwUopNh3cvDD+26dV22x6CbLR8qd4Pe418vl
	 lxPS2TTnDcKLw0Uv6wLI1/FfO8eG00hzA5/EteWFEtuddww5q0MlPpJjcKzTkmtPDfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284856;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FpgnWrPkL+ZrXfvfPNaajnarwHXvVewom3D/Z1FZV/k=;
	b=5f94aCyWpoZqH20nfSy7s2F3MnUNsDNm1vadzL2dg16kS42tohxDP3txqwNfXsqgS+V2
	 SPCpFiFnnmtk5gXbHpIiiUww+XPb0AWFx9rXTO2bcMaDOv3QL9BNTi5NuIcVwBPjdsx5d
	 kMbIc9tMy2o5KsN+Foh1Xbqe0NaMy6QvUA8ZjR8Au7JN7nV37CZeYWJkEK1xuRWTF/Q0U
	 ZbSjyQBpMNSjB7F2kGSXZEcStqpKzouZRdDcKEdesaJZt2+fLZriq/qYGpqKQE6YHL7ws
	 NYMmisJAdWUi7bFd+LUhK1BCftLWYxrraeDJet5zKhxBpBvABst0pKvtxC1km17D1tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FDzq7tYT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ffj+CrzO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4037606A32D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 21:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4037606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FDzq7tYT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ffj+CrzO
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9JUC3194113
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 21:47:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=FpgnWrPkL+ZrXfvfPNaajnar
	wHXvVewom3D/Z1FZV/k=; b=FDzq7tYTiwMDxZCnmcldg97UzkEqdBttGwfM89vV
	9QKvnvjQjqM6uoxZQnwNv+3AI+LcRH9A/AOKao65kSehfSbZHLqUAhtATnqEJQ9F
	q9qKDfhNfcrDUQQ6FJdrNrt5LNsIWVEm3EEhF3UJj50SzX0xrdRVzflnvQUzRgJo
	dLZI2Xu1j7vnZ8TB4F9s0ax2KmaBmTNIX3QnTnpbkedo1hhQbh7qUYMeX6KcEuPu
	yIcoQKXkUizXPDWoO5MGl9Agxiltj/hJvslxyJzNkkPIra7S2nR+ydwNgjAvlcRv
	EO15uovY5AkbEEQOCYYAxzqqZcHojlLwk7k6mF76GUA97Q==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw37j3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 21:47:35 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dbf67a45dso57601cf.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797284854; x=1797889654; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FpgnWrPkL+ZrXfvfPNaajnarwHXvVewom3D/Z1FZV/k=;
        b=ffj+CrzOuBxSfIM6uCMiUEIZXdWomn2AkrHog+HZIJS6fCh/7CxLDgQrBFSqtds670
         B5cex/2MqORxcfA2XdJPU3DRCi6mHW7DeTdt9t5LO5eq3BrGyRNnSxL0wQ/hI8SmOs1X
         dXsmmyUHxVwSzgL3P3MP7shVA5qZjHVCoySpUeA63jM3EkHX1PuEqDTIAYvUSpnOS2WI
         KTr50w49c/iv1kFGGNtCdW799EN8zwRIvycQsfJO2fNMVoW5TA1+Um9/qLR4MgwAmeoZ
         6pZ1mhgV7VErPx+9s59YDiUk+YfpPJvvIys3h9kIi361yDhR+Qv4KfCpoRC+4kcPiB5v
         Fjcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284854; x=1797889654;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FpgnWrPkL+ZrXfvfPNaajnarwHXvVewom3D/Z1FZV/k=;
        b=KNRioFpLmjPkmWwJLB01yUVE4CXVCY47QxL5tyK8TEX45vxbc24BrS04mfzxZYhJrM
         ioIo51pw7SGoSoh2MVcMF7kZI9JSSVGOu/i0qDYTPgj6zA2X+A27qpB96z+N7vVByGe8
         C8LWNQao28FIKfr1OmxfnpdShLWs5wfiyTt6KX9Xu3TTNBAA/QbsdPVqUJjwVOjv/3pd
         GzFgYUb/yCNzNbbT1eU9AnwP276lLSG3E1Yq+vYXF/6DSQ2UsSNkvbl3KEmP/CS7qkOE
         My15YmVON4q5f4FXZAifbN89zCDX2vEbEnM+OWKGITpySzlf3tWE3yoCqTAIX+QdjzIL
         gB1w==
X-Forwarded-Encrypted: i=1; AL+hErHy3i5/sK5uvEWNTW7z6TDbmBXclXUIfO0ekww5af+hpOXXNSsF106L2ttY2qRvFuDZoKwXXIE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CNoutIjl+VzNbOG6PlgZVWJY8pNRWtq3yiaTMaxGYpYdEqrhS
	Oggd+b7Ssw1VK+cUXmVzehF5tZYfo9krNWdKN2lFDyP2UH4zDA5Zab8OLQ+S5YlIPZrHk9ihpW6
	0aEaaRdtuVknQteGvj/ROkjgXWFLdFhukeV3kSdS4uZOJ6oMuqLx5bozah74=
X-Gm-Gg: AZFdTZetThuMzSLhcgyCsw+Sab5s8XUI+CXdFSMPIRzclcPjHVONEtIXmy4IefiVGqt
	6ftQEOO0YkTnbgvF+fGEyU3skzPsiB7Oco6VlEJrmK/9cWYJt9sCyRxd+8njiCQd+qoVdhYi6Kd
	/DPAc/L/CusVnKxpWcroC91IPmsx/qdzYkv56tLtHF36OiKeNHUAJnSNXjriirAOQNYZ43xi05t
	/M84T/XPUPpkouK94ITFKAs1MgVDUnMnfqP/d18ud7LiMCeiMV2eE/K5/bfSxSHfj+avOwOWGxB
	FcIFdOsiMg5m3n7rw2SKRsOe7yWVacdIPTfnN0jahSjaMavlWDuA6uxwWScG18oXP3SeXsqC+00
	9md/q4cUm6j421IA+9tV2tH7b+pRe1wGhRZa1rjjC+0oyNOvTrBZRO3Xlco0YSu5NkSbsxG5d
X-Received: by 2002:a05:622a:1a8d:b0:55d:2f53:4e7e with SMTP id d75a77b69052e-55eab5df90bmr134668491cf.68.1797284853855;
        Mon, 14 Dec 2026 13:47:33 -0800 (PST)
X-Received: by 2002:a05:622a:1a8d:b0:55d:2f53:4e7e with SMTP id d75a77b69052e-55eab5df90bmr134668081cf.68.1797284853231;
        Mon, 14 Dec 2026 13:47:33 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm1518935e9.13.2026.12.14.13.47.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:47:32 -0800 (PST)
Date: Mon, 14 Dec 2026 23:47:30 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Jonathan Marek <jonathan@marek.ca>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Satya Priya Kakitapalli <quic_skakitap@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH RFT v2] clk: qcom: clk-alpha-pll: Fix the rate of Zonda
 PLLs with a negative alpha
Message-ID: <wznsbx5rpqyidsnfespfkhrbmwcgu2jdrfqskathrlx66dkunl@m5kducjqfpg6>
References: <20261207-clk-qcom-zonda-signed-alpha-v2-1-79b8bc894007@oss.qualcomm.com>
 <621aac6f-eb74-461b-afe3-092950b4617d@oss.qualcomm.com>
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
In-Reply-To: <621aac6f-eb74-461b-afe3-092950b4617d@oss.qualcomm.com>
X-Proofpoint-GUID: a8IWVV6wczN_cnqAjCMe6Y4EUNWu-VQn
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b2063f7 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=RG3RvxeOf2Uf9bMwX_8A:9
 a=CjuIK1q_8ugA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: a8IWVV6wczN_cnqAjCMe6Y4EUNWu-VQn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4NiBTYWx0ZWRfX8LpH9fOOFUD3
 qsgcmiVFiXSpCxm0sxo70NIFxFx1lIDXvLS75/ssGY6FFmvzUEpsQXCnHXIv3Ks7FNeJ7dm9k88
 j0GQRVrrWbsB5d25vSR1LkvXZReVIrSS0AkO6Mt3KgSJO3uSlh0oeN6oM8UpOwO2deNguzx7S4K
 n3/LyC7C0JFVNQ8IBlqAwlOW8ml5866Gj1WfLQsuDVe76UkrPyshUiW5mXgX515H8RpZkge0w5u
 iVQnyk9tgrxK7ln65TdCYMNxaa70D2dZfp8Y1+ThBhLrL732tN5+ZO6irW1WFkMulRMHdQyYUOG
 LwOUIedNIjCxsGncslQdX8/kWGvRTRZVf0xrANQwZl16SRcUjz1iOobw6w9pW6lQe7ClUxmfIFL
 po6ZVNE8EuU2lyS/IYFc4oOVh2XAVoSHd9m7C8Utif0KHUUf2BkimnKPSiWXlyh7F1w/J+EFIEI
 iWsg30bWW29D5t8EPHQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4NiBTYWx0ZWRfX3oXaegI/s+So
 9zDxw0hJWdqGFcV0aP5G+AGAHF9G0FKjptLAgvxU68P+P3ztRqVDDEaDMh8kHHlhdX46UHJ4myT
 Pt+U9VLMfsZQAUpJNQeEY9D2Xmqk3KU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140086

On 26-12-14 15:33:11, Konrad Dybcio wrote:
> On 12/7/26 1:12 PM, Abel Vesa wrote:
> > The alpha value of the Zonda and Regera PLLs is a signed fraction.
> > clk_zonda_pll_set_rate() accounts for that by programming L one higher
> > whenever the alpha value has its MSB set, but both PLL types use
> > clk_trion_pll_recalc_rate(), which takes the alpha value as unsigned.
> > For such a configuration, the rate reported to the clock framework, and
> > so to all the children of the PLL, is higher than the actual one by the
> > parent rate.
> > 
> > Add a recalc_rate operation for these PLLs that takes the sign of the
> > alpha value into account. Use the alpha width of the PLL to find the
> > sign bit, so that this also covers the Zonda OLE PLLs with a 28-bit
> > alpha value, which share the Zonda ops.
> > 
> > Fixes: f21b6bfecc27 ("clk: qcom: clk-alpha-pll: add support for zonda pll")
> > Fixes: 0c31f6a3ab7f ("clk: qcom: clk-alpha-pll: Add support for Regera PLL ops")
> > Cc: stable@vger.kernel.org
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://sashiko.dev/#/bug/linux-17339f1f-7afb-40a5-96cd-70361917e0f2
> > Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> > ---
> > Tested on the X1E80100 CRD, which boots without new warnings, but does
> > not exercise this change: the registers of gpu_cc_pll0 read as zero
> > while the GX domain is off, so its rate is reported as 0 either way.
> 
> You should be able to test that on an x13s if you have one
> (camcc pll2)

Already tried.

The OV5675 uses mclk at 19.2 MHz, which comes straight from TCXO.

For camcc pll2 to be used, it would need a different sensor.

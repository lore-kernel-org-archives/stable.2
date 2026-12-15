Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341864;
	b=tleBDd7YvhNjxWckLXGjZMXzsVX0wGPX6SV9n1A14FPa0sqDbcxy8cA580Ux1VGKvtvm
	 55o6A5l0FfhOZhp5pyUzahNX6EKnBcuVj1uKkeMMj3mOfvigiiBXJ6jwZlsBmmT6irC6E
	 5AkbTK9dVEIv6jqjChCTCaEmqn2i4p18fvLssl8AbfCxjuzHRU26zK/yo/Km/WRputCDx
	 xG8BVzLsh6MbBCdM8erD3BVavbiomrJiIAhlokAOc0jFTcBKk23N29bOXNV68c2V2bjF0
	 /WXb88wB6IiFZV9AaAlLzrTcuGK3OpsUAOCaGx61KoliJtMWzY3uA+Dg43JF8p3crxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341864;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HUrIrS02tOScvxE5hfe4cwfo0xl4WD2Zojkl2JRC7es=;
	b=uPu5hKqFxD5/UIYQYhayYeH+Af23ocj9+Fqznml02nhcwRvUoyUfmToZCNPxvMlKNcvt
	 2gN4QTzHemd5xVWtEKCqTMadF25FI6C2j1NuwnCY60O6Icr3ySGyCvqxMjJPbUk6aZNZK
	 Bmb1UJJDaNj49vN4eFnW2UmcrpopnqKpFp+ijXtyVaiP6mHUIJ5X2wlZQGT8Y4HXH9oo5
	 l36eTRaDjQUCnvuvKDpcJetMA9+yEX1wFMBcRxRECTVnxkB69JhJaA4WVqFCNWtP90w5f
	 qXgB8yMJiLCyKXqKIBmMsiwVx9nC81Y4RWxReRqBZeRlpT/uB0poWHCHrInZqZ/TjdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HNQkoi+n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rw19pGc7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02170606A334
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02170606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HNQkoi+n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rw19pGc7
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD2c2r2052225
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:37:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=HUrIrS02tOScvxE5hfe4cwfo
	0xl4WD2Zojkl2JRC7es=; b=HNQkoi+nNOA/XQwsqNxRMEREM+zyonJwmDXiUu6b
	dWJ0g7jhj8BbXNmjj7b4j/5IwRPlnZ89MVXzE3SL70KPsB0mRZEejFaRVglbuqYu
	WUdq2SDj62WqqZqG1IKZ6VhQ+EPdD+9eb1f3DG62Dv+dQEQ41KfxQmRoGu1O1tLO
	rBnIkqM/iw1PIKRJJjk1p8rrKbyQEK+QMtDhvGL2ZcqApUAXG3o5gskkebwfeAHA
	eO+56Sybq3nFMQefe3gRlE2YSOpTGLKqwd4nalcFZGUpvViJQNuJMW/U+ZdKKDKs
	a4ByoSGXoqPK3HipBY29CVH0ZHpP26CDIGIhLVq7xJ8qmA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhu0f9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:37:42 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a129f08557so403381241.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 05:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341862; x=1797946662; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HUrIrS02tOScvxE5hfe4cwfo0xl4WD2Zojkl2JRC7es=;
        b=Rw19pGc7SbtGEtyd4N8SXUyxzwlEMoF9XepEv+Q8LYYRxI1sKhngwVsqbjHW+MfZFw
         tNiNRqtXbLu9b2d8ky92daXQNRO+HsaVm22JgqV1n1mI4E5vYgNyFhPn9Xy+5irtUNVm
         sNYjGDKVjUSDWW6YRzjTZHc8rBQwkHCDmjwtnIARjGoPLMMP0PLY3uSi1+EmefVucuOB
         6QzXD2qnULhna3OIRYIa28swEGF+zW8S9OWas0NM3S79+8FywpVy6oc9UYU16I/dLNbQ
         lxW6rKWG4sktGwj+8JwZpTbKpRD3bl0D2BTq3+7axdCZIwqvzU/oEjcNdx0u1Ju2mhRH
         3RPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341862; x=1797946662;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HUrIrS02tOScvxE5hfe4cwfo0xl4WD2Zojkl2JRC7es=;
        b=Af+6G1sVMXMXASbTF+tI0nIs/Y/jkC8TP4J9BgfcWGMA3VJNKNEAOHT6cnssnNSGVa
         /bDz/ruDfcDRvVvNbbV5Q/ri+TLd3Qcem0/2H8/LWyozn+BxmLP91ihO0JOn8VP0fv7A
         w9yp6/J1yacv0EATMeqiach4NmNGVyt5RcL5mDAmcVggmM9OR7BmUKeYT2JUrNU5xTMu
         h4O/TUL6WDyGyPG/FLHnOM2NiWxgZQ4vWeVMxEReR/3rDO2oumwNmI7flpZ5AXMHtm8k
         OgT5HiwKSCqiZclFBIEozAmePv1PDMevW9HZxkiQqM9MGwbM8+01tFkWRsR7y0XEyyoH
         LLdw==
X-Forwarded-Encrypted: i=1; AL+hErFXCfMeSbyACAfWRmob+7lwFiU3coezztztk6FF6bc7y/TyD9idbpqu02siZjqns5FK7gQ+xgo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlCa8IykeoKun+3rvQ7Yks1fb0NAElT8eit0NcVWncQgsy98jg
	f8nSqp0T8mj4j+eH3kd3yyT3b+NxznszS/zVLmr4cutf5zJa4iH+dlXzi4J73nScUF2ZdX8XFLO
	hgj2OZ6O5+Ox97tzLlYhoS0/1Bm9ZxT3h/YyDkGZrEUv8rwl/XsWb5y9eJlM=
X-Gm-Gg: AZFdTZcV9YG5CTe4PoivYYM5qVlM6Ly9H6YaIeeLMMYEXqek2ApmqDr2bA0xNsQ0Tkm
	qq9DA/0RKYB9RpnJ24xAAgtFD3BlCigqG+JpwRL2d+hljS4D/29N42gaJs5H4qBti90ar6kQ1nQ
	4xD6FJkSlBZvBBdRmB7yu75HYLgDSyLRAGR+oR9Q1JarD8n+/Won/iTMCqJbcus4gUmMRNR2wBf
	qpmbshxfgjrQihvaBDIx3CYv9UsT0OKrgNvGv8jKzdT/lDxRFwC+Af8XXaFLMCY2XfNCN+EXaUm
	NQbx6JWAKb+wNZfMbYz6LBY1QOiBNgW21SuYSGoj42VxFLGrbbG4IgQwvgeAa2/W2OQK3/pYQhC
	fe+YNoQg4lCDRHDkfwelhLFMCkqXNrIb+iMIRIfZVkiPu5zMGo0eP4nVsDp1RXKeWtx+pK2Ok
X-Received: by 2002:a05:6102:f82:b0:7db:d7c:d5ec with SMTP id ada2fe7eead31-7dbbf32dcfdmr740745137.19.1797341862074;
        Tue, 15 Dec 2026 05:37:42 -0800 (PST)
X-Received: by 2002:a05:6102:f82:b0:7db:d7c:d5ec with SMTP id ada2fe7eead31-7dbbf32dcfdmr740722137.19.1797341861411;
        Tue, 15 Dec 2026 05:37:41 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f295914sm3465323f8f.53.2026.12.15.05.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:37:40 -0800 (PST)
Date: Tue, 15 Dec 2026 15:37:38 +0200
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
Message-ID: <reml5cnvvv7c7hqmrogsz3g7nwkskchy6lmawrsjgyfv3oor4f@oetxgyoj4a3o>
References: <20261207-clk-qcom-zonda-signed-alpha-v2-1-79b8bc894007@oss.qualcomm.com>
 <621aac6f-eb74-461b-afe3-092950b4617d@oss.qualcomm.com>
 <wznsbx5rpqyidsnfespfkhrbmwcgu2jdrfqskathrlx66dkunl@m5kducjqfpg6>
 <54166774-d513-4bc3-8984-725ef02986fe@oss.qualcomm.com>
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
In-Reply-To: <54166774-d513-4bc3-8984-725ef02986fe@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfXx3YfDQym4IvQ
 CuUFODPD8HX1nYFzJOVGCqz2HiGmZdxr18+Y/I0hFE5PjVIBBcSikR3jSiESxObmCRNycg8i1PB
 8SMomZkMrqeidgXV8a4W2TM7kU3nWX30wLkOU5xdAYwfB+a+vof4CSU+ITWxKo2va1718Fi2m9a
 N6f8BeC3FH9Pv/w7EuC6CdBwm+a/4JTWXU/ThuChoUQdnTlAr/QWjHdOq+niKnx1nhKwonxd7eg
 xzxX1SDTyIyFOeqU9uxqVgRGVEHOwjtPbppdSMamchxikkGBSHJawIBii6FhkdiWxhAw83Ud4jO
 Tcb1HIWZoE6n5tPaV6daJMEkVJoauWcWqZsmtXt7kz2ZJjPVEjUxqg9thIVBEXul9lIlrknLt87
 CLYwTBDClmCs6b+acRLrWnOZRgbw/K6sZU0XnKhCY/NJfYBa8AJyH/d4SLxG89ODRDs2rbxiPJI
 iLyQ+FyVe2pM1tRy8ZQ==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b2142a6 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KEG34obdrwROiC0j59cA:9
 a=CjuIK1q_8ugA:10 a=1WsBpfsz9X-RYQiigVTh:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: iOpTZwfbKugLIqJ7yE_Ns81FzDu8ZSxX
X-Proofpoint-GUID: iOpTZwfbKugLIqJ7yE_Ns81FzDu8ZSxX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX2nyoYNMRpwlV
 yHBbZtGnFy06bdwAXt4AojWc5TT6yqRJcVsWfhpjvZevCLivPorecvltjZS3zwhNIQ7nQrzFypY
 jnVzYtjlJbcw9cjcU98Xi3mV26KEa+c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150054

On 26-12-15 13:27:26, Konrad Dybcio wrote:
> On 12/14/26 10:47 PM, Abel Vesa wrote:
> > On 26-12-14 15:33:11, Konrad Dybcio wrote:
> >> On 12/7/26 1:12 PM, Abel Vesa wrote:
> >>> The alpha value of the Zonda and Regera PLLs is a signed fraction.
> >>> clk_zonda_pll_set_rate() accounts for that by programming L one higher
> >>> whenever the alpha value has its MSB set, but both PLL types use
> >>> clk_trion_pll_recalc_rate(), which takes the alpha value as unsigned.
> >>> For such a configuration, the rate reported to the clock framework, and
> >>> so to all the children of the PLL, is higher than the actual one by the
> >>> parent rate.
> >>>
> >>> Add a recalc_rate operation for these PLLs that takes the sign of the
> >>> alpha value into account. Use the alpha width of the PLL to find the
> >>> sign bit, so that this also covers the Zonda OLE PLLs with a 28-bit
> >>> alpha value, which share the Zonda ops.
> >>>
> >>> Fixes: f21b6bfecc27 ("clk: qcom: clk-alpha-pll: add support for zonda pll")
> >>> Fixes: 0c31f6a3ab7f ("clk: qcom: clk-alpha-pll: Add support for Regera PLL ops")
> >>> Cc: stable@vger.kernel.org
> >>> Reported-by: Sashiko <sashiko-bot@kernel.org>
> >>> Closes: https://sashiko.dev/#/bug/linux-17339f1f-7afb-40a5-96cd-70361917e0f2
> >>> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> >>> ---
> >>> Tested on the X1E80100 CRD, which boots without new warnings, but does
> >>> not exercise this change: the registers of gpu_cc_pll0 read as zero
> >>> while the GX domain is off, so its rate is reported as 0 either way.
> >>
> >> You should be able to test that on an x13s if you have one
> >> (camcc pll2)
> > 
> > Already tried.
> > 
> > The OV5675 uses mclk at 19.2 MHz, which comes straight from TCXO.
> > 
> > For camcc pll2 to be used, it would need a different sensor.
> 
> Get crafty ;)
> 
> - F(19200000, P_BI_TCXO, 1, 0, 0),
> + F(19200000, P_CAMCC_PLL2_OUT_EARLY, 10, 1, 5),

Good point.

But that alone keeps pll2 at L = 0x32 and alpha = 0, i.e. 960 MHz, so the
negative alpha path is still not taken. So I moved pll2 to a negative
alpha as well:

-   .l = 0x32,
-   .alpha = 0x0,
+   .l = 0x33,
+   .alpha = 0xc000,   /* -0.25 -> 19.2 MHz * 50.75 = 974.4 MHz */
...
-   F(19200000, P_BI_TCXO, 1, 0, 0),
+   F(19200000, P_CAMCC_PLL2_OUT_EARLY, 7, 4, 29),

On the X13s, next-20261214 plus the above, with qcam running, the
registers read back L = 0x33, ALPHA = 0xc000, and camcc_pll2 is
reported as:

  without this patch: 993600000
  with this patch:    974400000

So without it, the rate is off by exactly the parent rate, as described
in the commit message.

The mclk3 RCG still stays on TCXO though, since the sensor driver never
calls set_rate (19.2 MHz is already the rate it reads back), so pll2
itself never gets enabled. But the recalc is what this patch changes,
and that is exercised either way, since the PLL is configured at probe.

So I'll respin and drop the RFT.

Thanks.

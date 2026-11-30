Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043505;
	b=ayv2VNfsOxb6S1vd9bO0dL7Y2vogk17d8lAzTBDHAxlhc7caihYWouuB+x7/E6NECbj+
	 oCopB9ZlAuBcZ/of0xlSXXI0PnyfrFUjA0b1Jee4sFwbA/SgZKmWMTS/RtwKdKz4o18ss
	 mwe0pRbohXTb4PDPiKzm9UvG8w4UqEKjmacic48gCojpqL0g6bDCQpdnHnF9hKU7bVw2l
	 BvlKRYUv1k3UoSSuf1+iPS8q97k66GJ/BVmhs/Qvc32Hc2WyAbxi1/DXHapEGC84XCDSS
	 ZdMqCTkUYaIIrSOQE2Dz3G7y6qfv/MVLKYw6HrgDoWdfyE4DPOrWzK9IqF6f4GcQqwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043505;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MmANSog+frSTwvhKxGTLEH0hO5iZwFn5wnXJp6jF3jw=;
	b=jEc5xU0jodTD3R8cpW5SwmlgPGJLoum0kxVM7RkZOCfT98x1uRJiPe27mHA/dHagMPK8
	 SICVp6fgucBWwyviYcmc56k97A4SPcMEzs1JjvTZ4IcHWt24AetmbABclp5rbUT6Me4fQ
	 64V/HSJ3TCr64r0/IPU4da4orWZUKOMpZc5jsuzOwaXVRm9w54R02PwXxDJDRX7/3cSsp
	 9K+5J46Rnls7JuO6rnEbyG490aHpLVZTYn3RDFdwan2iVcQkiptJzPgrtDei5G0NC97Wp
	 IHqrXW92rznxMGoZFkhP8AEZKpj/vGVXeWRBicCNHbi4IcxtOUUJzVL2PijlYLNdCnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nQJh2H+L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ii6z4ywZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B879606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B879606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nQJh2H+L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ii6z4ywZ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V8xN3018160
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:58:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MmANSog+frSTwvhKxGTLEH0hO5iZwFn5wnXJp6jF3jw=; b=nQJh2H+L6ukx8+dY
	bHG4CEcxhpLS8+7qOjjR7Sdb42qU1elz1HyQdRA8AVrpbTOQuIlCt1SRuosaOa7W
	ULWIY0EiLPaD6tB8Y1Q2lowr+gE9efwwA9eGJKByvwrsrGBftQoji61vqlO7Dys2
	Hq6zDFawbalXVTtl6iEBtNcFDDOuWb7vuCTDYE3iBSsiDqRclZnammt0+mbslv6T
	5t6tqkXmmZzGvEuLXdwGZ3m1uG9b6ZwCmqSz6FIa1q7KZajT4AzS6a2qiS+Bo7z3
	zPmbOCrqT3m4bhk4t3rHhPyuoXdbADfZzNWbZ1vL4YsLvGAhaOKr0kLEjDBRsB1p
	xeFLSg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qphrg9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:58:23 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-990758837bdso146838241.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 04:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796043502; x=1796648302; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MmANSog+frSTwvhKxGTLEH0hO5iZwFn5wnXJp6jF3jw=;
        b=ii6z4ywZlCaT3IcM9z7EVjtf1POCApTs8Lvbix2F133R8JqMJ70zyu0/WYz1gxjAFN
         pcpqpPc4QCPIyVrFgOQFT5V6n9y1pX2tPi4JBi0NOhzillQdHinHgIYq+PjztgGn9BYN
         SlWw0SP19fVItse91AY4Dv5Qr2oVIjJEC3To0LVawz0ptbtL4KfPjMCV6FSPqcim9U2s
         K/hm4hWyt+0ptJ/Tdveu15kUZfsOy/gs69LHKPQao6PLVooXu3kZvC/6uywCHBAGEz8w
         af9sGmWdK2gAt1EE2QWdHZ1/VHuB3dVPzFsCnUKXwYTWxzVKoS+kH0imOxoISFLEeyl8
         SsbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043502; x=1796648302;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MmANSog+frSTwvhKxGTLEH0hO5iZwFn5wnXJp6jF3jw=;
        b=qM4zHGUMxjKyAmT+0sIu11r4PXSXjyrfac5LMpj0ARurhiyeVxn33U0bRafpv7GXwA
         s25NFkYbnQTFEIqtlQSiGEj/QRIeizurjWhnwXfkLYu8gYLWfv89FJWyV3T5yZ2SpJq6
         SwX5Kpvui8Vii0mElCvyhpjZs4/ZWSM3GAgSuT9i46Qj4G/DkDCqtHkMdc+gycXDHP32
         q5Zhh+k96nnWt368CLUJCXt5Z5XfZjpbl9YyTV+c9bHjgAuFJbqU1M9q2uyriJhgDqRE
         JfUTCf+L2Yg1HWHN0gfXNS80Ys8vbWLFqg6xwlePlnTRKYZbZz7enrG9StKX6feHRXPH
         ai6g==
X-Forwarded-Encrypted: i=1; AL+hErEnAR2so6YICloHdNLpUJl37Dqh4GYsfjs/xOTZYjtsfha+TPsvmoPhF9eb0kH1X3yO6m4vLvY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8oUiJKVTsAI2JrToaVtQMBffHEAuTRlOMxwRSgM5lgn4i6K+rf
	+J9FVeuMGA7HQ5qvli4XnzEc7KZxEAUj7ezzsmC5l4ScsMfvoTq3+d7H7uQlI2FAbfl41uPLnRo
	Ji7QLeTcm++QJwRPhGBgX4Bm/vU/cjPBY3fo4ecfTLuvTSBLz4hnkFUFcWv0=
X-Gm-Gg: AZFdTZf1OzVCs1cebNBVJcKiJk4fPvCPwVbgjF04AA1wdSXKwnOHWgN/4tapZ7KqwzX
	sjD9HA6XRtz9dIp/S8E2ybGjxDGXBpLr9KFB8mvREW2LyagobiCYYtB+bWcJHD4bwAXK8pr3S56
	PawuSEZB7MqGjtwZHBbB7WHBQ8sOY/XYQMRxQWuHPZ5qsSyOMMVIuNi41VFxXXTtrpDpwdp7lvy
	Q9sjD2uoRN1WF0fLK6blliNLCz6ELN+5P77Obe/mql0pZCeNsrwA9SUl64GI5RYKHnFWGxjyrv7
	mg/RZU3VObZYuK+TWWuzSmPfSJ2jql6xdG8edWPdmkTnRm9vdP9SFpdcpgINntonb66ZtV7LmoR
	MAxvL+mAM8a/72MIzhWS3bVg9/VJc/Bc4jX6is2BfIi1FZGzcKJwHAknEvR5ftuHcJqfXVz4=
X-Received: by 2002:ac5:cc70:0:b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5ee8af22cf6mr22145407e0c.4.1796043501828;
        Mon, 30 Nov 2026 04:58:21 -0800 (PST)
X-Received: by 2002:ac5:cc70:0:b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5ee8af22cf6mr22145368e0c.4.1796043501371;
        Mon, 30 Nov 2026 04:58:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e362bdsm14593664a12.5.2026.11.30.04.58.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:58:20 -0800 (PST)
Message-ID: <65991740-9d14-499a-be72-c404dda40873@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:58:18 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] soc: qcom: aoss: bound the cooling devices to the
 binding
To: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, stable@vger.kernel.org
References: <20261128-b4-aoss_cooling_upstream-v1-0-55c1b0578582@oss.qualcomm.com>
 <20261128-b4-aoss_cooling_upstream-v1-2-55c1b0578582@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261128-b4-aoss_cooling_upstream-v1-2-55c1b0578582@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: k89kDSy0Y4_bZt5X74RWrGXjhm7Ui-N8
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d72ef cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=5ReC3hO15RPMRFd--YkA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX86CYJDUTRJnW
 QKqHRofEpZ4zqQvkNXhF/1nSw+VpEWsx9hAHj92zlTsUvM9vErTkUQsa8+hGhEXFpBBjDJB+Ysv
 68s+h/TjpY+X0ymJLL556kmxHBflvl8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX7EhDybn1pt4h
 ExCv1MTaA/WHFEn0cZakV8gfMoK8jnUiYDAm2lnV7u/5O0p4H+0JEKVEyV8C8p2N0+ijkXvkV/q
 c4qSAX5Gc6c/Y1PXjMxJSE3qQiXiHPf8czSlyZKDci2M2XUSei7DtMDIytFrRxrhBBmDWIXXaFf
 MNIKUZ5pS4U3gqZU0hPeLohZeZEVBgWWhzyqKYrD75HOYQsdaQhkbzxOABvFgOm+RR26S7iekdB
 mOfDglj6byCj4ltP4g/s3iQLUnUpOu/tGNvNa/kI30S9cJWt33R1H7eUKPsInzv6XzVGDc8XGSq
 F1lKi9AxvYjo/dtCe31u4wir5DUxL1NNXaIfqrEWdqhFmjesUCbldeazndfwxJrlMHB0MRM8d25
 MAmv6mA++SBiN/FoiM66Am2+FlxegmoPmxUPMHyTP9vlWBgI/vL2vQ/Tu56mDrMAAEGRgv5sMno
 gpJWT+ScneC9SpU1iuw==
X-Proofpoint-GUID: k89kDSy0Y4_bZt5X74RWrGXjhm7Ui-N8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300051

On 11/28/26 5:10 PM, Anup Vishwakarma wrote:
> The qcom,aoss-qmp binding describes three cooling devices, cx, mx and
> ebi, but the driver allocates space for two. The registration loop
> stores one entry for each child that has #cooling-cells, so a device
> tree with all three children writes past the end of qmp->cooling_devs.
> 
> Size the array for three entries, and stop the loop with a warning if a
> device tree has more children than the binding allows. No in-tree device
> tree has all three children today, so this is latent, but the binding
> permits it.
> 
> Fixes: 05589b30b21a ("soc: qcom: Extend AOSS QMP driver to support resources that are used to wake up the SoC.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

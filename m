Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412558;
	b=P1qBAmIksL+HFZ4Nv+ntxYrtsJxtIxBWJVwiV1oHSOcCVdy719JvINA/ReECWYKlkCPe
	 yP1psi8rSsuu1pjHqJD8dM9j5xRyaSa92odjdeSSLH7BnmaJi8Tv+s99qnfAI+vkSvuFZ
	 p75NqR3m9BTX5wLUwHCr/SA4TGiwOh6Qp3Ph74y0PMr6+VDD2K2oVWLgOA+SOwkl7plDn
	 hpv/9B8XtHyxzpBoLwKbBG9/sCIP+Gk/jOZMZ6r2p4QSwVaWMjED1bB4fZhKDaK5Kw6tu
	 ZBlp+JG5uqwlhfsSt6Xp3QlffhEHD5AsnuWdiuVY01Qd4VNCgUtU95QQv/PVB5XPixw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qeNe7rYWZLHIWjn0KhSPe/n+z2vUNW0N+xCVUlTnxtc=;
	b=bZsyjHSGV1r8LsQ4Xe0sEsVDnPEH0osJsD7taoBaDrEovVgP4rNiQRjRTUWMl50bmKWS
	 eepalyF2eM70OU2rcXjdAv8lDUYJWIiI+lGacXRVikYTh6iG8ftqAgB55Pit0/KuDBc8h
	 eeg6md+ozVGQru8VzKexeR5aX1XbeSl96i6Jg+KrUCzITSHKZwtV8JKC+NYteejDNzEEA
	 ee+pyZfrchGOCbLf1mBrM9GAU/xP+5AwdkhfIBPG3JGOFuXVyIoFOe1rjgjgQca3+yUj3
	 Cd8fqQBJ60e+8ILqgLL5sW1+3nJI8zGFQ6E5FWA0djwydbh0eiiG2MqF2faNxC/jdhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gq5znXbu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RdarjiSr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3B3606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E3B3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gq5znXbu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RdarjiSr
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BOS7425349
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:15:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qeNe7rYWZLHIWjn0KhSPe/n+z2vUNW0N+xCVUlTnxtc=; b=Gq5znXbu2+kh4pCn
	hTdV/wzweLt4n3ZGmYsG0ewMQx1z9QJ/jTcLZfpI6TXft9aQmCzi5KrJ0/ts9zy8
	ZaZhOeDjCn2CrZJIKUpVHjqOoOybC64fRbl6Y4C5+Q5COAeewzuhWskZ3n1PEosJ
	2cnqGtGi414JrRvIMGRXLxPyP3eKpzzpJMBUvl3i/V/7PEkxfG/KPTPdA70UL3n1
	tVkEqr4VREpftSv+UdXJ23ogoQ37zGODpsFirKggGVTEPd9xqKLjzaWvPniCzQ5W
	UwwTog86Ap7n6dyCEi+ckF5J6meHKAgHmCrodACvsJ+jheTTt1Ouxnpx2ntJfkdC
	JeLSxA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1ruxy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:15:56 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ece5baa1eso2272201cf.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:15:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797412556; x=1798017356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qeNe7rYWZLHIWjn0KhSPe/n+z2vUNW0N+xCVUlTnxtc=;
        b=RdarjiSrn891ap5ngLYqTXLS5pDH+ACfMA6Z1+knxByba8LOCkYzw8Qlelz2K4qWHi
         qkFQ/8UmW2o/BCp9tDMZNZjgDYSnoiZ2BJhZVRSrrM1XvoyQ75zskSODb5SbZfcBXgNP
         5KWaqyTCijp6JfZMvQtQY5PsRpy6Hn5sjqUIrL3s32DtYI3AR5SpBwpHugAiQ43FFeeX
         MGAHLKErb/DRV1+U68SM6BhfWKhI6SJNDZS4Cge33PL+d29NceCdKcv6prA5tEAF0qZ7
         SHmMPK3MVEy4zQEu/aMBr5feFnEOpkiVBYxCQvWuLCh7J7r7L/AhI/RM4DeN9SA9qxOO
         N/Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412556; x=1798017356;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qeNe7rYWZLHIWjn0KhSPe/n+z2vUNW0N+xCVUlTnxtc=;
        b=eqq8cmJt6KFI4d0GHsKl/NAA2kfWLlp8H6MyBtuz462fXEt4XL5pg44bt7HEbQS5I4
         U1UQbIg8v4Cn6vGSEq1bpaujF1R1ZcdfA2szAd/EjJibo3CVTDMKAWifLrAhVYVbY4Md
         0TB359ehCJYPyCSJPlfqpTCSTm9qy0mga9AO54iFU691J0U6pvLEcTaPBOeGgBniyCfS
         QwjQ5HgHgHHl/jxpNJa5J1DcF5wteFBoY1fHgHirxCq/zIrhYCaQTqM82P/iBiw7sf4q
         qj790esi3gBIJ7s/IgjKflpK1xTFJrv2LbXvcBegq3J0A89TjMyJ4oiHaoTudhzWXloH
         yeNA==
X-Forwarded-Encrypted: i=1; AL+hErGUKFHQTyFzU6+CFAeTfnbbUuvJOAANjMQMpbmm4ycKjF6J4DgvZ6YeXQt25HSiLwZnJF86Ky4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgLdJu8s6ZfzzXIfxI39uNhNgyCSADo/A4e0a04ktMrzLt+nv+
	gxtLM0qlMAa73vM3DYY0794XBqHS3Gop4t4n9QV6+0dmJe5QyW2AygoqznZ8lJPENBq1zgh25qP
	ACwME6f2SkQYQy1/jz0G+CB+b1ReEj2mmSFcRNqvcRy7PiCqrY66fqqhCUc0=
X-Gm-Gg: AZFdTZehJdtvHHAbyMlC9ivqfidM+i/R4RXzh5ZbA6sXFxITburdE8VZmv/EWtylnD8
	cAKH6/P7x2b9cr2hcC000FMYUOcrylmzom7CX/igQ13n9dZ6lxif3aVuQ1kak+Lt/dx4Pqm5R+2
	e8lxI1s65DkAgTcEtIb5+DqKmsXz2FqmNudhkboUaPruR+zpMFpxWd+ifa+9GrjBudjhYEOJ2JV
	KZ3k70O5Q3vCR3WqIuCHcjc15K3VAz9/5g7iYzCZ3ktn1zLdVPNbtdvePBa9Q6IpIf3jWubOawv
	qxoRDEZj8F5SJywwUEhbvnvk8SeBmwnkIN2xzXE+cA3B0WZ2MRYFTXZGZ1HkPgNRwpo08t65rwG
	oRvXUR3IJgfNSNFe6UvsmPk8v1cm3v5VEKBb5tnYUFCwKGwnUDv4VJ6Ll/q2WeEZBrJztBpmRam
	/MVmIWkQ==
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr49978181cf.2.1797412555547;
        Wed, 16 Dec 2026 01:15:55 -0800 (PST)
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr49977771cf.2.1797412555007;
        Wed, 16 Dec 2026 01:15:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eceaa7sm63275166b.58.2026.12.16.01.15.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:15:54 -0800 (PST)
Message-ID: <73b14370-6722-435c-a8d1-70cabfcd27e8@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:15:51 +0100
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
Subject: Re: [PATCH v3] clk: qcom: clk-alpha-pll: Fix the rate of Zonda PLLs
 with a negative alpha
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Jonathan Marek <jonathan@marek.ca>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Satya Priya Kakitapalli <quic_skakitap@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>
References: <20261215-clk-qcom-zonda-signed-alpha-v3-1-3a7c622695ff@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-clk-qcom-zonda-signed-alpha-v3-1-3a7c622695ff@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNiBTYWx0ZWRfX4VouHnKtfe01
 Qr7YQFvdqtjl7geu6niF1kVb54xfZdpurmno9c3utyg1BzROK6OVXATnqoxgcwvhqCzTrz+ZCSU
 VakCDz9pwklHFb8/4o0weue1eAkIIrm48hx+VbuhXtOlP+r1/btPxH26fbuJKaVn2es09BCGpMD
 MK+kBBeQHlc7pOnKFy1fYfbqiWWuu1oNUvkIPV1I+L9gEQ98iBAja+2ZMblYKLRZYkM0rwHclcS
 Ozy0dVOoDK345B9sCA/e0Ft2gl0ks9oxw4uvtMpwHucGpm5grNw+N5VyHSaOgE6b3pgdWxHr8p6
 raNxb4qQ+CUM5Z/DAFjeRYgNpccuA5AvpIYLp/V1cVEVXKrxDVadPzFlPctLrpv3Wvz0ulTC1kJ
 bwfCr1Lo5lEzcUXNsi1cqQJPk8Reve9Owv+Z1FWLvhOwBHxqImuHNJEVOz5YxU/yM3Yu+ZuEdSd
 WdyyvI2/1+YmW3yHMYg==
X-Proofpoint-ORIG-GUID: 3GC48wClQ_I_4Rm2LiLSTK-j1c6Y1WzO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNiBTYWx0ZWRfX5Awft/kd/Z1K
 P2FBDHaxUUgfHxWKwchLnuRy75BYV4alywNCWq8RAPqCJ0h1wOThpmeodDnh9DOWmGId+MhvZce
 Uj6cMcoX864yD24zwV6fTczOv+7ajCc=
X-Proofpoint-GUID: 3GC48wClQ_I_4Rm2LiLSTK-j1c6Y1WzO
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b2256cc cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=b2FJ1yMV58xJQJOgxtUA:9
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160036

On 12/15/26 4:29 PM, Abel Vesa wrote:
> The alpha value of the Zonda and Regera PLLs is a signed fraction.
> clk_zonda_pll_set_rate() accounts for that by programming L one higher
> whenever the alpha value has its MSB set, but both PLL types use
> clk_trion_pll_recalc_rate(), which takes the alpha value as unsigned.
> For such a configuration, the rate reported to the clock framework, and
> so to all the children of the PLL, is higher than the actual one by the
> parent rate.
> 
> Add a recalc_rate operation for these PLLs that takes the sign of the
> alpha value into account. Use the alpha width of the PLL to find the
> sign bit, so that this also covers the Zonda OLE PLLs with a 28-bit
> alpha value, which share the Zonda ops.
> 
> Fixes: f21b6bfecc27 ("clk: qcom: clk-alpha-pll: add support for zonda pll")
> Fixes: 0c31f6a3ab7f ("clk: qcom: clk-alpha-pll: Add support for Regera PLL ops")
> Cc: stable@vger.kernel.org
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-17339f1f-7afb-40a5-96cd-70361917e0f2
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

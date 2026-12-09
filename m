Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791400;
	b=Gg7DwXfZxQfu/Yu6v3IQ7uVRJWs0VPnfr/gdKBzynjq899WtT+ML3VxeYpZGXPIszyIV
	 nXj2DmDeH8cHfFYt1IFbSqnAyVaSC0qpxh9DgF83HBKJB2T3SAg9HFu4CEI0owdPSEeVP
	 Y3P/LBDg5v0OdlBToDP6pdvMFmVJ9WBBZjlOWnmvdfCSLUOtMAQ05LnB+K1OdP7CCyCvD
	 cbxIcc9r0Z7sA1XMgotddM3J5kV+NDBM17kFB4IqUah02o/6o318WT/T/3fKj3c640fQA
	 L0ydOvFNnyEXXFmqP6OfFDFPsYNDrR7Vt+D3F7f1qSLiLqimvsyXZ2LcZ8kbmdO3pnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791400;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=;
	b=vxwg70vYNvZ2HZvvaeHV8Xher2wdfsn1ThBWKgk3XGobcVwRG/9csqmlmvqQrjC/udsD
	 +9HajRAZONjTLYj1D4CQWzXhO9DguxcVZggRp326uemMLjPSFbUWX2393sVZMFdJ5K9Xv
	 D9kL1NfKKGtFyOmDkLtplLkUf6SB5OjYPwk1osQoskPISe5wpxKgz7M2qFovyb3zthqgC
	 c3BnK4Q3okKy85jEBYMwIVp33gJYevZB7bMaQa74ji78KmkJvKrAmYxtJYu/0r84he3m4
	 +sBy7D6fl2CON+uWivbcMWyNsxWUratMeEH1cB8y/cmT8i/hlr99NJw4SOtn5pNp8Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XbXoYQtq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T9Gf4w44;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD440606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 04:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD440606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XbXoYQtq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T9Gf4w44
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94ebq01263037
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 04:43:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=; b=XbXoYQtq4n/ZnIY/
	VngfaaZ3gqXGcLwR00l4ln7/d0kXWuarIirGtuYzQTli4xZb2DGQ7mkPahDdFjSq
	Q5rz1FgSiUTxnrK54FyFIDoCTf1yKY4syWoVHmX5EiG6TUqJObZj2QMVYQyKC3Lq
	sWJIUFaeYYoEy2FLexzAboeSQnzT8h0IZIvd+vqA7HKXmT+W6uSWp2NXz5dr6k6C
	MlBxTyMEpVNT2qiRNREgaKadIOw5Bl+LyFFWnN5Ie+qilR5ImhNROe7VDnBgxN+s
	UzbwoEsZRRJ9uEzwr+AcNNou9T/xAbLeRbRAod7JwZ+QZoG96QFFl8pmlfnz2aX/
	bEp05g==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jekavb7ch-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 04:43:18 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce139d76d1eso206284a12.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 20:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796791397; x=1797396197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=;
        b=T9Gf4w44v+sZyhVwQvyGFFrEC8N4/3l9p8c7tQfFn8jY5J0DnFr2mgdaSlOhlOCTK+
         mgrAxfJN84lxA1aK03aOjabQShZ5MS8+920SHLVaFp/NqAgoOAaqDuu0YsrDtN1ImD/H
         2vpp/VrTDHBPHtUvZ4HTdugGrEzHZpgtAGkYeV9uXZNfXcuZ/HX4ZiIn9CDjsziqFFbH
         /0mB9NN4hh9C0p/vixyoqQx5osJ8iOMsmk2x04BhJ6YQ0MSd7eQg4nbkIuRgOT8kY5bI
         smcDwWzaMdTGzt8lIT774Oku4HmUBVYSUpPEFS1EY4HV9vX9UJCryIYpjMO26bI9DWKY
         6bOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791397; x=1797396197;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=;
        b=YYfueXmsw/XQ8jYUVv+1ouqUvzwd6wum/BiGXBbHGq3WYT5Q2H12w3gpp+VoEzKQ8i
         ZXLr6UwW7LtJG0lV1uvoVkVuhy3hgEYunACkz0VxTZ4SWeRYtMEZcNmsPzyT+zuXVrgG
         glYiKHi5Bu1M4GI6fBs1dtKmVfF75qtc9Ks+zEidfOvjpGR90eTbSPGrRsXkH7tDf2mh
         GZRGcc89NQxxl16TEQpb7pBDUXmbwLFBYMnqOvph9GOdRQKtuuBnqJ3X1ZTHsw/cguup
         jejv2QymVV53h60gmmsvSLWYytTlKb5MkVMIWMLx1404n13tKKNH6MbIoIv0ttfkyUvG
         xHfA==
X-Forwarded-Encrypted: i=1; AL+hErHsI/loNvbfLhTNFSIIESI/ZA4cWknI+5gKySH4Gbrhu/ONKfpiTfx5hjJ5Y1RtSTbTmtIasP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXmLK9p/5WPYYg+WU83spuOPQul9p4UbFlAFcrHrSOJpa/VkPt
	fNXQT0HoD1H6srnypnE8c/DKNqrC7vlcmQ2ccpYv4YXgv4rFt2d1IMk1rPU0mH9L/mfD5hyIduN
	wnoxzm43W93G4ySJg61naVvwAuIId2S0nAtKkEDLKRn/tIVnsUpGWPK4pk28=
X-Gm-Gg: AZFdTZcwAJptrXtQbU0kBU0riz89/YlqBU/xLvogfwoDUt4/8UXIu5i+XJ8zF9ZCJp2
	bUW/r64d8kks1k9KgELXi+D/BpgLDQB+d1lUhlOn8e6P5/G5CS6BbZ47rknuwz3oR2QhKd+nFtE
	KOxJ9ZU69vpgAHnBoydfAGhFTJUwDhdxabnF4OQbSHeJ8ID+0zXzC66IAM4REj5xkgaItDFwVR4
	W1RkhEO9e+ndYmNqiHhPgOj2lVgGvwJYSVQ+3Wl2cyTLLeQ5JNZoCeCJgF1WI/0BWfRe4QrcqjY
	lXT3JZBJCh+1bA/8111gL9FlwCY+prOpUMbOhQ/ftUc+N+V5ZE/g6HFMz4xmIW9QT6fHUbO1GU1
	fEBdD833jQ+rhNLFC+6rdYNp4DY9k7lxs+2bs9NzUvgMIdI9UW0CQ+dn9EnQREw9y1JgJWRTreF
	Yh1Jc=
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id 98e67ed59e1d1-3b86f6db0e1mr1984691a91.32.1796791397517;
        Tue, 08 Dec 2026 20:43:17 -0800 (PST)
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id 98e67ed59e1d1-3b86f6db0e1mr1984677a91.32.1796791397055;
        Tue, 08 Dec 2026 20:43:17 -0800 (PST)
Received: from [10.218.9.97] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0c9fesm222542a91.4.2026.12.08.20.43.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 20:43:16 -0800 (PST)
Message-ID: <10557d9a-d36f-4b65-a41a-3a8485fcd9d9@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:13:08 +0530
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
Subject: Re: [PATCH 02/10] i2c: qcom-geni: Clear dma_buf pointer after
 releasing DMA buffer
To: Lee Jones <lee@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Roja Rani Yarubandi <rojay@codeaurora.org>,
        Akash Asthana <akashast@codeaurora.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linaro-mm-sig@lists.linaro.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203183214.1939736-1-lee@kernel.org>
 <20261203183214.1939736-3-lee@kernel.org>
Content-Language: en-US
From: Mukesh Savaliya <mukesh.savaliya@oss.qualcomm.com>
In-Reply-To: <20261203183214.1939736-3-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxNSBTYWx0ZWRfX+fnCFd5gsFhN
 tTCOqfFmnbJP7gn4S49tQ8o+xJpnOACWRK1u701e1iR3gDrVruZLCEhP4taKxPMTFyQ+ZSj9m1C
 nkdgpothebRGM7Xczbc7iv8YAd+/9CcsGq6fE1JNElnJFFPF7QtUCndSRwTH3VwZdbPrZyymBQe
 HOKteYIbr+N9KZwfFTw08fHAW+msG/BsTKag2yqlYiT//yGypYAYLjR7+eLDXwrVioaVwXeVYr5
 6hMPDBNfWzq3o5cKDTNuEZFI6U1EPnpdftHFEc1DRsXWBHXvk4RAZwiPNgBY/9Dt776SjZQjbtq
 SctfKevfapKeC4XljqIC4dbaElh4mORElMEpVcubKjZo56MU6YL6CAev6GRoTbXsNexEQo3zdRN
 rQSKzCFfWIeAe0LQMzd7v/w6Zysk2KfYOpShpee+wRN0oSaJNRTTTxxedi7TmfI1yqxey9f9+LK
 nMaJCvP1F83xzfbtsHQ==
X-Authority-Analysis: v=2.4 cv=YIMKWhGx c=1 sm=1 tr=0 ts=6b18dc66 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VCuK1kI2h2WpsOX7V50A:9
 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10 a=3WC7DwWrALyhR5TkjVHa:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: S-Be-4ChD6hEdLVyoD0s1_vpg8geq59Q
X-Proofpoint-ORIG-GUID: S-Be-4ChD6hEdLVyoD0s1_vpg8geq59Q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxNSBTYWx0ZWRfX/i84CitMI5hm
 SOgD0xe8cLOMNgZ9C3jWQl/sL4hs+h3RPxlAFQn+TXXsgbZbn976WXxbXUjZvPSn2rMFDV2Bl50
 8ZUDlailnRlUqchHyM0y4HZZJUDSK+4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 suspectscore=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090015



On 12/4/2026 12:01 AM, Lee Jones wrote:
> geni_i2c_rx_msg_cleanup() and geni_i2c_tx_msg_cleanup() release
> gi2c->dma_buf without setting it back to NULL.  If a subsequent
> transfer fails geni_se_{rx,tx}_dma_prep() and falls back to FIFO mode,
> gi2c->dma_buf retains the stale pointer from the previous transfer,
> causing the cleanup helper to unprepare and free the buffer a second
> time.
> 
> Set gi2c->dma_buf to NULL after releasing it in both cleanup functions.
> 
> Fixes: 357ee8841d0b ("i2c: qcom-geni: Store DMA mapping data in geni_i2c_dev struct")
> Closes: https://sashiko.dev/#/bug/linux-d60db3da-ca85-40ac-8a6c-62b1d80be7ac
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>

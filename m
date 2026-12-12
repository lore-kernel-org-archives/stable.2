Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797038957;
	b=eIzcIUpZxgukSGTZFBBDTNgEAUDlGMDyKhc021QWIScr2B3FT0hETwtojCoVqzxkpVou
	 Bd1Te7tGSrRfvNXlWWYKabJYmp0lcIEfDL3qGn1KVMLwoaJU8Uyr3E1fXsgSM6mQtBTXv
	 36lm0LNGTmnWgTcDZKf6JUbYl0G08pPGo1WQ5MVmfoMf80U+p4FAleBZacrmb552QI9yd
	 A34CQOd/LasH8euNiSPI/LulXlLS5NKr1IFpsVyCWKBnVUcNEr9EtJUEQ0Zv4TxJ/GcBY
	 0gud57PquDIxtC/834q0tmBBl6s9969cRjbX41XJsu9LjHlZsw1YmvQ6PUpDjXR+qnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797038957;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AgUivuUxqDpYjO4PF519dK1N4gg1HWd7yMx1wOEGLV8=;
	b=gz8xc0+6vaYhGYbTTgZUnVI934X5ryhvzsTqDUcIZ63n1YbEE4i2rNHujOwUBKdWT1aj
	 2LHJxaGHxTT97/T4ZOdgZgFtpn6dtm9OzQdcdo4xlnlfUuvuTXQ9hVtMeasJZK8eJhWxB
	 pL1nvXzieidwznRvX7BPPxYyBp+dNZaX1zoP5ARpvq0/OoJYfPFVI/FJLaBWsxtecf1eH
	 NqgnP9RtcBPTS2qxq/x8Z5IPFWG8j0EWUq+HywY3N3d1qjykEDx3xknyMvL2Tdg1bG86v
	 e6QZV5wiCwwYSScXyWTsFUBhoGK6/9xGBJwuiuQprgfJL8bUhMM7niddcNgztrMH66g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m9gTq0ph;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PB+jY8rD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C58606A327
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 01:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C58606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m9gTq0ph;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PB+jY8rD
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC1S3xW501367
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 01:29:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AgUivuUxqDpYjO4PF519dK1N4gg1HWd7yMx1wOEGLV8=; b=m9gTq0phQjUgM0r1
	xwugNjZjCbfvDj9Z49b4V65A/fUtpk8Xz/KyrxA+GDnCiq8FzD573NaAj5uGnAi9
	S2zcvKVB3MUh+Hm3XCPeZFPrYOxcdguOCXuT+OUU1QWxE05eok6JNoRpCqiOGhQS
	a0Eu3ijsn9ydCyTYWLxxhf/O/t0LTxBrLS9AU8gr2VSp47RwSaunNwsivN7sOQ4r
	vFaXS/sh9GbjVRWpj67qhUFUc0JL8Njj9F5K60xdeLmAZkUW5gM3Pb+X4TAEoiLQ
	FjnaDKuohG5G/o9NUU57qJrP+kOdEv0S2Y0qvLGLasIHdMEj5QiIaT9D9AGZ5bum
	XaLjuA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgp099dny-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 01:29:15 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso2109147eec.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 17:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797038955; x=1797643755; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AgUivuUxqDpYjO4PF519dK1N4gg1HWd7yMx1wOEGLV8=;
        b=PB+jY8rDi+T7Hj3B5tlkpanc8Un5vI53+9GpkNFsPBvbZjqwV2ld3gW1fQZYX/kh9u
         prXNuB/snJ5IZ1vn4UXvx6PCz7Fa0ANbzw5aOOyhzpHsCzBuyWHm6oEM9NkpmMr4PEDl
         5cKu48LlLzkuSCxlm2VtPEqvKp28vj3SPM+QGvvXGP4e66RgbSgAXvbxzfzzzu3SZ39E
         rIAatQY4hI1SEMI82pPQeSCxAT4aFG8HN2slUco/QoFtE+jh9xm/QgQd7mLI7V+rrGdY
         WeRCMR2qKfkDXtgvBCGloDbB4GWpxEL1OrElxjPGmra3gFYcDEUsf+RwLYQqA/dEg+0f
         pqWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797038955; x=1797643755;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AgUivuUxqDpYjO4PF519dK1N4gg1HWd7yMx1wOEGLV8=;
        b=RZ251ip9Bdu6zz7xFXk0Z45ihmURea6T6Odkv1NqPS1LY8Na2OgL+4+nJ6+RLExNMn
         lZnqS7Zx+zbUJgRIwy5LHEWjAmLIsMeh1fwMo31YeGWjakdjtZqDqnqQDFo9dy/8cBEN
         Mrutdd2uo0KpfR/2ziokKd9pKBsME2DZpYd6D92tlYwbmzzzHens2VqrK2jevgEUB0Rm
         TyIbHLnj1/mtMhgdx2fB3ECYoPvMGqTUj+D24uk3RVBmEnoJQkyFZ6nieGt/CY7xFosK
         B3jqEWhAARs2BerRetZE4EqafrqxWkeH/2bVuaqmQB02tc3lnzZ3HuhEDg1OzH/0lo1B
         PB5A==
X-Forwarded-Encrypted: i=1; AL+hErHOJA6yyEOOF6Ae5DK1moRW4zS4ITsB5F2d6x8onGDf89TWGGs4eVALJF2vwCkgL6qVwnjXI3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsIpc1yA5uP6WWQ3ThdnOdw4ov9aCX+Me7/X1hgX9O2d2cHUaH
	0bwa83i5UEjx6VAcQs823VrqQ/ZDm5UJJTJY6bsc0spHvgotaqO+UxT3Bt01Iizyc9Ps+oBPfbi
	hsfVUH2TseG9tRer60hidwuWlsmvYsW/vQHCZEbhMoBts7ZfofZkRhesQKQA=
X-Gm-Gg: AZFdTZep6eT2teH0lAE9loLECiFmtzB7GOZfJcmwJnL+wtvzgyukd0Dg5HHz1ccmKSY
	i51sNAtsQNwRGNM8uevqEzBPg7HaYZULtPA4kI73qcrrY/ttIScID9+zy5atbm5vhRzH78KwmOL
	AuyxOGujQK19heGSeDsp/oKXquX5Je3xRSEG+iTZYh0gQfc7JtR6LHNwtNXgMv/Llcmh+5JS/we
	5tsbfCu3L+Kj1R/2nouNKTWxlTV3P8zE012KSrFGSrKugjxP3WyMQ50MmBH5S76N4xwwI8G8TJZ
	UmbCeAUMjsEtR0Fw/DTvSSEcnEFj/CYp/dl76GLPIpnCbTvJoibR2tu8XLUJXtnxVeP7M28PjHm
	XNB1qDTYoX2L+eirUmTtyT5SpjvTcPi+95EvRZc+zsklsqBW5WqZt35wcPx4lmFv5vXXXhSzOnr
	2t90hubl7HIMIDbfWpx2vRMkDG/seuB+Ic8qSsvGE=
X-Received: by 2002:a05:7300:2152:b0:372:14fb:2573 with SMTP id 5a478bee46e88-389f63ef317mr544478eec.20.1797038954847;
        Fri, 11 Dec 2026 17:29:14 -0800 (PST)
X-Received: by 2002:a05:7300:2152:b0:372:14fb:2573 with SMTP id 5a478bee46e88-389f63ef317mr544447eec.20.1797038954117;
        Fri, 11 Dec 2026 17:29:14 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm1987027eec.6.2026.12.11.17.29.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 17:29:13 -0800 (PST)
Message-ID: <2ee1c53e-2c67-4010-8c0f-d0cd675001d6@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:29:12 -0800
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
Subject: Re: [PATCH ath-current v2] wifi: ath12k: report TX status for
 broadcast and multicast frames
To: Vitor Soares <ivitro@gmail.com>, Jeff Johnson <jjohnson@kernel.org>
Cc: Vitor Soares <vitor.soares@toradex.com>, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org,
        Nithyanantham Paramasivam <nithyanantham.paramasivam@oss.qualcomm.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
        stable@vger.kernel.org
References: <20261126175323.2390231-2-ivitro@gmail.com>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261126175323.2390231-2-ivitro@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: _1XCKuzYD7gui313kdzlCsOxUoz_rLio
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAwNSBTYWx0ZWRfXywemW0LyYI1S
 ebDSJSkQNRvhQgAXfEDRXrDx3d9BfZniqp4KyLfihm10hWKs95xCLf3HzbplfXvYMV1Yr7E7bx1
 M2Ejlv71EAKsIdJDrrKernaT6o82fOH+zAoCkek95E0hYeW2yiSJk7c+JJTIu7jeFAt1I/EZDZ1
 YvY28lwVWEoDGKDAjP0SOOKxcX3Dp3sb1+B7jxRWdReoNLpYCUlih2NqKPYWItj5QQGwaBG4x92
 D9w239Xr/Iu0E3hXPaGo0H5/WFG1Hfk1LmvroczqQRTSdvwMtqkzaSDtxHUwueOFKA3UGBvLbZV
 4DnS9woGF9C+U+PPapsd0t9nRQgDbysvAIlDsqf3mYMoyn33JOVt6VERVP6SbJdF6xws+4rVz9s
 rXMOsdpuvX0IfpKcbROnfHKsgpvcGPA97Ao3A2KhjIy76WJaV+MHv+CU2+tlJ1D1TROGY+svlDj
 kxn8tWYFLUDZdePg5iA==
X-Proofpoint-GUID: _1XCKuzYD7gui313kdzlCsOxUoz_rLio
X-Authority-Analysis: v=2.4 cv=bsrZl0ai c=1 sm=1 tr=0 ts=6b1ca36b cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=m8ToADvmAAAA:8 a=5RRWBY4WAAAA:8
 a=PW8u2qXgVoQ20tUWj1QA:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
 a=kCrBFHLFDAq2jDEeoMj9:22 a=drtMOSl5Q_Tsf-UZi3mY:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAwNSBTYWx0ZWRfX7Ucq1xoVUibF
 cUie2GV0phGTMpZo0SH6xtRkXkPUkwlBFjzAGKjftCrSVB/inJEcNmal3X7NHciIJrw5bNvPew0
 rE+OV4ozlt163fZBuwpoNuYq6345WDg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120005

On 11/26/2026 9:53 AM, Vitor Soares wrote:
> From: Vitor Soares <vitor.soares@toradex.com>
> 
> In AP mode, once a station is associated, broadcast and multicast frames
> sent by the AP log:
> 
>   ath12k_wifi7_pci 0003:01:00.0: dp_tx: failed to find the peer with peer_id 2
> 
> These frames complete against the AP's own peer. That peer has no
> station, and since commit 981050b918fc ("wifi: ath12k: Fix TX status
> reporting to mac80211 when offload is enabled") a missing station is
> treated as a missing peer: the frame is dropped and an error is logged.
> Before that commit, the TX status of these frames was reported without a
> station.
> 
> Report the TX status without a station when the peer has none, and add
> rate information only when a station is present. Only drop the frame
> when the peer is not found.
> 
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Fixes: 981050b918fc ("wifi: ath12k: Fix TX status reporting to mac80211 when offload is enabled")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
> ---
> Changes in v2:
> - Keep ath12k_err() for the peer-not-found case (Rameshkumar)
> - Link to v1: https://lore.kernel.org/all/20261116230250.369383-2-ivitro@gmail.com/
> 
> This conflicts with c752394249f8 ("wifi: ath12k: store station pointer
> only in dp_peer") in ath-next; the resolution uses
> ath12k_dp_link_peer_get_sta(peer) in place of peer->sta.

Since we are late in the 7.4 release cycle (-rc7 coming this weekend) I'm
taking this through ath-next so it should land in the 7.5 merge window.

Please check my conflict resolution:
https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git/commit/?h=pending&id=7bad7f258eaae4a5b27f30bff3932941dacf38be

The stable team should be able to leverage the original patch when
backporting.

> ---
>  drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 21 +++++++++++--------
>  1 file changed, 12 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
> index 41abf1865702..3c2a008ba185 100644
> --- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
> +++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
> @@ -856,7 +856,7 @@ static void ath12k_wifi7_dp_tx_complete_msdu(struct ath12k_pdev_dp *dp_pdev,
>  	ath12k_wifi7_dp_tx_update_txcompl(dp_pdev, ts);
>  
>  	peer = ath12k_dp_link_peer_find_by_peerid(dp_pdev, ts->peer_id);
> -	if (!peer || !peer->sta) {
> +	if (!peer) {
>  		ath12k_err(ab,
>  			   "dp_tx: failed to find the peer with peer_id %d\n",
>  			   ts->peer_id);
> @@ -864,16 +864,19 @@ static void ath12k_wifi7_dp_tx_complete_msdu(struct ath12k_pdev_dp *dp_pdev,
>  		goto exit;
>  	}
>  
> -	status.sta = peer->sta;
> -	status.info = info;
> -	status.skb = msdu;
> -	rate = peer->last_txrate;
> +	if (peer->sta) {
> +		status.sta = peer->sta;
> +		rate = peer->last_txrate;
>  
> -	status_rate.rate_idx = rate;
> -	status_rate.try_count = 1;
> +		status_rate.rate_idx = rate;
> +		status_rate.try_count = 1;
>  
> -	status.rates = &status_rate;
> -	status.n_rates = 1;
> +		status.rates = &status_rate;
> +		status.n_rates = 1;
> +	}
> +
> +	status.info = info;
> +	status.skb = msdu;
>  	ieee80211_tx_status_ext(ath12k_pdev_dp_to_hw(dp_pdev), &status);
>  
>  exit:


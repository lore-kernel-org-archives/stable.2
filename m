Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707521;
	b=G6bo5KyNZ76qjkBeoQTIvHw5O2cpTTT8qkRZa3vPTT4yn74o1UXf1ViGRKTrLdg0yJT2
	 llTzAT+6GZuBaPmSiqMBj5FifhDwbG6ym2tmSn0lyIifJhgKFKkz4WBR6g/i+IGwddDgH
	 LH1hFuADTZfs9uvvJZSYjyzKaEHqDTh2JdbsOLii35AbadhKph8dZ9la9bkOvSWHxSCAQ
	 MpRJiV2ARms99d54hJSoJwcdn2zwtJbF0Tvx2eIe2uQgManZ6WCftEXkRIHeThabNlSWL
	 eg2AmiItwwsnlvsWaVy+ytQF9YjMRPpMH1FpBUqOHozYyFB6pBEq0R+jzxWG6QKINcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707521;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SFvoj6vlrH+Nv60mzSgZtlkIPzO555r/02zEvfrYeoI=;
	b=pvkfnC2NtKqiD9Ny14QatvCRvZ9OwCLNFPobrW8xL1zUzg96Mrakizya/UVN7eZxVRZZ
	 ch3uz4yVXLwaF4xyB9xf7JAeOjdQ4p56msC8ZDypYO2G9LjDolSPaS4eAcBvy3uiti2H+
	 2gM4G431DJMimD9RKpALYaJ3u39vFNX734a01dKU6eUrDdB9o9ehTXXWJyn03besceKAn
	 vSGcEwfm51cfTkR7UGq+CUyWr/5QyV3zdXFHbEWE955HYn0FJtn32Viv8n1AFlrX65808
	 x/LQvxEPgGH5dNZbA5xzFg7CaPGmAbden37Z5OTYbYOo1/lMMf8NflDBnh9KqdGKIug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lT6KizzZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=esD4fp9B;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F72A606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 05:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F72A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lT6KizzZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=esD4fp9B
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDXBx864453
	for <stable@vger.kernel.org>; Tue, 8 Dec 2026 05:25:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SFvoj6vlrH+Nv60mzSgZtlkIPzO555r/02zEvfrYeoI=; b=lT6KizzZV/q4HPcD
	Skd6zX3ZeoIYitCEWd4YL6/4YL2Rvjl1k1AZRUyFfRE/y/UBtlQZfvjhMkCx0qwO
	2HS7WoxRZF6joev1WVd6qYe+ckSecEmdLcYFAKaVoagVh5clGzXJDCm3uKMOz8Id
	H/NTxkhv90FrdRAWsDo8PLrBYRO8c3b7U1TxMgVHswIRVx+98UM6fbMlLqaVT/+e
	gEgUia3ozkAwPO2DJxvBR4EhNQGvEUd4VGolg7qzdkk4t8kVn5m6/rujXVzvPXtr
	zEo3ZSoQ8/z4bkzyAt22pYl/3r5trfsvB+NUEPcJixFLejYBNeopajbpcGR/3Fw4
	H/9x7Q==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0ebtkv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 08 Dec 2026 05:25:20 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdd97f89731so314989a12.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 21:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796707519; x=1797312319; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SFvoj6vlrH+Nv60mzSgZtlkIPzO555r/02zEvfrYeoI=;
        b=esD4fp9BAid9YM6DtSXkKJxVuol4LuxelpdYkQbjt/POAsa44VwsAiefYlBfkF1M9S
         /eDFBM24Vh/XQ0JNZIXgOss9nYaCt0EX4wEAgF9mgEcQ8exUCaORDZ2T0jYtOi9iCRnb
         46f5IEQ4PDM586K+WuGqmZaov54parmnerB7PJXr7kwtRT3bldABTVI9hjTFIYYZ4BNA
         87Q/CXxplIgnoaONpsN5zC4Na2AbJi53xIIfeVyFxYoFRPcYkHN+FVyGpHfadaPm6VWo
         Xb1bMt9VdjhhDMASUWhRJgpvwMA4lJ+4/wMDIgB4vTzW8/gA3/00z5fVytvLbteF1fl8
         JYGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796707519; x=1797312319;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SFvoj6vlrH+Nv60mzSgZtlkIPzO555r/02zEvfrYeoI=;
        b=TwsWFSAuCieBTW1EfyxX67dqynlKN/rI+pxfsSrdOy/diSfRkmW3Lr7xe29VGIrSDj
         lAZINsCBAmAc8HoaC58x6W6nQOJV9L24Y1TcklRmjQ4e7+SpTMHA0p/J0RfGV4UY4x2B
         pUwcPDOybX1//BqL9+uJLY3NmGNkrT4237Rwi2OS7GkG3/ji6i06GIHR+EqETUiM+qZ3
         6++VCQGfUuzGhiLFVqOI3WQDJQ1IQZqIGvsTxAGotEWpzhSreE0l/SGWNV0AgVKAzrhN
         TCwxdXW2mL+6Zdv1Rlt7VLyGeQ03f/Gm3mFYWz2El/vIkoOEBQAyWS5F+daxmQ3gqxjj
         irRg==
X-Forwarded-Encrypted: i=1; AL+hErEUj9XmBmxQEoYSxDAUolPx/erK7+zR2M2U6DwcH7ipdjkAFqp2xySHxuwVSFo5B+sCqVFJxTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7DqzyCql5ce9dWNvPkEdXu4N8XS5iTmlM6/he8DehCxrYmeFR
	N08udP6CuSY7eLmv4rLaXTP3hsraGdZeuhHw7zt0UkjQVk3qTZ7WObApQzRdMFEqe84J1QGlm0+
	N1sAjWJK2NnfwBdCEQ8Sp73+KAKhaaA+ighRYsp2cZzWoFiYANuKFG5sChUM=
X-Gm-Gg: AZFdTZdTjZVlhFbQw3AIEa0MTsFL2sEa/LCg0n0UwA50kmz6ZsJ0SQdDtXG2pLYT59y
	lhMOGd4mTgj4+uI0+Njihw5AQdA2cKpq6g7upiOI2lkAYpRDvT9edc9Z4v/vLZ6eOIyPuKNbmVM
	8doBheuHvz/8s7hzXml42Vc3sq1cBRdSk41gJtJhKS52bYDysEOAHqKGn8d68vvRPvzb8g8EpDU
	ZjMUg6AOxwpCmv2s0DKiaTMtIK/ForqITvIavY3dj4WT8hyMjAB7dKDxb//k5Z+c1LKvZXBMms6
	8YZBeTwg7if6P5OSwwuT/qe+KEyUnFP+YWsAgW5cDXqwRtJWUtg4iVaIHoTBkvtNS/AaGxZNyq5
	KH4kz3cQPVNOU4LyQ9IfGm5liHaTbW29WVmZfQdQZv37vsASQ1PpLyOJQrc9n+bukIHlllrxRxP
	C/Fycuu781HoAxwC8Xp72kFMNkcLMaW0Nat7ywgYArzXo=
X-Received: by 2002:a17:90a:c884:b0:3b4:a6ab:b846 with SMTP id 98e67ed59e1d1-3b84bd48e28mr990707a91.17.1796707519148;
        Mon, 07 Dec 2026 21:25:19 -0800 (PST)
X-Received: by 2002:a17:90a:c884:b0:3b4:a6ab:b846 with SMTP id 98e67ed59e1d1-3b84bd48e28mr990683a91.17.1796707518633;
        Mon, 07 Dec 2026 21:25:18 -0800 (PST)
Received: from [10.133.33.83] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7fd9sm2223710a91.12.2026.12.07.21.25.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:25:18 -0800 (PST)
Message-ID: <07cc5096-4639-4986-8b29-de1a4378b2ef@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:25:11 +0800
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
Subject: Re: [PATCH 1/3] wifi: ath11k: don't free HAL SRNG memory when crash
 recovery fails
To: Yunseong Kim <yunseong.kim@est.tech>, Jeff Johnson <jjohnson@kernel.org>,
        Muhammad Usama Anjum <usama.anjum@arm.com>,
        Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
        Karthikeyan Periyasamy <quic_periyasa@quicinc.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Shashidhar Lakkavalli <slakkavalli@datto.com>,
        Kalle Valo <kvalo@kernel.org>
Cc: Jeroen Trappers <jeroen.trappers@gmail.com>,
        mike Seo <mikeseohyungjin@gmail.com>, 1152007@bugs.debian.org,
        stable@vger.kernel.org, Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
        John Crispin <john@phrozen.org>,
        Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261102-ath11k-oom-v1-0-f3c391bd63f3@est.tech>
 <20261102-ath11k-oom-v1-1-f3c391bd63f3@est.tech>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261102-ath11k-oom-v1-1-f3c391bd63f3@est.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: TsrjrnGMuCdwZMUjpJtI46tCr2_4fPVC
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b1794c0 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=xNf9USuDAAAA:8 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8 a=sGRgD_mMNB22w7k0RnYA:9
 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMSBTYWx0ZWRfX+Ew5/55476X7
 YVWH6CwZrXVxREQNHK1UWq9F9XAv/GVwH/NhwtQE2aEszuS9b5HPZ9T/cbW+GhUjLFzzjUVz4cF
 tFvLfj8l7sZ5wOHdN8fDMuTZPXQs8av6hBV3jDYl2MYyc83xZ+jb+fbCwg1+jGNGtxZFbBVpj2D
 +3rG9UBEIUC9oxtxX3FcLcmVrw2DDy3uW953L0KohcrUl+Xut5iAnxVNVKW9WUlYdBdYmw2rza5
 QUJVKQ1TmP/cAP7QwQUQKLRsJdHt89Xi3txRDUCXn7cr09m617ebyx5WDD/cZrx6YpPbgFkf2tr
 qtHyTVT4VYh939Qpvid5CDY5I0W7oMBDtH5HKqpolXXF10gODhUOlgdgHeYyQjrr5jxb3djhaBI
 kzavTkRCShVPUKSWWrN01fz0Ru7Pi9cwH3+c9eR94xMRtrZFidFre8s3ZArxjF3S/ZpmXEIkPxB
 BYoahMZemJkW2TTaZ+Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMSBTYWx0ZWRfX0YASV5Ai+Rvj
 0XA7jjR2Bmuvwe8/VsnxxPnEckrdggVTZrqkTStq+LCVBqD1hul6OAlalp7Pp8xDsM5BS2u6LUi
 y7PRLjlKmv501DFsKGpkr2u4khAvr/8=
X-Proofpoint-GUID: TsrjrnGMuCdwZMUjpJtI46tCr2_4fPVC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080021



On 11/2/2026 7:59 PM, Yunseong Kim wrote:
> During system suspend/resume (such as s2idle), the device can go through
> the crash recovery path (ath11k_core_restart() ->
> ath11k_core_reconfigure_on_crash()). In this path, ath11k_dp_alloc()
> requests a 1 MiB order-8 allocation for tx_status. Because the PM core
> restricts allocations to GFP_NOIO during suspend/resume (via
> pm_restrict_gfp_mask()), direct reclaim cannot perform I/O and direct
> memory compaction is disabled. If memory is fragmented, reclaim fails to
> form an order-8 contiguous block, and the 1 MiB allocation fails with
> -ENOMEM.
> 
> When firmware crash recovery fails due to this allocation failure (or any
> other failure during ath11k_core_qmi_firmware_ready()),

actually it is not 'firmware crash', so how about just saying 'when
ath11k_core_qmi_firmware_ready() fails ...' ?

> ath11k_core_reconfigure_on_crash() takes the error exit path and calls
> ath11k_hal_srng_deinit().
> 
> This is fatal for two reasons:
> 1. HAL SRNG memory is allocated at driver probe and freed at driver
>    remove. Freeing it during crash recovery leaves CE and DP rings
>    (which were already set up again, e.g. by ath11k_ce_init_pipes())
>    with dangling pointers into unmapped DMA coherent memory (hal->rdp).
> 2. ATH11K_FLAG_CRASH_FLUSH was cleared before the reconfiguration
>    attempt and was not set again on failure. Consequently, when the PM
>    framework subsequently resumes subordinate devices (e.g. wiphy via
>    wiphy_resume() -> drv_start() -> ath11k_mac_op_start()),
>    ath11k_ce_send() does not bail out. It attempts to access the CE3
>    source ring and calls ath11k_hal_srng_access_begin(), which dereferences
>    srng->u.src_ring.tp_addr (pointing to the freed rdp buffer). Under an
>    IOMMU this triggers an unhandled page fault in interrupt context,
>    panicking the kernel.
> 
> Fix this by preserving the HAL SRNG memory across failed crash recovery
> and setting ATH11K_FLAG_CRASH_FLUSH so that all subsequent CE, WMI, and
> DP send operations immediately bail out with -ESHUTDOWN.
> 
> Reported-by: Jeroen Trappers <jeroen.trappers@gmail.com>
> Closes: https://bugs.debian.org/1152007
> Fixes: 32be3ca4cf78 ("wifi: ath11k: HAL SRNG: don't deinitialize and re-initialize again")
> Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
> Cc: Jeroen Trappers <jeroen.trappers@gmail.com>
> Cc: 1152007@bugs.debian.org
> Cc: stable@vger.kernel.org
> Signed-off-by: Yunseong Kim <yunseong.kim@est.tech>
> ---
>  drivers/net/wireless/ath/ath11k/core.c | 20 ++++++++++++++------
>  1 file changed, 14 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
> index 766ae27306f43..b859b26f31114 100644
> --- a/drivers/net/wireless/ath/ath11k/core.c
> +++ b/drivers/net/wireless/ath/ath11k/core.c
> @@ -2349,16 +2349,24 @@ static int ath11k_core_reconfigure_on_crash(struct ath11k_base *ab)
>  	clear_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
>  
>  	ret = ath11k_core_qmi_firmware_ready(ab);
> -	if (ret)
> -		goto err_hal_srng_deinit;
> +	if (ret) {
> +		/* The firmware has been stopped and the data path is gone,

ath driver now follows networking block comment style: the first line only has a '/*', the
actual comment starts from the second line:

	/*
	 * comment starts from here
	 */

> +		 * but mac80211 may still call into the driver (e.g. drv_start
> +		 * from the wiphy resume). Treat the device as crashed so that
> +		 * WMI, CE and DP TX bail out until a later recovery succeeds.
> +		 *
> +		 * Do not free the HAL SRNG memory here: it is allocated at
> +		 * probe and freed at remove, and rings that were already set
> +		 * up again (e.g. by ath11k_ce_init_pipes()) still point into
> +		 * it.

the 'Do not free the HAL SRNG memory' reads odd since there is no HAL SRNG memory
allocation in this function. It makes sense in the patch context but not quite in the
code. Should we remove the second paragraph?

> +		 */
> +		set_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
> +		return ret;
> +	}
>  
>  	clear_bit(ATH11K_FLAG_RECOVERY, &ab->dev_flags);
>  
>  	return 0;
> -
> -err_hal_srng_deinit:
> -	ath11k_hal_srng_deinit(ab);
> -	return ret;
>  }
>  
>  void ath11k_core_halt(struct ath11k *ar)
> 


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343269;
	b=Di+oHytk89XOCCLt2gJZgj6XksbUinGyv84kwLH/Y7ixxbwto8DCwVjjJPsEbxbP1UvD
	 n0JkfBFkDiteligTibMeUR+LTkrMRZF/UZ786aIVnhVYSOSWCLsL6b7t/OjbYCTS0Ewh0
	 hPMK+Kpiv9gsYmF9kxkUrPVqcuGcdaggqxzO/ZEfyMI2QU9cSCxU6efQNQlFfcLQOLMSX
	 EqlVR24nQ8gYfYHpkoyB5FTAf2XUlSLMSgDn2zPVp9ycuhnMyqg3IivdmUiie2PRGqrPC
	 Nsdn6foS1n4UqSkVJvrEAVdiRUlVx6czR/H6UQVQakEV9GyK7SjHDpU3Kr05HwR1Qzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Vqt1JWuFeVRiZBo9t579cmfmVLNm87f81dTpWjgK3CE=;
	b=VVb6Tttkee+/93WGcGmZSbOCqDYxvTnpAJ9en60moaNPShF2ZxYwSJldVX6Iuvvq+VVV
	 ROPSlAMv6Rh8n8zuGa9UqJEhHaUL3HjK68ZTvdDJkIl1CTqSSfnIjpUC1360yFzM0871K
	 1JZxJ11Rj9d0HvsbO2CwJROsnAFIFeCmL5Q9NBsq06LzURIEMO0kezBvIJ8WIMAHAPiWI
	 CS/lQia5ZlACQGMDlNMqOEss1Nn554MivySy5675drvNARjQPa4x+o+3v4VwWge/PNsac
	 K/CDEXY1Gt+r96rHbl4kUl2gDnaaj9FHnA3flik5TY56DMMAHyVsFjmDaulKUW2w82A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZHQHkFXq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8WtUahd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43AA2606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43AA2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZHQHkFXq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8WtUahd
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6Fmh988972
	for <stable@vger.kernel.org>; Fri, 4 Dec 2026 00:14:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Vqt1JWuFeVRiZBo9t579cmfmVLNm87f81dTpWjgK3CE=; b=ZHQHkFXqOppHdxCc
	fIFETBnSHlhdWFmVYg9mQWAymczs7V5efkiJ/XF1aHP6PKEzbVPg+d5NtecFEDFV
	RR/4s6oy4zsWaK+Fhj+Q8/om789dzERTf9JHxb9W7/ZOJkQBSn/NQtFHFOQ2dJXr
	nbWBO53015XoE7PRccXTWL5IwwMU+c9SZO/6BYpNl6TM0NJSTCT6gUhXaTafAoNN
	UTbdAi/QgGagjVb7DvpzPAaZPeoujCQyOp5awixvRu0JJjSRM8yaStMx/8CTxwQy
	rL8J7QY9cgVGMMcDTQvj1R3zC5kKhWFY4hO/QX98zDI6MnEZc1AW+nVPjKA0JIBB
	5FLqtg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg20rqft-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 04 Dec 2026 00:14:28 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-313c7315becso68940eec.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 16:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796343267; x=1796948067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vqt1JWuFeVRiZBo9t579cmfmVLNm87f81dTpWjgK3CE=;
        b=X8WtUahdU+e+8uxtyVaeNA+hJH1capLCZqB9mVu0bkcKtU2aEsxjmjiut0cYdToJcI
         dHNOLW0di79mOZ+pzUajAz3yhkGI+iEsZGYBkYO/5L3tybP4KvfF9wDSuI8h4ey5cZ+g
         HN2pFXR5ZBmPkZ1Dfaso1E+JwRDnLogvgHAhxYIG+jBlDWpEcxn2RDvd/cbaoWWwlyk5
         vPq/nCjxNMFpDhufXanhNeNH6awx3CTIOGmA6jnh1zcRh7cvACRHksN59B0MPsgcfX4S
         ozBZBGSrSvCWqkX3ndkMSrZ6Cd3NXd34ZtaVNRNFj2zNuvMYYqoUdsiVHgQEemj7c4G3
         PcCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343267; x=1796948067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vqt1JWuFeVRiZBo9t579cmfmVLNm87f81dTpWjgK3CE=;
        b=H8hPg3RKrOCWHWsG7NoVqyOISBVUR9R37MEsJRhN0rPevrWT+gOIXPDl/7DCeyEN41
         kJWm8F4hhsmbncOwaJI/Wk5ZWDDj6RNLLRINRD/FmG9rD9x0jNeOOHgOOI31FE0QNfZY
         vsya/ND8YrkqSceiJynAkS/FRUT8TPQepPEY4vOrb8IFhltm8olwFreuWE+0zy2P/EZa
         EYwv4EmK4S8Pnq6FvVn7KojC4wAzB1sSuYcC0l1j61iueNHrm+bHDK/voWDPzs/ki/pV
         2cA2BZ6zd7oI7OsSY6qQ+UX9C2NUkZcZjAbTL2CtXAowYkAaI0+hwkPQvXZBwqtCajFk
         OtMQ==
X-Forwarded-Encrypted: i=1; AL+hErGYDnY0IhGhjDJoO+GwlJXTmOZNo3diel5lbRBzA80Kp6um4imWeoMDTHztKyfl6nbBRu4y3tI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VMquVYmVcY/ufjhdjFKFjZqPaBiDuZzNukwRf9RcMoIIC/O94
	VrdBhl4/apU1WijIOWxe1D9nrbryW0aPkAiLs5aMNX51Tv4BxHvREir7OpdjOrWT3SaDB6ASRHw
	zZhxGe6DwvowosaLtNhLHI/rxd8xBOq7F6hRnlyNRLuLY5Ig6meeKz0meT4LcufWNfrk=
X-Gm-Gg: AZFdTZfruAsD4DTL5mxwRBskAU94HSUvwM7XIkjzFj/yFoDjrnanemIQzKbhl/qocu0
	/wmQ6FBNFsiji92KotyIdjYtfJ1SahnTEHboCML6DS2CVU4DLqdIyNj+Mi9eRe1Fig/zaI79An/
	y67VA6HaR4EsDoHo2ttNh7BT9xrG4VQT9VjMbvSdh7IJDZyo8f25vEJukOLU9In2L5Np2pnDaPK
	j2F94I76BmTQ6/S2AesiAOMaq+JkAN/X//r+nvH+8Pnd7Wm9rMIRBwsrNqLUQJi6nWJRShaVTnT
	AqcicvOS5YMDbxV/EffXkcE2OFolH05eoRTEeGAzo0AAhGsvV8Gi8F3a2kAPctORAMVVGYy5NMO
	z8/gLkHBI40x6rLoeQNDvSI6ZswGxsVh/Z/hS7UmOrE46jp+zzlEBfjmyaONHmoylcFzJxKPCAx
	i8Ty1LFaO2envqglY2nfQkze+4vWv8xswvkg==
X-Received: by 2002:a05:693c:8301:b0:386:a698:6755 with SMTP id 5a478bee46e88-38751e50072mr560441eec.0.1796343266878;
        Thu, 03 Dec 2026 16:14:26 -0800 (PST)
X-Received: by 2002:a05:693c:8301:b0:386:a698:6755 with SMTP id 5a478bee46e88-38751e50072mr560395eec.0.1796343266036;
        Thu, 03 Dec 2026 16:14:26 -0800 (PST)
Received: from [10.110.118.8] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm1104518eec.20.2026.12.03.16.14.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 16:14:25 -0800 (PST)
Message-ID: <d08f79cc-aaee-4a0b-b506-60546ff95a91@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 16:14:24 -0800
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
Subject: Re: [PATCH v2] media: iris: Fix out-of-bounds read in timestamp
 metadata fallback
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Birk Skyum <birk.skyum@pm.me>
References: <20261117-fix-oob-tss-v2-1-8bbf753a4ee0@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261117-fix-oob-tss-v2-1-8bbf753a4ee0@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=YYIodARf c=1 sm=1 tr=0 ts=6b1205e4 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Qa43_uogUQ6V8PjxIzYA:9
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: Caexp86p9MrdUH_c4guLgCO52MjQWfV-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAwMCBTYWx0ZWRfX45DrAupbF8oc
 v9dZQoxOQb1eYwPAAx9Lw4Dxsn2FEPci7bIi2bIC1pL5MewLcuv9x+CqYgj3nMGkXX0+TbkzvI5
 HgEY6SHghMp0ClFGtW7z1lp0QyPCxEg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAwMCBTYWx0ZWRfXyZQ3vIQK8fFn
 Oas5MynA33ufX2TpACjSqW3RYxHWCQb7lIpkp6wZea5XFngAAWw3ym1MdLAjHOlXhs5LtxGEHVC
 Jdi87MECUKcEZILgM+X505m8uWNjdyI9ZtSo4r+JcRVLz4NeoQYRTCb8PXUQzQMexLsh9SdpNXP
 vb3SN8dHv4hHmWWvOGYbogerT/HBt+ve2CZsUFSD6cnlM/6qfk+YE1eyBoaeEx3FgdmMIA7FG+p
 N1oCHKjN/YncuaMwlCH0jxqUgBrRTofMS42hGI3LY6nMWv4/UdWNR1I1vku6Crh5x9WFidkfQKx
 zVGLbxv+Z9brp8ryRytQVt1tQ+TzwJmRRynp3VndJ40OX/SfDmKcsdm9hTBJHwkn2h3XCoAyDKx
 jhMg0ru78DsEiP41tyhfkRXkCOtPThYTCKTJSPa4ophBJjQWLzUvpmUDqyYV9W6Ifcv6oIz79Zt
 ukIMWik5Tbbu5p2XjpQ==
X-Proofpoint-ORIG-GUID: Caexp86p9MrdUH_c4guLgCO52MjQWfV-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 lowpriorityscore=0 spamscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612040000


On 11/17/2026 3:43 AM, Vishnu Reddy wrote:
> inst->tss[] has VIDEO_MAX_FRAME (32) entries, so valid indexes are 0
> through 31. iris_set_ts_metadata() writes at metadata_idx and then
> increments it, wrapping only on the next call. After the 32nd input
> buffer, metadata_idx is 32 until the next input buffer is queued.
>
> If iris_get_ts_metadata() finds no matching timestamp in that window,
> its fallback reads inst->tss[32], one entry past the end of the array.
> UBSAN reports this as an array-index-out-of-bounds error.
>
> Advance metadata_idx before the write instead, starting from the last
> slot so the first write still lands in slot 0. The index then always
> refers to the last written entry and is never out of range, so the
> fallback read needs no special handling.
>
> Fixes: 17f2a485ca67 ("media: iris: implement vb2 ops for buf_queue and firmware response")
> Cc: stable@vger.kernel.org
> Tested-by: Birk Skyum <birk.skyum@pm.me> # Lenovo Yoga Slim 7x (X1E80100)
> Tested-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
> Changes in v2:
> - Wrap metadata_idx in iris_set_ts_metadata() instead of fixing the fallback read (Bryan)
> - Link to v1: https://patch.msgid.link/20261017-fix-oob-tss-v1-1-fb86f4cabf65@oss.qualcomm.com
> ---
>   drivers/media/platform/qcom/iris/iris_common.c | 4 ++--
>   drivers/media/platform/qcom/iris/iris_vidc.c   | 1 +
>   2 files changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_common.c b/drivers/media/platform/qcom/iris/iris_common.c
> index 25836561bcf3e..2ff15edeac286 100644
> --- a/drivers/media/platform/qcom/iris/iris_common.c
> +++ b/drivers/media/platform/qcom/iris/iris_common.c
> @@ -33,6 +33,8 @@ void iris_set_ts_metadata(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
>   	struct vb2_buffer *vb = &vbuf->vb2_buf;
>   	u64 ts_us = vb->timestamp;
>   
> +	inst->metadata_idx++;
> +
>   	if (inst->metadata_idx >= ARRAY_SIZE(inst->tss))
>   		inst->metadata_idx = 0;
>   
> @@ -42,8 +44,6 @@ void iris_set_ts_metadata(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
>   	inst->tss[inst->metadata_idx].tc = vbuf->timecode;
>   	inst->tss[inst->metadata_idx].ts_us = ts_us;
>   	inst->tss[inst->metadata_idx].ts_ns = vb->timestamp;
> -
> -	inst->metadata_idx++;
>   }
>   
>   int iris_process_streamon_input(struct iris_inst *inst)
> diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
> index 05aab6e3005d5..c85626195285b 100644
> --- a/drivers/media/platform/qcom/iris/iris_vidc.c
> +++ b/drivers/media/platform/qcom/iris/iris_vidc.c
> @@ -183,6 +183,7 @@ int iris_open(struct file *filp)
>   	inst->domain = session_type;
>   	inst->session_id = hash32_ptr(inst);
>   	inst->state = IRIS_INST_DEINIT;
> +	inst->metadata_idx = ARRAY_SIZE(inst->tss) - 1;
>   	kref_init(&inst->kref);
>   
>   	mutex_init(&inst->lock);
>
> ---
> base-commit: 749a4de370409464cf8501ec5b2451df45c84eb4
> change-id: 20261013-fix-oob-tss-7d317d612cf0
>
> Best regards,
> --
> Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

Tested-by: Deepa Madivalara<deepa.madivalara@oss.qualcomm.com>


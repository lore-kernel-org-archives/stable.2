Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117518;
	b=K4+KODPy1uHxn8MS+i6NjbGCT+K3pXpVfONBGkIGQ4XoA+091rrFouq9rJzRniMQBwrv
	 oRdmhw4medDiX2+JqI+VZ4V2uyOznuhOEDXV/8sdlLhU1YTxVEOwkW5fM0a5Wzedw3n89
	 itvO4Oyk2i20cJHFbbTRUTAI+lNzKlgg8knBNFIbFYJwDTPTYwAIy05pOpC9d1gf2vrxj
	 hzvFu26ih3aAHoPsfZuZzJR/MGU2EDqiB6rWa2V0T2DOyRgH3WuG0CcTIaZ4BN7+AMGbp
	 3o+HU8m5z0ywz23A5c7rKAz6CpW0tNakW7F3Jzrwujo4lzkqF1Z8a9bP4EEMFSO/46w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117518;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1uUPRqKBeiQDUQh+CvlFlX/PO9mnqyMN7XE5556Fi+g=;
	b=tD33PsJelfweoK2OsTc1/vm93jqcTAzl2cWj1iH7x8Mt7TsqIFrQDPMSh2Wwn8bc7XzZ
	 BC4RCJZMtnJICvBUpQ7e5khR2DtQoJReUszGdZXorsyEr4EvW9ed6i/wve3hhK19uJuvz
	 1WZKz1v418HtEM4+j/tRhfgoFGzblpUpc2uJV8jY7iucPHhYwKxRpqOBKBF7Hllf+dETG
	 9N4NOqoqDOC74/IErwqiXBK5VfXYnfnjKB0sgMizz6wRHhlSQ0kivY8ETZRpEX+jdNEt7
	 3CIemF+hdNl1j1CiTHK+F/WR1YgmemEI9R62yZfuCYKgxBgCiS8OsEDTTj1u28qtz8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VZmS2C/w";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="e9g1J2s/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED7F606A327
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ED7F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VZmS2C/w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e9g1J2s/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCMtkIi2295697
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:18:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1uUPRqKBeiQDUQh+CvlFlX/PO9mnqyMN7XE5556Fi+g=; b=VZmS2C/wBBsMEdo1
	LCU9N6xwn4v/EmvvIDpq32c6Ai8jFuzF8sAJLmrdB8rK03Oli6+heMcgOimCMk2Y
	qP8ofHQIfVB8l6hBkN4w/OLZoQdySAnehahAWNiLAb0OjS3c1wTBop/LsWrcmuD8
	0ignPCIexK8XRG2ZTWwuf4nHCNLKiBWrCFGNw7zhGp4tK2X1w12ff49fIBmDqmNg
	2XE/Mm5RQRttd8pOXPry8esFZGPdELZonVfyfqGZVNva8GMPm7MdCNABfWeD74D7
	qp3Zl9j2COCorteH2cbLZoXB6sUolQlk+LQhjKBvwfTJvFiMo172OKcIT//V79tv
	OKm/hw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk61kq5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:18:37 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dbf67a45dso26664051cf.2
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 15:18:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117516; x=1797722316; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1uUPRqKBeiQDUQh+CvlFlX/PO9mnqyMN7XE5556Fi+g=;
        b=e9g1J2s/VibR5GhffxEZch4wa6Mw9bidPyTDk30ipNm5mdF8tC+oEv3ntBiWRW7UDU
         VIoUkYTeMmuM+s4NmzcZsrvqqdrEumtnjJzty0qXvZFk+/oqzw+1sahkOnv3JyMZbRHQ
         scOuYTQnsDG+LLNg5M6YfDNLCcyEOrnonC9qrvWFM7mlia2kUuLA3OEK0sTpId+75xHV
         s2mDf0qWG2q7+g+Ozhr6UcD1MSZUnv04sASfyhACE5hocYDGn4Jfw6X8u5ZhsA8PTw+U
         2jwV43zrP5aiCXOC40Up961Hbwue6efJj1JPoJRMw/WlHfOWgUYE0NNzVp2/zS7n4crt
         kTHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117516; x=1797722316;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1uUPRqKBeiQDUQh+CvlFlX/PO9mnqyMN7XE5556Fi+g=;
        b=D0r7W9h9lVClRFtLKIbo0ce35ybSY4LQY8zneww+OFxMWr6yaYW0bYEZl0AvhtRwaP
         aslHjDVCUJNNoQbtD8E14dMwnFxPlsyALO4Hd++0l/4tl5T+Dsgit6aQBeOhBPkh5d5V
         rpLZWLKqn+j6lNNKac4+IaGSTs/Yo4t4rVEiz04++1/nqgJrGaq76+JY5dXuuozzipU6
         He/Yiyru39noY2+64IbfXS+m2aSV/cIdpNwCUodvdqlHy3kOe7HKZGKkGO5loCaSm+5T
         pWz2AqPyCIJC1kz14ENVro8RcFhnhMFKZfIhdkyZ/pUtnhQEKZpn6OSodQug3I4McB+9
         kcfw==
X-Forwarded-Encrypted: i=1; AL+hErEWR4/zvEgovn0JIuUSohPi9QjKijKvHHcoF+pqE9Hlkw7PSCg9+XTQeWWjfKMb044kJUJvrWM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NbrjQxV9EofHEQDRhSV4EsIWnVJb0otz9gzNn4AwwijGfScCV
	953pY32rs2PUmKdOPj9JmmVxreDE6VdlcoggU8kzbpWrBg8WFC4cXQXmlpNDIAm7nCPSvQIySoa
	vVqRJDVpXA+6cC8B+oafYe/WnegaFMpXV3ZZWdE1GhtVe+SuqZZ03xz9/h6M=
X-Gm-Gg: AZFdTZduC+VwXq8EFY0JLNMjf7lw1PSK6puKso7l9Ks50/cIQfCf7aI6EtMsIBBhTWM
	N4gMpEHxvv7zdR1O7UsXkbsSQe3eIzk8k89/lraz9+Xukj/3MYdZgYfREPd9Eqjt28y8/kf5goy
	SO+2hKetttAoPOD4d/WvUuE0/9s/WqG5Y1U/eUtM//fKSGFiYopkzolWA+iTgUe1M0dQyaHGA77
	yzY4ItjFFcCEjPDXBVWWpQtVt5eO3RSZ5M/WNZHUW6EfOadse8qwI8P8/RQlOXgnyi05ycY060s
	KG9+IhZdzrfpevH25EPt1WavZLARVUAsljLcuafBTTaY3nFpy/EgCDDR+sS5++zOaTrJUJojN/z
	jg4lQ+B1MctN54P1vYJKSbYSyYIrv67dwScQR9C6mp9/Tgyc3DjvZrAvOxCfz9qBlDuh2QyYtGh
	mWw3HBVKjc8gnK8F5dVFG1jZmm0Udl8QA0ETt49TFkTC89D8rlJdu+auUyPNWAGA==
X-Received: by 2002:a05:622a:164c:b0:55b:d65c:665e with SMTP id d75a77b69052e-55eab4d9e20mr43504731cf.5.1797117516416;
        Sat, 12 Dec 2026 15:18:36 -0800 (PST)
X-Received: by 2002:a05:622a:164c:b0:55b:d65c:665e with SMTP id d75a77b69052e-55eab4d9e20mr43504381cf.5.1797117515913;
        Sat, 12 Dec 2026 15:18:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Joonhoe Kim <26rote@gmail.com>, stable@vger.kernel.org,
        Abhinav Kumar <quic_abhinavk@quicinc.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v9 00/29] drm/msm/dp: Add MST support for MSM chipsets
Date: Sun, 13 Dec 2026 01:17:48 +0200
Message-ID: <179711279303.3092400.332896956024885385.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261119-msm-dp-mst-v9-0-ca61be4edfc3@oss.qualcomm.com>
References: <20261119-msm-dp-mst-v9-0-ca61be4edfc3@oss.qualcomm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX/HtYR9A7UOpa
 evsImHc67pSm4hNy+S7+IQv/TCb9+5Q4D0XFCukinTgmt0jV9by/mmbK2U9g13ys5m7dhLBv+oD
 H8r4SMQyfCsLAEwIUU6Mw4eiviinB9Zyqf2QJnNviVgDOGRLAa/bOSdfIOB7gRBKM4gkqgWcF0I
 /kOBsBv7FN845cz7G9AH9xCkeO6VPdqnSsh7odr5FHMENilLdijBPqBEfs3jwWSa8o9GEj5K0Hw
 kvFO/nVad0BNWLsVgwDSmg5gxOp/xR+A2DhBgWCaHz0/EpOvAlUUHspRwJnz3FvhTP3NMkxa0Oz
 RoQAxqul9udzjydg/eA/Em6oIGJ6H0B6sQYsrvhuYG3+ZH0eeGq7VJ6Gb9McTti8CUD87y++i/5
 E+rLKtvlDIffHAUhZ+QD54hVl6yPmcJuqQyDeG+m8LGlwb4+9ZsnSrVpzjDH5gxknXJuMrUv3W+
 4lDzboQM4pCxqUAAR1w==
X-Proofpoint-GUID: pl1Mh5Uzjachh8VKjI-M6jjfAfCUIC4h
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXyhAQ6WxT6oOu
 vhO8Pe+H+SS+uIuDBwxML/KPRQ/GEsjua5vP/wHLiCR6m9p3NifdEmBPyBd2ktGuKr4yckQOkqB
 z/Aaox4+D7xsck1YRh/abDfeGqT2Imk=
X-Proofpoint-ORIG-GUID: pl1Mh5Uzjachh8VKjI-M6jjfAfCUIC4h
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1dd64d cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=e5mUnYsNAAAA:8
 a=NtFGmenAaefONujONKUA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120092

On Thu, 19 Nov 2026 16:24:02 +0800, Yongxing Mou wrote:
> Add support for Multi-stream transport for MSM chipsets that allow
> a single instance of DP controller to send multiple streams.
> 
> This series has been validated on sa8775p ride platform using multiple
> MST dongles and also daisy chain method on both DP0 and DP1 upto 1080P.
> 
> With 4x4K monitors, due to lack of layer mixers that combination will not
> work but this can be supported as well after some rework on the DPU side.
> 
> [...]

Applied to msm-next, thanks!

[01/29] drm/msm/dp: skip sink requests while the mainlink clocks are off
        https://gitlab.freedesktop.org/lumag/msm/-/commit/316f1496d730
[02/29] drm/msm/dp: add support to send ACT packets for MST
        https://gitlab.freedesktop.org/lumag/msm/-/commit/5184a90f5e66
[03/29] drm/msm/dp: add support to enable MST in mainlink control
        https://gitlab.freedesktop.org/lumag/msm/-/commit/53836bbfe77a
[04/29] drm/msm/dp: no need to update tu calculation for mst
        https://gitlab.freedesktop.org/lumag/msm/-/commit/bcc173bf2243
[05/29] drm/msm/dp: always program MST_FIFO_CONSTANT_FILL for MST use cases
        https://gitlab.freedesktop.org/lumag/msm/-/commit/978f164fef69
[06/29] drm/msm/dp: add support for sending VCPF packets in DP controller
        https://gitlab.freedesktop.org/lumag/msm/-/commit/3040f32d9188
[07/29] drm/msm/dp: add support for MST channel slot allocation
        https://gitlab.freedesktop.org/lumag/msm/-/commit/6250e7c57ff8
[08/29] drm/msm/dp: replace power_on with active_stream_mask
        https://gitlab.freedesktop.org/lumag/msm/-/commit/5fed2bc9bdb0
[09/29] drm/msm/dp: factor out _helper variants of bridge ops accepting a panel
        https://gitlab.freedesktop.org/lumag/msm/-/commit/e2c94867ec26
[10/29] drm/msm/dp: add link_ready to manage link-level operations
        https://gitlab.freedesktop.org/lumag/msm/-/commit/15d4c3aac359

Best regards,
-- 
With best wishes
Dmitry



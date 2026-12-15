Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309513;
	b=Y37bP8nll/uuYFz8eXU4KGC6BRYo0rSKmT2FQhxXDtYDSVaP6SfWnkP4BihHbs4CBCif
	 ZiCch/AysZD7QPgUnIrFpt5l+ACVn/1kbctJkF5mCtpgO+8SUpLKUqERI+TZweG9RjZ2t
	 5bRSNMOobFa/GBc/4QMPROTE9e/vovG45mJMbKeuNCtcpDOibTXdYRSul9m7jJgpROvsQ
	 8weNhRst2bKShdrje9lQsxSP3qID9TK7oCa1Ntr2WD4V2OVmMVlI0Yk1XsfD6s9qrqdUo
	 jIb0JF8csQZiwb+Bohosr8ePJvScz30/MyJCRCMk+wBzQ10kYIK5ySM55aoDB+IzLGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U7of6gUXugKZl51w5dbx7XHqMDcJosg5QihqIoxKC0c=;
	b=vTBTOcQLwdUWjQV7wTBh+IWPwbV9EcTIIE8nJI0ljs6Mas0jLB+GNATXx8Km8Lv6AjPH
	 MsEAspr2lDyEN2GIJhK+Ez65ZRFEtTtpsXTHXacRY+heTPVlD5gVP8sY6R9TtqZV+J1O2
	 oEzHH8b2yVncedH4P33LCDnm/EA0EHyGBfkiQCozjmYgZ6y+sy/rwRu/o5LSG+hYvRJUe
	 mQHqnhXwLbNHUP7dzeX4nAfJtNPMQ3KTSkX/asQNg0ZM8Ex/tKS/P6NN2wKgwRwDgzzqm
	 imvmo5y4dnEJueNCIR1u4J5zwd0znGCC2OH3JkznurrbKiXjacwGVDtHj6vlIzzOyEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X1X4w38R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0QSDUOw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D01C5606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 04:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D01C5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X1X4w38R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0QSDUOw
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GQqT1867523
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 04:38:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U7of6gUXugKZl51w5dbx7XHqMDcJosg5QihqIoxKC0c=; b=X1X4w38RIZb06arq
	v5AtXcv4vTsNsBdqfRfH6+TeFouVjKhYVvzHRayajbILJeTYk8+CWFUYXBbF+X/z
	OcHhjEpr4+nSlatIGTxRZvOS8IfPt+5PK7aVg1iZAN6VS6f72cZNylhi6VPyxA4y
	KaYRWoOu40vFSlggF6UY2PJSw0+/18UT0pWFaXIJ6072S1rDgjBOTcqz2TjIwJsh
	FRn1CXEv55d08nVZCiq5XbE2dVGC30mRyfzqy5YT4a+offzV6QiLfwVWnx2rXr1M
	RkkiK7hwFtN71SpH0xedV0NTDd5URCIsgzpXchg1IgGZ3hs6ShgToN+GTKB+X3l3
	obwwYQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegckw16-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 04:38:31 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f400b34631so5321155ad.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 20:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797309511; x=1797914311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U7of6gUXugKZl51w5dbx7XHqMDcJosg5QihqIoxKC0c=;
        b=E0QSDUOw5vE8dZCgpwtorbwWoqrPq2riVyQQuSwjRCKjox4zLfP+ke1bH4xAR6ueiC
         C3vmUnGksEhdWl3nHGKhqVnlT/hxkSL6qyqKfcD4bJ14EOTdan7wA0m/UkU4UWFPn1Eu
         VHT6hYXeokbs0WYqzVE5/AHZRxs44fzbQAIsGKqfHqnkHyPLGKdHRoPgBlREV/2TvS5y
         4tAHI7sPsLU4LcG1IfyapZCvgufwdI0ZiklyGdHpjzqAGmRDycCEA8zXzjiXi3nHj1uq
         Rx0UPAYv8/JsZ/2vLFY1al++D/RaT0eSkedpystQclDwoWfhoPo6H2/1L8LaHlc/FqFV
         6aSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797309511; x=1797914311;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7of6gUXugKZl51w5dbx7XHqMDcJosg5QihqIoxKC0c=;
        b=bdCbpNJd9V4C/9Ql6JIFKORdFg9Qovw6ErNH6EzMSpQWzkG6Z5WZIam0vDSkezs+WX
         mOpPfvXYmUGONmm7WtJWEbIVr8M0uz2yvjrS5H+q+s+9ZxrjTkAtvf/65M8C+R3FksnC
         LESa1opiuCJ0RVP0uIQj0DBflzRmylGyZUEUTsm9co6vawym/Y1K3raEohBBJBih7cFc
         Dlk/StaK9Z30ammVs4xqVWKYxWLQe3+alieCK02ycldM8QTY0p28ct6o5lv5OCuuRZaE
         JDRsvi7adbP1lgbg3MiAmufa7YGqd8Rl7plmTODY0lkB7fkwg0XTFr8oBIhldiBkJume
         9OmQ==
X-Forwarded-Encrypted: i=1; AL+hErFr+6vounwqEjkwSg9nqPrg2s9ippb0qZfv/X04eXvraHkKHj/780CqgWpHbOoyTqXlNorCdiE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sntMOccCWDfbGZKgEwDrgA0F2eN+FgProWUSKZO2IBYvib2G5
	ook7xPTQFoeUEcXpz/a93/tILGe7Vea6GKSwzcL1pRasBPSCL0s3bMw1mE2UL4oCma6SzxLOcYj
	Zu5YtJzVf0x/O8Ln2KoJbbCFtoTrxjs/6sCMx2NOqVH03pZeBpPsxG95ECb4=
X-Gm-Gg: AZFdTZeRIggSn4rNmvNueBiClv14oyxtjnnbzcsg5ueMqMVZGeQ3la+PZreFJcgsSK6
	p9n5+laeFGsYokRfUrLocsYa33mShQYIYdOESuPFZYCdREqwNMr/n5gNNVIPhT9H7vuyT7p5K8u
	iHz4KxsGrGJI6yZHGhajBVGupk4bC1t8roqtvUSLsa+u1Ey96iGlKgPYQbX3ZnaC7ns/W6I5XgE
	e0C7ScgP/xwosP6dbzzC1z0Uv+lNyWKy2tcd4EctvoNVCVLwcFcATIr3j3Ev9pGSXjeORL3jKVn
	kwCy36BkviMsTjGj2XbEBBQqzHlwkH1DJiZZehdgssq+MeDJ4H6E1cI2eoi6D8V+nguDobrMb0M
	QL9/PpjG6E8DDBGZqWI3ciXBUfYv9owtcbpqSl8p8GkBjFINvttmtDZHeF8UyPCS6d39owLDzz2
	tSYUzHD78uvJjNfIS5ld1cDw6DIxQcUFig
X-Received: by 2002:a17:903:94c:b0:2ef:df75:337b with SMTP id d9443c01a7336-2f4a9770f4cmr62614515ad.48.1797309511056;
        Mon, 14 Dec 2026 20:38:31 -0800 (PST)
X-Received: by 2002:a17:903:94c:b0:2ef:df75:337b with SMTP id d9443c01a7336-2f4a9770f4cmr62614345ad.48.1797309510566;
        Mon, 14 Dec 2026 20:38:30 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38b2sm5016505ad.10.2026.12.14.20.38.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 20:38:30 -0800 (PST)
Message-ID: <b25cf49a-ce0b-4bef-979f-8fb7bbb818a7@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:08:25 +0530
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
Subject: Re: [PATCH ath-current] wifi: ath12k: fix lost 5 GHz range by
 tracking reg ranges per radio
To: Ahmed Essam <mrmrmidoessam@gmail.com>, Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Baochen Qiang
 <baochen.qiang@oss.qualcomm.com>,
        Shenghan Gao <gsh20040816@gmail.com>,
        Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
        stable@vger.kernel.org
References: <bbd65b93-816b-427b-8abe-1d1fd1cf4e70@oss.qualcomm.com>
 <20261027015919.277156-1-mrmrmidoessam@gmail.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261027015919.277156-1-mrmrmidoessam@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ELN4YsOZpvdfgVm-c2lhXDnWZAO-Xtx_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxOCBTYWx0ZWRfX3qYT6avXIbk9
 PYkQ3S2MUwSw0K/XULNX2Fts9e6nLCELz9O1BPqIow2Lqhl0ojsppWTA2eKpJq9hj2ZR55OuA/R
 CtcM0W5DBjVOaNeAMJs5JP7iWYdnjaQeheDq5uBmJVb8FWKD/jvA8NY5sMrJZGob3qhWECoM+gi
 8W+JmKf4iIuTdejKyai5cN/m0flvabLy226z7t3OlnzlweYZ5a1VNn4v0UGPrTjsaAnY9h3hGLg
 UnteoQUJemw7rkQJd1/8EVpf7lLX2/4FCuMo3JQI8mN+fQMkRHjBN3w2CuJa0vEXLhzdgC1tQJt
 2ktBDfTlxnQ72VRHokH5H3Tqg8x85megl8+zb5W0JL9rU25tS9h7ipY5jRghgJmqwUbEQCVnn2J
 VcMdjUYC1thLycOGQOcWAa8eFpV3N4h26jJzv9vGy3yEdgOf6+ClFpSTAzYa4IVKMOAaHwtQVSm
 lncSqSZIVeP4SFkyI6A==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b20c447 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=JLF8xD7Yat_ry6Ihdo8A:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: ELN4YsOZpvdfgVm-c2lhXDnWZAO-Xtx_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxOCBTYWx0ZWRfX6tE1RKHTydk6
 Grwy5wtDlM6b8ICh203u5QxBU4ZSfScVqUqYFrKZkqhN80aQmL+djYeTUfAGdCbngnztc1pO7RW
 f5MaCpJMF1kfhDRMmtYXEXuX8M8cA2A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1011 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150018



On 27-10-2026 07:29, Ahmed Essam wrote:
> ath12k_reg_build_regd() records the frequency span covered by the
> received reg rules in ab->reg_freq_{2,5,6}ghz. Those fields live in
> struct ath12k_base, but firmware sends WMI_REG_CHAN_LIST_CC_EXT per
> radio, and ath12k_regd_update() uses them to compute the frequency
> range of a single radio (ar->freq_range). This causes two problems.
> 
> First, ath12k_regd_update() cannot tell which bands a radio received
> rules for, so it uses ar->supports_6ghz as a proxy: the 5 GHz range is
> skipped for any radio that supports 6 GHz. That is only valid for
> split-pdev devices. On single-pdev devices such as WCN7850 one radio
> covers 2 GHz, 5 GHz and 6 GHz. When firmware switches to a country
> without 6 GHz rules, for example after an 11d update to CN or EG,
> ar->freq_range collapses to 2402-2482 MHz and
> ath12k_reg_update_chan_list() drops every 5 GHz channel from the list
> sent to firmware. From then on firmware no longer scans 5 GHz, a
> 5 GHz-only scan request fails ("received scan start failure event"),
> and 5 GHz networks disappear from scan results, typically shortly after
> boot. They stay gone until the driver is reloaded or firmware moves to
> a country that has 6 GHz rules.
> 
> Second, by code inspection, build_regd() resets all three per-device
> ranges on every event, so on multi-radio devices an event for one radio
> can wipe the range of another radio whose regd_update_work has not run
> yet, silently dropping a band.
> 
> Move reg_freq_{2,5,6}ghz into struct ath12k_pdev and fill them for the
> radio identified by reg_info->phy_id. In ath12k_regd_update(), include
> a band only if this radio registered that band and received reg rules
> for it, instead of guessing from ar->supports_6ghz. Checking the
> registered band is needed because a radio can receive rules for bands
> it does not operate on, e.g. the 6 GHz radio of a split-pdev device.
> 
> Also fix the reg_cap lookup for single-pdev devices: pdev->cap.band[]
> is indexed by enum nl80211_band, but was indexed with the
> WMI_HOST_WLAN_*_CAP bit flags, so the 2 GHz lookup used the 5 GHz
> entry and the 5 GHz lookup used the unset 60 GHz entry. Refresh
> reg_cap for the 6 GHz band as well, as is done for 2 GHz and 5 GHz.
> 
> With ATH12K_DBG_MAC enabled on WCN7850 and the firmware switching to
> EG, the range before this change is:
> 
>    mac pdev 0 freq limit updated. New range 2402->2482 MHz
> 
> and after it:
> 
>    mac pdev 0 freq limit updated. New range 2402->2482 MHz
>    mac pdev 0 freq limit updated. New range 2402->5330 MHz
> 
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Fixes: 657b0c72c4ad ("wifi: ath12k: Fix frequency range in driver")
> Fixes: 13324cecbb2c ("wifi: ath12k: Update frequency range if reg rules changes")
> Fixes: 0d777aa2ca77 ("wifi: ath12k: fix mac pdev frequency range update")
> Cc: stable@vger.kernel.org
> Reported-by: Shenghan Gao <gsh20040816@gmail.com>
> Closes: https://lore.kernel.org/all/20260715065218.41232-1-gsh20040816@gmail.com/
> Suggested-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
> Assisted-by: Claude:claude-opus-5-5 sparse
> Signed-off-by: Ahmed Essam <mrmrmidoessam@gmail.com>

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>

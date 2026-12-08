Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708315;
	b=s7EN5F0Fav5B6LsiGq0zZxBq2PmlRNiSrpWoi8N6qPxNMlTkVsbd35Ao118juXGuHU3r
	 v64oF2nGIoRG0qrVJA2IqBJIgQS5IKRR/pndSJmZ9g667JIoptTn5C9uSpXvmHluX6JIE
	 spTOTrOXnlKGJa8gSAx+vidt9nLffwUjj5xkgrwx+zkHCKPMvjKo67O3d7XT/y23n3X3v
	 acFt05rVXdbCv/DYFQWAL17rT36RbmiGUSujyv59KdSfBy9SUO0TfiSupjQc8ZTQTYX/v
	 6R/SLh9aips8O9Jhb9cBaSWVXkXyfFe7MSz2Ad2dAenH5g7a4IZzF2+WFGkBfTDz7gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708315;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=O2uUJWDNGAgcVsOxB7iGQGyHhIVmKqibz2r3ZcXtGHk=;
	b=EqxT3dIWdAIpqfb7PtuwypZIy+lTk64d+6VIhyqgS9lhhpeNBV+Kjs56Wc+sHmDbM7SU
	 giEpNRgkN/H/g7YsJy76VYX2+W17qo0gULGitf90Pa3wZ3ryisCybSwskRH1qq3c6KhKS
	 qZBDqC9PajsfnmozhO8y4IdExEB5nusBWAqXW+XLAvqQykXNIZBgYN+VrH+vRdauKOCCA
	 fG9Ccamd5uCdIMLK2shi5CNVshi6JmS51R7jA+C8fpwobrDn4mAfLUC3uu9V3uSKWFW5X
	 ZWiQpW3qw9zGbUnwpKYhO0E/eC6t9Aa5wnp07VIkd24QA1EMeUPcr5Ae0tkm3jgGfKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NSSWdCxp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eXtx7FGh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87ED2606A330
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 05:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87ED2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NSSWdCxp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eXtx7FGh
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDWqf345164
	for <stable@vger.kernel.org>; Tue, 8 Dec 2026 05:38:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O2uUJWDNGAgcVsOxB7iGQGyHhIVmKqibz2r3ZcXtGHk=; b=NSSWdCxpUvgKqqb4
	nySwbJtL685lKU//pbhGTOn+6epg2OtNwqdEz294ZBrmeb4206PIAOkz4bGf1Yp9
	/2/VKop57RwxoWtLPMluwooYT8cGKVcB35eiev9LJLkSZi53DOyweeqnocUbYVxc
	QDcf2pXUrqCjkfLDP2wotilx3+Qsfy4HX0QO4neBImW6EuhOZATWjHKrz9ts3Pd1
	zq24Po5GD04OXiY+x/wBLtdRg6J7buhyy7eH5oVHvFylp8PauAcO3wODZrvpfQrJ
	24CWmHp2Pc+Pd59FlPWLFBa/iqg4/AQjznnVxAvpiDgIn1F6DB1TREI52oUJuXKB
	Y894lw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf4469m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 08 Dec 2026 05:38:34 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f074b87307so39123905ad.2
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 21:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796708314; x=1797313114; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O2uUJWDNGAgcVsOxB7iGQGyHhIVmKqibz2r3ZcXtGHk=;
        b=eXtx7FGhe6utmNmGhit1y1d1uAY+5ipnSG+IgzTrGZplovAY4hFmXnx62dHruPUczg
         Lg6kFJvJrKXnUSZxyX+coRWwKmRAr//k7rJ9bEs8HcaHKDi8pDOLuMnuVH/VCfW+jAYT
         qJ2zdX2NPseLGo71/T4N2FO4c8r0SqDL0hI/wMINIJIMuGXOk+lXJKhruBhv9iUCifr+
         NZqvSFcJML9Hmdi4JcxprLZDVE2B1cVHAB8ArhwxWzareIRO5YVpRhuHT17Ow/fY+Ymo
         LP7Mx4C4FV103DUOP/VO5VsQ/tRxIwAHt1Rr/CkliAKQJm83UZad4lRJWUfX5U1veGxA
         /bkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796708314; x=1797313114;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O2uUJWDNGAgcVsOxB7iGQGyHhIVmKqibz2r3ZcXtGHk=;
        b=RtaJakrtAr30b6l4V9sDckmk+bZ32PgUKENwReVvRfcbvb06D3i3I4if3NOh/zoTZg
         GDAZLxZ4gH249StKQ7bty0f1DKyc690t6302IKUT3f3673R9YTJhmKv/H7VLeFFMCPfo
         ehpxrx6Scqbi+wKWH3Ls3IISBLdA6SS4qzEiDZdVV3o8p4JkL5n3mQebW0bZ/rocWXN0
         /YiXzp0+TiyvP+cv3OWk6h/KUW4SSW/Iqomra/hApBhLeaCk7D+Bhx0t6NlZ8rQRhWyD
         be7k7OciiV7ioa/CYkESHdpXOWxFzVhTeG0o0JVc3E9nfl6Aefv1IYv44gDu0A/gmYLa
         Myfg==
X-Forwarded-Encrypted: i=1; AL+hErGFCoUaixHqosGBzLMQ4ztCRuoQ5rGwtbHqi/jS476CgzBQ1xqqmlhHCN9b4ysyB6F5eAcLt7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEI00QtUNVp4ixGLWoOt7gFEML2WN4S5vPPjyxw0Xhpb1rZwDeE
	rN9vvjpXad107yx0kH5S063By+/cGEsm46ut+RSyMB5n3mdFqiElfL9urie/URaIA81zCXHEUBD
	2BsV1xu0l00bn1GmvXe5QRv2cPyiVkVgPy2Tz5OMXlHMyu5NHUS5bLUGtkyo=
X-Gm-Gg: AZFdTZdYtb8uSBG7qPknft1ufSlxbGQrlmFxW7u1HqQO168NQAEo2yDXEKlj50/kD+y
	dCbOf5rWsapVCLuNTaph7cUfus/BizpZwwG1HS9E0e0WzNI0qcOcmgJluBmS9ThS2XCArp31g5F
	Lb+U/yysEN1W+dToWXGBqmk77zNn+VzA7R5hbjN1cSsJHGPEpJuAga8b5kgo+CAnvPSn7wTlo+1
	Q+9biUiDCDR2y2A7uMKylDJ4Y2X6IitJhT2fZ8YQPkVCUfMz+Px4P8KC10nOEi3zdT0bSQgEUZP
	APkrPwzU3dyZACS7x+eN6XSy8bBWGdghmhNohjYR8swUYdTpLrrOH8e+1J6rLiO1egya2Iy0301
	Wx8yxxm8SjSkx+/SzPnaRdkTaDtYCdXuNzrz7w9yLJDIafhKg0+e2uKalFco/e16iBJL0TriVRW
	vc+HcRC5ZWJrq8nGDAD3hqlVmcQ276UKmKLC+FQj1sdRA=
X-Received: by 2002:a17:90b:3807:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b5e0657961mr12488517a91.17.1796708313997;
        Mon, 07 Dec 2026 21:38:33 -0800 (PST)
X-Received: by 2002:a17:90b:3807:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b5e0657961mr12488503a91.17.1796708313549;
        Mon, 07 Dec 2026 21:38:33 -0800 (PST)
Received: from [10.133.33.83] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e1730sm6390474a12.23.2026.12.07.21.38.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:38:33 -0800 (PST)
Message-ID: <de57976b-0c02-42d9-8c38-54f20d1f2ef1@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:38:26 +0800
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
Subject: Re: [PATCH 3/3] wifi: ath11k: add KUnit tests for crash recovery and
 TX status allocation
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
 <20261102-ath11k-oom-v1-3-f3c391bd63f3@est.tech>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261102-ath11k-oom-v1-3-f3c391bd63f3@est.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Hhl9kl3x4ZiipaSAjZPzeAKuDRvew8Ie
X-Proofpoint-GUID: Hhl9kl3x4ZiipaSAjZPzeAKuDRvew8Ie
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b1797da cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=ujTAPUWZACl3Cdm2ZhMA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX/xqYzK3+xz6o
 XXaXq9+0KuAJlgDWwU28LiKNCWnLjhGUqf9mjJ3vAh1ugVCQxHDRxsYOUKWCT4nosmfEqbgr8aa
 axi2n2XEWGtinL66EBhcBaO9SQ2UV30=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfXwVdkYpvh8QRO
 jhj8ypgLvgFNPTxL3m2vE0n6f/KzyT/jvSM7Flx8OAkboorW+NoGETcuURui2h4KgtwtZmOWG5D
 y3PqS9R43J8sQlV5/YEkT1vZD9ECKKghblsEVF9W6IuEThyNq/Q1WOXfO5qPTjKj6efiJ/46Yqs
 etUVH6FVTrRRhoSeTLovUK6yITz7yd2pvDAqcf7ZGix+heOV0WGuK2eeP3Ov6qN08VSBTH1QOT2
 0XmhKyIkBAHnzt3X0UtNTo7sg/qlxwpfAllqNO+g2X699YTeneKhxQHljyzd1lpKHnTRI/eAAKq
 NPtpadv3SSm3dtyqIMm8EasMEK1Iw24bI5XclHdu1C+1B7U6Rqa2ylC7AspuaegtYw+RL8D4PkZ
 KcZdWu2G18JnLjUMDKdE3wbEpYJq3B0Rn+TsZBZx3k/Er7RSNcQH4lAQ/bisnDlop5chqkDHsgG
 m91TzOBHTitQljnkH5w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080022



On 11/2/2026 7:59 PM, Yunseong Kim wrote:
> Add hardware-independent KUnit tests covering the ath11k recovery flow,
> TX status buffer allocation, error handling, and subsequent traffic
> rejection.
> 
> The test suite exercises production driver code without hardware emulation
> by stubbing firmware exchange and injecting deterministic allocation
> failures. It verifies:
> - ath11k_test_recovery_success: normal recovery flow through
>   ath11k_core_reconfigure_on_crash().
> - ath11k_test_recovery_tx_status_alloc_fail: deterministic failure
>   injection in ath11k_dp_alloc(), verifying that recovery returns -ENOMEM,
>   sets ATH11K_FLAG_CRASH_FLUSH, and leaves HAL SRNG memory allocated.
> - ath11k_test_recovery_subsequent_send_prevented: verifies that after a
>   recovery failure, subsequent attempts to transmit via ath11k_ce_send()
>   are rejected with -ESHUTDOWN without accessing hardware rings.
> - ath11k_test_recovery_resource_cleanup_and_teardown: verifies that
>   resources (IDR, tx_status) are cleanly unwound and full driver teardown
>   succeeds without double-free.
> - ath11k_test_dp_tx_status_kvmalloc: validates kvmalloc allocation and
>   kvfree teardown lifecycle.

Hmm, not really sure whether we should introduce KUnit test into ath11k. Even it makes
sense, we should not include this new feature in this BUGFIX series.

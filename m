Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595442;
	b=BKf69LHXym8sTChHgaYcB+bMxZUwVaIBCk4tX9PnkJe/V0zi/JaDLpr8s+JQ56HmAOMT
	 MfGrbmwkR0PJCeHBgm/cRBRF1XH2Niqe+NNfH2fp5WqGIWNe2qKYrSqoCBZg4PiNCtt8/
	 rbVdgCdGpIHGh95FdIUjBAkJ59CWOaMoljrcZkETh287Jpv3jTKxk82wXrBmmaxnFOL17
	 2cZPDh3sbsBCVRTkKjKHm3GziLPZSZNdVda+nG95ep4rrZ65diSeG+/qPllLXaHcxiF1x
	 UJn3jwwaQhMS1ADxhu0VwkgzCqeeUwiU2TDhwecIqwNBkUt1btWT2E5s1fz9uEVWRkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595442;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JeU9p7esfB9u5yNJ4LQMFzBNVOvVLzwNtKoyBHzOj24=;
	b=gz4wa9yy2iqJCY4TQ7lRaMnhShxRDpmPGG17OrZu0Qu+buFeoR0b3lKQ/56AGwTzQcka
	 G51U/LdPXhcztXkd/hscd+zJ3RZRuEdf0KtazxiJXNwBXfnRnzDnMLjkJfZyB4TooqQFs
	 oibJjSJu9GCtoLQ1KjEzvvfQ247rt1LkxKL5FsYloJo2U1uMQem3BFut/aNoDbtQPREmf
	 snWGIsOCzeyuBN8/ZEO8TXxAnXWL7ZzaeFOwAedwKcuc/KtjaaX3U9fKvPe4Nr8U1XN2b
	 vleJI4iD0kIy3ZWKjEaU9y/gg28naR6S0wFz+eF2HCCgiepPNtvlRwkgMSMTtx6xliw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ngvznobm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XnOo18Ab;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E78606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E78606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ngvznobm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XnOo18Ab
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfs8U2436753
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:04:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JeU9p7esfB9u5yNJ4LQMFzBNVOvVLzwNtKoyBHzOj24=; b=ngvznobmQPMV7XNe
	0rouBtN3VyPVYGIgePZVS0ZGwwBJJ8yNoMTYZ8ltNbJupIQtydlSEzpJx8Ss5pkW
	UpPyK9O/WhcvYc7GCMUe81A5Op+6SdRQNE3Frx2JoqJMeR/3V2kwWCsEAI+oX3pB
	2s610+miGI33Sc+N5sz+itQ/8yGtenCSrwqhiHLow7Da/QvXytCUxPfIs61cefgr
	CfyJ70fSIIoiVD0K3GDAK0Umr6MYCQMvxPSKmqToiOTZKPkrPiTHYOzKvEyiKDll
	161CHINEuGHf0cHhZpE7sgHMqS9QbG9yrnhGqhUgXuhSKaMZs7K8ZzFGd9DdxvdX
	PI+0zQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2guc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:04:01 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1c573ca4fso95030e0c.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797595440; x=1798200240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JeU9p7esfB9u5yNJ4LQMFzBNVOvVLzwNtKoyBHzOj24=;
        b=XnOo18Aby+bOT2nDgqDV4Gi4j6kXiEQglFP492rBa5QkTRU02YglchiPkzIzt+swxG
         PeL97+wxwS9pDPO82f4ZlbI0MrQijJsKRM1ls51AYYmo6hRAb+GdK2gICS/aaG7zB93U
         xhit3wIwSuBP0Lpd+DwsZ3twI+dcnbMIm67uE4xqdBjhCT3+FzbaTFez+VpSRnQGMc+Y
         Gb3W+xA2Sr+rceVwjwk7faFvFhg6BbQ54eWJZIsa3uaUwMJ2W93I7OCypneIlrw2S7DR
         qw3zg0UajOYxEyX/75UBz1mE04eV7kTQyGFUpSd5MXgwr7uZArpIhcHD5939QktGNuIP
         6aKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595440; x=1798200240;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JeU9p7esfB9u5yNJ4LQMFzBNVOvVLzwNtKoyBHzOj24=;
        b=Hpg5jtLleEcEuuvh3LVl4ea4A/r71Da7m4zQhskd//2ZeiOdlbKuV9OkdAhLVS42FN
         faYB4Aej/cCmdvUJJDltAZzyM89r+K39jMZy/HAWpUeJGDv9jBoBHvOzt8jvOVZA9jPz
         r/Q6pxnL2/XLS2e//7iN+cOB76KiItHx8/pACYSaHgtiYpoD6jho8H5BbHBQ5415Eniw
         bdkybF7KAh/rIBnYvxXgLBHNFikJbIGRLmooU7MOR6Gs+l90osmMgiUn+uZoDntJvJKi
         4L+tJxReS6a/fal3c9JHmaVYR4vBwEQRBsbaky2Tk6sDNCurl2WD60zYHu6ZmJzXfavk
         jzyQ==
X-Forwarded-Encrypted: i=1; AL+hErETr2QjSkokjN/Wj9Xq2Qm/CiwYhEXKSOJ3nKACVLCCUTlbr3PWXARo0EkLiQoerMJhgXwnwf4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfRrmgoY3bt+KKkQKrgsYLY/3FPgmIBNxCAEUF4qJsF8rzjv8x
	VUNZh1HXhPizcSE3R3eWgpJQqrcluqUEi9W1UtSYTfb6Me4TgzXYqt4agItSRSBMn36l+d9BfxQ
	E4oKVrDHytCftag/RtnWvMHf8jdV5KsEakSiCZJBScWlxYMm7tDkpnNSXF2Q=
X-Gm-Gg: AZFdTZexGyztFv1Cw/XsWWgNMiU+k+GiFbPZ+Q1ONvsXgzt+0RyPUDSBzmiw7zBWkS5
	jEchQSDiXQlfj0eqDNe0+KwaVyfmH+K5ivPFWm8pWfbaQZmLsofFykDlXkr5n3uJDAvpiIuIh7r
	Uxxbki6WHbn4vOdrrPsnuPCby4VoG6o24zTc6bEtO20vfmNL4dg/9rmeqOKr+FhG9YrUBg6nTT/
	VIIHfufWl168mHZ0crLy2mA176jd2ZuVSkXj2CXctiIA2CF1sVUx0DgwAge+mVSfD8rq+rGkdyL
	GsdOHuwgOBYKU4w56JNfrZCRhjGCThTKirsLixk5JRtkD2bJa7bYO86DrmR0KhoBNRP1wxpjfn6
	UyKS2z8lCdLHDOsANWBKslVfZMxRyy+K6U+k9oqVOPahlT6a2BTkXEYU2OzIEmd2Npxxzawmma/
	2Oi4lZWA==
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr2803597e0c.0.1797595440069;
        Fri, 18 Dec 2026 04:04:00 -0800 (PST)
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr2803560e0c.0.1797595439613;
        Fri, 18 Dec 2026 04:03:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0da1sm259688566b.61.2026.12.18.04.03.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:03:58 -0800 (PST)
Message-ID: <ebb2d90e-b6c8-4641-95d7-d0a141500861@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:03:57 +0100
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
Subject: Re: [PATCH] pinctrl: qcom-spmi-gpio: bound the bias lookup of the
 debug output
To: Guo Zihao <guozh23@xiaopeng.com>, Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261218022408.137034-1-guozh23@xiaopeng.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218022408.137034-1-guozh23@xiaopeng.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b252131 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EgahoUkMAAAA:8 a=EUspDBNiAAAA:8 a=vyYoapnDgiOq7PsAugEA:9
 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22 a=D2SkTF70-_n5gOfERQdM:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX9yg+q8yjeo52
 QdadDBXVsI7uZEy2E/P+zf0Ib9hi2C2z4DeekzBAx4DIfDWcUktfIR997yOUez+bj1x/tEue87q
 ieHp6n6J0JyS6y6gjya4CXz2J506GHdfCr8+w2410M3kVVdmYbStjv0pmytgPIO0hdfCyim8K6J
 xDuOILh/TzVdFLk3MQUt4XA/dvM8b5gke6xaB2fVRAnFw2eSaC8Mbdv3+yFmKbD0CiqLLCIODqO
 AF5y4eAAdLnHT8kJ7Ki7LYIxurRC1yFtzODZy9nseCYSKIE0PfjZrMjWakWbINso1a2o2U2q+SS
 X4ekUwRyXPqV61f4PQ7oaRsHcacdwHHGHLjxoJyEge6p8xpjCHJN5nb4j8XizhYEqtmGlrmic5s
 m69Tgxqzr/doTrgfYStOce0Yx33TAbS9C0ugZS+U1jy4QqVN3yt14P+Gr3wkMrB7QaduscU0ACT
 +ogqfaxlME8lIwPtnUg==
X-Proofpoint-ORIG-GUID: aECLPN7E2B5tAPxEOjN4QOrXgRnAbgFa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX+FSq1cvriBeL
 06mT/3x65sJcy4yT0/xdSZc9g145llTQ+9SyFWepGviQpUB8tJ6bW6mQl5x9Tecef9GqPrYkLiU
 YvT7PhlsgYCmBPAN/TEDPeW7/3XM7hE=
X-Proofpoint-GUID: aECLPN7E2B5tAPxEOjN4QOrXgRnAbgFa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

On 12/18/26 3:24 AM, Guo Zihao wrote:
> pmic_gpio_config_dbg_show() prints the bias of a pad from a table:
> 
>     pad->pullup = val >> PMIC_GPIO_REG_PULL_SHIFT;
>     ...
>     seq_printf(s, " %-27s", biases[pad->pullup]);
> 
> The pull field of the register is three bits wide, so the value read back
> from the PMIC can describe a bias the driver does not program, while the
> table only covers the values it can program. The value is used as an index
> without a check.
> 
> Print a placeholder for a value that has no name.
> 
> A userspace copy of the debug output with a pullup value of 7, the largest
> the three bit field can hold, indexes past the six entry table and is
> reported by UBSan:
> 
>   runtime error: index 7 out of bounds for type 'char *[6]'
> 
> Fixes: eadff3024472 ("pinctrl: Qualcomm SPMI PMIC GPIO pin controller driver")
> Cc: stable@vger.kernel.org
> Reviewed-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
> ---

values of 6 and 7 are reserved indeed

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

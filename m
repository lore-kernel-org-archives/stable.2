Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246295;
	b=eWApSLao6yLfVIlUkT52eTCBBmxrNSbvbo/SL0X1cezzn9/QbxAMx3SlS1vhmbYu920W
	 lkCOpZAdqSiKOop6YEaRDQD1UzFJuKA1uH0LMnd4YUFqahbjGo1A8g9iCV5oLUnt9Kvgk
	 xLFZO3cmHfOz+UvlBwFUzIR7N4dRd2dCob8GOdkKOES4VLdLVxiAy9PDptuKEmZfhOGZw
	 HNEjG2qSQ5eBo0FoBhFN8XDzNh/IOWN+vOkLlPwFhber8RQ8rU/DeNY/oO9tSMMltBIUm
	 GP/5rxPNU/oUqdwTdqTJS+FIb0qPiSyjhR2+ZPVEsLOXHaBa1qZxjop7mPkgRsl4zbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2mFPqE0eHDekiSxVS/084OQHI8jZt6PbIxCn7rdyH7M=;
	b=AbpC/0h3duob/LS/5YWPmshyZ4ZkpEesmizXRMyxCtMvK8Bk8YcD0QweBonNQDaC47Wp
	 q0cmLJ2vFq0A7fFEe+zxsUodTLyYnL8jcwuK+9osd5+iRvOVb8qXrowOTsjpBWgeL/9mA
	 L/zvoIRnZzYEEtRkvYPNU5yYmUtD7aStSwHZDuLVSLH86g8GBvF1tR83sO7eO3SxlXdYL
	 vdLMToTDBwBrq6l5XVreWdYSp8353mNWPzPAHz13ZPnRH/EbLXZd0rlQW/OZeNxobBf3O
	 GEFvxnH9fsswVcLEg4FlHIP2dTlMn11GFWRNhZP3kV9HoBoymKOdQtB7Z0GS3GXlhdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EcBkezqE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MBVnQYdX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6E2606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B6E2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EcBkezqE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MBVnQYdX
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh6Mt1918451
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:04:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2mFPqE0eHDekiSxVS/084OQHI8jZt6PbIxCn7rdyH7M=; b=EcBkezqE0YJUw4cq
	DI+Z+4kiaUF3X+hrdpU8dFBqtXWpIDMhrmp+mPEXz9GQYgZWWgIXYbTr4vAWSBsO
	YnaPQmVbbloWEIH5qEq4qSfAWqnMmHVrDXI4Wi6Isz24e1KAlW3fU5znbuONf8lS
	kBqXkLbrbhtcPdb5+h9VyVhIBMPdhxcOZlLTW72k1A6fdpXnNW5gCKpGSW5ZQK01
	DbOCkcKIq1E9ufMN6sbphqreqETIbUP4V9n5EbFWUGK+qhAgmEYYvj2SW3EeJMXj
	zQ9IuelITIMMBMbOhzfQAJhE00nKINJORKRKsTEGYBSwV26iB9l+WLibLcMqJXW4
	+BDKrQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0nuc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:04:54 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f04ab90a90so74889e0c.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246293; x=1797851093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2mFPqE0eHDekiSxVS/084OQHI8jZt6PbIxCn7rdyH7M=;
        b=MBVnQYdXbekWAoDKCXXbvOxlaeHqn2dMLWyzOULknEQ6sGAU1DdGuFMV1m+xdQ5V7p
         2OaWtpEItT9NpAA2qU5FMuFbVpTyYvakBsy40e7k0lYQtqSVB6VxkbNlWRdB69DFTUki
         pCnHPlhahE7Fg9YRj5AjM74HlyRAo8lDgsOhqZhmhGF4t9MIsbjazTaVbW1u2XnyjfZi
         VGwbF0zuJs10KQQx/2qrkrsDLhdTmgmPKyWzzOwxI3JyEiinIOLGAZGwf+PohYlG2xD+
         zNeS8LrNnXgNa4Hxt+6auSDD4S124Y6n3aGktROO6K4WLOBbEPSRJUB//g9TgZNS25v+
         pZ4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246293; x=1797851093;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2mFPqE0eHDekiSxVS/084OQHI8jZt6PbIxCn7rdyH7M=;
        b=BQv5RQLDSMx7Umt43ozJ5slmRYXCf8Synr0TGVSqhvCqlCGxmjgDGSlJW4K8ciY0iO
         GHA2dsQqaBZs/paGDN+ZC7YFHEKD+MRS0vu+JhldhSz8UaQJMiHrjSTVXhWp2Z18ou+Q
         o4ayiUtnMWENmfeQyIrOfvXNJK2YOakrDEWJnjrWqBaQ584yz9Dq1ImyiKuPiiT5v+At
         3ozXDPrAgGNhJzTTAcBtiiPqLdRPLmQagIhor6Z+yhR3+rH6FUTNetDlDRgrh8SZHK62
         MQvWlGNkVjK7GKD82dXxaDVSMXxMTIsqZRUHGcah3ykcU1zRIdq2ozM74j2n9/aTE4Fc
         i1og==
X-Forwarded-Encrypted: i=1; AL+hErGVGQA0IxbeE2YWI1P3VhMKSWlEdfikBGYN9vvEhaKhUm5zsYp7hit+VTGtqaH73J7Fizyt9XQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGd+i2DfF0QeUQSYWy4P0GCb3Xl8Z+Sc8pct8Pl8gAdzcrza+c4
	9rZhrR3AB6QLX0Y+nRzFcA3Ap17/JFPJkucY/MNcBvUF2efqIx3+QixVLrzApXU1xdpmzfJ/VM1
	hRZMU6WOeoGYy3EhySK+6v+AuSjnarcjelNcjZOC57JgaVsjfEE6dAVCi6EU=
X-Gm-Gg: AZFdTZflWFv2hzz0Jf5QwpiX82UOH4CALJwtkbkrvTSow13GqUSb9LgmNG9GdKUsHbw
	A8dJP20N/jfatW8NiPXQ5YR7WTnSv00fx3JkHEw9MwZ7ex6MtkNV7IYYn2OSepJ6aeoFL6BVc3L
	MUR6cGv+h7rEozB1fIbQuV+9pU/I3eHlf0or+p7dbnf0PFfIC7c/wqYYdB21uA3VhY3pwc+yA7x
	6iKnWJ5B0+5IxwQrN0UJP+6BcA0f8nsZCCucFXy7dZz0fc4WBEEm44L80Fa/UYjGrqcKnR1qW+X
	z8qKBp4QDkTWN+Ns7bsFSoN+RIxj52icjS43FUvvB1PmpQVn6EkkwrB1xslJyV4n93uFmPGV9He
	dKi5liAkylzJgxt+EAFsKlM2YRag6fdKlu+PPpYv7yELXjcs+0l4iHx4ra0uGpbwrBvEVOtQ=
X-Received: by 2002:a05:6122:680b:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f17ca1eaebmr3085532e0c.3.1797246293001;
        Mon, 14 Dec 2026 03:04:53 -0800 (PST)
X-Received: by 2002:a05:6122:680b:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f17ca1eaebmr3085503e0c.3.1797246292534;
        Mon, 14 Dec 2026 03:04:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560178938dsm162057266b.15.2026.12.14.03.04.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:04:51 -0800 (PST)
Message-ID: <25bbbc2c-8f13-4e43-b871-57431ee7978d@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:04:49 +0100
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
Subject: Re: [PATCH v2 1/2] i2c: qcom-cci: Hold a runtime PM reference while
 halting in remove()
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
 <20261211-cci-rpm-fixes-v2-1-e8a9a20df636@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-cci-rpm-fixes-v2-1-e8a9a20df636@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: BJB3sO47sGBctAMaVAruwZwtZ597GqNS
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fcd56 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vtxEUVkT7waMBiOsAPUA:9 a=QEXdDO2ut3YA:10
 a=ZXulRonScM0A:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: BJB3sO47sGBctAMaVAruwZwtZ597GqNS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX8xQEFAKAlDvo
 zhjMM1chxe+UlcVwetkcJVdV4J0Xkqm25wJbVlJooVTC7P9xpCwj855Q4fc/fqvpFUKPeCxHNkI
 VraGoZcwcEFSTHi4azSxbtRrUyJd3kxbfYKnDjs/BNiYWi/8Sm2XrIul7TAFBQAmiIvO8+rrvq5
 CDRQVDyWgcjO/RndZXIIQK6op/+XYJgMhioq9I0abRwatujJTJPVh7lkXDGmHcy/Ew2Lz5BQWH+
 Y5TlTT7qIpnINxhz5Glm1qmgWGCppgRy8BaKnoXT5h7/bCb+T5AXFewGi2fsd1EyXVZgvgyR0Up
 cICnIsfdRqaD1iaBWb1fMWD9YnlKXtaRez1pOm/Q1yYhHSM+WPBym4Q8kj4QGaL/lZ3oO4hZFib
 LAsbPq4YfQ1sqAQK8uKNmONsFUOl4bsHiUpBvjZuPpmxtOAjgzPwB5izW2l2LG9jt+z/v/GGtRJ
 WaPJHLbwQRYzwqg7sPQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfXzqPgVwkbeLFc
 QGzp6P2+vk6vasdmNOIYmOBp6T9MaS2O5/yh5y/GdZa/ce3d1X9F8fkL8XxMfwTCyFJXSe5JgU5
 dPbMt7ZDxJNULcBylNeRLlVHLi6VZPo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140043

On 12/11/26 3:16 PM, Loic Poulain wrote:
> __device_release_driver() drops the runtime PM reference it holds for the
> device before calling into the driver's remove() callback, so by the time
> cci_remove() runs the controller may already be runtime suspended with
> the CCI clocks gated. cci_halt() then does an unclocked write to
> CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.
> 
> Resume the device for the teardown and drop the reference once it is
> done, skipping the halt altogether if the device cannot be resumed.
> 
> Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

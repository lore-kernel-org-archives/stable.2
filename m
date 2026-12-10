Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880221;
	b=2l4NDYqaxND+EkSCLjSMrAUwPz3C8j9tkCW3YPoVM5T6VskYVqi5CYTj2u+re90k7MBQ
	 7MlLJa0qehDT/oEnqHWd7tRShb6nfApxrDIbY437z3E+23JetICbhecz0gefJM9oWrlXz
	 xDyu3gJYRjlqwenS7NLo1CznyJANkrDLAJ2em3r98vOc9S2vbrbSc5mfkf+R8IQbOMP7k
	 1i1saBF8Lo6d+wW0QkPFuoTmcGI2FrNaiLSBgePtkCXGw9VLNyNHNueK8hDWVhr5tlmND
	 wsydFA8rsxSyFseb8QDLy7tSI2dIF6HDqQ77bVz1HXWuwa7VAgJbTVRMmx/8tovmGrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880221;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5usqzePyLo7UIwHXH5iy8twwBKom53QMJ38ENaX26nw=;
	b=IWS65XbMolWd4q2NG3Jhn00YW3lOOT0Cj9tVkhysjJQmvJVkxWJRymVzAl1pW44rny0Q
	 X/mMSUYZqD2OuhHeLQUoBOoyD4g6a2kR156RM1Fd1dh922rtK01qsL2OxKwf8CBT2u5cL
	 6fX56vRI518KV7ls2eL7Icg8LNaLHh03iFqZmfBeyKNYQ1keFT8KVL5ObOQelRM4yQTv4
	 4dFE4U96f/kROIQBcdQ0jGrzpZI6PAaU+P97OiUblCFyTPGRq5Jz7HemQ4C9yl18G1dVR
	 Tt/OpDw/BaQAb9R4eVBSpbElTyPrAri0q+jgldet1wLypfwCsZhElAO5Z2dG5tdwDfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CBXsR2OT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QtL8jN01;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADBD606A32E
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CADBD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CBXsR2OT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QtL8jN01
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9MNPRD1062889
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:23:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5usqzePyLo7UIwHXH5iy8twwBKom53QMJ38ENaX26nw=; b=CBXsR2OTUfe60eNF
	muIG6woK9OGOmet2aunkEPwaaF7/xojEHQGmh7gKU4D5mt+vg/MPjCF2a+nO9Qs+
	lz8uckiKdQOUtyHTmc1Kc3PkXShIvij58K9ZK/jFxk5r1N59lDcE2vzbsux4i8ly
	4fbooKU2HI0e6ZbK5fB/CZJ0LFdfyh7Bav8DUXjcG/C/tnnLsf/dtABcsFATSY1O
	84g2ELcPvsLHm93bDNnAnWYPaWtqgznRysqItKnI3c0L0MSx/e5nkj2CYmWd8Jkj
	LXkslpBFyiEMk7aXWH/JfTv8IG7hmp1ryKSPhdD8JfUjkGnNNHBi7YWuz0dafgE3
	18Jx+w==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqv821-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:23:39 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so395930a91.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 21:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796880218; x=1797485018; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5usqzePyLo7UIwHXH5iy8twwBKom53QMJ38ENaX26nw=;
        b=QtL8jN01XRiX0KmydqAh1IuCt3XLNVeNgc2miOdf/Mf9tijRzw+J0QncKDZyejciWB
         zpRUdDPXqP9LJjAF2afu8mxS37+xJe7PgOGA3E3dcUo86P4rzszcaG7OSzb0S7ZVGGCV
         1eXS97jaGnqVJU6k/Lv98kn/LLf0UXFF1fC/C8cwjwLZJMYVsjybJ29fuBBep5bqZ/LY
         hUno+WT1vNFEHMDwxMPA6oDPUPDl8IENHqIZV9gXmfiW91H4z3b0Cuh6k6fAicvSdU08
         h1yUPBBo24NX6kK7O843cgOGzc7+9Ex2C3LGcFvF5b150akgCp3tBMvRD/XTxXMa12j4
         a8sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880218; x=1797485018;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5usqzePyLo7UIwHXH5iy8twwBKom53QMJ38ENaX26nw=;
        b=vQGx7La3Fr3ODF3AYXoR1TCq25fJhNsCv/gClZMcCNX9TCxcn2jzmX7m6xofFYeMcz
         MVM/W1y7kSce2EFvUUYZDN+s5XpuF9BusjUZnV9uyCq8c1rT8z9mbYf8UoBH3f7GXEDJ
         +cwqjVky70y56le2CvzCHYRrwbdQT3VFXPzgJNXmq4WipfiC+TlCNpv0M/4dfRpcmri9
         tF5ijiqAATXt+R56LLZdqxRj36I6nZJ9tpbU8SQt6QJjg9cOBqjHQGM6RKNBDwkn6ZcW
         Oy2A1yQ4hgW6+OkSpW64M9By3m8+9chPes3nBv1Nk62EVkZYJZChXYKUrmHX8boBFdO4
         GApg==
X-Forwarded-Encrypted: i=1; AL+hErGfU9mbVbqSyU3lzp2VzuAljw2eqOPYdMBjWIaAHdCSAQ55iaSUDZrl0s5Hy5jiVOUV8JxFg0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+hzotmIpCNyy0ow8QYpv5huLZEoGVTaVX4FUQ8K2AfhuY60G4
	05wCHbfIZRG39//3wP0NZJKyQVSdX94/ENT2ePF/OL8Cquyh3w8Lrbo/lIxdpKLq7X0Tctp7Y84
	Z96QYrUNyCzuTe4RlVTm1Zla/PXUAcoRpEljryDIif0RLTf4+IIMlfpHbrn0=
X-Gm-Gg: AZFdTZcWFPCGwbOjviljdU/LoHx9KgtZeH+/P9RA78eMGSyd/wxRpc52pUrghOsdBhr
	AH/y0mlvQc4HXlbDGnGHXfs/cKO/ZhApynLaF1un6nD2gWDbGYjcS8NcJYZKpLd6WIPTG6kraAS
	2Vs+jP0ilXl9HGOrUhETjUNtePrgYyjFX8f6iSFvBEpq2VVvFovkPE+yBx5XeXu0VFFAhBkizhq
	lEQSvjO+fWebTbEdRCcEym6KdDt94TgKkjbaDbFavYmQcKOO0bhgNAIZyzlTaQy42wkXBUZ/rpI
	Yd/kFmv++SBj7QN3bv5x2ARNDaHuqnKW6z9D8YOpAwYFuCtGhTeEiV0Zg/2wP0XO5qsFCPL9w6U
	F1IMg7CwJELzx2hj2xhRwOa3wWrgfC5mNhs24KHqXjvozS0nHQ/lkjTnbZtzX7lnNq3/YqJ/meP
	8dUI3TYuvWGqn33Q==
X-Received: by 2002:a17:90a:38e2:b0:3b8:90a5:9005 with SMTP id 98e67ed59e1d1-3b890a5bdfemr1909389a91.15.1796880218291;
        Wed, 09 Dec 2026 21:23:38 -0800 (PST)
X-Received: by 2002:a17:90a:38e2:b0:3b8:90a5:9005 with SMTP id 98e67ed59e1d1-3b890a5bdfemr1909378a91.15.1796880217787;
        Wed, 09 Dec 2026 21:23:37 -0800 (PST)
Received: from [192.168.1.15] ([203.212.209.163])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f803978sm1054562a91.2.2026.12.09.21.23.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:23:37 -0800 (PST)
Message-ID: <f4da159c-ea4d-40f3-a35e-fa6afb1725fa@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:53:33 +0530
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
Subject: Re: [PATCH] remoteproc: qcom: pas: Release DTB firmware after load
To: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261022-b4-qcom_pas_dtb_fw_release-v1-1-d92d84a05544@oss.qualcomm.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <20261022-b4-qcom_pas_dtb_fw_release-v1-1-d92d84a05544@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b1a375b cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=VoKiTeCIJavVAOBWSpAthg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OpgpJtwNEdfdaaOfhYsA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX7NtvgTkbwLWR
 o1udJ4XWhHRjUPWDna93Ym0fj5AOtRaS2tUvywE1RIWeNk7L5NpiQoCxkj8+atASModjpfLcd0V
 TziApKpqGEcDO/WJoxqh8V77dXZor0w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX2GK8LRJbU5wP
 iRv2GQyXFmnZ0xtYultIgaaUM3k0LQ69wXzB8cIFhB0gtWlEg+rqU8ZvYpzgVcp3f+CkEYeTeAi
 riyVoExa8qsZtGuJSkmKR6k5168ksFceg3I/SlSH00fDZb68B6oZX4VtP0jlRM30clO+szjrM1b
 T2rp/weoRwwpmsLup/PoP+jXY87YryaaSz1K3sCwib9OnnCt1B2pdBag8wfIOi3ctqkv28es63g
 zDdUuXOMUxjezoHvSLxmWfq5+4xQq5O9vaiuF9BS6OmK5g/dyh6BR8i4d+75ZGQTsOnQwsdU7cm
 lbBMO83qsu01GWDAnJfClViQxCjmqNIhY1SFlfHChJ9r+HgS9cBehhgYxM4cql1K4SG/uK1fF+/
 QLYTZVs/gd1FB2rbMkE3lH+BTel7TMeBZVAxHXMGx5EKYKmvUUU3Z7d1SQUpupQKENmpuQX7E+4
 m22QGP9V8JyFS1dra1A==
X-Proofpoint-ORIG-GUID: ygL6VPeV_WdrjsR7utgBxqoz4cu0rhML
X-Proofpoint-GUID: ygL6VPeV_WdrjsR7utgBxqoz4cu0rhML
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100021

On 10/22/2026 8:24 PM, Anup Vishwakarma wrote:
> qcom_pas_load() releases the DTB firmware only when
> qcom_mdt_pas_load() fails. On success the firmware is never released,
> so the DTB image stays allocated, and each later load leaks another
> struct firmware and an extra reference to the shared firmware buffer.
> 
> The firmware is not needed once qcom_mdt_pas_load() returns, since the
> metadata and segments have already been copied. Release it right after
> the call, on both paths, and clear the pointer.
> 
> Fixes: 29814986b82e ("remoteproc: qcom_q6v5_pas: add support for dtb co-firmware loading")
> Cc: stable@vger.kernel.org
> Signed-off-by: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
> ---

Reviewed-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>

Thanks,
Gopikrishna


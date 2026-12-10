Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914766;
	b=c6/I3VXOIhY+6sLo7KgmqG8TrNy2ttQKW/1hnDC65YBdPLCPzOB9ig1pQ2y6JQVUcAE8
	 aKoU21pAQ9L/PX/rrOFFOAPYGgAZopzW4B0V4KDD46jWkoLU6pF6fdhr6I7U+al8fzshT
	 bD6sKw9gxhZNtN6v/ueQt5zkXySHUFM2qbZIIr6TGOCSQ8lZTAbEVAf5F29mgKhWZTxLC
	 69uvyWANybwrg01ptczJ8N3pJy+znPFmgHjwgngPc/lVG+siuSRqXPu2/5nkYfRRaIh/R
	 b+I/xm2IBnnu3wRoNZGq0y8wIdqvFMDQNPuJ9ACRBWc/9XYRsBLSGTcWlbGN+ze41uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x76vzi4eahUVyo8i4I03ew7jHUjid5yB86v5qhE3s2o=;
	b=I7/TMWeh8JDmg6PR6XpiymI7jt5RTypVDzYxddM5OP7Ad1GOVeBtWP2Co61Vl3Iz/hzn
	 Xw8HlLcyiTeVP2jgeDqKMMLLcrVyUn48APGuhgfgeiZ3/NHbqBdTbyQKLbYcpyjWKB23R
	 G8irq4cHCsun2lm7aDnrEsq/ZyQrE0Ujxlked5QFoWxVeWLVD/MIgTYQBu8O4NoW8pBoc
	 fdNxdttK/KsfGUGIohzOiOB8UyEo094n0lPtei7l1Fjp8JVRObSsap6jr2isReuqdj0kt
	 VXTrZb1N8s7P8vdCVtOmV76POdmo+7cAU9NldDUuPvc/ze1g5i0jrtLs0IRgzRIwq/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=axzMkyqE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gcr4x7ne;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC01606A33B
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 14:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCC01606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=axzMkyqE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gcr4x7ne
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD0s7l3177869
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 14:59:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x76vzi4eahUVyo8i4I03ew7jHUjid5yB86v5qhE3s2o=; b=axzMkyqE51yiioy1
	gEW26rjOcDylNLmgmC1NRbXNxC40b9EiyehhUBH1GeFD42RxIA1Q0IluMNAL7PFH
	ulP4aQOX4A2e494HaUzsBiqkCPIi+8FQN+bzgwJJNgrVm+COYkPdV+6RFFEhaFY9
	g6fKnXJj7wE0EmRK9FYLxZ13W0VVmwAXQBac36aLsPAy3FXSQoRGE7yv7kGdi9Kf
	aKP5xXDSSS62tDqvPRJaIX4X1k/Nl7VanSTmhVpxToLS+wn161cO0Viq089+4Lct
	B79I8ZfuzLMdn9AwR/jv25lio+HYZlz0p/ktrZebx1aK9ZJOrTB9iRxL51Tny9eS
	SL9wZw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8hpw3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 14:59:24 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so3637544eec.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 06:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796914764; x=1797519564; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x76vzi4eahUVyo8i4I03ew7jHUjid5yB86v5qhE3s2o=;
        b=gcr4x7neB9D26c6X4JI9u+JVqL3IFw0AWiVrC86Fs6+VJ5DRmnVsKle6RvW9jQV7RY
         /6Xk6Sh6SloLESsmwd6mPxChqxs3lJj9PVZRjUdg4Q+/tZ+xtLqg6AQ+7mcrxncUKu2h
         C25dqCkFkWM/L5qyWPv+9dRL+ntaaKdl/pPNDwFJvcvJLNeeVsbEiSMsL6WYlG6pk8ms
         Ege16MhLz8NZK7RZaglrsdagJR2O9cE52H8qtbV1JH2TMTGYzocIwKvUPVqrZtvbL4mS
         piI0vw51pByiN36WfVTZTfqDwVsdO3lGe6zw2O7Gaqv6aDkqxKUgnegpQhxLcGb2gVHR
         go4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914764; x=1797519564;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x76vzi4eahUVyo8i4I03ew7jHUjid5yB86v5qhE3s2o=;
        b=YljtX/wWpMI9Ebjv7IezFjm4ll7p0cbQrP3whW+4er2OZbbRhN9aFKigqjRfjaNeRg
         IlEBvQwp7jUcBSkbbbdBXVdF7/V9K5EpYrINxbIdH1atz+IhlClNOH+1kD39ZmtKvW+d
         0feSwci6pB1pN33sJroDwb8F+AOZ51WyRD6pYxTAKK3N8cvIsnV5po21bR8a/BpB1iz2
         88L3+DeJsO5d0JNXeiqmTQVjcM1RrDfPt2SfocJ26SkbbTJyUfCBGiwQzlbjREiJqJEB
         By4KQTJkk2G7Exg0m/nx3vxDWhQqc72nU8rBKe1/Hz9jMHvHyu2DznjCxTCCUKQLscLW
         e9OA==
X-Forwarded-Encrypted: i=1; AL+hErFJUg8KmTwSKZZTTyPWTE0psIHNrAzYuu7XKVjKZTuoIqjDPdot2Bdv3RqEtg3QHIfRtbQC2H8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGo7nFCDJ63l9AXdaLjNEYvot1cBPZZLcf0odEWEmEx4ulZBVl1
	14eZRcS8grb2z7X7780Tz2qxRaQcwdcRWNgNQGJR5/zkP3ab300kpedtkkrxEUW6RnxkRLi8/mZ
	57QP2eBI4qyJi/KGFD8VJZUXOkUCI0GJYVQFZPEJhsIp67KJ4JrQi1Y4NTWQ=
X-Gm-Gg: AZFdTZeVbzsQpo+A8j/XGjQxWU5phiZTD5wnCmy6VRqf4VjpRCHxPrZjwVcwF4km+HG
	X/IIKpPkZZPSc6IAS84KerCXxFX6OaFmcbm6zaVoJc9gAohkkJzxC2LVTFOYaKji+3SkC9wrJGF
	WpxzWVc8H09+/nJgnZ2NrvNr3nZPXqmbdDbUZo2OOe4rSotF68WWSQ/Qm7czP2l+y54h7J5DoUo
	mRGZfnOHLfktfBqUQQAZnvsNV6LJIlHvmXUIiRunbKSrumrgCM68bYAHMcRm+Axc6WXuGf8rQI/
	ZddsfKlcpTX2R8wnHWfQl43Bmp/eqOcpTR+hRVP10TJalnrQN750RsPt8tz7kHXmcTMUrPLFCWt
	jAXcRiPr1jBai4vjVXnMRi5TlhIOwjK1lHkwit5s7Q7IFE325nRpWdeuyLYJ4MGwPld37/bv0yn
	dFIp8uGsyr5xbuR2tKWliCDUQ8rSXo
X-Received: by 2002:a05:7301:690f:b0:385:8aea:11bf with SMTP id 5a478bee46e88-389bc3c6f43mr6039686eec.41.1796914764176;
        Thu, 10 Dec 2026 06:59:24 -0800 (PST)
X-Received: by 2002:a05:7301:690f:b0:385:8aea:11bf with SMTP id 5a478bee46e88-389bc3c6f43mr6039657eec.41.1796914763491;
        Thu, 10 Dec 2026 06:59:23 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm21821463eec.17.2026.12.10.06.59.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:59:23 -0800 (PST)
Message-ID: <4b4d26d8-aba2-4b52-9689-23f78c8eef3c@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 06:59:21 -0800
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
Subject: Re: [PATCH 6.12 321/592] wifi: ath10k: Stop unanswered temperature
 reads
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, Filippo Falezza <effeffe99@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sasha Levin <sashal@kernel.org>
References: <20261210134032.263532301@linuxfoundation.org>
 <20261210134040.558042610@linuxfoundation.org>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261210134040.558042610@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1abe4d cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=GNVoQQIUiimSRrlMce4A:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: uuKA8jDhTX3EDMeU493ROweocgdFM-DU
X-Proofpoint-ORIG-GUID: uuKA8jDhTX3EDMeU493ROweocgdFM-DU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX/IsucVGMEOnJ
 kyNzeI2oN0ug+soohjWZx99L34OVwsQCBWhmm9o2mCbtG7+1ZHhXLmw4YSVvgvIzy0Zsa+pG+Zs
 6Xpc9m40d+0ajwMZmnk+/PU9Ceh+9cBdXSo+J6kxd7nRVkaIOSAZdVChW2xGKNlw+SWG8HE9Tg3
 Uh1EorZA/uZZ+Ct0rTg0jZf4XaK29+WGo5A2B4V9+H+9xF+VYyAsVQXJfEojtNF+Zhg9KI96mq9
 P4ycK7rNohkQ9xTPPysg74U2V2cBzukt04wpbc1KXk8cyeZ5R/rEVOPlEGDtPg74h8BJLfKXj5j
 t2UG3r0UNq3teH5mppMpPUGD3tGawy70E1fhretztR/M9WmkCipwldSfW/UPvGCLwHMlLaa71Ad
 kEqAEimRKTl0OTFFPQWEr/XYhzme6KVezB9Xha4skniGMTPUOmI5c9tZwn4WYrbBVdjVzydKwHX
 8ntcZPTxs3mcoF2rktA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX4GzQHTXCkzWV
 GR6uFpIjTYfaMcV1CHe55joe8EVUwAXQ3pBW3qdr8fSb71kUw9tKv1M83549Kl7mptnQJ2VAH66
 uh6EBwSfF3wytH5Lz5DfKxR8t8x5nMA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100059

On 12/10/2026 5:36 AM, Greg Kroah-Hartman wrote:
> 6.12-stable review patch.  If anyone has any objections, please let me know.

This was reverted by commit b1ed5a45b994a6473ca1cf34f35a1bf87f1d8e2a upstream.


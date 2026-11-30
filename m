Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029301;
	b=PXD7bdnOPrutUrK9gQsF6l7U6kIXHZOTK98cN+bNDi4FWIrEYKv8lrrWwEkHNpRf6rbi
	 B+MCjkpuVkSwcBhq+BzpVUHnPPi0UvyhONJLkra2uGQTNGRrhJz/kLHOpawitQJzjerda
	 stJ881fTIjIoAyCMNocuGO99nrCIkHZ5DkVqW4hZrLT4iFC6+LLgg03IJjsTURWHKtfzx
	 6ZzL0lEQzIXHAwTubfbu067M5vLNAmSlEHT4QcdRsnLZgeW//Lo/RDJoE7HilO3UH/zp7
	 W7qLCYcaJrv+6L9kiKXlHSDan5lJNgLutRLA67wRFDBjNFiO0up8sXAAwQfjMZXDObg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029301;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UkRFkY2MQl86fHAZ6AG4dC/2bSr9Ux6MTqvgSUPg0cQ=;
	b=4A8btjlKbiAQXHymBs+pGQXm8DNEev+hXeAn9bKUeEVfK79vzTwOQL0LzGcEe/pcVr0X
	 V9Vr235FZXt0cN859gHg41Ef76PtImAYaqKgldlg5W6QmFiyguzSA8q64zTybQOtr/5qg
	 EWQMR1doA9zXeEpLdef2QIdyH3dX7ACJm3H2zm5PQs3tAPi3UjE+tEc7eye8Eotz7XzTj
	 yK7TcA4Th+BQ3IkC4S9P547l0uW1GL4RINZqJSMYNNL4Pilrvz7/UnyjePkKftGTDhEOZ
	 sjGNiFHl7bmpQnVLHhd42DIZcb5P3DmzfJOkM7aAUCPup6HS1spjtV66XUITy9P6AAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=puxJ9W4n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IqDOohlr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FCD606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 09:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5FCD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=puxJ9W4n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IqDOohlr
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GTYQ1808617
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 09:01:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UkRFkY2MQl86fHAZ6AG4dC/2bSr9Ux6MTqvgSUPg0cQ=; b=puxJ9W4n60+RmDp2
	RD97Ti/OZW0vFsizxgoPg4uSOqtH0fWiZJBa6fuT8mHocP0DExx37YLjA9K4BWU/
	u6moH+igRCWNJOhXanhv0S3X6ospNNBbzBqOAnb6vHP5oemsf/W9sMoktLxRHF47
	TV61Q92BLU8rHVGXfPNGOd2wn0cLt8LBzABkNWVhZkKxWDCG0zz/8JKPzjA+rXL9
	8vuyIrhB6VIGGBPiqdxcFKwkmoYzZIemMKXCsatrD3m9zQ2ahfy2A5ACbI426TiO
	DD8lLASyeEaQ32DWu6z2k/i8DXxIqZXrg1Mbmpctzt/Yt82WC3RtMm/KHgXFQsjy
	3N7tEA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u5jbu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 09:01:39 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-77f133855b9so338894137.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 01:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029299; x=1796634099; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UkRFkY2MQl86fHAZ6AG4dC/2bSr9Ux6MTqvgSUPg0cQ=;
        b=IqDOohlry1OFDf/ZqfdpPpShSQMzFaHiOzgyoe4pUR1aZAzRWna5jqzhfhrGbizN3R
         Sj+ySeDaaWVDkxsjljbymSA2Gb2ZaBqm/rR6ORX9aW/v9wT/C0NLmS5/jrIWQNmIRoW/
         /eEM53W0dlh5NR2/tp2npMM57RC351LK5lkfUT9txB8wCVc+SET/EHh/rzC6KapnqvVI
         CnGQdFM+F7Q0vCwh12+ZBXSDoZEG72gD2aJMwkYl1hFGNXlUgq3ZaABwK0rejEe7L3s+
         9KVSmPrfWikeQerXHdJlmsmjT2gAKuhbGH46FcAQEBx0dHHI71fHryrMWado1h98COAA
         MQsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029299; x=1796634099;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UkRFkY2MQl86fHAZ6AG4dC/2bSr9Ux6MTqvgSUPg0cQ=;
        b=DqRoKrgKmM7mRiEQqHQt1HZwVIosdlhw6b0n4M9o1e1sC4Ti49oNTJZ/wjebkMvYn3
         oznOsTXy46x0NHH7Ntl2F1WcjTcnffk1WduqYdV+6bpOOXhJrc10Pzd6pUj1Ih5CgUOF
         bKtj6N8YHsUdjoFG+orVv5LfNwrdOBQUfu94/Ek75w4WQPL8hZ+etNp47SDmPsOT32jg
         OGHHPXqeID9v74pRInXwv2MyhhdbPjHv/qpQSDHfmqDWMzCgXdnencBCsHiCaf+RRz+p
         fwfnFYXaKDl9Z8WkL0jnP4RWy+aGZ5xKqVPEcUcuBEprnvWafAzYO8AmINQeFQdUgaZ0
         iXPg==
X-Forwarded-Encrypted: i=1; AL+hErE6LtIDFWbqxN8bCWGfuUFBO2/szH97t6G5v9fKrlwsHaWQa9ymyzDtK3Arn40eyVQgnQVIvVM=@vger.kernel.org
X-Gm-Message-State: APuU4Z84Dwz+GMpnaBuR0RWMZeh7+gffm8x2mFPnahYXN3Shv7E+u/W4
	fH/xWG90Sf1ia44Mq31Udy1igcOoivd0FqpVZZ4kpm/sg3+zs0dysxlzsUeKz7WqgHgZxgzQvxV
	ZWXC5pPJffU6FeIIFsm0cRHoqIjN+flergYbyItEB9DDlSn1Kkw6QMvhSh/4=
X-Gm-Gg: AZFdTZeOUTBvuBP0k2oFBgsIRrgO+rQYGVYa3y+x/kWEeUhU6Z/XcYl6ZtbM/nBOO39
	XKCDfqxb50z+Te6CRtkGq9Yd88CLXEe4KaXDwXw57Y+JlQN0VZoZIJLK3YdB5IBu+ovKEvGUD3y
	/p4R/vfU5D8p+Y33PaYtOafDN7Gkkj/Ks/9qislglXEbZ5qRqg8GXT1zEynUZiGwbctT6F6AJ3u
	ouLtXWRmfLVicffd+TTh6FuzQeD9tBmF5WJgha41r72yyBnPVqtDVDFy0+GdwcyjPDySnk1ZesQ
	ba15nD3FT+Kw4KVG8v6+KTsl7hY+QUW/QWnMN2lu9HbOjWYxyKRKI18Nt1k9w3e7eO6W6pXVI0n
	98OTabJ4APi1Lz5jj8Z6KKbNUa0DfG6VNrQvqilDlHmPVdS058vgFv4i4jlulTUI4V8kXlWQ=
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr21966129e0c.5.1796029298814;
        Mon, 30 Nov 2026 01:01:38 -0800 (PST)
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr21966081e0c.5.1796029298366;
        Mon, 30 Nov 2026 01:01:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1120806866b.62.2026.11.30.01.01.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:01:37 -0800 (PST)
Message-ID: <60784dc0-fbd5-4f76-8b6d-d80fe5bd1a9f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:01:34 +0100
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
Subject: Re: [PATCH v3 0/3] msm8974/wcn36xx: recover Wi-Fi after a WCNSS crash
To: arapaille@atlr-engineering.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Luca Weiss
 <luca@lucaweiss.eu>,
        Eugene Krasnikov <k.eugene.e@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, wcn36xx@lists.infradead.org,
        linux-wireless@vger.kernel.org, stable@vger.kernel.org,
        Luca Weiss <luca.weiss@fairphone.com>
References: <20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX8JSFO6R7y5qJ
 EO/ResRjuPVP1gteaLUhIGVQ5M+uWWKZNehk62r61DeKJWcRF0XaNw4+F8M6+QUeTZMpByzH8al
 A9kvMpSJWh65UJrYUVQWhpGLFGAwIkGHv1/mnN4F+fxVDfaHyyojrgllgA4UWf/LJgwoR4GB87r
 7RirkLG6DBsTffpzFfUuPr6Tvtsi6jAgeO1wMhANWNS4dIxHRsNVL7h+AaO2ujZ68Kr9S9Qexp9
 JB+5uzycsD4UPD/qDblTjzGcR22hdPMVnTUbhSZJiGScJEo++ORkpVW0BsnVii9irKaNHOTzUp/
 HV3KvNFnKrBKJXM7HtkPzroLwJHH52nyaYCxRRnArJIBhoZKvcWZ3BxH35F4mTGMf/hVG4F1r5e
 2tc6JtngxpB7jKoT4/lrlPd4Df5VeLQJ7pvqlNBpic/bvxrs3v7G+VTdKObtpWpzwBp6Bd+foZo
 AQ6Q4tW8OyRrxFUNcPw==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0d3b73 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=ijiOvS2nfZC2uq_SahAA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX7kWCbaYQkXSU
 ouQH9i69Ut2ZY2Lpsd85NWI8b/S/OT5ypswH9Seq/bBbrotW27zAhP7tWEWPBqhxr/UhoT45648
 9Cq4WXizTPcubfKfgELkVQ9FlkDqe/M=
X-Proofpoint-GUID: V1WJrwfqPPrlw5ZUgC8hpAquVPmUYzRM
X-Proofpoint-ORIG-GUID: V1WJrwfqPPrlw5ZUgC8hpAquVPmUYzRM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035

On 11/30/26 7:22 AM, Alexandre Rapaille via B4 Relay wrote:
> On msm8974 the wcn36xx re-probe after a WCNSS crash fails on an IRQ type
> mismatch (DT edge, driver level), so wlan0 stays gone until reboot; seen
> on deployed Fairphone 2 gateways.
> 
> Tested on a Fairphone 2 (6.12.113 plus this series): 10/10 forced WCNSS

6.12 is 2 years old by now, the driver might not have changed
much, but the kernel around it has. Please test against
linux-next/master

Konrad

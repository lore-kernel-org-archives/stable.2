Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051277;
	b=ko2F8yUEtEeIw7fFiZcJ3xtANypkHWOA9ysGq4HHnh1S6Fxn80IXyXwoY3zJDvrk7xoO
	 EujRRrneVfJ+UsM3jG/vJ4XPQ2s79Aoz+4eEQjZrMdXD4giUvP4f1hH7uNBTVeMq5coMe
	 ePBS8lUv/BpNM5u1Odj4PE/lOkYHOA9FZFeq6z2Pimqvgu1jyQgIM87/UYxoh3vP7L9cC
	 /uCx8dITuCX2oVri8DTjEpHjzx1rAQjLzEOV3nWrI6leeDrHN71tkdthyr4/IompDDLtD
	 D1yfWGzECN92kfU19q7WcXYu8Rp/yNN0rpvdKLhxbq2/4Q8brAO6sEc8/mCjkBLwj7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051277;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=neTo0zoHvEC8pZ/+v1uubj54x+PoGwoiUndupkpz+T4=;
	b=10E4ELYr3AH5m+XekikbxWThOpUH1tmTXHf3LH3a98Tbgwr2rFMwiFKw/Iley4Wo1bV2
	 pjj1NV6N5l/d2re+DdMZpL/PR4gWQlfeoHZLzjZYo8wo8l4IwbNLkcYkncdcKUYhbk28D
	 b4vrkBVMWN+FXFlJYTCeeECFyhscHaGM8J5sZxDvp6wYeDvonI31t5khSWBaXrHc4Agkt
	 8aUSf/hjf8hBiH0dhd4cg3oKzV9gVYbhqO4IT6dERhAAC7t6zyITm7G539pG9WIW11Bry
	 e1uYEaKrrBQNx17Tmzhpa4zvBdnyAmTJ5siLqhL2Dt8Mk9VaVlkU9S9sym763KgLbww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="LU/YcA/q";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L+DRleaq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1627606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1627606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LU/YcA/q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L+DRleaq
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD9atG220630
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:07:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	neTo0zoHvEC8pZ/+v1uubj54x+PoGwoiUndupkpz+T4=; b=LU/YcA/qJVnQS2IN
	oOBLMqz9SxUKsLnOAP8wQ0wvdyWCKlSw9w835IY6tEsP+FEB64G+lSyACum0wo4l
	NeOv1GxFwx3gBQPHKNrAyzUGr6cTY+2W8g3SkGBdJkr4lrf2tx4sRhY8bAxqNg+f
	g9GfrxIgzMmfUEz2jEKZpwdaADFW0p3Y0tnMXls8eDd1KafufvPCKLiqmkHkPf+T
	bcUNZRb0n2fGsM+bM2ONP4pNXRgTLG5CIRyTKNCNHpR4OvNGuA49dm5KmKEYzT11
	GVsi/T2sF5chHYYicRGc9d5N5EY6MPLNl87pUW4LWUSOurixTkqVcg0d3MjND1J7
	5tsNcw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyke6r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:07:55 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-384c78aa0dbso13086524eec.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 07:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796051275; x=1796656075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=neTo0zoHvEC8pZ/+v1uubj54x+PoGwoiUndupkpz+T4=;
        b=L+DRleaqO7ctehGaGk8zs0hJSYaaX9LFLc2HYZp45foptIwXC3m0bScqXaG9HP2/7i
         Gu+utb/IEGI4FU5riZU8PMlNTC+qa+Qf6kUinz+WeAGo02WQLv6N53p6uLf3El8Fjy1Z
         z6Rdzcap9W0N3pe2yeAh8Dql2gxcCqpclQbAs6IjvFdojIMU6l6lMaxgN6pU+cImmlQM
         aLggVKR9PN7+Sz78vfz9exsRjdrUGqLjdFf/4jK8zYiQZuoEYH1OU0Bv0b4J4qg0xayT
         /uMUy3trTFcTry6/r1vggY1IJZeDkDwAK8YDYp8p/yhWW9/pFVJNFCQcWqrc85kFKt30
         WPAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051275; x=1796656075;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=neTo0zoHvEC8pZ/+v1uubj54x+PoGwoiUndupkpz+T4=;
        b=BFUv96WQ7FyvjeZ3pTR1X1sPFUd6tw08Jw1bhrw9SLE53phMTpsRvo/VzY6BimXdM3
         opRjYhcYwZDjJEep8xXtgLiHuVf+RD1xs0OZhtfCCUW7kDq/GgfRLlwjIsFwpaVtCYKt
         f+EQUT0WCj4rp7TBez9sPaIvwKgqlwWa6q93cvy+Iq8yaR5HTgMTwfTrOn3evaXgkwh0
         OEW+mtfhHuXnsjFklCsXyuuxjZ9l0ctRAwJ1tzf4FcDdMRWJyNN8k/N9JYLC4+B8LO9r
         +AFrVRq1UyK3JAyEJ3LvQ+1bKWE/gdRTRzz5LAjq6GLjXYafY5OmnLpFMMsXg84E2P3s
         HqWg==
X-Forwarded-Encrypted: i=1; AL+hErGHKYWRjOS4kL8JAN0EsKiAjA3st0vq43xrsYbQrHBoWdUwldagzytLVNUEghVTwrTvZj9gA2g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9i7VWQftwTgn4to5miPQtEVeSe96SlkZQrPTSt6qw27gTTcZSc
	HCxjcFHDi3iJ/2F2TEK1jAJb2mC5/fW8zLYypMKMcZwFZS416cEL8qnxlgf0nP7Kx4+rIBdySwL
	AAq5kBlHLJ5mopHRpHqdvYQ7F7hKaCch2z4IA3oIOuVb45Obq9MTSzKJRjDo=
X-Gm-Gg: AZFdTZdYFSyJLjSzVRBpZlB5eodnqVvGZ3HP11MbByfm++5VcklO5cZZdmQ97NNKmwL
	7I2htpXGeAPGFJto5C4H8PaGCMoijQJS/5oPjzb6fXu9AVRY2rgAbYkb4eP4S1njkQ5SQwNBXvF
	sCNt7dy6YHBMAvI+0CiqAa10H61oeaHfYu7wcXY5Wo9b+kt7FoHtzH8bml/BwMk9iiA77dcEw4j
	5kPrIfwW8qM1vkIzFpRCiYY/z10rmKv7LmnzgBK/fpgs5I3OgKslXDu1UPh20ajVud4e0hPM34H
	eQOoToVwXVyynI30KEvaRwSWvQF3L/4hDlUPBz/vktDyCwgymRQq5/Tmm1znl0iELKYCiQQe5ot
	fv4fNd4IySaDenSAAzApDVRtYRXHIfiRnsX1MX/o+pNngd4xRBjT3NibEpJXrgbTrG+E6mqSLw5
	pXnj64piRnxRhl10h09g25eD4rH+KHQT2ePw==
X-Received: by 2002:a05:7301:4309:b0:385:fa10:ee3d with SMTP id 5a478bee46e88-385fa10eefemr31300343eec.19.1796051274507;
        Mon, 30 Nov 2026 07:07:54 -0800 (PST)
X-Received: by 2002:a05:7301:4309:b0:385:fa10:ee3d with SMTP id 5a478bee46e88-385fa10eefemr31300320eec.19.1796051273879;
        Mon, 30 Nov 2026 07:07:53 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm67697733eec.18.2026.11.30.07.07.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:07:53 -0800 (PST)
Message-ID: <289448bb-4a63-46b1-8746-3908a4b31bcd@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 07:07:51 -0800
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
Subject: Re: [PATCH 6.18 082/990] wifi: ath10k: Stop unanswered temperature
 reads
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, Filippo Falezza <effeffe99@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sasha Levin <sashal@kernel.org>
References: <20261125143822.072087159@linuxfoundation.org>
 <20261125143824.011476534@linuxfoundation.org>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261125143824.011476534@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX8s3m+Ozzuavm
 r2cTfUyCeSWZdnwA7KOEhQXFy9UyRuYJ4Kd4RYouAUEmCwRM9fV2iMq5gXfvUukYl8tqqugJ+/2
 +BL0Zn9Gg5l7NwjAB+vbg6GxSaRby9uFJrX68kPtR8nWuxTGnqZUV4K2JsKFlR3lSVyfSqWvfBs
 pAybsawBvxXBNCsUmCObKh6XukkD6JUNNNE9rJAwwrTdPC3iHXTOF2vbUfCKB6md014LS76rYlY
 Uac2eZIslKH++quMKq00iTLZm2cy/+CdP1qt7ET4MFugYzgamKOyOdp7wLGdbjabn9cbkMf9zWk
 bxKpqMqFl92I5yQd/qQGRj6MoOMJ/7c5cAQZLCpCwiXXnHtrPRANVFr6hrj6ZNPjbcmCfo11pJK
 mcWIovKL/sM63NQ8qgn0fpQuZVmYNLeNNgX+tVuuD08/fC2sCRbpHI49jmez5FKR7g2Mnwp8rwp
 cQwHerFkvNd5L0Gfcsg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX7vNPu5oKagXb
 EAj33L4ugbIIC+dRdt6tNScJKDrAgnsxWSN3CI9ZVD+ShhUgZfeq4gOQU4U40mCWn2UIjAmlTW3
 uIEYS4TQOcDNkPUmFub6EgYgeU7SIAE=
X-Proofpoint-ORIG-GUID: oVP0QEri3zgIQy8Zh2yLUk2H9P-4Xoft
X-Proofpoint-GUID: oVP0QEri3zgIQy8Zh2yLUk2H9P-4Xoft
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d914b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=AFs2okUD_9vnxiqJAYcA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300060

On 11/25/2026 6:24 AM, Greg Kroah-Hartman wrote:
> 6.18-stable review patch.  If anyone has any objections, please let me know.

this was reverted in Linus' tree, please do not backport


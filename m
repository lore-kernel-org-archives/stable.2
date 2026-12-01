Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114324;
	b=XepeCg7lysKjphrjeePPxbrSo2X2Nx5X31O1XZsfcnDVHm3TUKttjLuPVXXRaKlJ8Yp3
	 g9tNOgzqkOC3fUh2vrklwX71EhKBXNKsWR3ZQGUzpi7MFwPiLPQuBwQObcQApRfeifUHW
	 Ff5gdmMFLzg3APX3Dqpn5Wu1d7DnzgbEWN8NXCGosj1lo/dubB2rqUn12e65EtkkvAqAP
	 f4XKTUV0hgbBhQzP621sIfWdX1aST22Z9Mt1UUvD567su38MVRpDdvibLDkxlNno1nTxR
	 u/f9GndAY0PgRdrUqQXsQqbFMjE+PsH53xSVlvi4FY1k7rIo2zvvBFlkftsT4Uvuhdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114324;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=47hMYsNdadB2YI4XITQAuo8WZw1zBKmlryyD/fcWuHM=;
	b=MhMik/EAdZ5x/D+ifPsgVMgDqnDPX5Olgwbyf3qp2diCk7rfL46mKifxDh8inDxj1wkf
	 om5fO3zxTNNhljEKL7xURfMPD3kEsM8vVvNdy2uDfVBmNDbokhjkbNnHPdUfityTsolAL
	 7w+ba0+cZ9BjoxNOX5LFlJJ9KkaWEaQuMC7OBYHUt+WhFB8W4SXdjDzE00aUPyX6igP/l
	 8sR4JkFUKnSq6M/VSGT6LjcCmJFAYkc7cLTMVsR+aRCf/XBYnfu9KpERuE8WrlQxcwhoa
	 r+FG1hPFh2rR1s52iXJ51BZ/PPmgfZ9tw8fhDorYg4++zVFsuoWZW9MYJZPU0kG04oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hGRGC3Ok;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRfwrpJr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58AA606A327
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 08:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B58AA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hGRGC3Ok;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRfwrpJr
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18C5oK1043544
	for <stable@vger.kernel.org>; Tue, 1 Dec 2026 08:38:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	47hMYsNdadB2YI4XITQAuo8WZw1zBKmlryyD/fcWuHM=; b=hGRGC3OkI6jaG5KT
	/jWIXuowvY5OkB4ifLmhODhLOw2S5c7Vpaos/bf+O496+qoMCjfuLclLxy80ajgg
	FshD4nF3WvVP4xXN4IRV2ymQIpSq0sw9nm7nGCXmtjWW4U+qKJzYDGa509hw7/sQ
	4M057Z5QoXf33UujhIr3JySU3SZifDgacWA1fN7SfxSg0UjhoxSRbew4wrJNHRQV
	bk3avdNOH7MH9LGqHzizYHGwuwD7Nk3pDeST8Q29apnkXGBroYR7SKdA0qGmR9HI
	41pRRgZ9f/2CLKZxMF/9nLzsQCRnyXgRaMUfK1y4DPrXv07bDjYn9PGxd2roSQ6u
	YOP/Pg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke31r8f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 01 Dec 2026 08:38:42 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5476f5bd009so37096551cf.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 00:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114322; x=1796719122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=47hMYsNdadB2YI4XITQAuo8WZw1zBKmlryyD/fcWuHM=;
        b=CRfwrpJrQrbPaymtBwUSYcGKAtYifkwwavq4P/61jApUP4tIxuNj0DOqiybsUrC0nB
         KxYwDsyBa1aRouyMBEGbsnAqBV+x0ClRombR/UJvBTKnkd98ONJPaEcac52fbkdewnAn
         AnlL9nW/kq/LODu48kKDgd682Q8xaAMEWFziauQhBqIYjfABYVVaVdHiOG1h6POcfHVm
         uQTNbWwqY7GDSUppTcf33fM/XVwk0ufwwsP+QQ2rCO9PDF17m368qYYzGIM7/unkQFlY
         fvk6MVfeEY5bbGgtVJJ+P9IjEyCHhny1mKw80I0wVTitClA2UTxyQm3h9OPX9xzCWvAG
         yUCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114322; x=1796719122;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47hMYsNdadB2YI4XITQAuo8WZw1zBKmlryyD/fcWuHM=;
        b=MRwFgqU/EaJlJpRSDGPWVQiYbxcCO3opNSkdMRW+0rOIEABx5aKAYPhL5xRTdpITO5
         yFXN2VeyiS9udjPbMJYMSuVkR84m7n05jCbYqaV7CabgXJDwsbM6MLt8Vi8+BaCGaKnP
         2XOiR0il42+vHr+obgbKtMlMfRsw1dJnAY4+EoeKwnAtxDbTR53ZW3YNI+cmCBfZX9CH
         ukHpYPIdodCX+kQ7TnYgOx+ko/I/djk0bEo3/pc2XOQ/lDa7Jsv4MUDrHMxakSNhT7Jj
         3rVaFpY0lZm1jVkW4/k8JUhImYNFifUFURXomrhzIHZGsh+6zLiJhiwv3j0zcbBnuEpv
         a/iQ==
X-Forwarded-Encrypted: i=1; AL+hErG+q5gZUGYo8RCG1zxZVUIExn2NIhNC1M6joAxM5yAfiVUqiWQv/SiDPP2xt2XFI3bvO+mAJsU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GRbQGg29Gs2gsKUbf4kNKu+0CqjBrZwynaI+5ynzoulNSXfKT
	ipauFMUIVCtU9TrHe5X1opJs8Z5T4wY29pqcpZjvbGMT6PGvQqA13rAvrd28xxDp61YKOuc1Xtn
	ybsT0fvtvnCqpYdiyRG5GzclaJhUAGnAIOqNvyRhjnwVoretsMmog9II+z5s=
X-Gm-Gg: AZFdTZdwEhyvbaUsM2ralZCWkj7NGpwS97vTUAnH8+Q0BAghUUitozhiiX6m+9WvhOq
	hQ3MHugjglRGzPbO/byHwXxvG2a9CroK83cNvphXoGx9dD0Ja6PjKF5d7PZAZ2fwW+miDQfSr/j
	DBl64YmA7mfFYD4PQfr+VIXZWVbF7FMTqtn77QAKhTEtX1+ixx5QouU3tcc/cdmI04kGMqnOk7H
	IOxFHH2Zu4csJt0NakRq8LDo7Uzta4HVMnt4JLQedpJzuYSLcSrCcgXVHNTxqLI4ox2jzAOpmkB
	ZumIjweEnPCvrbMe5bmHcivlMmHcSpUkG+czkAGd1T7sEiMm5INzs1y4wI6OTMJ56LpVsYzTC5v
	9ccobZFS5sXq8ar+c5nyalC0x85ZYIwmhydQY/PzZhJM5sh3+Z05CApQbQROko6e+RuidDg==
X-Received: by 2002:a05:6214:4a02:b0:921:38fb:3be7 with SMTP id 6a1803df08f44-92138fb3e07mr820896166d6.2.1796114321984;
        Tue, 01 Dec 2026 00:38:41 -0800 (PST)
X-Received: by 2002:a05:6214:4a02:b0:921:38fb:3be7 with SMTP id 6a1803df08f44-92138fb3e07mr820895746d6.2.1796114321445;
        Tue, 01 Dec 2026 00:38:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1231078366b.35.2026.12.01.00.38.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:38:38 -0800 (PST)
Message-ID: <02068948-17b4-4e1d-9ed5-fb29ac311604@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:38:37 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2: Fix GL3590 USB hub
 port numbers
To: Chen-Yu Tsai <wenst@chromium.org>, Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
        stable@vger.kernel.org
References: <20261130113021.611298-1-wenst@chromium.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130113021.611298-1-wenst@chromium.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: roVsePq8CqmFmYCwOF3alvkQ59Xilipt
X-Proofpoint-GUID: roVsePq8CqmFmYCwOF3alvkQ59Xilipt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfXzzcn9bmxlAhE
 +nlmIRRpOm4YN28t4IzXR4jNldl4VxqSoz8vl2lo+V8CZ45+ghOO+VzJ0TZLZW/h+mTjDwfD1RK
 1c3SA4Odd5pANNAQz2JZeYQNJyuOKC7izyUKkb3qJupxhyH0nWJy1YTQVl33Sj1NnPbr8arNqw2
 PAZVDMOrvAi8JZn9HfrwjqtdPNPRjh3GzXZhARrkyUy+nPEynSgq7lOG4infntNByFxpXVsZ+vO
 zz7a3/c3hs2TjRoAZkh18u60dpZVGGA0b1g1vaS/yOYM36xlv71+2mCnJUU/o8wxWi/fau24f5z
 aR9cwka7dgeTX4ei7VbM2Yzo/QzZA/CI6Ld73PqSNuddtxS4vEIqdCKRIdNi2Aa2Ocd+IQQEnuT
 Gz5Fq+Toyh1T5lDHVdCX9iiSn7liZvq0VgxSwgTtX5ebWIqX7KXx/357o+2o8ZRN7OtI6WNCxdT
 n9XqDtCaxIM2zuxvqsA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX2HH4gC5S8h8N
 CQH73xa2IW0OszRrD1lsy1cSOTaWQO9M5z8FEGZmPXlLhmA5HyZYxkrfaFbpkYgsnVKHrMdnRhN
 u09R+ZRiVnDXPfKkkvHQqWmAw4+2Q6E=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e8792 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=DcLTWjWQx9K5Cgq2sV4A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010034

On 11/30/26 12:30 PM, Chen-Yu Tsai wrote:
> Per the USB device DT binding (usb-device.yaml), the reg property of a
> child node under a USB host controller specifies the host-controller
> port number to which the device is attached. On an xHCI controller,
> ports are numbered 1..MaxPorts across both USB 3.0 and USB 2.0
> protocols.

Thanks!

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299322;
	b=E7D2xYshWUXLFkCxOwYkzOx8ImddTdeIVpChAad/dbYho99ILdi2FAP7xPdYDdjy5V9J
	 +ac0jdSJmXnL+dxqCA+W4wJ3yEj6rQ6oidnGeYpPpyPgN934tx07f2807yYUQUzLi5gBS
	 lIOtD5IM3hC7X4amhA1+rfXkcVP51VM42pIfHi4blekBmuE4MhZ2cNbnHwf9WvpUIrrFi
	 A/PRvAqtHHykFUczLJe/YRPZHDsP4arX1YftDF15eyywGuCNaf/LteQqdXG2s1PMxBNx+
	 GVfICY237XeYTp1a7vV9wcPW5Vj3wG7dibx5he+iOwwzhXR/UN9H3B4IVUiXMx8jmcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299322;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H9f0s/mi3GH07v5rmaQkjA+v1cxpFsb+T0JYbSGMlHA=;
	b=wwiaeewEniutfLvC2c+lR2Jba6hJ0UzICcsE+aG7ghUi5xudN33HPVuXXBPvVHnVTc/j
	 rGUo0z6JAcwb89qwGQLfWdFHYxkThb6aokDr7hxHNtMasqNBGotm1/g+bEtwVkYYF+J1T
	 407yUKNb8kkf8ccIA/12ZR4OP1HVbE0p+L2g0GtlO5NXM0hCPPhwkUV1UdQaVD7d6ifhR
	 Max5XZvyH1VEjkaCsuO55OvPstfLST/ZqfRBCTVhiXx/VSg+ESVDDQhLTokkpd806xEiV
	 PMTXdJzeB5esKjQacg+DHeESMjrl2iJwZA1qbyEb/3nSx45TF01PpyVF834/ehK9irQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QTK03Tjb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QiyvIrcj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD15606A683
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 12:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD15606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QTK03Tjb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QiyvIrcj
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AFxgL3603316
	for <stable@vger.kernel.org>; Thu, 3 Dec 2026 12:02:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H9f0s/mi3GH07v5rmaQkjA+v1cxpFsb+T0JYbSGMlHA=; b=QTK03TjbCZ4kyboP
	A/tJFXzV36EVWCQOZ5avAISduKHVplXsJTzh/pjFPdW3AoAPTBqvgEqLmvGATWHF
	RjnqjBvNok7UUwIUIAY5ZKuAyhCzGh7avuQuPG8cNXpx6H2o+MpHDBFzcelpMSCR
	fzsh+d9i6MRCPZfJ5J/X7qd8kWGYcqU/s8Pa2Tsk+dUOOGQRCCFaRrUDEt7iv0cE
	F5qarmEwd6ujgnflyvQkBNTDwD7W4jIw/iRl9U9lKuZF9Uvt4nECHQeE5GAB60fA
	fS3UKGGHYCsNoqm4tI3TE4MaQR8p9R2aGYx18NeeRPPjdvZiRIfcTSZH+sJ40CWZ
	XYqmAg==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c994eg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 03 Dec 2026 12:02:00 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e12db7450so261611241.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 04:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299320; x=1796904120; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H9f0s/mi3GH07v5rmaQkjA+v1cxpFsb+T0JYbSGMlHA=;
        b=QiyvIrcjFSUUJd2ZyqbUY90H0qMUCwOYw6o1M9g5sS7VH/BR9zSvCOrEPTfzcL9LS2
         tmsRtUNe7QgDH7Ckfg9SHk+KlaOPLEq1ki2hx7ZiIU62PyNbxZWG8M9McJwbRXEYI28j
         oY+6FNYHpB1re5qYbsaN1kk4H6M993wkXavTrbBNJ80/3DYdAM2IdJg0NPdmCeDqiuYk
         OhpimgDhG+CVF5c3kriiWUR5wceM6sEglXYGp4eY8mpenRYAoXMKmGUxUrQIPAcBrKXx
         Hz0Zgi/gHDRA4WhJSC1GidZaEsh+teAMMLod3hq7DzIPxVKf+HBXqi+oC7rqdqTw8+jq
         eyJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299320; x=1796904120;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H9f0s/mi3GH07v5rmaQkjA+v1cxpFsb+T0JYbSGMlHA=;
        b=e7JpgwkbCYcJUlFWpkHaTKq7QMKLGhqV30991x8wnSM5Qg6K9Lgv4kBLDyYgYkK6IT
         BNHYDsGfUunyaZhn1AAcX36hMrCZvPToxSSPhix7eaDCY5KSghlOxSWuWWyTjrsNFtZ4
         QEO7lYou0aG1k/rA2+ONzqHsaKjNYjZb0rN2nmx+mmzsYjh098gyOOKeDOZxD0VC1g8W
         lvYRSsoWV/upJNNaxji2Fou1nh91yL2c+WwfZsz2AC5P5+kXppyk0EkMkoAiyOQwOd2P
         5PfKOYZKZlpPaAQgdRowtEqUmOfSicjDr9DP44ejIPicMU8cUoZC2FHe6rWjhTNlHux+
         pjbg==
X-Forwarded-Encrypted: i=1; AL+hErGKT0pqB0DduI1LtDLgWwY730qhVEYwmASfyLr96NFRUvBkWen+PGFuSU2VowhmgYzZz7HDC0I=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VgSEYRzcyOszOVRbQ6VMsscWnfG3CUGWncF7Tjrvew18Rj72R
	wRi2JZKNePDYCAp9g8XNsGwYD50KE76x0uAGRrMS24NG9GeBFLeFWLmoqE8rG5UineiLih6Cul8
	okotTcJI4zE7ur8lumWHRgbMOVDBfPyX3HNK5vVYaizLwwGH85tbn7zFGUYw=
X-Gm-Gg: AZFdTZenRN61duUqfHtJjjA5WHmA51BNO6iiL2PRzE3oQwgOyjoR+XO0B3CHkxOqfpU
	Ht2HlinOQ8xxy0/K2vIooD4mEeh4VI7WlDMIpM9MVXDtFxnoFHbX4YNd73cK14qpH5TDwv6wxCT
	VZtkKUKFteBJNnbyVwp5CGZILLzagi3ueEP7cQdQn+3rKHD1qWiQG0jJJDD6kFUTJVBj2gScDG+
	r9vwnzZQZt58sNoqJKCPfG4wMsg4tmuBghVSj9DQYmw6aYxXpe67x4dA+oIdC8KzdfZfmKMhGaN
	qaHFZJk/vQxzckponIK447HoKY4oRFtDRh0AixLJt5ZrrdQqOgvsdbN9M07c2x+P5BkEMhMFNSZ
	T1lyjDhcOPFJyzJr3LA0gY3t4FUqd2NlwXiKXJBR5mlVgQFrMA9q5b4WKtPXYD4c90yrOiw==
X-Received: by 2002:a05:6122:3b09:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5f00f057448mr925340e0c.0.1796299319926;
        Thu, 03 Dec 2026 04:01:59 -0800 (PST)
X-Received: by 2002:a05:6122:3b09:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5f00f057448mr925295e0c.0.1796299319524;
        Thu, 03 Dec 2026 04:01:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea31e4sm1462064266b.39.2026.12.03.04.01.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:01:58 -0800 (PST)
Message-ID: <a929366e-f755-451a-ad55-0287932682af@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:01:57 +0100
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
Subject: Re: [PATCH] soc: qcom: geni-se: skip the program RAM on minicore
 engines
To: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Neil Armstrong <neil.armstrong@linaro.org>, stable@vger.kernel.org
References: <20261114-geni-minicore-v1-1-a825dd549664@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261114-geni-minicore-v1-1-a825dd549664@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b115a39 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=p-5x9ksfg77sQSD2epcA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: mrBT1QklC4PDd3oOzkwQUnY2_UpRtw_v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfXxA14r6t1a8Gj
 jGQCLs0lwS++pmju5aOXx7SN4wGlztt2t/nLiI8vEuDruEc6BCMH7O7vtnXAB/zaI+YcP+21NV0
 vWeA701JSMh4waVO5h7424rup/TQBM1hR6chUML/hxJ3tPZQkVMPidPnrSIhddk8hY4t+c2f4X0
 Tbv9jYQ195xJRGGBLzP3AFa2Szk+dNHJgSSphBwxM51NAGm+ZQacnjzDuRX9GTDvly85EtU7R6T
 +BoPdILXLM6hqlp+wQLYkgOlti+9fFK402GL+uvpdgiI0Mcvwh6ddTZh7f0zMQAQa2T8TJ7GMeg
 QSjXo5XPhgslp6bLnK95DTD0ATkBq3pm9l92hiDFwUM5kOOrpO3XTf29AQ120tsZhD/7kxapV7t
 wcr3HWVVFRag7VcwtaeXO841Fo2NOJ7Nur2e0aL+4y2uhUV/NErNLKBCPZ88+DHgZxWj4utXMsY
 hdruu3tpSmrNdc+8EQA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfX94hl58KSgLD/
 /IRL2VMGKmSDab8FpdNsjj68OOfXmYL1sN2dUkKB28f8JVbKc3IM0eCo8zqqIJde3LCZnRzd11K
 8duWy3A2gy0cNw8TaEs89sliTFfVQ8Q=
X-Proofpoint-GUID: mrBT1QklC4PDd3oOzkwQUnY2_UpRtw_v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030047

On 11/14/26 2:33 PM, Igor Opaniuk wrote:
> Four of the six serial engines of the QCM2290 QUPv3 (SE2 to SE5) are
> minicores: they implement SPI, UART and I2C in hardware state machines
> and have no program RAM. Their SE_HW_PARAM_2 reads 0xf000, i.e.
> GEN_USE_MINICORES and the GEN_HW_FSM_* bits set and a PROG_RAM_DEPTH of
> 0 (SE0 and SE1 report 0x3fc and 0x1c8 and do have one). The loader
> refuses every protocol firmware on them:
> 
>   qcom_geni_serial 4a8c000.serial: Firmware size (444) exceeds RAM size (0)
>   geni_spi 4a94000.spi: Firmware size (442) exceeds RAM size (0)
> 
> On such an engine only the register configuration part of the image
> applies, and GENI_FW_REVISION and GENI_S_FW_REVISION still have to
> carry the protocol; U-Boot's "misc: qcom_geni: Add minicore support"
> handles such engines the same way. Detect the minicore bits, skip the
> depth check and the program RAM copy for them and keep the rest of the
> sequence.
> 
> On the Arduino UNO Q this brings up the Bluetooth UART and the SPI
> engine, which were the only engines the boot firmware had not set up.
> 
> Fixes: 522bfb4f33c0 ("soc: qcom: geni-se: Use HW PROG_RAM_DEPTH to validate firmware size")
> Cc: stable@vger.kernel.org
> Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

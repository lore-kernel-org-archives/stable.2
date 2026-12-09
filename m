Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803675;
	b=JYSlaDmTF7uAsMSji28TEQqPXXMvK0OPUlCaFKic/Zfxzb5Fb9k/ZsuQv10xgUlnygKn
	 Mn9rtpfk9fNPFCJYvisWspUIeHvYrmRVRX2mFh6GyRKIfXsqe06Z7k5YsTnmZ4wLZnt8U
	 RlBbKgWh21gjpEIlfDTHpn3sXNDYtmJtTsL35RxMtvVDI2sN2sQ4yFJuv6v0DWeaYAszj
	 s5H3WDO9BOTb30Kyq+d4pPhCYj13Q5sbi4e/yUYMGxXyHSISKhgiIvf9ZItuEoh2XFZXQ
	 Jxjd5nSRRs580LzlOIGo6qSHH5yYmIO/7gYHQwvyhesQuH1aNp7kbkDJFfbn08OcuYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803675;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RayEHqXfsxSxqXO2rpBXxsg4gYYzGg4j9cKPyqka8QQ=;
	b=G9i4O/HYKsUWbPrgVnhn5Fw9GNYLXQlS2l/wT859U2i6PvkQ+6tHhOW35Y01KVkLRa9V
	 wzdaqd65do6AVhliwxGVq9jRzb7NbdEnHNLynwn3h8hsu1iORJLb9yp4vVT8NqxFZQPJ7
	 kAuREZlPxF9rbeZG4qY9QviORNRf700B568WO2lAEGI7zxJOritV0CwmSw3yWrQjONl0I
	 +p6CxqAzJsu4YEEJKYJvaurseezpjwLf6E0fp5qBSmALWi6azrJZfvFRI5ScsHp6cb6UT
	 O5Ky3aji3V3t3AJL1R7L6Sw4WoHywoG/hhe4ca0hFX7aTLXdH1aw0aTHw70VuyHz7Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o5E75lUH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A393C0QE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE88606A330
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 08:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE88606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o5E75lUH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A393C0QE
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97ZtgV1929115
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 08:07:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RayEHqXfsxSxqXO2rpBXxsg4gYYzGg4j9cKPyqka8QQ=; b=o5E75lUHxnkQXzux
	km/g9F6zHRpMPZA8oSEDHc/3YZ/4B3rgBy7nOuj7AMiyLKkXi6wfJoPwWcX96O27
	SQliQ05xbFHaPimjuaaPsqwvbPvbgUzGoZddHpRp7mpf8E4k4PcqatuRAdtNS5JV
	z30oSqYR10GDZJAv8DnZR3Aq76XpdGYuDkrwbF8uFH/fjK/tBEQ9VUwg8uxXYns7
	TPrjfIpUsV1be5K71HKOR1GUra166OemHOpW8CasCpQU2AYyAjPVvHt+aQm3OBJl
	3JM90y51k5Qnu95X9Cxf0Qazt7s/d03Uv+6Pybn87gRqze77qeR7sjo00HZjNwbb
	qpr26w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amg72h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 08:07:54 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1367631cf.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 00:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796803673; x=1797408473; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RayEHqXfsxSxqXO2rpBXxsg4gYYzGg4j9cKPyqka8QQ=;
        b=A393C0QEx8/P858Zk43noYxPzU9b76/L4VZqv+legTmcy5oIN2m37hyN3HIJUFzyIk
         /F0u2AslS2+hcHm52q1oKMakGAWQfy4uBS+//65Khy7XRSFNeaubI55jQNfflLjxbuVp
         5U6H8UrM5bpmuMiuc2kN11q8ctnBTupDb9cGxPXimlD5xn+uJnsgBylf3XigvVIIh7C7
         v43d4/6sQykuibxwIXpxX3HQvSrpjes/E0O1DyNFDRbiapMAlEMdkqABYSmaung2qU+F
         h9zRC17o/rHXmj0fRWhBwREy/53YSBPYkxpVRfSmwF2ExKrWGzjGju1/fQhU0bHU9rc4
         EUcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803673; x=1797408473;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RayEHqXfsxSxqXO2rpBXxsg4gYYzGg4j9cKPyqka8QQ=;
        b=MBkdVB6t44NKTzmNFDiQu2zNuIzjPx/6opAnsVAfjz1kWa6WQAJ027fDjE7peXVeWm
         wxxzZAdnAjqL+FgYR+RzhGgpjJ8NaBhdXv4h3JCWip7lKu+ga/qWW9/7on0WNlMYMNly
         s6s22DxfTxrAIyzbJdofXUQD3xSwJqy9MgMas7rKrSHoumXr9mVh3Q98KRi4At/JH+7o
         PrQ3w9k3B4zPnLYejVedJz40G772/HYizMgdc/rA0M3HtCQSDJ5j+arnPXbuvE95eB3M
         pAhIfR7Bf7MyNpnnOKYh8S5M8xJBZKjDe8OlXD3tgqmvvXjfOEbQkvTzUuexs6eB4Y1v
         +GuQ==
X-Forwarded-Encrypted: i=1; AL+hErG2eA/ihHeKWHFFqdA4PjCOBjW611+fOcE1iw7v765Adqpk9VAcORjMNKBnZ+uBtgWrlgXP+ts=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5HnAf1XrQL42fGQ52fTgVogk8MnRB8iOrpiBgDBtGXRLYihol
	xV00eJsapCJH69i36gBBpNSkrM20xCDdDwdrY4tIQ9KjZv35JIcYkXve7pLUR8+nGpcJk3xycFE
	5hTJb/TGpkcgi/M40/5dEOMmJ5Lt5a5G5PBTC1XIvFpLY3A2vhVxtt5DyP2E=
X-Gm-Gg: AZFdTZc2m0kxt+kqQgbaPsUnTTHmAuEdWrgl61a6qPbz59ruVuQozwRqV7qmTflrcfJ
	mWDw9vui/7pz6mbcjkNk6CAPWBb5159JwBOZunkLI93TaRYWKEiRpQxx8TfByuKT3vrJgUWRnIy
	UOaZaGyVmymi0EbPm6Rx5lCMA89jf6KaS/uIpMDi3XvC1DI0xcHp9yHWSy7cAVR4lWYn4qlYczN
	rXdUpq5tm65n0CqIqOZ7v6CoDTk5/99CGFNs3YevxuYpjilMWHaJSrZn5zw9XrQkYrRxxrzsAXO
	iZILYSIz5L7rUxYIBjNVTd4a4Me7gUmdc4njVGlEttVffCwsOCeQ7N+Alh1SX3MjnKynvDm3ID0
	UjMaCilpjdqMic1tknSgv0DPQPx+XUgnenQui0EgftZEUlPyzkT/MhwQdPUEdbq9nl3DonA==
X-Received: by 2002:a05:622a:e156:20b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e84ea137emr5233221cf.0.1796803673162;
        Wed, 09 Dec 2026 00:07:53 -0800 (PST)
X-Received: by 2002:a05:622a:e156:20b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e84ea137emr5232761cf.0.1796803672554;
        Wed, 09 Dec 2026 00:07:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7ce1sm56963166b.39.2026.12.09.00.07.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:07:51 -0800 (PST)
Message-ID: <cf4a16aa-77b9-40e3-a012-ec4b3f97ec89@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:07:49 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sdm845-google: Fix battery minimum
 design voltage
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Joel Selvaraj <foss@joelselvaraj.com>, Vinod Koul <vkoul@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Amit Pundir <amit.pundir@linaro.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Casey Tunturi <casey@samaritansolutions.net>,
        Alexander Martinz <amartinz@shiftphones.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
References: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
 <20261208-sdm845-battery-min-voltage-fixes-v1-1-5146981795fd@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-sdm845-battery-min-voltage-fixes-v1-1-5146981795fd@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Zsl5WqnsCh4jzhNGQTy05kak_HpSTMWU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfX4BWWiDkMfe1j
 XDx9UuCO7gV/OUKqiKAF/2GQvUFYlvAf2eFHb5Gmys2bjQIRZz/7HdfBggUJRiBWEfg7h7U4Lp4
 hMgt0Ro063BCUFj0v60jNoiSW6Oyl/cQfkp1JSHgz+deSmSaZA1tUAVahy3FM8YGlu3HuJhRFfT
 JU6Pz0x+tWsm2+Qr2mJRIXuNC5S+HArmLicaLpAKLSF4Wq1sL6G9hosZSkPKVtOGDDGp4G1B5ph
 raJ4S4yc4F4AZQQSGMHoiLmiQp/fmk0FV19ClSbtk1X7noIRna4emqSEg80KOPO5mVhFFhjWld7
 ecQMXDyzS58nawcYgnZQ1sO7Vf41CDX/6r9d15XR+fAw3G3V6i2WCCyOc+Ub4dSvU+JykUjp5YP
 hUO1s45iund4zR8LfqLrXXn17TfBsGIWSQpa7aBPHMaN+bcdtHsOCGoX6tvmbGjhCRVRqXTlh/W
 fnoKU6bIQTuK0Be5RuQ==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b190c5a cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=693wIOSVd_ZVeExsg24A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: Zsl5WqnsCh4jzhNGQTy05kak_HpSTMWU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfX5XwS7jVm4ocf
 FXsgX3AN6AiWnnWexOKo7eXdUMiy3/d6UvGcYWd+5+7qjj8tRZ87x7NEYeXYcfRi6Djc+ocOAE/
 gDz00hhr6R6PH6R2+ab2lld7zaP4uD0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090029

On 12/8/26 12:50 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The Google Pixel 3 (blueline) and Pixel 3 XL (crosshatch) downstream
> battery definitions configure the PMI8998 fuel gauge cutoff voltage to
> 3.3 V (qcom,fg-cutoff-voltage = <3300>). Setting
> voltage-min-design-microvolt to 3.6 V causes fuel gauge drivers that
> program cutoff thresholds from simple-battery to prematurely report 0%
> capacity and trigger low-battery shutdown well before the cell is
> drained.
> 
> Update voltage-min-design-microvolt to 3300000 uV on both boards same as
> vendor does. Vendor critical empty voltage is 2.6 V, so we're very safe
> here.
> 
> Fixes: a678adbf2d22 ("arm64: dts: qcom: Add support for Pixel 3 and Pixel 3 XL")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042642;
	b=pOmR+fo+8V1kYF5nq13YmsR1n17BeBCtqlzIe2cEYzoiQhNz3vgUaq4WlZVZ+Cagyezn
	 ywkauJEACX+R9RSoAQFpV2ZKAldR8ggSOrBQiXHNW5Lz4iD1W8aW+qSMkiNY9MEf1zueM
	 CKBRz/kOYBzq15niairZSzXoT5+P8X/hHSBgPCR9SuL4xrztfJh/03LDUlEK0ksxlxzyN
	 tvhRIXxsce5erowJZClkWrQz06DN643Yh5EWbm6dHC2WI/rtWbJkNKlFKetsJJrliaa9Y
	 z4whR7QXiks9Q/RbYfYHjiVtaf19VIQTwx8fRijbImYBEGXbc8n5KKbWdHwCBUHOhjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1UW5MA6VXTgVV/25Zo2jIOUE56HTF5d0ddK8cHG3T44=;
	b=FAoTBAfNieQUoWQwxOZ5sJC5KYJblXfXTRkU6qWUIiOOkFQCuZ5pKeIbHEF9aKT1TBQh
	 5M+yM1c8jvZvsgCm0JAcGf6CF1WByojXie/w/FoHuMnjzqne/A+ykV9VnAWx9F4/STYEp
	 +ScSSDasHrWMWNpqQM83rZsWciA3QX7XAT4qeQ5fvvia8qmJIDMsnQBIAwgl1kkZa2DX9
	 rYSqLH9+DyMRx2HNEykm9Nb5z0CM9fpk7QiRJ4T1SHzppfxhcB9EApkTFhuPzG4oswFH8
	 1g+PDc69vwLLqoXyJYI2ZuWZuoQtLft1Z5mSxc2vamaX1I4QaPsL1pXisoqW0awdbeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KoB4BsxI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ub9DQiOY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3569A606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:44:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3569A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KoB4BsxI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ub9DQiOY
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUB4XmL3431507
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:44:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1UW5MA6VXTgVV/25Zo2jIOUE56HTF5d0ddK8cHG3T44=; b=KoB4BsxIp8T6ybxM
	sObYD6YloI9eyofSl3pHOTERF6j9FbrNbGH55hBz9ilrX/hZrbSv4tAPn1P/eHSd
	Eyx+JCPzoWugo4035O3U/KUoBKwgXOBUTjTyTHp3XE7Z/919ZqLyuSLhyr9mZwjg
	YfjKefj5mVIa9eQCJWA5MWBZqhTgVNKBXzTB/n1kM6TKel/A5N0CikJ+/pp0xBb+
	PZoIoXKUX/3c+A3oXzaLXNkyPe3CUlA3NNQ5IcZYXGBjyUOR2xAgmkK7/wSNFBvb
	w7BdKP9Kl9Q2/ygTz+6YVZkvsnjuuLPwJizQ7Fw+59aKadTUXetRZ5E7XQTiA+Dv
	IcsF1Q==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xygbub-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:44:00 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55b9c41fc3cso28926521cf.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 04:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042639; x=1796647439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1UW5MA6VXTgVV/25Zo2jIOUE56HTF5d0ddK8cHG3T44=;
        b=Ub9DQiOYEdxlc8qoz8IiAuutqAo2FWudC+Fn1bFYMGYM+z5/Fp6LGEP6DKCFNLO8mR
         FMSg/qJNYxc0Ez78Ovbk5JRPIwqD9aO3WWueLPk38Jc1N4GpL25S6Ij94a4ZVgqoCgnx
         y8FmrHGXBJsR3X4O4a7Ns+zpCy9B03UcoKJLGj5QoNHd5C7A2P2gSXH2c52pHtnU1YN4
         qhrGisT4EDRv37ZSN07+kv1BNFwhHcA1QM1vpSCJz04M/7hPso4yxJ+Bx/eb4xaGMTCn
         yN4Zscjdauuh89Avyy0/PDcxbrQVR/XmTlJeTWe2vU5qPqR7v2CveeudVN/TuPEov0YP
         aWJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042639; x=1796647439;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1UW5MA6VXTgVV/25Zo2jIOUE56HTF5d0ddK8cHG3T44=;
        b=zj+cCdKR6iM1wfIUtFHNUlB2UzsqCAsG0hXEXWSVhkSWQ7c/1Fy19zz8Tvf3LYoDn8
         oNmY3YKbN2aL9PxrCB7ki+5Ed9XiIjBP3sXuUL8vDiBsvh2u8+71gQXLk+ENnsiQ1SJ6
         m158F9F7yf8Z5KAIs1Yn1+qPRE3/0u6qEmpw+M8H3Wcji4c0Gy485VeznEnMmXNXsBce
         bUpmLUoTp82I1nFOuwXvJa2sS3nswHwHwL2q3oov5KXOenLvImFMWebe5/To3yXBLXet
         rGnZITi9mYAr7tIwIjHdlp+nIkHfS6FePC7XQeEmgLIjcqKebaVqI9qlbOG34w9oZ0pw
         f6ZA==
X-Forwarded-Encrypted: i=1; AL+hErGKaTSMnTi0wNG1AJXJkhNeMmd+++FiCdkZQxPLJlZxmo8kIvkVNO+lHtTSzgg8X7+Qjs2fGPU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8kV4sIu7oxx3ESvhwitRFiqKB1LYfFeCbc30xW3DIlGdjJAAg
	VYXh7E+hAWWHBxvfVkGmH44xiEghTLoerZuKLFZYpQPLjidGr2d4JJpkbfDart0TaBmOdz28dyM
	3dqXgi4EXmKyfKLXq6yTT6dZTYXNIzMwexkDteo9jwMExIn2PrQRNRZk7zCg=
X-Gm-Gg: AZFdTZcf5RS+VPSPiJGCOP9/qbE57J+8Vp3TpxJJHVP45Yu3J5q5S9n3chNZSZImuLZ
	tYO85nlSVBfjEDtvM0aDMy+lqAR3NbK+7m8ZQWtTM6P7vV86Rgl9QhczRTBP9O6mxZGNhGoqBdR
	OpfdiWgJx4g92WuFpvQuizDVUdwc2hOfTENAG8bs6FGtorJNCebeM2RhByzMcVGB+7qSaNnL6YS
	s6KYZWxA5Hn+QSmmQONACZAPvCo8MU0dq6TU5pM03cuRmo3yWhz/lW5VhMrBxbaoB9+fW0hIoF1
	aX2BE3OaBe1nMEw2M9fjNiatRxgD5ixS0RaMdSeqAViKOz0wWN0cskvDaocFwX6d7/ej4YDB001
	t9yugpT4+99Jst4Lz9E3RKtE+ljBCqPdM77virBMmQRO5wWhi2E4Sg2RJ2skg8b2X0Jye3bw=
X-Received: by 2002:ac8:409a:0:b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55dbbaaff03mr339928981cf.1.1796042639372;
        Mon, 30 Nov 2026 04:43:59 -0800 (PST)
X-Received: by 2002:ac8:409a:0:b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55dbbaaff03mr339928611cf.1.1796042638946;
        Mon, 30 Nov 2026 04:43:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff8bd3sm8337798e87.27.2026.11.30.04.43.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:43:58 -0800 (PST)
Message-ID: <c3942d2a-9104-430d-80ae-b9ee865ad263@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:43:55 +0100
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
Subject: Re: [PATCH 2/2] i2c: qcom-cci: Do not disable the clocks twice on the
 probe error path
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
References: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
 <20261130-cci-rpm-fixes-v1-2-45d80c6d6548@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-cci-rpm-fixes-v1-2-45d80c6d6548@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfXw3pAwzpIBYp6
 Fd2m/mxIvUMHkqcCJLzWzPSF8EgtO7McVMAS6IWvbBx0uVzpd51bX7QGEBV8j4XFB2a0idH3euM
 HFWeXyEfaFiG6ioyKz4bgoGFMvZchdQ4Rvdo/s1c5f4ZkxqF6A7cUTT6BJ8XZFwPkgibxQES+bj
 fqASsIrRmTf30Q5F5sdfi3JkieLyyF0GSWGF3TTnMMhYk6l+P/+/GDeOvwPz9gXeC4s+fOYTbgU
 beptoOjorc0yzgHC0A0ZlO0zHVr+3bxNJV/egAH+EwYjmAkEveBah6C+KB2t+sXaC6QDaqHD3Fz
 M6afPavBAFP/Gv5bNP/110oWWDZTVvW3dY8R7spmjoSCtmnrqAOrxyT0wHFXuwctC+Gse1xyR6K
 gclxkzmaWmWKirE3mSo7TKYNvStOwOrPAxvhhNImUCeKPyNniUt6R+NCfqs5mkfzLLdaP+lAI2I
 /9QqxHaxTyfRJaMFwlw==
X-Proofpoint-ORIG-GUID: zN_Osx462WqcTTT_q36DVlRTCLUKiE-H
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d6f90 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=Tq-tU-NNrmZTVJd1:21 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vtxEUVkT7waMBiOsAPUA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX/gOXvCNEj4IW
 nN3ZPb8CK9nnbERgj3eNdJuC7/KlNNdGp42o08RQ/sSNENoxzet0CZe5MNtBgrFY3AYyELVMeL8
 w9lysaDv0i456Ave4WR2PFk5s9p4d4I=
X-Proofpoint-GUID: zN_Osx462WqcTTT_q36DVlRTCLUKiE-H
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300050

On 11/30/26 1:32 PM, Loic Poulain wrote:
> From devm_pm_runtime_set_active_enabled() onwards the clocks are owned by
> runtime PM: the device is marked active while they are on, and the devres
> cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
> the device synchronously and so disables the clocks. The error_i2c path
> therefore has nothing left to undo, so return directly rather than
> falling through an unbalanced clk disabling.
> 
> Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")

gotta love fixing the fix! :D

> Cc: stable@vger.kernel.org
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

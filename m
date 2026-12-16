Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431286;
	b=LC3CbWCyOFwJFK0u5mKWly4AtmEHMIkitLzbcOtEZwHKuw3WLh4RDVPKzM8A/AfAda5d
	 zzxrhm9/lPMn+lK3eeaJb9MQk/q1ixuMRoWedlH7HIDRoNVc/jZA2maT85axC6ZsIziNU
	 yo75GU8wpzP95bQRvwJZDSDVY4ddRJEzx7R1cPXSw7B/cPr2o8f7agzoKQwd1Wkn+4nq0
	 XxWhBfkiw2LdGCjABHgChwtsLKI0Fy2d6ayVqnh2Lkt/HpKJsn0YLvPmhcrNWPkIqZuUt
	 am/ip+2ZdO8Iz6tTWFyjRkdunibiuCnUwvUMZhl+xIzqteUzm78aJ00TmyM9eZ3qd2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431286;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3OZutSa/4Bofi7ks6eQD3J8I65WhI6iSjFPun50pgD4=;
	b=KkGwiT5aW37lF2ZcqiGvhBuPw5yUC+bdJwTg302nvgLhV7BlR3k2oPKQ+Gxy/B9Hxtip
	 fwzoQ92B6/dBM5C4tV0c3YcP6HpYR3A+DGQpF8K2EEYGjxQfWYmA89Qr3bdgniurUF/XI
	 cmLxvL1NF3a/5rNFVkMslkmjMAqZq17d7veYcw1oOGvGoScQkOImbVi0/uMIcyBXGOsiN
	 ZMmrk+LmQTfrzifQYjw06ru3ZlAc9+QnNO6GYF75In4XInAdbFzGdyO5enTdFnGwGn3g0
	 k8E+mNMrN5gufow9Y9ehyQ6XzqT0dJSxlnm9a+NUJG7vG1YDUPlGqeJF5ZNjtSUbpGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZVbGN+n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hf2Xh3zh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 188CC606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 188CC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZVbGN+n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hf2Xh3zh
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGEHgGT1761914
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:28:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3OZutSa/4Bofi7ks6eQD3J8I65WhI6iSjFPun50pgD4=; b=cZVbGN+nyR5QZceM
	atUrqJg8qsKoTASe/LOnOtkSYLZYHnGan6TvqjAPBOOFQkAJJX7KSCghazzlmqY7
	emYO+nUKgf6Z3oLDtaIFA68y/uXieGLoS5s4FodesfmrL8pyYGCRVuy3r+O6ZYHa
	r5SzKu/3gVmj3/W08kd9UI3NimLJR+G1Oe7ttsdToUfBhvdYPAteGhjvz3AfW35l
	J38X3w8nvu2U7pzbH1mpuPoR3YH8McLlRN9S0qHlUIUu0IfW/WEUxsMbVaBKIOg6
	Meg8C8kRFV5Lwrbb4iQ314AGHU5qVy2sTYdhqREv4Pt5W6XlsYosi2jJAL69FmEk
	Gj5Zew==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h018c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:28:05 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f01662579cso138189e0c.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431284; x=1798036084; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OZutSa/4Bofi7ks6eQD3J8I65WhI6iSjFPun50pgD4=;
        b=Hf2Xh3zhm5A4R3WdEvsneQGL8iiSg413BKRxe+6kN8lOCTjHEQyY2sNYIZYg+8aHU/
         wtU7968NWdGF7mlX/CMK2eP7BkgqxGnIbSsO1tFgl8bPucgLi8KO52PyAAQVecEMO8Cq
         xSDHsm8Kvz5l+VuJ7tf8LHIwgOtBy9iffPvCOflCFZpYC8ATkx/ZqyPCa+ySCyrGk9QS
         jUIk2QhdhILRvpjrH3H9Py3O+1L6zzzHxrzBszypSApTdRdRdKeXnQOCofZAvxNfV9xy
         LNSm8nHkaxUXHPIe+Xjv2jqs8xJQFXqv/8tbNwn9+JBTRevn00PQwS8R1WibhXtFbOEq
         XQCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431284; x=1798036084;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3OZutSa/4Bofi7ks6eQD3J8I65WhI6iSjFPun50pgD4=;
        b=1NHRPbuysfemoRyYyWoFQ9qtHoRd9JWv275OUvlJxxVtWkKO4NFZUEBJp8oS5LJlhA
         d3u0oFQilcH5HYE9r80eG+/DEweW5NMI7rrKkbbpySCkF93HUBrwCGTSj911mjVsrIte
         vQ/WaLMbiZHP3bs/TmaZ+fxoU9AS3VXdjizlu8lJ7E8UoY1BmZKBKa+oO6PK1W2I1tc8
         XCSUYKWAIhZ8p3GcjC+ve6yIY3xZQIv0UQ0+YpnHUioBrcVc5V+UPNOohBlriu255GKE
         pKqV2/mjD9JLVcUGeTAfkCQcAu7DYAhkFKwZgX/KQuTwPYorS5FQx6oV1pFMSFQ2oSmp
         GnUg==
X-Forwarded-Encrypted: i=1; AL+hErEtu00wr+JJlru6ACE6GPS68RVIA0QTSpDuQtJHrHT/oN+99Jr5eo5kHLNJHrzu34gttsLO79Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAX8JCYbKsLTjR330gkH5AE41zUiETEcw8WRM+7bXIeWGJ4wtv
	qN3xmsQJave7pOMWQOysx+hpOngYUNKBlolT8WGe1hEaK7dj9BdLSC7BGGQBTNtplfYsBiBwmy2
	ZEAk4UEgj3xGxWstrF7U603E+//h4QKXztpPkAgVEMX4v4bvzRkP9qrlZQPSrvfiEV88=
X-Gm-Gg: AZFdTZduaUCfAFx/mnkUjrCpJFKvy+qQo9bNQI7xSZwBhzINxVEhkBBqJBkqmOzJ1Pt
	OAgS6Bkca+jqW1eeX1+JZ6qq+O424FPFjyZr4e3diLI+nqVvzyy/JmwC8iO2NYZx8NcdZ/nZ/3r
	mMsfbGA+DpXY3XxwyNruGMsMKKKCTXVShtcwRRhc3BAoaODhKDXdDWew2Xx2xBZNig9hGmreIEQ
	8mDwq0DhQDG7bP6oTmdaIWoi7zNngRyotFWa11sczt1G7fuy9kfZy8Y1SoVNeFxtSUjnNnsA8p6
	nTnt3K/mPWX1+T8tU2wKL2GyVFf1vEtnZ0TTAyiKIJtOquxQQv70PYnQ7IFFpCFVwOagvzfT7ii
	J/liDBwc8Y6+ZAZ4Ux1p3Xmi15fvAYd4VFDH9R9uLH9yhFp2ra0sg4HS7JX+5JBXYWbDSClIXje
	3YkJuynQ==
X-Received: by 2002:a05:6122:489c:b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5f1ab3de103mr1947149e0c.1.1797431284319;
        Wed, 16 Dec 2026 06:28:04 -0800 (PST)
X-Received: by 2002:a05:6122:489c:b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5f1ab3de103mr1947098e0c.1.1797431283838;
        Wed, 16 Dec 2026 06:28:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90714sm84111366b.13.2026.12.16.06.28.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:28:02 -0800 (PST)
Message-ID: <ea2004a7-4c8e-48e6-b967-48f1f36d8ac4@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:27:59 +0100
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
Subject: Re: [PATCH 1/2] remoteproc: qcom_wcnss: Request the MX and PX
 regulators on pronto-v1/v2
To: arapaille@atlr-engineering.com, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Val Packett
 <val@packett.cool>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Luca Weiss <luca@lucaweiss.eu>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        Luca Weiss <luca.weiss@fairphone.com>, stable@vger.kernel.org
References: <20261202-pronto-v1-send-v1-0-dff86afc652f@atlr-engineering.com>
 <20261202-pronto-v1-send-v1-1-dff86afc652f@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-pronto-v1-send-v1-1-dff86afc652f@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NiBTYWx0ZWRfX4a9+GP08kYAV
 niR755BZJ4q7FBQhEIcm9l4GcKoOuFkIU+DxPc/WICEt4LUPVJAEkqqSBrIA3jgmlT79BhYJ4+d
 CGvJYSeRGMllwinI/v5g0JeAQeJi1j7uP+oyDKB53joDI0aF+fRpOgfmwDdZYqRakAkp2IRuOe8
 km4SNXDzEKCBAvMDr5scxI6MLwzOKv1P1Rh+IWkcR9iIWbAntLM2edJqCLZUd7/pthhb5j/T6vW
 z69okNwswDG+ucRwc/DjTvHJhdnAP5EcCrMmDFehiGPdfx4sFWHq5thgs+s1DxvJGuzbpZI0F/G
 lCq9AqaIjkLJPEOHNxgSa7X4XRlgxW0Fopr/x+NfwXt8i9AakjOb78BZ0ut9B/PM5wX4Zgxi/6z
 N/o+CaN3s2vL4Vn40uosCCS6hoxH8zK2rSlY5Ya/ovKaN2JwTOvq0lcc87g4cMteTZ95bbGxyEi
 n5Gmp6B/DVR3zGvrKlw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NiBTYWx0ZWRfX0XXIdO+R8VVt
 sMp7vYGQ7kedgs/LRgqhmiK1bQX0rUMTwpvIEa+hJO5uY9ap9ulqRYy3XQF2tFBTeahCaR7ajFl
 KCVDrNyHFLgAnAjRjI19/sQhKD86+OI=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b229ff5 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=Knk3v0qlAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=CGHat5Dru42spuiElNQA:9
 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-ORIG-GUID: gVwRC29RjW2POYi6JwwQ4ohII7zth-jl
X-Proofpoint-GUID: gVwRC29RjW2POYi6JwwQ4ohII7zth-jl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160056

On 12/2/26 2:49 PM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> The pronto-v3 check added by commit 3dbc90b9c22e ("remoteproc:
> qcom_wcnss: Fix handling the lack of PD regulators in v3") compares the
> number of power domain names with num_vregs, which counts only the
> non-PD regulators. On pronto-v1/v2 that is 2 >= 1, so the PD regulators
> are skipped there too: the driver requests only the first entry,
> "vddcx" (a dummy when CX is a power domain), and never votes VDD_MX or
> VDD_PX.
> 
> Only skip when the vregs list has no PD regulators. Reverting that commit
> would bring back the pronto-v3 out-of-bounds read it fixed.
> 
> Fixes: 3dbc90b9c22e ("remoteproc: qcom_wcnss: Fix handling the lack of PD regulators in v3")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

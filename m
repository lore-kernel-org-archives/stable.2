Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836347;
	b=LPXZ4Tb9SLeGpSaYXTrkYDBVEgTIcNaetipcYXPfpKtOmBLp9z/4hNZdfi5gUVfgw7pb
	 0UA34/S2O6ZtLZ2Uyf436jLDn/MfXmyhqaiV9jl3+leN/6x+BCdAjM4jJ+xv9+nlHfPl8
	 UN7Hg30hb/hPN4hhwzoctOOax741okmQPXHU5E53ykkK2oJLCIXf0PsDhuawR2f+RSNgt
	 oh7ji65x5btDOX3Kk6RzNRGHAeaDQ2ZVJDx/eLud1QeUFGTTU3B9q79UY33o2I+WLmOlS
	 hxvWjLtsY0sn8+jJ6rdFdKF3qVPqFeAbhposCTeVjsI+lU57Kp08d+Yhef7Ur81KjrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836347;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pchnqvey3Icf485eDIkveWfQKljqC8+Q/FAjYVEB/Ng=;
	b=VieLQw3CsGLHr0CFbUj9CESx3CmXUhflsnTJN/APbmkOsz5ZpF1UqriPAIjN6aJfJuH1
	 Bdj1iq9WGGj412BTMPjq2ePOcSTzx7LJDCqehwy/EYP0sTUZZFnzoPwwiCXoDozKTOOLW
	 jz3xKZRUuNhALjd6CALgJQH5IZOPoC+e+Nz92NgatUpWw+BT/KyM9PZSKC3ubMHzKU/B7
	 qC66w4L9O0J7Y44UtCN5iLMmNHgdbCP06Jiku0g1QqEDBPOGFGbXZyj0uQHCn7NL6bfXQ
	 QBQljA2womlEEmByw2Qv8Ap4rN4a/7dIwkW+913Rlq9Ywk5J86+0cSGc+ge+rbwiYjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EqfHvda+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VXzyiBHn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69098606A336
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 06:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69098606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EqfHvda+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VXzyiBHn
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL62SCR3319541
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 06:59:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pchnqvey3Icf485eDIkveWfQKljqC8+Q/FAjYVEB/Ng=; b=EqfHvda+QPuPWc6V
	ntVwJCxdsyouY2nnXjLol1y7A+SDOhEEKAlTMrZmTal2uhoimwvJya/5IWXTNtRk
	5yfq0ABq3ew8AkUJTJzFlrK60hu7oNTAaRE43dCgE2jhhp19Q+VTrEL9sXImxUj/
	Bx8j2yTiCa7UvI6+TEfbHaMX6eD8A/td3Dlha6aPDea8WlrYcMHsSVEVtKSlenUr
	9Uybe+QpauT/Frm59dbGlTQvhCOyRuj/EWr0W3pe+tkPXqm0l/4s/lBXKrDQz/gA
	AIywRMEd1xeoF31EQu6Bt54aS0nJh9OGjke+1/IDZRvTaLGfwjPRmfPNqXiR4nOX
	GdzkIQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6r5nq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 06:59:06 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b960b7c547so4021300a91.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 22:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797836345; x=1798441145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pchnqvey3Icf485eDIkveWfQKljqC8+Q/FAjYVEB/Ng=;
        b=VXzyiBHnmbwp3PjaEh52q2wd6TRi7b3oHeCAYKqjUhJFkUX2m/XH9DZuCUYj/9VFz0
         9Ccumx2ixp4AH42kN+ZU4QGvxpPAFpueNMQ8TTqFuayV1l7PoFENtkL7dyxaoz9UlPKs
         7lG08wnChRRcdBD50095kQiKlQX5YmpMG6yZLU37FhUpgkS3ukQaBsdvCZMs/4yxp7Np
         k2Clc3pFqgGfyuhZdAPF8mC+svbQtrf1gpkxBXHZ4sb5lBqEbFwwl2jGrPu4lM5duPuv
         tFJE839i4N6G/ltS4dyKNJLYjM7azwdQWIm+8dTVcJc4PPK1bKdHNS3TtZOLy/cV1Otd
         D37A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797836345; x=1798441145;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pchnqvey3Icf485eDIkveWfQKljqC8+Q/FAjYVEB/Ng=;
        b=bicYs32FKmDpwMmN4hrE+1KKt6n8sBdPkIeMrfg7f+nWXoSKJQadbGDQVYiSWRnsWO
         9Ba4ibo3whhUKiFW3InPNM3v0W3aCEfFZXR/4FwOep40j8A/lNEcszbnCigNpeRrOnN3
         vMoaMUMD2u7bBAGdzuMsSKuyyCdAjkVasqvUj9Vu5IFzAB39sjF8jdQ/6KxYCtbJYvKO
         hfiJEIRaSDCuG7bN5RuLg8dwbBUdbITZu1SU7qdjDEax0g5n90SsD+OC7DnvuxLBMlQu
         H/dJxmEllK4zGJu9tA5WzGtnLoGiO7VMgx9fiKKWGnGyPqnU/Ghv8KBnhLj8VIqwCJvW
         3QGA==
X-Forwarded-Encrypted: i=1; AL+hErEaVm9U/D0jtbgYdtB7HR5teJqC/ERjCo31EtZPum/htb1ScpdUMJljcf4vlcrS1lVgc0WJXak=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXW7yWFYF1/MbLPBfWy3c74tdFymok9VHPoDDZE1g+3GZh92gq
	NO+MUYwhFoWH3PndwyyhWjWTpnuLcrU2bU6H/+GBtqtxMxM5cFib9BiKFdATJ2W8HFYrYywJJ/m
	EXecIfDDvsP1OPW3sj8+OPIfCYZCN0+DTyoNbt26A9cw63dNopdFkaSGzCvc=
X-Gm-Gg: AZFdTZfOLexHS8ol2aejUq14l8+xyYGQKyYafETaywlXVKRuvdxwfToGUHVH5X1MAKu
	xW/Wy/s2cXH89WLVC3ocN/MfqQV3pLppEmvgwQf4zJ366CvYMgot2ka0PUs/xZ4osYEWuD18MlY
	ytF2VhK0Fm0DXyw+pF2KIIZr2WakZrn80JVVRKMmUj1IPyOdAFLi7nUj05FqzK+LdFeGScOsGtQ
	PdCoLLIvBkuKCi0VNTMgyNmSAEET+klfE1+iji2fDU1LD49hdhX5QdC7KJ5ZW/ibvUgF6qyyqUU
	S9mNfUlVf/Se0qao7tBEwrjZaduLTeScxRfiv+jydVpHK/CeKpJcNEPqsZbur6AP8Dc55x4h+r1
	H24qPLiMIrR2Di2TZWW0bbEocZEqU3gVqxODyvj/dVOjnSD67/3j86gkWxEqSOlAnJbBKGk07fz
	IVYEvL7Im5EPON1w==
X-Received: by 2002:a17:90b:5288:b0:3bb:9176:cfbd with SMTP id 98e67ed59e1d1-3bb9176d1fcmr998130a91.30.1797836345253;
        Sun, 20 Dec 2026 22:59:05 -0800 (PST)
X-Received: by 2002:a17:90b:5288:b0:3bb:9176:cfbd with SMTP id 98e67ed59e1d1-3bb9176d1fcmr998113a91.30.1797836344826;
        Sun, 20 Dec 2026 22:59:04 -0800 (PST)
Received: from [10.218.42.123] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm5346185a91.13.2026.12.20.22.59.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 22:59:04 -0800 (PST)
Message-ID: <e1ec4507-2520-4865-9d47-c018c3879b0b@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:28:58 +0530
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
Subject: Re: [PATCH v2 1/2] mmc: sdhci-msm: Enable ICE before enabling crypto
 support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Eric Biggers <ebiggers@google.com>
Cc: linux-mmc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
        stable@vger.kernel.org
References: <20261112-qcom_ice_pm_enable-v2-0-177e454d6f22@oss.qualcomm.com>
 <20261112-qcom_ice_pm_enable-v2-1-177e454d6f22@oss.qualcomm.com>
 <6f4ca9a0-28d2-480d-bfd7-715db553496c@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <6f4ca9a0-28d2-480d-bfd7-715db553496c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfXxAnB7UMRoWeF
 SMEnLr2i/g5htb4yOsdGL2f7nleZ4/Zhw9nI4CP4e6iylyMdmVNRpynndc1DVoVMLXH1VdlVQ68
 igiO6d6lFejYLq4FU6SdbmbBl81xijc=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b28ce3a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=c1d53tB02GU5F9NG7IIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: XwoVRx61jgTdUsWYUI1moi9f5FujhIDJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX62Ypp+DNc5MX
 StpR+2ZG4hcWAMurmMLBqwo2CDSQin8Cfo8xyc8BlPPy6EwIewfa+lFvdDPzKVCNADCeLfk8bXS
 oWY//uQrVqz7LAaHqLMRQ2kZoPpfi8jNUb0ywRke12DBO3fopllX9TUY6ul/S6oOYk4x/8nbjzP
 sjtCrGfrtCJgrHtk09Anvmx7iNcdopQVUsUZ7DW9LsNQPjuHwfazB4uk9pjFft9McymxCSFz9Iq
 bvmM5uD6JmbXp4JlponpNhxsmqFfHsxILTRfZdmx9E2AUYkviVjrXrZW72T5EY9RA4GsfQSh11s
 59dxFSNR4SBhGPcYF9UZ+cAW6ga3DlPDMaiCmYbLBXHGtMfgPNC5q1pJCqnTgf1xZqvz98hR2MZ
 4ZBXoGyp6gyvfxc4Yvrpo3nNwePJehkNp9kXL8zC34OjOBKc/mEq+ngdCrWFA9WCd1cUxBeHYg/
 ALhKEYF9iFLRams8I9g==
X-Proofpoint-GUID: XwoVRx61jgTdUsWYUI1moi9f5FujhIDJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210019

>>  static void sdhci_msm_cqe_enable(struct mmc_host *mmc)
>>  {
>> -	struct sdhci_host *host = mmc_priv(mmc);
>> -	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
>> -	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
>> -
>>  	sdhci_cqe_enable(mmc);
>> -	sdhci_msm_ice_enable(msm_host);
>>  }
> 
> We can now just set .enable = sdhci_cqe_enable
There's v4 sent for this series[1].
Kindly ignore this one.

[1]
https://lore.kernel.org/all/20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com/

-- 
Regards
Kuldeep


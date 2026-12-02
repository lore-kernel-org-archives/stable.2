Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212523;
	b=1uQTmMSw5pLWDlGvx/aSn8fjA/R8137tNgDaFIERkx6EMlge+DknBGIw5Y4CKcIVreSZ
	 JGg7vvbbQems7A+Yn4f09cCR8DLLhb90nIpV5TpEiELyEU97oUuY3gNuKkUvIk07hLbBu
	 8pbBFfqdVwV3N4BtRWdC+uYYcf/lRFeldzQE7VuyXAx4qyk+X+b9Hi2EKp164f4+QK6cM
	 EmiqXZbUGeSB6xKUoZHnJKI8McjBNI71HaAZhqYovdB5N40B0Q1mf8+kpoOYO8Kfeijfe
	 q+EL28CUxN4cj/htlsOgCmaFfBqucc2ZlV0ht0Ghv0rngWc6tSAMss1r4ZhZThoBh4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212523;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eJLncmZKrId3hj6flXy4Ikw4ispLhcg04lBTe6CSjLQ=;
	b=w4R16meeAskS0F4Nk/3UCUkmIwKcn6T6ojFXSm5OlK6yUikxw1Fo6ONiYKtUXKisEl57
	 4LUPC2JR+FANA9R+ksIT/8zi41st898p8NKSqn+CNAuDIAF23YmVOD3LlUb7JbOVrWB6D
	 72yd05+vRa7Jzhmv4sinYVnjsj2dLTpudT3Evu78sMR8tlaf9v0wS5JZQoW4wfGwmkDwZ
	 v46tIZu8EQ1tVVn0RhAkZvp1DAaIRe15SwgqEYjjspUxaPseyfx6d4+lSO8dm5h/fAFcU
	 YrVawHrwzMifS/Jbglg3Jz0B7s1NtkRK3rBU2B3EzEERgbvjuxTVMN8oNVYNoIQ9aew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GOvJRcFQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DAF3606A325;
	Wed,  2 Dec 2026 11:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DAF3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GOvJRcFQ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BsdtP3830013;
	Wed, 2 Dec 2026 11:55:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eJLncmZKrId3hj6flXy4Ikw4ispLhcg04lBTe6CSjLQ=; b=GOvJRcFQwXS0nqIO
	u2mJ826bt80HGgMHpQi0/Di597uUPIe1C11NvoCsRpWf0rvIr+bmoWy3gFjeG0DY
	NYJXSGpEHdgi+Iv16ftLm4lRoKcUNozqTfD6Lw+5IcHuBGsz7twPybP+t/cbau1P
	jQb/LM5PIr7sFpoeGOdj+PTaPg9hNBILFew86hZJnMpcGKHVUEHouSMZsXvdO9sJ
	BNIpSp6RuYUhh17bRVV5NY537LhyO/KwZ8goFjYAP2nzS6gpFf0p/87lWAkWSXz8
	L44iIrNi8kclQb4r+ssrJ4jDEfwqRlwg71Ai+uoPtwktIMMaWhK5+zTaqSra79kv
	Ol9RIw==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9kcd9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 11:55:09 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Bt5GQ2243066;
	Wed, 2 Dec 2026 11:55:05 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-mohis-hyd.qualcomm.com [10.147.253.64])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B2Bt5vo2243059
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 11:55:05 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4840500)
	id 982DA66D; Wed,  2 Dec 2026 17:25:04 +0530 (+0530)
From: Mohit Sharma <mohit.sharma@oss.qualcomm.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mark Brown <broonie@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Liam Girdwood <lgirdwood@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] soc: qcom: apr: Publish GPR callback before client probe
Date: Wed,  2 Dec 2026 17:24:58 +0530
Message-Id: <20261202115458.3298480-1-mohit.sharma@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <bfd794ab-7c62-4627-9c96-44a8a3bf5d3e@oss.qualcomm.com>
References: <20261022144130.2443667-1-mohit.sharma@oss.qualcomm.com> <20261022144130.2443667-3-mohit.sharma@oss.qualcomm.com> <bfd794ab-7c62-4627-9c96-44a8a3bf5d3e@oss.qualcomm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-GUID: dHvRjahRLfaJru4JeuogQCQswbXQ6ZrQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfXyMwEjH2w0/21
 o49H6ZVz17vg+6kVLGK2kgzw7+JStMr/JNb6Zwhly8LgtC1A0yn9yFlxLiq//6pEuCZ52YvoA+d
 NybIFKqixg7jfFooEG2wVPB/DGkVfPE=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b10071d cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=Yq6GGctWnLMAwFqkn9kA:9
 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: dHvRjahRLfaJru4JeuogQCQswbXQ6ZrQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfX8u2jnjk9I3HO
 torAhcxVG8Imgo3yaPXBTz2/LkzdoKGahFtv7bkXh8PTHS5BwihF0xpRSBdy69XZosi0aZzvAce
 XdBRZOMHRur/yAu91gOC0grGSnT1eJr3xu9NS2Cca+qByk684RShX4mNyw1FSQ3LW/rgsjZEvaN
 Om9Zr7jcVN9f8OrmGAoc8Tu0uOE7S5uI/pKkYrhF54Mk5l0AfVAVQVBEx2QRgHzEOjpLbVNOms/
 hzgk+vEd5rpITjvCblwUtvklOVPIBUGOwvk3HP4jh0VkusQHD3Far6Sw9PT43/YHFJK5gLdTB8F
 K3ArFZVffK1ESYOvPpMIX8XIZtuNpISt9UzKT1pT3m3zqRlgrEvH2gwgvBtLdLUx9hNcnTNZYim
 z9wGKi1Pm8qJ1CliLaGEfEf73sumCldQr3nVXGPMCI/6XUttyHB64uwEyFb22F5Bw6+nlVEmpgK
 MkrifuQ8Q/Yt0ZfDsXw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020047

Thanks for reviewing.

I added the PR_TYPE_GPR checks as a mechanism to keep the legacy APR paths
unchanged and avoid causing regressions. The GPR RX path dispatches through
svc->callback, whereas the APR RX path resolves the bound apr_driver and
invokes adrv->callback() directly. Therefore, only GPR requires early
publication of svc->callback. The matching check on the failure path only
undoes the early callback publication performed for GPR.

If removing these checks and using the same callback assignment ordering for
APR is preferable, I will update this in a new series. Please let me know.

Thanks,
Mohit

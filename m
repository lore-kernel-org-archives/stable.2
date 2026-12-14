Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238758;
	b=L49Bc9q/0Vi+Uz/RjGASvg9gcs2r7h0p63S8QXzTSfbB7PGlIJFNUsb2EDET0OW7p329
	 Sh3D01ZBzeE8fgZGlqW8Or2IgTIwDV3ReRwL4cMfUtJL8XHPXrrgJEc3GYz4upAbwIVv0
	 /DKQtuqjCf7Qr3JFCzaamMLVab0Y7KP3eEutXuIjkTP1hgwDlz2Xlnaq7+IvxxDA+3nDL
	 bseIxUUYUDTytCwot0Oh/AV8Tdqq9Ao7GjvdJDtx7b+lRXAFdCbGqgSerKrfVku6K8LJC
	 j9ik22OpZ4Gdr0FAkPMnkm1F27Q7nyXV45BN4WsHlSWo6CB9wHYI0hyMq48yHWpHyhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238758;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v7qa1CyClz5/+HWeGM4Rh5W6VHp1fthAOnYlSoWJ66U=;
	b=4l4Da9L/XeFI7sNKRlyWE9xeDCCxbgPzKnEFWqwP58jJHnjBH2VqQB75G6BSItuUAFsx
	 V+jg+RDZwBS4ujofAOeCAKJ4fvM+FRO/M5qoIFTyxUdvmAVRBoKvwlxgNMCrD2NaJDCzq
	 XstuvYkmmL7LsiyquBsQnwK0aXEMJGM4UO7EzYBfIHYuLmhfwtNdHOp7x+Zh8Qb0yaD9i
	 vIu7jZeMZ5FmIvR2+xnNfmCPrU7INM96IDQ++eIw1SzQo/QZZKHXT28R/qoXF9mybspYQ
	 D7pJsdwa0CLo2LL3OEe1gwEkqVoj92BjimyK+sXUKFnuejSQq58KFGVWQCrmQ5oZX2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Kni9qo/y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XRyBipk6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DDB606A330
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 08:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8DDB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kni9qo/y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XRyBipk6
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VPt41449999
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 08:59:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v7qa1CyClz5/+HWeGM4Rh5W6VHp1fthAOnYlSoWJ66U=; b=Kni9qo/y2zPx41qN
	0g7dtJthKlyjBbMXwlP5+5iiSzohOzpIxhuW8Hyy3U4cUXGLZcSfPiSJs588JQri
	MaYM5WY9KxixeajJ0AdPdQFyMd7vw6gVR2LEhWU/JMYcS/sWv8Wab9VoiOGUbPRl
	50RIwqkjz6bh891VyrKVx8XHfv8tzZXEYc3eBDqjCc1401xHPxC+Vcu7oURdcpr+
	mgBZGiU7N3Lu6eGlne3r1yMt5VRKILNISXPmv83zdx4H+cuVparHxv+D455guQdp
	wm5p6ztIMynLSzJSh81lNTHwRFUXrkrYlLSmEU0vZLoczLQpgZKuppXozean1Ei6
	g3rWtA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfhd74y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 08:59:15 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b17eb5792so6221985a.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 00:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797238755; x=1797843555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v7qa1CyClz5/+HWeGM4Rh5W6VHp1fthAOnYlSoWJ66U=;
        b=XRyBipk6yR9Vf8LsMI2JoANtAfQS67jUFd76/pPmzT/beP7jVpLQQOFsXDxD6ZLoyZ
         YCoS6MfXeFmnoD/jw8cKK32P+Gh+JGawOnfKRVLOhCTYFiWQh8SZn3T9fIEdb1eThTx5
         lAN153WlxtzYYidYQcY62TrVLVUp4a6CqfkGmcn1ysNLZzoGqU+FQQBQlf57BwbINYha
         6ZEIaCMchNrE5teE9pM5TUBqmQMQnMUeF48MOhhbURlCSgVqSD5fAYL0z5QF4OSK6hdv
         wDV51fQMF5RP9TJK4J/W/kG44Dwx4ZyS3JeSJAIsiGfdJ+hYwKTUcdkM+AtV0JBqXAM/
         q4CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238755; x=1797843555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v7qa1CyClz5/+HWeGM4Rh5W6VHp1fthAOnYlSoWJ66U=;
        b=eloM2o6usexJQzCydNVYlm2aQjAjAQ34zXhLjFRBR1dV9tr7yhyfo04T3qzSvPORpc
         Q2wT3pYpG4sP99REGcfENzMnwMNUgxw1GPczuMkm4HGcOHDerxihlifjYhcDMHJAjd4S
         ski34SgTOpfe+mQ7zCCu4n893vKDtM66/Ny+t0nRJLQicXeGJ6IAK4brMOGh5L5i0dVV
         tPjaxBIyAHEkVnmT6wgq/kqSO/MYNB8C3CZIz3sNf9HmpukziMzqJq6llOFCNn4U14vV
         kEkX9fpHj0m/+K8pfsdTiTKvy4HxBeIHqksgCV7EzkQO0I/hjIFh5wf9FHL0PKNPvDro
         qwnQ==
X-Forwarded-Encrypted: i=1; AL+hErGOOn+Pc04SfYF2/Ztgus5i8/PgH2y+Kb07ZwNA9UOWIyqgL4pgE9HX6rsFa0L2ELnNAuZuolk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnZ/fPjDck5mNnsUuSNT+ApSSIhbSutlJ04iveZW4ZVCvUvAPm
	0qJkgXB88wV8AGJSgroV6cHSAzAui1v7ytMUMd9sq3hzYTZ1uunUX0W+ubs1JGGQO3mDhIbbNYl
	z9kfy64RaPy8ZPIWQqsERpKMI4UMNQPRVOW5qfI9ljFlHvjKJeWdxxzoXXuk=
X-Gm-Gg: AZFdTZcsil/zKYqD3FJmrl/1+DKTmzLiSYOnNHEScsB0j8K5hOAohjnXVb/N1fwPaOA
	hqctaGVDXWarGybVhkNy9sHP9ZLmTLXBkyRnI1l7hUH83sAcArmvcWvvH+VvrlFqhN1/+KP473W
	B2NjYT3k5SQnFvCRKjn+MFOMZC0Kr758KoSRKvMyMt8g8hvT471Z4JA5jmKRV2LbOc5ZELYXxLS
	CEcXV9Xva63eIWznV+kbyMUmtr69I+FBHrPDseHtbIu0qiJmfAzac2JfSJQsCINR2FomHYISPRk
	/mcUsYoswSS51mNXYcSd3vMIEpQL9zQGdEpX26xDdbWZqBv835FNt88Ot+OZOp3wSVN97cpz1/B
	IigFcP045VC5kyVRB5iucCTz+sBjpfEPkSwvnswfbMk68EuXZRJrbV2ha6/yRCYRKqyrWwBk=
X-Received: by 2002:a05:6214:f0d:b0:91f:27f:9dae with SMTP id 6a1803df08f44-923ed1bc9femr222317366d6.3.1797238755245;
        Mon, 14 Dec 2026 00:59:15 -0800 (PST)
X-Received: by 2002:a05:6214:f0d:b0:91f:27f:9dae with SMTP id 6a1803df08f44-923ed1bc9femr222317096d6.3.1797238754827;
        Mon, 14 Dec 2026 00:59:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c4ff79a6c3sm1196594a12.35.2026.12.14.00.59.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 00:59:14 -0800 (PST)
Message-ID: <55522f1a-973b-40cb-b2da-73bd94d48d91@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 09:59:11 +0100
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
Subject: Re: [PATCH 1/4] media: qcom: iris: Fix runtime PM refcount underflow
 on cmd write failure
To: gollusciolorenzo@gmail.com,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Hungyu Lin <dennylin0707@gmail.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
References: <20261213-iris-pm-irq-fixes-v1-0-f056af12509f@gmail.com>
 <20261213-iris-pm-irq-fixes-v1-1-f056af12509f@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-iris-pm-irq-fixes-v1-1-f056af12509f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX2WvcR1eBYHJ8
 zVxsb334VSkxoVhvnSicIB/dS34OSSB0EWkXqVv8iPY6nOM7larwJKflEJENHxVN1B8z/6MnhWY
 FThzCekhfmuz1o/v4aH99pM4X6uACX3a7piNl0evLRCtvwPHQdBD548aT98fG1PuhMB7BkriBmm
 KFXZN0NhQclU8vfXLtwXpYJ98DdM7+1zX0FI3RwsaKK48K2hQjyBrKX5SdsOlTKPuykfTqtG2PO
 HNqkrgXgcWZDJAVo/HOg4pQS6B7ijaaa7oIjjqNOF4kZNHKlwcMIXAzgwUOy8LYjAWkLEILHnvX
 +N9IEKgvAnadpOO4NfnJ439gJExjBB/1Q3dy6YUxLO/cl3pPMvX/Hl0UqPTux6k/BhgTlt+SOyy
 9rLHcSJOKoSysgEWdvlGt74z26Lmhcv+PwlBHZsIRBH1tZ4m1jRa+UhurQoyA2cVOPWGM2mUpa4
 rmt8/WAzmu2wTPfe+AQ==
X-Proofpoint-GUID: eD9WjfVx0g1a72OIhsCdzkcnUBvVXixK
X-Proofpoint-ORIG-GUID: eD9WjfVx0g1a72OIhsCdzkcnUBvVXixK
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1fafe3 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hsrUSjEl9m-Z1vchMD0A:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX4X1GW/GccyEp
 mZ1+vv2zT5SL5agGoOtSDVTPNR257Bd4C4/MXBOA0ZwoOqgja+DkzQ36tp+PWnGOOeVV50qC5no
 idp3t+yz8pivLALE91ncttsXAktQeFc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140035

On 12/13/26 11:59 PM, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> pm_runtime_resume_and_get() already drops its runtime PM reference on
> error. Jumping to the exit label in iris_hfi_queue_cmd_write() calls
> pm_runtime_put_sync() a second time and underflows the usage count.
> 
> Return the error directly when pm_runtime_resume_and_get() fails.
> 
> Fixes: bb8a95aa038e ("media: iris: implement power management")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

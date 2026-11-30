Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051233;
	b=xPToUtqlnjBC/LAH7etwXvH3e2ssIl1EFcrElOSuZYUDSm2+hBwXXIa8BIqDnX5cFeCu
	 jWEMfOw3xbwgjVrL8Si1AfeG5aDS25LbVOVwnrbluiKNzFeAbp5CyxaUhMEtQlWJ5wUIs
	 Qkt2C30LnUjf2x7nc5sl/3gFwAOwUIC296vqyBDrCyqSX15tlc4aR7Y3QgvEcWOqAki1L
	 /q6p/B/Ki+sa/uX4PBuQ3Ms9h1SVdirzsPNPH0C5bOTE9yIKBgAElk3365EFzXINye3UB
	 oE6GPRcxQgilC0Xlf/xfLXNp8MhWq8ES9o0uAHHFi8csLOeTrZR9/h0u60pWVmYbOqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051233;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=t6+z0TB0nR6TnBPwOFJJrDsM9BHuKRKjfE2DJY7jRQ0=;
	b=NpCtDhkKFpWig0EF+Ly1L49munxMWYgR7fgNpU9Nx+QQgILWCDlEMM1CB6cMZFJovRmb
	 gcVe4PwXoHHLJ4chV3dEjtiZo2GD8HONUnSniOPiB4HkiTfpCZSVK3BWvBh+TX8bUZzdh
	 hikuXyNPKvBBBnQbxb3CdRpc6OdAAllSJbF6OOgDJutg7kl9Utd4RPEDVsTcUHngyyfbp
	 vTYarIB870nmi3Eex2z9cVfSxmBqPMoU/07qlvOIhf8GqSuD1R3Lt03k7aC6qXNx32acX
	 I7XOMzrSAVAOgH7tp4Mr9T2wbXXIi6YX+/qNeOX8PYugtksQr1qgpFRsAgc/C7S0NYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pFWe5S2z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RNwGRz3q;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D06F606A325
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D06F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pFWe5S2z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RNwGRz3q
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8Luu849124
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:07:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t6+z0TB0nR6TnBPwOFJJrDsM9BHuKRKjfE2DJY7jRQ0=; b=pFWe5S2zy4tqQJiA
	h9bNfAVrKfYBWVijL+wrdwSx5oJpekHEnQHUq6OHYuTssR3Bq8qPnwWkn2Tl9ojK
	ust+OERDqaiEqwWOOoQAs3gga+688lL+/YNOGnqyvvC2xgn3duUx3HU0XSxVllNI
	7zoSKTqSM9lSdykh7sI8KRqMeEhGIRNYu4UP2VfEBPQx715Ub2DV4bbOt7/A0/01
	nwQ2vXt8ZEFpLo9vZ/ai46EtzbljziRZVeNHWfhSZsJBzrD9Awlx0pc9FJu7Y5GU
	BcfVnGFjTyM2LFZFsDR7XZ36OFgzP0eXwAniamZoY1gLUaY/vT4GrdukHP1/4nS+
	EqjCvw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1trqd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:07:11 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5b37993ecso1906588c88.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 07:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796051231; x=1796656031; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t6+z0TB0nR6TnBPwOFJJrDsM9BHuKRKjfE2DJY7jRQ0=;
        b=RNwGRz3qKJts+JAR8dsduwofDHMMHiu09cBWueiwvsTj2WrWqOeR5cmKEIjajh0BVV
         qSv3yOFPMrz6i9hhQ+OwknlgT+TVIwGuJaMZWRTMM7MTVhDwMsCv6uZUvaB6zOMTLYL4
         oY+EtqcH0LpheeyjJ2BOydspF+f56iQVyXV3TSedtfTZgTawiq5/dCsBSxH123tPKXbZ
         6s4h+QDykCZaTkbTmDhiHENkicKte/fLLd+zgzFAakvhBIr8TOJhX9aiwpiR2fsgJhNa
         BREn8ev/emBawh6K5v9qkSTTWOo/FEXYCbHqwqYEQPVSPxII+iGKhouk8abgXiDT7YHD
         Wo9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051231; x=1796656031;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t6+z0TB0nR6TnBPwOFJJrDsM9BHuKRKjfE2DJY7jRQ0=;
        b=jZsWXLBfmUqSyEcwphgLaUbtKP00FHGLyoBV2KgNB2JDpzrNj5oK6eOYJ4IVSLW56k
         MJJ9oDTbvoT/RL6jofvTrdY1HmSFzU6Q2UFwgXTE6K9oy9h4km1yfCsYZM2wHgeSq6Ok
         0eVddxn1Ca7oK3u0+YrnDqDbWze0lGoiokbbgRmWXii8UOqVWycRPAZhjCX9lLb9hUkl
         EI4uWfmPZvV5i0o/+miB/XQ0FSJVQlAXD1Kwb9llQXLc1tDXv9Dba1wueIFMk9LA+OV3
         nk8Kcv4Pj+6XEYS5SHD9B1V51qoyxZf5wTnft1VOomv19yEj4tQfOxB8G4IHRHRXtuCh
         bFQA==
X-Forwarded-Encrypted: i=1; AL+hErHtDgXlVkAITV/5Ozn8UtpOnC52Iu6Rk1XvNk140DPYUISPG8axLUiZRnTaAwLIPlNM+hj1GkQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rA9sC00t183vfV9UsAERu2hZiz667WIqtBfzL+KWawIUnh6Df
	8/yxEtIDOF+Luv28zDYa42J4G+CaY3oP3pMyCgnMlidJFcLbPSLi9UyGwI2lN80uEve2P02g7JJ
	03lj6rlDtiXO2PHRs218jWxjKIqserkSyND4R4ckJdEpdmi5EJ079YnD1aMk=
X-Gm-Gg: AZFdTZcdiaUEQWxYePlTa/oDI1+kVGjg/kWs1YIIo0cMTLyVNNDWtH0gpUvVJhfutxi
	2ipFDOnCqmJ+IJ1EpcjhoC+P21IMFWXYm6ifaHmOwP9hcO8bgeEeCMmc+qR1BhYcE+K4n+FdrQG
	cMGkA4yWDwKiwYcInH210eat7grnBZmuNXtCEL5frEklw4o5v8TCdsLDSykR7qWLVS0WkqNivhz
	Fd1/sto0skRN7YmWmkLmn0ZYjsE/E0VGDHmhlf9A0SPO6iAaOhYaJ0FSAW6om7RIzKFRlwJqUqf
	o+lYlqJ9XYdGaQ0Mfu15b/Ot3mY2cVvEHnkGQIHBRZPwj9XjbHCZmMKXnKbpuLyiwQe4QhaVEff
	bkgV6YAKf2Fcfs6EtcJB7lHxvqDeiYxDlfVIqJDi7bpJczIt+GOWn5wmbjFmgj24ndF8J+8ZoO5
	cFq9Z9hoob1ES95SDuUrWhnVsCgL/37X157Q==
X-Received: by 2002:a05:701b:450f:10b0:1a7:78a3:bda8 with SMTP id a92af1059eb24-1b56f87ae87mr24881995c88.27.1796051230456;
        Mon, 30 Nov 2026 07:07:10 -0800 (PST)
X-Received: by 2002:a05:701b:450f:10b0:1a7:78a3:bda8 with SMTP id a92af1059eb24-1b56f87ae87mr24881912c88.27.1796051229360;
        Mon, 30 Nov 2026 07:07:09 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm96363987c88.5.2026.11.30.07.07.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:07:08 -0800 (PST)
Message-ID: <69d4a009-997a-4a93-8d30-1fc8338e7080@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 07:07:08 -0800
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
Subject: Re: [PATCH 5.10 029/265] wifi: ath10k: Stop unanswered temperature
 reads
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, Filippo Falezza <effeffe99@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sasha Levin <sashal@kernel.org>
References: <20261126143605.076581697@linuxfoundation.org>
 <20261126143607.121524650@linuxfoundation.org>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261126143607.121524650@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d911f cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=AFs2okUD_9vnxiqJAYcA:9 a=QEXdDO2ut3YA:10 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: Fxr6GWtdDz-LXhExcU_vetPvPW6Deeji
X-Proofpoint-GUID: Fxr6GWtdDz-LXhExcU_vetPvPW6Deeji
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX+MDbc0RgyCwc
 A54RmVXdT6Kspd/KAINbqsKr20ZbPoJ8VTlFv83DgeOA+Gpj3qOBKK+g4iUAtjFRkQcMc6dQqjX
 ad8sawo6kdb2N4B2sG1TfXTotRNv5yaoDDgSyUx3TGWkuYaaWQd70euiiXUGFqJMpPN675wqDDv
 NIXEPOAkXoERqs8OW24xZtBQ581HGDpt3yu6ZmACzo+a+al38XM9TGCLdEBVUFnkUI4w2qicXOF
 0dzPpr8JAxZwAVkcqwZJ8Kv3LwTdJHb/tj9cLnvGFQH/jDKsFKc/EHAeHC46f5QQmeWeFMyox7C
 6YeEkqpsoFfajX7Ls3rWQNp0Etk0sG90gZRqUQu2vFEPuQKpJ2BQgsX4FAh55f0yYSl1Ebfn6lB
 JfLDOVJpeAEckvMPaSgvCwr0Drtr0JHJ6MsbPokDRe+8kR7dW/cVocIBCuQL6UKXwHe4XWWGJiY
 RNBaPwlVCuFCJQrlOVw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX4/TLs/hN3243
 aKn1rI/lwhr217ikts/4FsI2i1gtxtp2s8PYqjH4ID8Tpm+bxl8YtZ7iax3njmGcetGrlGeWgXJ
 Ek8f9zz2YO8vypI5x/WxY1JSE3s4Q0E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300060

On 11/26/2026 6:35 AM, Greg Kroah-Hartman wrote:
> 5.10-stable review patch.  If anyone has any objections, please let me know.

this was reverted in Linus' tree, please do not backport


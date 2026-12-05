Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472638;
	b=WPdWRZqXHUHNW9N30GMSBT93SqgIdHbfmA32k/DrrsyzmbHamchMI1EKB1uLZzOZkUAq
	 m0Lo8tM3/5Q2mCKAWLcDy3fGu6NeKSd8+1gzcW5K6R8u7fNxUnBdq7Y+MgBC+C2XwN36M
	 IVVYJK6a+Sfciflo7lA6mNso1x7tX23RxvibAHJR8JfLA1+bMDKbpqWKgIdypxXhOVSig
	 9ERBnye9jMylhNj/nifxRNp025xz3iwC05BJRxnz3IpGSB9/Q2ccaXLCVFCOBeN6MSzR8
	 iL0WgySKmgFd1mnpsOJZ22auzMZWRMy+FqB+0/Wky89vtSjTU97a36c3u1dyZ5U/n9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RjuU1R50X4dq8cH1vwNg+E/TUmVQqdfssJn2JU102iw=;
	b=03F9wUKnljE+3j/eEHdgkfWNUH6g7qGDm9Kuh604c2fKW7a7BS63ILco98uM/LV22IQS
	 BMRA/6gLL3/fyIUYUgxGu2jw3pa3r9Awk4ue31WoigXdQ3ct9zT8jIMQ/TNDi5c45VJwS
	 1bSoDcPW9bqq9YoVFBUewtX4XgVQAiqR52Ubt6iJ1a4ZmkRnOkD6TtCTP7yFlwf3riDfV
	 Nzs8zdNXAHqc1LLFQmafb6ljwZAZQH8IKlyYK3ZC7FyaSifS3UsddZUgrKzph8lJM5YgL
	 yu53yqCMQQ17uCAA6Yd1ek/1lTjhvZKSdruDHcVsEz7Ra4eziP9ag6DhA9qwXrWyNvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ErgMSerj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FLl3fUgT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD7B606A32F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 12:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AD7B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ErgMSerj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FLl3fUgT
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B596BRj427146
	for <stable@vger.kernel.org>; Sat, 5 Dec 2026 12:10:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RjuU1R50X4dq8cH1vwNg+E/TUmVQqdfssJn2JU102iw=; b=ErgMSerjQrbeB7MR
	MlcVnSZCAowFD9gU7BNv4CTj6NiKWQFKsm/J6XBdu45F0LiCV5m9NO6o1dlgxZQN
	Lbbvopa93WKpcafjuj2wEHe83q5xiobp7valqTKQRfEMM+sHsuPVmx4OWBSDzNhI
	oQ/lLXpC2IvTk0Qcx5nQw+pCrS/pDynDkWtSCf7c6hP8d9jQvKVVpdjg1ILhmxXH
	mtEgksxxjrwTg9yVYFVBXcpkJcmuv5cgXDNAXlVQ0pF2I39wHR2nim824X71gNpo
	0jwugA1DB3kdSZooO74v5YgB48oth5l6IM02lC1NrJ2pGXYi8G/h3Kw0SG4pWdS1
	n6g3MA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw88tsk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sat, 05 Dec 2026 12:10:37 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b46af583b5so374559a91.3
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 04:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796472636; x=1797077436; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RjuU1R50X4dq8cH1vwNg+E/TUmVQqdfssJn2JU102iw=;
        b=FLl3fUgTRPEfYb6Ol8rseq/y5RMr4ZTcGflcxvjCwmNXnJza7t44VpOR8WJXmVsHB9
         yx4WMamsg8vRAgmB2DBUotl6NL/Ki+CBX3HOAPPtpKgNwH1CoeAvoNh7Eln0s3OOYoU2
         Jv8Afrztv6mNyAZzrIiYTiWHR3iq0Iz5VMRrIFjbwpLKKaspOuC9BcPJEkDIW97kk2p6
         Uy0Q1AI9OgqJDM7NZmcgqyuBpqnQGQbpMtNlw+TAmtU+9ILIyPkH+0qzRVu0YAbcOQZP
         9AovwuboGWVEjXVlll2r+fyCaRQWsz1MK4ONdzRkHSEZEe/4KzU/NtzBcrzcAOAXRP6l
         STjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472636; x=1797077436;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RjuU1R50X4dq8cH1vwNg+E/TUmVQqdfssJn2JU102iw=;
        b=mL5m0Wk/vaIA8ox3HjOMgnVO7CvOHJDfgcCtk1zzPmRn0xRCN75q4n7DF4I9fufRgK
         um3Oml0DfMOiwsWii9jKHVguLfsCSnT4YoTsxdbvm9NmaomNfI4C9k3D1c02/4uIccZZ
         YHRkdteC/17V2Ns71Jp3q6OQWl2hMNSDdluxZOI1g/i4tpqpmLn69yXVHn/hx8tcmuPp
         1CzxttAX8r4pdWgC800A+XxOGkNzlSvcTDqLHtYM7q9dZPouqFagyrzY+W128frC/w1j
         l/VKjT36Vw4DFx3wNyv0i/cHlfp5vd0sAevsGUeraB1C+ZQc98zhAvs5GPznV0zzPN4D
         G1iw==
X-Forwarded-Encrypted: i=1; AL+hErFlknxyq6oRq9kizcxwkTQW23zll0EeeLjwymuzJVo3vTOGIgMF7a/6WWT0I8Rou7h9XNOJZMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhKsfYt5UrGmtchKjoeBNRp/Hirq4Ij3wTqQv38xs8Egi9VRt5
	PEMm+l+znlvdpQT1xKHZymjxJIg21jSoJLoGrpat5GqpEeM8G/4PxKmnkjApk+u8Ao86tKmkJjk
	qBjUpjthhDGiBTHgt45MpWuj1n2a03v3mIKQSIR6FcjtUkQqRTPmaNnnhNhU=
X-Gm-Gg: AZFdTZeiTIW+rPtU+1OmLtAKgESRZTF5SAwGnB+A6Y1EUpruEJCTN+8WQpTeuPOLnZX
	ilDP/few76shJ5KgMQdNU5Bel0MS7WImYaKt37vFDbAUknX8Pv3oi5HFeyz0hdCqUlG+amy0Jxa
	BpiVySOa34tb1yXeMqKXmQcL7drKqnhkqdjsBx80j/I0FI+7r0tr05Q6KlI0oaZXh+2NwAqSehN
	ncqnFqplNh7/0hfpHntS4bs6Y76pyI2HYklFghpHodMKdR2huSs2pVE8qHlvPYVz0AJr5+SQPCi
	mb33+CWdrjpXu9jLnHJ10xq2EHBGR+/N3Yllta/3KdAjUGlDF2mKH+amtu1QT8mQjCloXMWT9tG
	0qCe/WBLDvjggZ5ZJ4EsI4RPDFbPV6cNWDyIDxiPGgvGM1pku1FV+DlXZk/J3lzuw87TwgdJGWU
	yoz9fnz1mmuH2VZKsJXzmTdwQtkl82YS0RqjmY
X-Received: by 2002:a17:90b:2646:b0:3ac:73c7:9c07 with SMTP id 98e67ed59e1d1-3b60df5059fmr3871780a91.0.1796472636536;
        Sat, 05 Dec 2026 04:10:36 -0800 (PST)
X-Received: by 2002:a17:90b:2646:b0:3ac:73c7:9c07 with SMTP id 98e67ed59e1d1-3b60df5059fmr3871729a91.0.1796472636018;
        Sat, 05 Dec 2026 04:10:36 -0800 (PST)
Received: from [10.249.8.198] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm14563990a91.7.2026.12.05.04.10.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 04:10:35 -0800 (PST)
Message-ID: <dce6ba32-bd35-46f7-af6a-84936fa2b7b7@oss.qualcomm.com>
Date: Sat, 5 Dec 2026 20:10:32 +0800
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
Subject: Re: [PATCH 7.3 0291/1005] Bluetooth: hci_conn: Fix SCO/eSCO
 Transport_Unit_Size for HCI data path
To: Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>,
        gregkh@linuxfoundation.org
Cc: luiz.von.dentz@intel.com, patches@lists.linux.dev, sashal@kernel.org,
        stable@vger.kernel.org
References: <axFfOf7RbS51mN8S@x1.ze-it.at>
Content-Language: en-US
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
In-Reply-To: <axFfOf7RbS51mN8S@x1.ze-it.at>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0OCBTYWx0ZWRfX/e3rGDCpDNo6
 44pPswPU2i/7QCbFw7oss+OvsEor3ULXHF4S/KCAK9+4cGXNq8LGXEUVQ0gOqjoWrtmsvUBsWv0
 XcDrJAJiYXRWjiLYdLySrRkVzKhWjG0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0OCBTYWx0ZWRfX/djW3hPqgFaA
 YlMww/QLDwLPqZYKj5jTz8/thnp69Bz1AWCcPhxQU9llV+Kqu+9n1fBoP+bE5BEtpS9n06T3NfF
 oVf0abmM2ogHl0XtNhA5qVlifFEAd8fIMRTBkM24zsCWGTfy9AjXyIbNqxv1pvjke6bfL2vWM63
 5tQpZsCpuvlK4xfA+JpnYtxSy3LkNL0jPLMif3bc8rlu6iAQWUGQ4lJJ6dwe3Q4OMPporE+aBEd
 wfHkePIngnq/noeL6xCDKHxu+yRM7FY5EC3FoC85VZhx7oer+5gs3+Q8GVWnerCvSLnLzqcmMkW
 VMmMAITLslPjJVs4Dk6iix7O6DteM2Yy09pcvk4gj3r1/y7LT8CZU7HzMXdcAgkfrtvVBoS8BYT
 V55BgILxnT7192Px+4r+fj4tPxXX3Fv20D3QSkdnT7s6Vun9AURPzBYv91GWxHOaNP5IiffRWru
 5lOl0lSfY0tNA0c/fxQ==
X-Proofpoint-GUID: xqdQw3vfO7U0VoGt_PknmSMiBOVXX3ed
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b13ff3d cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=newrSpWusImc6tSTaF4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: xqdQw3vfO7U0VoGt_PknmSMiBOVXX3ed
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1011 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050048

On 12/3/2026 8:58 PM, Thomas Zeitlhofer wrote:
> Hello,
> 
> this patch breaks the HSP/HFP profiles (regardless of MSBC or CVSD) for
> Bluetooth headsets, at least with "8087:0a2b Intel Corp. Bluetooth
> wireless interface".
> 

This change sets [Input|Output]_Transport_Unit_Size to 0, as required by BT Core Spec since at least v4.1.
Only BT firmware uses these values, but we don’t know how.

1. Does the headset software include this change?
2. Do other headsets have the same issue?
3. Are there any additional logs, such as kernel/btmon/journal logs?

> A2DP works, but selecting HSP/HFP blocks audio completely, i.e. no audio
> input/output from/to the headset. There is no related dmesg output, but
> pipewire and wireplumber log:
> 
> wireplumber: pw.node: (bluez_input_internal.XX_XX_XX_XX_XX_XX.0-67) suspended -> error (Received error event)
> wireplumber: pw.node: (bluez_output.XX_XX_XX_XX_XX_XX.1-68) running -> error (Received error event)
> wireplumber: spa.bluez5: Failure in Bluetooth audio transport /org/bluez/hci0/dev_XX_XX_XX_XX_XX_XX/fd39
> pipewire: pw.node: (bluez_input_internal.XX_XX_XX_XX_XX_XX.0-67) suspended -> error (Received error event)
> pipewire: pw.node: (bluez_output.XX_XX_XX_XX_XX_XX.1-68) running -> error (Received error event)
> 
> Reverting this patch in v7.3.7 restores the HSP/HFP functionality, i.e.
> input/output from/to the headset works as expected.


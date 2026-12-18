Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615260;
	b=XGCe1Q40KHSSQjDic5RFBcu5ilLaX6UH9e3ozeYEFiOMpXlweouq1rzFD/OE9OUFE39R
	 SFrjK4kTVB2XsRIRaKLpOmJHHhLfnbu9iAgLDE6XbWggAJnf+Pb8Uiu/IIBvCYywIA3m5
	 m5njH0yWs/NwW1T9lh9MICueDcOnO8uXkdOTEyl7zaISzd7SEhkJNIefzuT+wBQb8YWy7
	 Y7R3HsSVYnW4nGqCcxVWm6Clk9dXtjsUOZNvoikKmdxZU5GCyI3LLkx/UdP82Xoizkbk9
	 K0ccEgCZcuo97lQT4CcmBY0cAtc4MfiIW7Me/O+4Ou2+Ru+JHjwACHAqIGaLRwcC23w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rFqkIO1f4mQkzvDMtIuekHUnilWLAnxt8X37J2B3jsU=;
	b=WAOepoGvYgyy928RrXS1l20Dd7ErbHaQ0F9bEnscOEy5vgtQF8x9T/gr5fP/BWkML1Nl
	 qxczuPng/XQwXAo43LuoCIXK7v8xMJMGL3bPAFk9kw1Znas8wX0beXczJHe7d2Ma1R7RG
	 TJJPajoIo2C0UCT7xgmEm7dzsPclhSXHnNWNzHz0M6E5tHnsUQWgIo45iimGsijJouFDs
	 DTY7TuM/DTntLRmRKVoEoqSic8w2vX+GPXZgBnQd9TFAodMEz513NcCJbQ553nP0mDiIu
	 WsvoGnTMkYLO5ZdW47XVdzrN2JQDUiGs5qYFG5Nz0VyFFtPHdtrYx3I2JYI7zlxuLFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NA8bUncr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hAmzzg7x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B040606A333
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 17:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B040606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NA8bUncr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hAmzzg7x
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFu5SA1661539
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 17:34:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rFqkIO1f4mQkzvDMtIuekHUnilWLAnxt8X37J2B3jsU=; b=NA8bUncr7zFPwR6r
	GqC3X5J1Y4fYgk3Y+POt/NnMYZjiaau7GtSDvZ6Qpa9E+YXVontojvFHDUscDxYf
	nkZRgbMFz98zHsdRxBjY04U7S4XK7yrQqwUQmvbQJ3STmD+gNbsnvBNwM95r1BoA
	+h0fkiI+/wOymLt2hZ2TKGFAxYCI7EdsjaSq7UWZuFtnRe1uWbMgDcauAjyFLK71
	6jp16nXnUimmg1p7a2yh8zAVkqgBsW9teGj/uh4029Kr5d4dtwmEKZnMIigWSRDB
	BRBctJumaPvjmqruSInwYNzq4Wlf7r+5jl7amb/223mj+gkYh2jY7QAFkRi7B6ew
	tw47Xw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve0crf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 17:34:19 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso2733572eec.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797615258; x=1798220058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rFqkIO1f4mQkzvDMtIuekHUnilWLAnxt8X37J2B3jsU=;
        b=hAmzzg7xugxVldqCIlSpkdVZCObwf6k8y2G6YLEGWFWTXaUsKnkod2FWWBVnV7KE+u
         A9tQXNitAl1Lx1CKIp/De5bj4JLjOkW0FR87vO20stuBx3EJ9QuV9ycPx2whmc0ds4E9
         sVqAqaMicLZb0wo2sp5A9/PR5cEZVE1oC3Vp3Y+57NooEdLSvepZ6otFRbvmzlrjZzq5
         Nxue3Xu11E7/2Bk9M9KrpJ/8/Fob0D4rcn2yk7yvHIoF+T3MjrjHQKVuMA5mPlN0xfXG
         c7N08pg+wqAcG4emE5KblgJmJHh0k1/b0TY4McjM+nQt6p3r1lldcRUfF4ysByoHqji+
         1DvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615258; x=1798220058;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rFqkIO1f4mQkzvDMtIuekHUnilWLAnxt8X37J2B3jsU=;
        b=FVNiXQTojKo6VUfA9NCHVpuadHCo9xtVXcGkFBXHMjeQzV8posURyXKwim5+XvozBX
         r17D5xkwd2lM3luINYvxte+ZKnlrGGE09LGbzZYNvEffuhyhNvoWmpQIaXgMZtWmJXSX
         AbdW5+AU4wYI0s9VIU7t7ZwwsWeLRt6HOmIQQMZ3H9dRsAPch3VQGUn+F9uLlpXOmCCB
         ayJLvLY0NYXPYgUU+E4qlBl9bJrl2Ths/M67zMJEyWNFV2MSuHWmLh+JQIBIOHARRpsm
         Yi81wMo99vo4RK/hdAoAuCAz/b8JxfjgxOjGfOpBEsF05x1V/WdPO9NCYfNCyJjO22MA
         m66w==
X-Forwarded-Encrypted: i=1; AL+hErGd6nwyw05RbfKEbZ2yVE+UigBHwLVqul9dQPevqUgwh3wVjNDU18ymmScp4PfIS6DNnPQDe4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmXnF2n8fZ2hSM6OzUEKjqSg9MGu9T1Kq56Ae5TjcXLq6wLrB5
	TuZCHmv8gHvjZi804VTsVNjm/ai2BslI1WcuPyuKCj2ptIHm863YIgRK48k05UD7gYLvJQGP8a3
	xnFrUFUJlIeiFoyD83+vMGLt7Ugz2kraVexYFCny4yLLZK5HOvR1acULKuVdWlPU3y7g=
X-Gm-Gg: AZFdTZco+ooPzlw1p2wGlL7Whhwpw0gybt0Z5EJUnl7Ni1ZrbYGHEiYZSHkitV+ZqQe
	EQ0sx6Ufq2XCspeRyNwuy3LyK7mZIrQ90cFh5+QEOdQGxlFJLAD9AVp66sQxyaAGTUOp50cVG2K
	8Xn5s1+Ecu0DgQwc+aIlLtDDTnchpgUjjczjqypVAB7XlhKFUNlraOXjS9oo326KT4JiEZnpbjo
	YuKzTyQHQAdXzzZT1Y8spMlldSJu5mkVf/iYbx1lVwIJ156k9d/gnCUzNBm+Zpdgnr3SNc2ejr3
	n96FZVkG54oszFvkvzpcrF7+SxbQ+UrQSdTcYa3ivsJUwxtZiZ4+hZlv8qxxtSFAMHv6xFlHYr7
	yN+ZF8OaBmsZ5NRkhjypUxGF5L6/g1t6lgI4o4iHolCdY+ukTpn29ZDVmX4F8u6DrR+WHlp5UDA
	KZRivipkEK8e95rH4mOGhP59eStfvrkKH5qw==
X-Received: by 2002:a05:7300:324d:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38a8496dc1fmr3924442eec.0.1797615258105;
        Fri, 18 Dec 2026 09:34:18 -0800 (PST)
X-Received: by 2002:a05:7300:324d:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38a8496dc1fmr3924413eec.0.1797615257535;
        Fri, 18 Dec 2026 09:34:17 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5a05ec8dsm23743897eec.21.2026.12.18.09.34.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:34:17 -0800 (PST)
Message-ID: <0c8bce73-43fd-4817-b8ee-5238b2865e6e@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:34:15 -0700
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
Subject: Re: [PATCH] bus: mhi: host: pci_generic: free saved PCI state on
 error and removal
To: Xincheng Wang <26031212453@stu.xidian.edu.cn>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Bin Yu <byu@xidian.edu.cn>
References: <20261216114735.115062-1-26031212453@stu.xidian.edu.cn>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261216114735.115062-1-26031212453@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b256e9b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BWQC11sj8KLq7Uw3elkA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: -AFzpsuc3Oohlj58nSYxBgy2aIbdP5ka
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfXy4tpx3Mg785X
 72qSgkZmpcuG999Y1aFuROwQOZlKaBV8k0c17O36AfQUks3zkMkepq/w4nzfuxKwrqyhPAgbEYa
 kuHzO5uZGNHQ89pvxA2NDsb1q380HI6nAdavbegt6EsI5Ez4D30gdEpGo0VplF0vdMT4QH8Mhqp
 DbrTsIdx9Ww/OvnSxV/XCsuKLjskOVlPb0jFn0HNQQabvZcKLaUr+O8sWcQczFaDOhw/0rOqPfm
 pWRzrg2wuX0X6iZ8ZBU+QSKJpY2mZvWpv1OFP6NuIbg+ERdMa6pXpeRjmGJqFWFRG/1DS6pCBgg
 iUON5ONJ/DByycsaeMH8TSI5xkqxlj8jT3e8teOkTVEj99LnzVy4b0Uwk4CeuxF0pSIgUi8wUNb
 ZSEWbr0QgUs2z6vR0zBwEYjxOvwXFtS9RTGOQH600tzd4N0+My+jSsEadCzchxIpGSXHmWJ/kE7
 /3PE8uDXjvrRosghZSA==
X-Proofpoint-ORIG-GUID: -AFzpsuc3Oohlj58nSYxBgy2aIbdP5ka
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX3yOirER9I7E1
 wSGBOt+1I8G3aL5kf6vXxEGBwqv0PjHtGjLTjrv421LWm6dB+eobU31D9iglyzamlfMrLeZcmm3
 uX3xNu300hG9Xvny+JOMwl0P823wpb8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180069

On 12/16/2026 4:47 AM, Xincheng Wang wrote:
> mhi_pci_probe() saves a copy of the PCI configuration for recovery
> and reset. pci_load_saved_state() leaves the copy intact so it can be
> reused. The driver never frees it, even when probe fails after saving
> the state. In one test kmemleak reported:
> 
>    unreferenced object (size 96):
>      backtrace:
>        pci_store_saved_state+0x100/0x220
>        mhi_pci_probe+0xce1/0x1510
> 
> Free mhi_pdev->pci_state in mhi_pci_remove() after unregistering the MHI
> controller and on the mhi_pci_probe() error unwind paths.
> 
> Found with syzkaller in QEMU. Compile-tested on x86-64 with W=1.
> The fix has not been runtime-tested.
> 
> Fixes: 8ccc3279fcad ("mhi: pci_generic: Add support for reset")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
Reviewed-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>

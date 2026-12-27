Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798331599;
	b=qMdZuc3q0hZs8wwNID/xnZ3Akhe6v3yAzXjs1CI/xwTEus2ZA1z6OrzGijT/ZtNk3tOI
	 Gbf1KvOdzHWOrCYPluEitIWzRpxaUPHHEQJc6ca1ZHymAEbtd6Nf/crySpqt6X9adO/QX
	 IM5QtwQzZgW65XvbVExJi8j0s4/45DcnIaRy1qnMWOLGp0qmFeD3Z1HcuI+K7qM/BkxI/
	 jv2HRLX3PUiVA1498a3YShc/EMvteIWFbxD4K4IYelg1iGI87KUok/6oqm+n0Av5wdBpQ
	 So/54n1rG5gYscYklygCPrpmm/qsQFBY8smPqdIUZkilAjBrj5qyG99EAS54xl6cbeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798331599;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TUrW8oLTW82P9moi8g3yAAGkVDIAEY05x0mo+SsFZO0=;
	b=EAWqc3YGkq4/SibSgfDxFEZdwxOBJ8IoFoXInYUdaNumlIVcq+T2lH+Y15Ap56AiTDlC
	 yTFm/y3f3mJ6x5xfibXuT3qL7a1sFSOYFmvI/ueV8VJxMqnCu1TmiV/YmGXKsKOrrZeQw
	 9oa/jGxu8xybwP1RH5O3j0Yhbl3OjaBdnSXtcc6VkuntmOnTHokcF0fb6w8AmDrqOxezV
	 jmJ/OVyAYIhFtKpIKG2QNPeczjXHJeF1ES+rNrM5lhj0IK1jqov8X95VrgLe4huiSTE7t
	 977HNYEKm3wt1ktIb2MCJ7LSsYHrAAqlPugAjgcPfZvzQWgl8C+vTPb8PotgvFt/lZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a+FVYvQw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ZH4X/83Y";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B654606A320
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 00:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B654606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a+FVYvQw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZH4X/83Y
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQNv2if3771964
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 00:33:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=TUrW8oLTW82P9moi8g3yAAGk
	VDIAEY05x0mo+SsFZO0=; b=a+FVYvQw2cj0qYw1s/YTtg9JR6oSwLbc+sDYgweQ
	qobzfH92A7Nty7NN8eQRJSF6bP+gU5vzY9YZ9wtwh3eB6JSQdJAkBMkr8zKHMTk6
	BCm83JbGPuHEufGkxZCeLevwSql57l66kF3XiQ+xlPaZWkN61tFR8RyNbIcbGrax
	1ym7ekMpLXwKYS9io6+RtLsLtSUJlwx+eRr/yMd1d0HsanaK5WzYNT2XEqDsTV6n
	FfJHlzFJNX1UlCdmTdkzVZB/wriinLRMnPjHCOB8FAhVOc3zxrjtIAw5+hJfSaDW
	Bd1V2Bgd/Gt1xLc+DZAuqBpzixlRvp6fIoABxJrD2A7ysQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k69pbw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 00:33:17 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9538d0fc59aso902856385a.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 16:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798331597; x=1798936397; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TUrW8oLTW82P9moi8g3yAAGkVDIAEY05x0mo+SsFZO0=;
        b=ZH4X/83Yy6Nl1/c6UDpo2EyXcehWRXiE/+Hsim0RmQWXwaeeRc0SRftToZX7k87kfG
         OQcZVPkUmj95+Hyr/+QZF5kPJ/7zgneQ+fDCBXsFeZZ8z+CeCmi489wIVmaMqrKYxTnP
         pwJeYl2eK09fTMcjCrKGp7+yuUf4sLpzWGQxMMJRqIH98jIz/DkwCLX6wjNyi8qe7n5p
         1rdYdhbFwPxC3IfwHa8gfDhqqvZioSb1XtNHVk4uqHFob7ogU9ZhoJmzCC0F1rk4iASJ
         o/7LE8kouPn/4l7MkzC5vEeyCRf/rLadY3OD1uqLmAOzVXZDRoqfrPPOxlI036Dtlpjh
         mg4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798331597; x=1798936397;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TUrW8oLTW82P9moi8g3yAAGkVDIAEY05x0mo+SsFZO0=;
        b=C0Srs2kHWE+CgGStb1tKz6LaG05qqV2vUgxCQbDrVyFJ5Ajp4bmKCN0XbyMJOHZTRW
         kuj9CEtSp5mBMXmtq47TS6a63xsWXOzOouHBBDtImVKT0PKQzE2Wpzc5un/SE5sn3B1t
         6ZmUYAwPi1XRQiBV+mRu55U1omfQNGknpZPWhky48G/gof2pESkt6JEE9VQ4gIPtTt4D
         AwUYyh4AVSUPqoQEYnOaJJZlvVAT9bkkcddqMLXnMVSWe8cvkY+0pdVnX4P7S/64K43u
         9YeFybegzRHcXvuhGwdEXm49EUCtX0L3P0SkD8IVLRhHpeK2vhwhYDDse79pjjVTdgtF
         MlGg==
X-Forwarded-Encrypted: i=1; AL+hErGXmlXprYGSmb3Vi9L1Ku0jgK3gZTFnWlhvKYRA8Yja/bkCWTu2+gnOAUByFefJ+FXJWGgK/AM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMxCagVEjYzuHN2WjFi9Pi9dHA/tmmYiPLxSsGKKxLjGFuo8bf
	ncWMsSWAoKg8i3WKHEid94mQLNSBY9LbmXBbX/220C7JexVFVZxbd7DDA/fUDSt2PmQ/NQy4ClX
	YMIv8MyFGqFsUer7JGXexipMlLdxI1iavV0aY8LXVTFUChkmbEg+IetskdVw=
X-Gm-Gg: AZFdTZeqXdLW+14i/g5Jg/o41qowgO8UnhgNrUlKZrUnwZJP/WQ6DJXUyaGvmDrZzTe
	GhVbY0WDdun7sX5MyEf6sPjTLg6fo0LALKt1xaiJAeiXU6S1wvQD9H/geXdZr+wAkG28my1BS4N
	4k6eY5padwM796sSBVjzZQds1/jRuYjH1agApndQ093LcmrlPy1BHQ7bizb3SggKnlCkj+2oZxe
	MeerxrXQk5cy3DV1+worZeLxw7JSveGetAoJFKNsYAhjNy+yR639IAsVPsBlmrwTXSPJ9ymwy6+
	6z3RYnvdasN1HPzUEj3UWzH6qDPMB14gahgaI4qw1S91zXbzx0SH5uJVleuWSJdUA0y77VpvpcL
	x7ekkg2u8UR9rrT/WUWxIfIK2meH4YlB5AHhXWWaGRGEbwzdIBZ+F8sOF9lYYWbno4ZlPLHzLjn
	rFO2fC7OhXsbZFLlqtH1mBkj7b1R9QvfAz6QSxiMcIHwPPoKNhqdou+jIRyBUu0AW3JV+A4XWJ
X-Received: by 2002:a05:620a:258b:b0:954:9838:2264 with SMTP id af79cd13be357-9562b26849fmr3042174185a.13.1798331597353;
        Sat, 26 Dec 2026 16:33:17 -0800 (PST)
X-Received: by 2002:a05:620a:258b:b0:954:9838:2264 with SMTP id af79cd13be357-9562b26849fmr3042170585a.13.1798331596861;
        Sat, 26 Dec 2026 16:33:16 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d6842sm4364571e87.6.2026.12.26.16.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 16:33:15 -0800 (PST)
Date: Sun, 27 Dec 2026 02:33:13 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
        =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>,
        Andrey Derkach <gabin278@gmail.com>, Gray David <3059305632@qq.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] misc: fastrpc: fix use-after-free of fastrpc_user
 in dma-buf ops
Message-ID: <x4rwohrpplgly7gdyin3excdjszfq33omecq6flzhfftqi7flz@5inlze6on7wp>
References: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
 <20261213144138.99522-2-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213144138.99522-2-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: B9uQ-IdH-TS2PfkrUEwXtoFH5aemSI6U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAwMSBTYWx0ZWRfX1BIVROETqLQU
 eL5qVfO80vIA6zU5ZcPvMT/gQhpereL9lH9FGJ8YIz8JL9pdwTfT+/nLuL5uXAAF0e83lmdSC0f
 tVeAf9SuiRypYMSHx2WJF0FAsXeKiYg=
X-Proofpoint-GUID: B9uQ-IdH-TS2PfkrUEwXtoFH5aemSI6U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAwMSBTYWx0ZWRfX1J0/1yYgau/J
 crmtp5Fem/eyf31RBfmqBnq3ukDGtREUA++nbzbFV87wU3CcsLeSsxf48Gh2UpUAWNhUb/vtp0K
 pZfCZ3v2MJchvY5ppEnFJgBj9MzvdAocKrzHc+tly5a79AmAOMzEmblEIY4D+xuJGMTp6UuofMs
 IYQfLHy3ldFK71+4htVM0xtnFBzS03PfTrPhyCin6JPnpQgkvwcJm7FyIrwi2eQc3qZTl/KdwKo
 b06DsUkgRPB6ZgAD3TEwXQh9iTIzvchHr+GCRT4TMdn+Lim/oheqmBzlkguW+HU4j7YbRNCR6i9
 e+TC3nDh79g2Ew7um8D7x8mSqr1fmpzP9CAO7VhStLAHzc+6FEyZPy1TLQFlqNIIZoKCqWBPGDC
 +oeuB4x59zwsmjgPPWIYE81qQaWOOzkenRdh3cpJZ72Te2TMm9tJ1F9XpcT2zOKB/A3+0y4orvu
 R41ucHPfyJtGuVqE82w==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b305cce cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=WpZiZIXuInD2bgGw8VAA:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612270001

On Sun, Dec 13, 2026 at 10:41:37PM +0800, Shawn Guo wrote:
> A buffer allocated with FASTRPC_IOCTL_ALLOC_DMA_BUFF is exported as a
> dma-buf that can outlive the fastrpc file it was allocated from, but
> it holds no reference on that file's fastrpc_user. The dma-buf
> release, attach and mmap ops nevertheless dereference buf->fl->cctx
> to strip the SID bits from the DSP address. If the fastrpc fd is
> closed first, e.g. when the remoteproc is stopped, the dma-buf release
> reads freed memory:
> 
>   Unable to handle kernel NULL pointer dereference at virtual address 00000000000005e9
>   ...
>   Workqueue: events delayed_fput
>   pc : fastrpc_release+0x34/0x70 [fastrpc]
>   lr : dma_buf_release+0x40/0xa0
>   Call trace:
>    fastrpc_release+0x34/0x70 [fastrpc] (P)
>    dma_buf_release+0x40/0xa0
>    dentry_kill+0xec/0x2d4
>    finish_dput+0x1c/0x90
>    dput+0x3c/0x40
>    __fput+0x110/0x2f0
>    delayed_fput+0x4c/0x68
> 
> Taking a reference on fastrpc_user from the dma-buf would create a
> cycle, as fl->maps can hold the same dma-buf and is only released when
> fastrpc_user is freed. Instead, save the handle returned by
> dma_alloc_coherent() in the buffer and use it in the DMA API calls, so
> that the dma-buf ops no longer need fastrpc_user. Remove
> fastrpc_ipa_to_dma_addr(), which has no users left.
> 
> The crash was seen once on Nord Ride when stopping the ADSP remoteproc,
> among many test cycles. Whether it happens depends on the dma-buf being
> released after the fastrpc fd and on the freed fastrpc_user having been
> reused.
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Tested-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com> # SM8150 HDK
-- 
With best wishes
Dmitry

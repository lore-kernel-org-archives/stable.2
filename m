Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499833;
	b=EV9wSh2gSLw6N8g0UaFZz07Qb3Hu6+vlO+LTHIiS4YDAgIsfZn+O1vuntAsExv0diAB7
	 rLU6TQOdaQHy4byiqJE+7cenAMpTkXrVYWP5WhJMZ9tc/loXoLuQ6BGgXJULOYm8F64+C
	 A2ZikhG7sGWzqNzSAAdZu4EcP6MHSFG40dEA83pc0BMCNHLJh3N0uq5Oww23SexHWZbrc
	 R+k8ZU2/mcNkO10hwxCgWTWGwZWsEBVQrUzmG7ywB2PzlN6sLfzSdyu2XtYnlSzGXbEaB
	 vi5KzbJRI1+qodvls53xPtCabNanxXox44x06A/l7I8teAj/wT6BsovaHniCQCb7XNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499833;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/hXr3VsdhjsrA8HXp6DdNcIqFk38ZuUShzIyDKezxq4=;
	b=RSEzDWCFOTM7u0b2DLDRGQYvZLEwbxo2IE24tSGEM4ZIeuQAB6bf9SQaiR0BmkCafEa/
	 XMmWT4E3/LWVNY7TaUQwFJrA8zaDHdULe5AqbDVmQD17kErGMLBxdL+QoSSzuB2MAv3NE
	 +odS11VlufJOJWhxvBwDHXHwzcPYqL0Wbb/lA3l+Vrd+6wsAUC7kWTeyTP7HQp0Mr23hZ
	 GoLkEPb43dBG7tzOEL/ph1EYkaxBbKmzr0gq498ndV8YE53uc4ZUaG7gEUcb3uhDg0svP
	 9f8jr7ClkIGkdLO/mvpwJXwcQguhx4Zdl66rUgd3/MYBElVwB3X336fesPBuoJIrkSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XDHXuHwL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dcAXdbUh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77779606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77779606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XDHXuHwL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dcAXdbUh
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bnb21859756
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:30:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/hXr3VsdhjsrA8HXp6DdNcIqFk38ZuUShzIyDKezxq4=; b=XDHXuHwLG5aGzQUa
	t+eWxnExcybPmI17diaumQKPzWeuoK0NPpSpBACg/3iRIzLC1GdbK+V2fnHMk1n0
	8MaG8ZwVS00pJCoNzcUYNKHjoLzDYBNhI3i6ljJvok/CpVspQbLcvQ2tn9KGqPBg
	g7k31KFtNjgtumbguz5CVbiDx+/ij037hlrXt65wmalV99Eo2LHS+P43T4wh3JB7
	IJM5PzFFS41AIsJG9iW2qjVfWfvGjZByabMps+aFLIQAXhNers69NJwE1S9t7fj4
	jYdFnMRMAmltj+cA527d0TawRzTSww4S9K6gZMGnzlDFczqOP8BKCLN+kr1DHgHM
	dJbPiA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51chxwv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:30:32 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso707265b3a.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797499832; x=1798104632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/hXr3VsdhjsrA8HXp6DdNcIqFk38ZuUShzIyDKezxq4=;
        b=dcAXdbUh/kkVUuhKJzA+YO1wle3i4p91wG4dvwtEbGBdRGT8HzPEGaRtwcmR1Ggdgq
         ZKd2v04qiBBVNfPrd1v+qlOuUIgjspgJ+n1wMu5w4p6wfrvmkMp8l5nc50zUUDucoNoZ
         Db1sCuaCW70DmRQb65LlH9rKinwj8MAGz3Fht1X3t6CBAVyMXOllcmNP4pn+QvURMwlF
         02FxpfRR1zx/nuC1+cbs2TdyHfeOHT1gIqJXeVpBM6v1ppk8T84PMxi/mSt7hYyzkLl0
         ycu4YSTQ8fxuQ13VKB4H0BYtIWuldpNNkOY/MMMiRggChAYfTlmcFS/GHIf6gZigcvve
         vh1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499832; x=1798104632;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/hXr3VsdhjsrA8HXp6DdNcIqFk38ZuUShzIyDKezxq4=;
        b=Z9qeFG554ndc7KKON9WKHks87LXhjJLZ+3TFpR2p8KTYK36boKXfG+DZO0ShDPTDVK
         hs5PIR8poO7H6vVzpTFZNBIrTXjLR8pzrRi7slBq8jptq7BerLjpG2q91T8N5HPeLC8A
         40gRcVGK6kwM4EvNYRmPb8kwH3fn1ZIc5YV2SX615459N5EQPk6uz9o42Zq8B4J7CNhE
         d1vnmU0AtRUMpVTt6dkXOFVh9FK6qNTwlgJJh5Oa4VcXZEDAnu+CdqHShjMFWOHq8Dsy
         H+s7JKo3Ef/IdG1Eicsp68BJZ4uYkocmjpX8uRQADfiSYRq4+1pzhlMSqoQXYiQ6aomQ
         O6XQ==
X-Forwarded-Encrypted: i=1; AL+hErFNUvD7T6s+Nn+fcC9h4Bby4YVssIbuhddwDqTfkKDu+1eSUVhRUa9Kv9tZ1VvhRC2oB1ZxEQE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvB/OFC8u4JCfN3ygsCu701yqjSOJx7j9ZUfSiCt+7dJK/3DEw
	lEadXJOKzoztR49Xhx8ja4HdkzFIq4alWfHVJm9afDcXqr+8m3t/GmoJ2uVWwyyN3HkADgJ99pr
	zjzYh8TbxZWXfHAR7LrMY7xWBBZjN9P2ti8xNjNDlZYgtkTjXHWFNT6siwwU=
X-Gm-Gg: AZFdTZdupLOD+h3Gv53TGEZkGVtTJNIowoJ3MdMuhGyhd4rd3Fc9fs3RXMfsgdPe2xX
	dPUfx9g8jrzhbcvC66+SpmxsxIKPXRbS9uV0NpBbB8lbgiWzYf9Wkg74y5/Rq0HdY24myEU3S2W
	OCoK2cH0HdrEQEFkvHvvElf4Mx1tlcEhnNSFdyAuz+vkmXamOEu1TcsJCtVYSl3/1OO9HjwoHdH
	a/PKz41szn2gO1ePWhGlIBo2B8qFz6hMJqRhp9A9Jvo4D5beiwG8PDotGPimWxzmdOU+Qo6y5GA
	fMVTkfKpygGb+LNlI7jCaZJ9AcJgqgccFgB/AirwLKL80wo2ZxUQw/GASfATlc8wQ85Pzu20uFo
	J67GjBCgIqvnW0oHn3trJAa2PijZqDSDlaIJ2MryXMxONKwFTz8in/gJBDl4xRQJTkuxUxArGCv
	M2/1MOIXXQ3e69
X-Received: by 2002:a17:90b:3986:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3b97029eb05mr1178898a91.49.1797499831766;
        Thu, 17 Dec 2026 01:30:31 -0800 (PST)
X-Received: by 2002:a17:90b:3986:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3b97029eb05mr1178858a91.49.1797499831210;
        Thu, 17 Dec 2026 01:30:31 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b945e30ebcsm5890099a91.1.2026.12.17.01.30.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:30:30 -0800 (PST)
Message-ID: <1071b72e-754c-4dfc-b929-4cce6e283e0d@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:00:27 +0530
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
Subject: Re: [PATCH] misc: fastrpc: fix map leak when copying the MEM_MAP
 result fails
To: Yige Jiang <yigejiang86@gmail.com>, Srinivas Kandagatla <srini@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        Xuanzhe Yu <xuanzheyu6@gmail.com>, stable@vger.kernel.org
References: <20261208051052.18332-1-yigejiang86@gmail.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261208051052.18332-1-yigejiang86@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX2/XbOXOpvvm3
 jkw/OODkY0EtmezwOxdzsbH+7JyZGmMNe/9IW3qu0Gvts/k1+oHEUsJmTHHJ/HmXWUcYB7yyntB
 8f2BaTpU2wY6AR7TPI/ghW8sEAU1TuI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX8tnBmeM84Ja4
 AHYpUZt4ccOFTdfporQL1ThNaPA94QX9jcZp8xFSyK/+Q0RNEB7YT2M7wD7Y1rNiRxGwtkQGLBM
 MvHTIM78+JGpuKgi7G1tCqE0ynj5D/20C6si6vm7Th6BN8x+AorFGlMRMb8s59NfVNQoM+9aTs6
 cW9duiFfPCX0I3lKcERCEuVD37uvvRjSQDVoWdgYJD3pPp+5I8ZpTjGNmvrQV5qbZOO0VKRShXu
 D6dmYXJJqkh1XD2K/DaUyUmV0yPWjUG62uTQgbnOyLlervbHR7f+nmo2HEH6rZ5SmEVlaY0/K4P
 /KqgxYeJavach8Rfg7dUzEQnsKiplaJhQBhGmrKqvbKGVdqxLNuiNUne/ds3FfXrJy1ybCmUXgO
 MUqw0CftnJeWfxTMExLnHg1AwKq06C76rucJ6fYnE4OfP65b7/08sZwW/KssjWTXmcos0/6w85C
 6vgQpb80W7Do64kZ5ew==
X-Proofpoint-ORIG-GUID: 5Q1MVaDFjTGG5M4cKCFFsZ_y2-ay73Vw
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23abb8 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=QvF23oJP25ZzjxJO330A:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: 5Q1MVaDFjTGG5M4cKCFFsZ_y2-ay73Vw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170037

On 08-12-2026 10:40, Yige Jiang wrote:
> When copy_to_user() fails at the end of fastrpc_req_mem_map(), the
> mapping just created on the DSP is meant to be undone with
> fastrpc_req_mem_unmap_impl(). req_unmap is zero-initialised and only its
> vaddr and length are filled in, but fastrpc_req_mem_unmap_impl() looks
> the map up by fd and remote address, so it searches for fd 0, logs "map
> not in list" and returns. The DSP mapping is left in place, and the
> fastrpc_map, with its dma-buf reference, stays on the list until the
> device file is closed.
> 
> Set req_unmap.fd to the fd of the mapping being undone.
> 
> This was found by an LLM-assisted static analysis tool under
> development. It was not reproduced, as no hardware with a FastRPC DSP
> was available; the change was only compile-tested.
> 
> Fixes: 5c1b97c7d7b7 ("misc: fastrpc: add support for FASTRPC_IOCTL_MEM_MAP/UNMAP")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797869735;
	b=jBEgPcFoJOFhmMZaB0FHGDtFMb1RHIE4qdoOJJHMXUMSZbLOOmgm68aT9gGWIluwQ15v
	 XHfDlucTDhlLSeVIuH2BNDPb7FRyyG2eUsL5H1whUqeTPS3ZRzlXliC4C2uVoyt4poYyi
	 EPzZEL7EGXvmVNJqikiHAtYXJa1M5yX3l9bpQXgJao8XQqLZkvxZ49W5vOUQdjgK4eeoN
	 MPnZ5ViL8BugUHJfhgMkwHUV+5CjdoflhGixqyKa7XYVo4DwtwcJ2NUWviVWJt7dcd2cM
	 3iUVGOd/8ZGKZ8ROMJ2tg72J2SDXXsSGSuK2KDFUQd4VlwRirs5ztztniHaTt5/kolw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869735;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iVHLtW1ghRPDoQFOTemMOGLv/eQlNQeIp56EcXQQh5Y=;
	b=3B/4Lz0zQRAln5tu5luobiz8z8zlMoukWqHmM2aOYSHInBZXjxghkps6LmNnD9kXJt6X
	 yUdLRdfseik1fkQ+LvGw1A96tn/hJ/b3cZeHN0yqSNweBTteCW1AtMqWXqhYe64oBOe7y
	 j/WKBIFWRfQpafqK+ijRwE3LAON5bOwHUNppP85wdewlJOm+XlPWBmk4/X8lvElqXiFNb
	 gdyY4Q2XqDfX0UEC4GYRNCCY0iO1mlIImrE79svVHXG4TEMb+PLUqeU0xG/D4s7JIuL/O
	 LQ2W1OdzZ+/o2fMh4Zobs7GFHTYKT1wO6uYuac20TKunj6Br6ExDHHhE1hdLUlwoZ1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TSMQwJEk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YQc2Xm1e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F14D606A334
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F14D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TSMQwJEk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YQc2Xm1e
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQZFY3995764
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:15:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iVHLtW1ghRPDoQFOTemMOGLv/eQlNQeIp56EcXQQh5Y=; b=TSMQwJEkU/DtL5ow
	nwwBtdMKQZkDhhpzKrnOu/6gnv6yHoNBT8SAc9idAtWIpngN3bOXWqQ+H42m+jl9
	9L7JhJsdYQSF0fXWLKbhXRXoFvELlzcr7ytTFZQdPvVxzQInIu+u/aJf+mrTPXrh
	aK/1q8+xIT2zGrnrgYthDrE8jJdGAarCnB4zfrNJ/88Jvfg7RB+5Zl1/kB5XiT2q
	2iy9Aufe/IKXDJ3nIYEnl+zpz+lG0cMtYeY+aZ0GnhHlBdDeb5lBaco7OGPNjRyM
	zx+IX5Ts2C6swLNwfOOt9boRr7Ozyj2NAxwOHOKhhv3AwKUSrJG3nc002D+vYJJv
	gn/BfA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyh0e4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:15:33 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9531089004bso67547085a.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 08:15:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797869733; cv=none;
        d=google.com; s=arc-20260327;
        b=Sl/CYhHex3XlLIqtM/uj6+IhuP81Yeb1lVxW6yYu1lGW2jxOSnCDmSrhiSCzh2uNJ9
         le1wwxgW21afv1F3Ee8b7wFHLEl7KRU3haouy1xEVtc1SlxcCJkBZISwIOnd28Z3JyRp
         4d58UbqOt8KHdSzMkcn5U9iHhVGU7nxxrCNGfDsOIBHU8Q8m9wadD+q1d5ZBIwr40xRx
         N3jdTZ/KBgpP7Olp4YOs4Qnk25pqqtcs9PfLKXV4YDSLGPHGhNztnStVjfP/LA2HOZDN
         ENgbyOMPYYH3J+H1RKkl+ASAiC0MLACNmqVGol16BObZCUtb6W3083sEv2EuEk99uK0R
         sWgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iVHLtW1ghRPDoQFOTemMOGLv/eQlNQeIp56EcXQQh5Y=;
        fh=VbW0n5oLjA5O5uY4h+2wNhzbW4siYDcDb4d3hry3jVU=;
        b=Qh9rocelUOzNm9S3abgb2I5KOmG+VLUd9snXtPVUD+2ddCdBjggUCZ8I9kqZobpgnr
         KMKSTpycQO8GUBKhTbY9W+0XLsH8I/aK5pkG1TPxyKa/4CN7NNNijhIn+B3bAHqH1MFh
         wSl2lxf86DGCtpJmaXhAElKBFVzghrI1oxbYLlPO3yZKw37CuDrufPsS93zxscmiA0f4
         L6ZHANgVbDHIMDWjLjN1h7A/mpQSPWfgJ/MorEmDjYKrE+3v5x2918sPie3U7IDhPz1X
         OzPb0VOSyrYRBp+ZnMZzWSPNlgrFPbIcMfZYSUMOL45CwqcaIFdRgH8oUC2b7J8hLV1u
         NKRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797869733; x=1798474533; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iVHLtW1ghRPDoQFOTemMOGLv/eQlNQeIp56EcXQQh5Y=;
        b=YQc2Xm1eUujE1mhDQ3swPcchl3E6A1JQC9GImQRREkusaIoRR2ef+UUwdpPL3QuOZ6
         YRdSjeWMHCYiEjWJ0NCkaKfgc3qAzcuhvOnYgrcMIUNSDbXbEBi+yRmC6wLq2nTZJ+5R
         luDz9wdq5wbjOmjlxigw7GXTvoHmKniDtWIttGxv/euwdH3lOK6y2loxkG58n8hG3OaL
         iRwMls2SWfGd8o0pWIZUNShdxXwkzjepQsVHwbGRKJ5chnK7IUUh96yk0PUU+NWs9rQS
         P2Yydl07yKHd6VCR6K30UErrGgRJoUIJTZs8K7K8dUyuvnxcsV7VVwbuz6qkQZyRIayQ
         eGRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869733; x=1798474533;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iVHLtW1ghRPDoQFOTemMOGLv/eQlNQeIp56EcXQQh5Y=;
        b=FcWZaHjUwAF7I73zywY43UezC272MSqKFVSPOZUnb+RmkY33AiOUniJL3EGCq2LJyo
         NSXi8lUKSYQzF7UokrYOw4Vq+toDqJVXOKW9Ct3M0BaxtApOpdLU9VvHYplV5tlSPunH
         mvpJJfKECBuog+DUzOM2vieB5mVkeVZ5q36ZANbfOXf2HjPxaMjI5sjlZKwzew+Ir13n
         gnskpmZeBS6d8myp3o36uDT5eGZ3qPffsWYOucVvRn9gMQtuK2p919n32/e3U4uYwXrS
         6mnIqxpTQETWS18Of9Pz6mfBez/6+hTE1Kz6x/p91rSIxHFd3G9IpXXMUqDe0SQ3scOE
         EJHA==
X-Forwarded-Encrypted: i=1; AL+hErFjTiRlrB9A1r7WBfGuk24lnt+R5gMth2U5/FcQy96KZmqVjBpm6sGWAbDKEPFAxjhjh5hroZc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdiGsBiMVkaBZk1dyfaQIPPYr0thvS+OLnp6Be4cdLCtGePItA
	JpmdknzEhfY3HCXtADMA3ZHqTC56Iicj0KTbY0hQm/vHwAtOeXYRaJi6xAv2hI9fUP2CtdXmyAt
	ne2Cyh8wCIFn0pY5SKGuO8a5neBAcWahGAdATx1tgLvC1Xo5DnzV1eCKHoLR9ZWgoczZhqfywn1
	U8kvT+G1lnzFa4r2cEXnkiUt0kVVLuDZF7Tg==
X-Gm-Gg: AZFdTZeoRa2Mb0EF3RcOZwXeKe/PAq6BnkyT2o2ibSlGvXsu5G6fprQJfqGtLUe3esy
	xCNRHNl0sUL6BJeXGoHIPaS5ZPI5GlGG0gnUYom998UuozF9UY2Ydi++EPa0t3/Gz67oTQ99Yoa
	6EC073dGkgFiV0iSb2OQu7U1REeqLEci4RKH3OugfqySffE1/GEeHYWI2ryoAsyJtyGGbyOvvbO
	yrlMGg+fGCgms9Aqtf7yKmh7Tg9DHx2ivRDvUXHZkMBx5picpNEENJeF8lo88LGbMHhUoPubp9A
	KTwikvxuXCJQ4lXxkDEpoS6al5FbMLlsyv/w+/c=
X-Received: by 2002:a05:620a:3193:b0:94c:9bd5:fbb6 with SMTP id af79cd13be357-9559f3b887fmr112892885a.21.1797869733292;
        Mon, 21 Dec 2026 08:15:33 -0800 (PST)
X-Received: by 2002:a05:620a:3193:b0:94c:9bd5:fbb6 with SMTP id
 af79cd13be357-9559f3b887fmr112880085a.21.1797869732568; Mon, 21 Dec 2026
 08:15:32 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179474327647.103840.9539614513141118915@seu.edu.cn> <179474327837.103840.1575327107966587170@seu.edu.cn>
In-Reply-To: <179474327837.103840.1575327107966587170@seu.edu.cn>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 17:15:21 +0100
X-Gm-Features: Aa3M54rezH5KqhOhcKxxP-d4GOtF68gMmONCtvrxv8_7PnsfAKM9zwjQTDy9WM0
Message-ID: <CAFEp6-2RDVPjjsOfbgL2aC-bSMVqGiM8DzJKKpUZDGiyt0W8Lg@mail.gmail.com>
Subject: Re: [PATCH net v6 1/3] dmaengine: qcom: bam_dma: synchronize
 outstanding callbacks
To: Hongyan Xu <getshell@seu.edu.cn>
Cc: Stephan Gerhold <stephan@gerhold.net>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>,
        Johannes Berg <johannes@sipsolutions.net>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzOSBTYWx0ZWRfX1AAGmLi6+muw
 zDu07NV+nMdpJl/iI6ooTR2gra1Xd72+xBwjIz+3koXD+1cLjp5AJwsR2n3qE2k8Efk3BYiY5Zq
 ZvgxB/m0kY42QEhxlWs/76Vee2pcjgs=
X-Proofpoint-GUID: v3vXezBqNv3Vulj4GU-TJaqVWzzpVHfA
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b2950a5 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=Qh6-byM6EaVBkt_gezkA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzOSBTYWx0ZWRfX6jnOvUbZ27q6
 415fQ2A9ZV2RcBIREC65nEKNBPoLK7Be71D5SEAFrbfHNDgtQfNhZ15ngz078KWCQIHhzVOc92r
 Df79F93qDG1DGPYiX6OsoUuAJYje6DFFZN3rN+v/5/A5IdR2jYTU1Nr1XSuUglruDQp00A/PUki
 NBYUvaMN7KQCjaE9ltadM5FWatc4sUVMeBytmiHIZ0S0fHWO9VO4JSlAeuoG1Q4pmOGYzb+soMI
 oYmUADcjZOR/NTLFmIXgN+auQhv2e9rfTnTYAlTJY8do3nYeMsvZ6FNUMxklIrQjs5wI9tjN7si
 QG487Y09TzTcwHwlmNArlH2bBH3S+9SzjDqaS6f5JwBftiBArPV07S3PUdBpucifdstnPNCh9mo
 TgjKQMVzD6btjvHFcKoWR8QyK3qNE6fnmyapEd47ur3h9sNySE2pckNOHbzVwV8RkHB5zcciKl+
 KU4aNCjajIPTuhBcARQ==
X-Proofpoint-ORIG-GUID: v3vXezBqNv3Vulj4GU-TJaqVWzzpVHfA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210039

On Sun, Nov 15, 2026 at 12:48=E2=80=AFPM Hongyan Xu <getshell@seu.edu.cn> w=
rote:
>
> BAM uses virt-dma to invoke client callbacks from a tasklet, but
> provides no device_synchronize callback. Its terminate callback removes
> descriptors from the channel lists; it cannot wait for a callback
> already spliced into the tasklet's local list. Likewise
> vchan_free_chan_resources does not wait for that tasklet. A client using
> dmaengine_terminate_sync can therefore release callback-owned data
> before the callback returns.
>
> Implement device_synchronize with vchan_synchronize. Clients must stop
> publishing new descriptors before calling synchronous termination, as
> the DMAEngine API requires. The BAM-DMUX client-side publication
> boundary is handled separately in this series.
>
> Found by the author's in-house static analysis tool.
>
> Fixes: e7c0fe2a5c84 ("dmaengine: add Qualcomm BAM dma driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hongyan Xu <getshell@seu.edu.cn>
> Signed-off-by: Zehao Gao <gaozehao@iie.ac.cn>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>
> Discovery: found by the author's in-house static analysis tool.
>
>  drivers/dma/qcom/bam_dma.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index e62e411..8cee883 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c
> @@ -784,6 +784,11 @@ static int bam_dma_terminate_all(struct dma_chan *ch=
an)
>         return 0;
>  }
>
> +static void bam_dma_synchronize(struct dma_chan *chan)
> +{
> +       vchan_synchronize(&to_bam_chan(chan)->vc);
> +}
> +
>  /**
>   * bam_pause - Pause DMA channel
>   * @chan: dma channel
> @@ -1359,6 +1364,7 @@ static int bam_dma_probe(struct platform_device *pd=
ev)
>         bdev->common.device_pause =3D bam_pause;
>         bdev->common.device_resume =3D bam_resume;
>         bdev->common.device_terminate_all =3D bam_dma_terminate_all;
> +       bdev->common.device_synchronize =3D bam_dma_synchronize;
>         bdev->common.device_issue_pending =3D bam_issue_pending;
>         bdev->common.device_tx_status =3D bam_tx_status;
>         bdev->common.dev =3D bdev->dev;
> --
> 2.50.1.windows.1

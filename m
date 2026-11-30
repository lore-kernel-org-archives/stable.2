Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055312;
	b=Nc+BQCH26j3D+QUwJgj+x/SiD2acKAHuYdh+RO8VpCrag9wLc9IUe697a94GoVJJglvs
	 XOkbKvU2jvgU2eDhwSEoiJNeeDMfuNiTB+adZnhH4xKNig0VW6jaDSnZvT6Zxwr2dKOoM
	 HQdrPiyW8PUu9I0vsVk8C1YWRdZ1HRVca7gZje3OzFRA3g6Jzoy18xfGjBeK9ELF7PVd+
	 EtQ9VMd24hSjhS85XqtDjC379MNZDsm5YWvVRTpgfUskqzl2Zw8MHwtJ4ISond8Oy+xUY
	 KMjP1CfOBc5SlDjTk/N9B2oAKKhnyoZTN0dO4A52UBjm4gEHMjgUL9ho0JMrWGEBCRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TO3TVRe2CKpHLBbT4dbz7J0qi89nK6QpOVGX2u1Iym4=;
	b=UxMh89WfAT2oeXV9r41/1OTX5/E9kT6QXNNFG8NqgTn/f3Z9unueOCdtUaNdhzJ+ljU4
	 3IRAe1521x0r8oDlxAGF5qNAwRcM4zP/HSKCcjkS7qCzboLEqGkBv+To1qHe2XE57tGgt
	 OBnEyKxYRiRk9F96siasi/wZV+t8ssVsVZJjb7zl1sS2htsc/6SSRHkaTOgcaxrXvKnqM
	 SEekqE+W+AA+MJVzJjAgt2FJFAFGLlM1E21t66i6wP/95YHZRafKawwyGSGlABz8nPcpn
	 u4Ir+DV88AG8NDP05Ds8Zp3BSpNw3DMaYH1+IwzeLeyRnmmtCvdIhaIVw2qrNlwruEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6JLY3e5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dAoyEBqO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A27B606A329
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A27B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6JLY3e5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dAoyEBqO
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjtY43116232
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:15:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TO3TVRe2CKpHLBbT4dbz7J0qi89nK6QpOVGX2u1Iym4=; b=K6JLY3e5P2oZJY1d
	F5EKImKBMivLy8u4796B8/F3xi1Jvs+BgnzMgEYPUouSpNka3Tt/MIQjb6Ve5Tu5
	oAR0VHgGt8V8ZX3/aSocoE9LDJbvBckuNIcMzYEf0sJ9nlRYQmmT9yo4ZJ3300PF
	H/HnaADqBITCg6F1zevce7n6dlrdE0MVYaOqyAnstLhYx5izxtsAHLxH5OcxqXLg
	a8zMJ9fxFxEGCxGO3v7UgtqIXzgekKm/WAyRwH5zaduXmwMYseUE6/S5DuNGUha2
	hg7yWA7oCnBw8bvPakfcEs4F71qf0gUTNvNei/moPNWIZJ/w4eoc9Fr57oEDsnHc
	vazSuQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndsvt1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:15:11 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso7954817a91.2
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:15:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055311; cv=none;
        d=google.com; s=arc-20260327;
        b=nK48cYKOGkY+4SSP/hBJqDi9+4onjfGHDVhOOq555R4aDlX3ZwYMbji9BjY4bAVliH
         gilukF/WGg/YI4HJ0dnd7rmtegYnOulJWy25v23md75XiYlSsk/X2TT55wHDfq7UQ9NR
         InLGzKd/TjgNZyHFyBDQFq+mokBGWMkNhlbln7SBUey6ESPVicRM0aXn/MzNEpXLIGkP
         XSJaJmoOmJwYlpOObpzSYdu4BBDe1mSifRNblYhu3bZ+BVF6WwAYfKsaTLwkrEIWIPPj
         SeP2hREbgCZ8V8TwhscisjGzVeduy2fUMPyx9MQlSw/UVhSrXtMBpks+2y8e4YVT+LtR
         gcDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TO3TVRe2CKpHLBbT4dbz7J0qi89nK6QpOVGX2u1Iym4=;
        fh=5ONuka0wWk7IDSUY3TUn4oS2EBY/9PX/Dy+oxMm5R9E=;
        b=gJxZgm2zr8UsVKmLWU/CPyGLzDJj+2mOM4w2fzL3vC9FhYhvJU+bp/J3mfGReS/RFB
         L24ewoqR5AT/MUuxHG/NYF7uknDgU8uGimMVsCj2xYqfkEcyDCBH78bM2q2RWbPPY8Ra
         f+ah13PBoDWPzolJXgo83bLg2ZrJ/5DlNbRqdhmmB+l712kycxK/nw4jzSyZzNbHa5O/
         yVPbttGcVwBG6XPagd6YsnVHqUpMn4F/O1XdiMVL/HBqXM9Ijqo64yu1kHN4Jo5wpbNe
         LvXDbQNg7ejEmSzsjqVXJXz1Q+e/CXhKY+B0zcvBsgZTHhxWc4nUpWSzfztvv5fUIZD0
         0euA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055311; x=1796660111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TO3TVRe2CKpHLBbT4dbz7J0qi89nK6QpOVGX2u1Iym4=;
        b=dAoyEBqOh9Tcq0yoDcC7QP89idcfZzSpw06bIm5dIsttoV2QuBxnmohWB2YiGcu1PT
         i0crZHQy/t+1hDaa0DAz9skSzRgAwAFUPp/7sDZDXo/LedE6u6M137Z3UKHqxh7FHAGR
         hM9kLRKR6GbqYkPqSD7jqBfZfpF6BIObrzfwTp82p6kOo6Q/RYmaXeEGmveNl9LBkQ1v
         FGTDj0TSuLngIW3RLZWQYIAh+WMxLgD6e/4ENuNPZKOTxo1kCAtGsIs4ILXHuqECiWL9
         ZXhN/Sr2hetLoUrF1ssrbMtMUeYg3bShpq+ttZ4UdjevVQkoV53T0bhU8wwn3+9jGu9k
         gLHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055311; x=1796660111;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TO3TVRe2CKpHLBbT4dbz7J0qi89nK6QpOVGX2u1Iym4=;
        b=mPSLTaVuYDfz3vCBZjuIlY++IkiSWCkczd1GranJB8XwAU1dulJA7UpqqXHmIDw4hw
         c9W0fCCetM9Z+/Hef4j4klif4Fs83bhz7MdzgxCK9AwHk8nA95Our6kdGOO9SXdeIQas
         Tlpi3ZS/FcnIrV2oLzFJ9/1Wq8J2dA12FqVJui8Fkw2MELvzMAt1DWcvn/71DLvh8E18
         tjRYzlI3a3MloSQT0FdJlycrQeYJ8xarnYjAcwerxXpJ8LYp+PbERduqrpICT0lusNdU
         5E1GvKeQfqLdqIbne3qqY4WL8P3B0foNytNtdZh5M5ET62pM9eUXZ1w4zwqZuqjgV1pg
         U1gw==
X-Forwarded-Encrypted: i=1; AL+hErHajNXGB+GZFsn6k6GYO6TaZkRbbCh421BS+rbQookaDpL/AJVSxykAIqP1Yr9SN7BqbbYclL4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+15Z9cRaIJ5ZntFvvcUhA/9QWZ07lug3cCq//e5LVblZNEqtal
	iLTLOYURI4/ydzRV7Poeg6uyl9wqALPn3rd9JZ1XzU7EGqj1fi007XzWiJR/J1bLOnvO26yIRao
	qElVy5gKjhlIEhKmNovTGk3Q/3k4MEDM+7lP7eUdy7odH/4t05M4dM/YXd2p7hZjjNuruuiC89M
	e0N3KjY/sdy9sMtQk/suNtPr8rex4gBSG+cw==
X-Gm-Gg: AZFdTZcHrxtM1SyY5oL2uCwilnnDQLhY6xHpn2ZV6UGsrjFWGvoSahi2eRbvgCjOLbG
	EMKikFgIvP8ZgFZ/W6IWvy7dHc5FjWHdkGNPb4C9KNpfgL4XJiSPHNnqT0Qm+OZiES1B7tYqQDW
	NbMYAkxciX5sDeeH0lShAH251t9smahlpnlbZJaAryJx2kTvP7eIsFPt/Uag==
X-Received: by 2002:a17:90b:2651:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b41cd1cd70mr21556537a91.29.1796055310736;
        Mon, 30 Nov 2026 08:15:10 -0800 (PST)
X-Received: by 2002:a17:90b:2651:b0:3b4:1cd1:c1c5 with SMTP id
 98e67ed59e1d1-3b41cd1cd70mr21556519a91.29.1796055310210; Mon, 30 Nov 2026
 08:15:10 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110043008.56716-1-mhun512@gmail.com>
In-Reply-To: <20261110043008.56716-1-mhun512@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:14:58 +0100
X-Gm-Features: Aa3M54qi26K-NbDBXksWyAOQlftR6kTOehvQm9UBGsS0QOlCObTU_gNWU2H6VSo
Message-ID: <CAPx+jO__VyYvrOLFGFnPn_uCVRb_M8AGUq9+m43f+18B1mwZ=Q@mail.gmail.com>
Subject: Re: [PATCH] memstick: r592: shut down the detect timer on removal
To: Myeonghun Pak <mhun512@gmail.com>
Cc: Maxim Levitsky <maximlevitsky@gmail.com>, Alex Dubov <oakad@yahoo.com>,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Ijae Kim <ae878000@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0da10f cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=GOt1FbNejU0Ibqb1Mi8A:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: 70e75bQV88veGly9Yctggoenb42xKtnl
X-Proofpoint-ORIG-GUID: 70e75bQV88veGly9Yctggoenb42xKtnl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX58Ts6p0yMPjz
 CcE1rP4dGxp95cxtBMG5FtX55lFVjJSRRCtrdg61otKKsZbcb+ALl5ZDXS+UxmNxI4fohDDELCK
 voL7amSV4be00s7j7BMD+8Qz0Nn/kfM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX+9ESbfqdlVDn
 kd/uzadMAV38j1WGEnVW02gcxDUg1I8jxnybjpJMP/TqQPv++xbCeSOzFDbi23bOFT3nI3YGav3
 0931d/aianAdvW4usKE+3wgXBDXv6z6fboR/Ve+K6rQAeWaqvCR2f5jx29utZT5UnwIANRwWon1
 sBaS4LIBQeDCro2pVxy04JlR6R3XBZ89nc/fYQAc+aCXNT+t1BF1B4wVPBs4Ow12DoCNu6MFckG
 L+eZAqzEoQDUSn1BvxfMUrZ92Hi834oMK8Vajs8xS0YswO0Gi/khTX1BqkfZHJwSYgWQ10TLgpx
 LV80pc9uq0h6UU73MR3Vtp5kKe7WgLMl/x3/hX1+AD2j4WDKb4aM/iQ0QK1BnMZuX0K1eYwiU1J
 1UyGr5JYpzcjqMfWpgsK3oJAjd8ULaYe2JV6mb55O152AQfk9Rhqp7fKmLWgrkprQGct/3uU024
 Qe3iMtXFLLL9gJfjulw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1011 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300064

On Tue, Nov 10, 2026 at 5:30=E2=80=AFAM Myeonghun Pak <mhun512@gmail.com> w=
rote:
>
> r592_remove() deletes detect_timer before freeing the interrupt.
> A card insertion or removal interrupt can re-arm it in between,
> allowing r592_detect_timer() to access unmapped registers and queue
> media_checker work on the freed host.
>
> Use timer_shutdown_sync() to wait for the callback and prevent
> re-arming. Keep timer_delete_sync() in r592_suspend(), since the
> timer is needed again after resume.
>
> Found by a static analysis tool under development.
>
> Fixes: 632644227850 ("memstick: r592: Fix UAF bug in r592_remove due to r=
ace condition")
> Cc: stable@vger.kernel.org
> Co-developed-by: Ijae Kim <ae878000@gmail.com>
> Signed-off-by: Ijae Kim <ae878000@gmail.com>
> Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>
>  drivers/memstick/host/r592.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/memstick/host/r592.c b/drivers/memstick/host/r592.c
> index dc3de63901be..399873a61d1b 100644
> --- a/drivers/memstick/host/r592.c
> +++ b/drivers/memstick/host/r592.c
> @@ -827,7 +827,7 @@ static void r592_remove(struct pci_dev *pdev)
>         /* Stop the processing thread.
>         That ensures that we won't take any more requests */
>         kthread_stop(dev->io_thread);
> -       timer_delete_sync(&dev->detect_timer);
> +       timer_shutdown_sync(&dev->detect_timer);
>         r592_enable_device(dev, false);
>
>         while (!error && dev->req) {
>
> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
> --
> 2.43.0
>

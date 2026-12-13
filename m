Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797152205;
	b=rtlLI7Bw9liQg3RTJ3ejKMkxtvElHazBJ2m4nRX7i9ItRAliJa2f/vfW6PgkpbXxkQ6e
	 5M7e2zb5yfYABvMEgKGMUW97MSJPr0y5kBuYOAkKcIzjTcmXbJrKPIuXWTvIn9YG2dTVB
	 ND4UTclbCLV+2obNS8shNia/lOOPJhaZywIOK7ahPNJpfshQ043zZaH4nP5VuTnuJjgOd
	 8h5UqWUPo27gHUVXRcvamyck8LPbjYLZEWXYwq7QKAeZ33UEulkng7sE3WNN4vUq+IRul
	 RuH4fiAHJuvqmszMzj55g96BPkhYH4sqdlEzaAgpq46FvgBNiRIJGO/GSHRyPeK+jJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152205;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bN3pEKJ0cln/PNoPmhTJbWN6M1T5MPcTu6xstzVorjM=;
	b=r2FOnOof3OycksZLT1rHnUJx0kybEJhVTpeaxrguoaVu1h6zeb+mbe3x5+r6aU9/P1w0
	 zSKWO33oKbmtxydQJaVcwaAIwVXRbBmDQpfKDnMJLQmhD+bLWF1dCIkr/K8bKZe9TQy75
	 jcwTR/bSMv4xnbM3/AIhSImtNge7+sqLUldxpo44IPJko0Aid6lOk4UWoe+JuaOPiu6Wp
	 fKUNMpclbPvSpnyGCCbGKwq/4T0+c45me5i2o4JLkkYQciNuTnyo+m4szkumoFw4CdiVu
	 1jGveyWlAjPHYekKa9PzyWcLNuQZ9LgkWhJJmJdZFOp0YoN1ndF2bRd4PALmKyBEbww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzFW1AqN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mva2S6C5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36103606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 08:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36103606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzFW1AqN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mva2S6C5
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaKdY443527
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 08:56:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bN3pEKJ0cln/PNoPmhTJbWN6M1T5MPcTu6xstzVorjM=; b=RzFW1AqNkB6o+m9i
	E26zmiuiS2WpK5/J6Ty/C4Bt/XC7xrg+vlWmLo9EnlXbejqictPbY32f73OAEozc
	wTXi995UFMFaqxBjpEOagHa0HRKUB5ktNT5UW8FlpMsETACzRcP4lLsBr2FPkx4E
	GUHOB0Ey5zG24ljlckAKcdC3j1vbukqErcYMKibAWLGw7dGDdhWJuqliCniBEfE3
	XwdGGhLIv7bxw17FNVvdOjZ1iQo3HqG1wXpI7fzt0GwZ8nf1nEU2C/WqzbJn2pnc
	Z/11vmKyk7EfzYDNI6QkUNU/4r+aAFIZrUBgNcyizpIIcLOEQbpTpXXLrNxtOJiX
	F56Zag==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt2bjy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 08:56:43 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4fb73e868aaso2691402b6e.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 00:56:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797152202; cv=none;
        d=google.com; s=arc-20260327;
        b=joFX868cwVpgFDnJWkEphq4LDda3v5JSqIIYy+PvJxpv9yE0Gu0Uz6epRLRe8MzAPE
         IxH+vrPLaxQoByhoBcuYhM6bywk5D9twQmmz4L1z+3HhXq+Lj0LhlDB4HL4dPkNVLm1L
         SxNmp7bftL2ewGVfMD5A0EadKzJRuk14lnFY0Ol2NGzbLZshB6xw1VwY7oR76fjBNqzd
         QvSHVJn77FKhfXB6qRTZCNDoZwsH67DLPa/ZKlSU/xm3rN4hrkrFsTlrpJVjpktoffWZ
         0qSDDxvreU4bfI7QbQDeAaHNs+Gnqn+j8iZKhwMnvNSPSiobRz33RhBdbX7V4+IhQZfL
         jZJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bN3pEKJ0cln/PNoPmhTJbWN6M1T5MPcTu6xstzVorjM=;
        fh=dePOIjxp+HKWINQYX7vwtv1LB5eF80sW5bxQMyyaJrw=;
        b=Q3dT007gaRuHkySNLyJyCcZxcfBmLmTAw8Eolc5eo864NgJa9rEA0die+QlE3GUK0O
         P2seHs3Utrv4Ss6k/INOYe6p0SFOp0fxG9yKHTqoDaSkz+HwDd6zdfivUTRbaqAZJ9db
         mJJqnkphgqR/OPeYt/cq12YOJVnw9RJAucrVP24IIC7V44HtA4U2TDTQfD8IiIgJfRFp
         IXkGu2rnMc9UoWcfVJd0lGIGITBbuh7AIZvxEy3nxOpeYZqTTPTMfFzTBZqyWMJkMkB7
         m22iAp6b9e/Q4wDDUh7Xpj04v25l6DMozSjwQ+F1xli+Oh6CaMO5EPLlQUzoOPA2ug6P
         YrvA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797152202; x=1797757002; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bN3pEKJ0cln/PNoPmhTJbWN6M1T5MPcTu6xstzVorjM=;
        b=Mva2S6C53R/YKLeDXSlSG+U2ivDAPEZsMvAVErbPBeb8PEqAEyXUwRVdPL1nDF34TZ
         KDTPXP7QZkQpg8WoVer/yMksvS0TG456X0DfrFA1evD2J1/qv8z1PZmFjBqp+OOm8ph5
         0rk7vRHGS6hIPwGQXs3dskTTbEiDUYwxRO1YrnUSgvh13x/+YQPEexa44QXDOSxQ7tEz
         8KScEl+6vCXLjWkNQRnNL16C2MO+NmEKniX1ngEDnourzWqy+M4snvLQihzkx3Mhia/W
         9w4efUNW3IDusVt6R1hSYWyn1elncIqB7a7quJfG1+lV3nWb4UivlrAxPVmK0XRs2Mao
         60Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152202; x=1797757002;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bN3pEKJ0cln/PNoPmhTJbWN6M1T5MPcTu6xstzVorjM=;
        b=cJfA81lBTI0w7ibL4JFxgSy1N1Zj+vmpULta+ECmKoeLVyn5R+b/mYgGOrRrneVOT5
         gMIfmwXozIsN4inwVNlNQTRFilTb+oQnC1FuNRCY3vSVdn/d2wwIsVqGg7scmEvEO+NR
         XXIqkSd3IYL3rJsJhukiAZOI7MjPVIPH6S1FZbCctiD0z5MxEKP9+dg4HXsfSllnFbcW
         xPW2Pt3Hs4EEXgb2++mmJKuRWV8Rtv3JlI+v5V6gOwQWCZ/iRZzWDEBy4ixtCZ27RGj/
         I2jZoN4Q0QC7RXFfNhDPuCkgjnPJj8XHMSCyrIIZ0CWB/0jPBeSSrroTlYfwCu8H+S38
         xTSg==
X-Forwarded-Encrypted: i=1; AL+hErG4Zhp94gizFh6vJ4mUb0Km71v36R02oGujXce0oN2GMN6z2vHOL7cX42eEudQ3hh4fgmAeo+Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vcmKKx39rokvIpVgvuwXF5X8zpFjBlrsptluQ3FXAVBlYXprR
	8hfr5SDOjIcya7z4T7ki14RpGwOvlOHhYjgt+3on4C7IHFokXkDk/dpWcficcg8Gpa51bVpYZT1
	pJEpg1tIJZjnDx61sqF/702JcRUSjgzgDzwVmbxDbUfrOi/5+xGdblETgRPuqNsL6vqaABfPJF4
	s22ftLHMQ5C1m0d7JK2mNUzAyr5xS6+P2w3g==
X-Gm-Gg: AZFdTZcyCkuBolls4vkeOTylJFzhQ4FoGkU0mIZiE94z6288aahRz3IIGczxq/AvJUd
	XBxicXGMR67qGX/fC29Lz0M2dav+JsM80oJGcRKKgZcNcjAvH8EORONkF9udoRrji5J2PZ3IfPj
	C6qIVFp8+/nink+HIQBy2Efk6myrwPeH+uYItMibOIMA9TyPYNNAJbOH+zsbBVESha+7t7sQsj8
	n2SglHHhaJI99cLoEXYNAEddwmOIoM3QTsSe7+blzr5lp3vo3m2rYwpUs1OqgL+bkfFKuIJXVzk
	xlRJY7p18FYs5+Llkf8u0hGE6OrGis0SjUyb1UA=
X-Received: by 2002:a05:6808:2393:b0:4f5:e13:95e2 with SMTP id 5614622812f47-57fe97ce3e0mr4611663b6e.9.1797152202498;
        Sun, 13 Dec 2026 00:56:42 -0800 (PST)
X-Received: by 2002:a05:6808:2393:b0:4f5:e13:95e2 with SMTP id
 5614622812f47-57fe97ce3e0mr4611656b6e.9.1797152202074; Sun, 13 Dec 2026
 00:56:42 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-contig-buf-fix-v1-1-e9897aa25bad@kernel.org>
In-Reply-To: <20261213-contig-buf-fix-v1-1-e9897aa25bad@kernel.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 09:56:30 +0100
X-Gm-Features: Aa3M54rjYGq-3080B0FeE5VMwVEbkIIvuvtXVpM_8rtNMMQJ5C_WJR-liUV6_6c
Message-ID: <CAFEp6-27aHtC7JGcx7tp3tOGCuYTTs6DwCRxiQgrRS=gKcfEMA@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Revert to using sg buffers when IOMMU
 is available
To: bod@kernel.org, Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Allan Siriani <allan@fatecpompeia.edu.br>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, David Heidelberg <david@ixit.cz>,
        Frank Li <Frank.Li@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1e5dcb cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=RElRddnkzZJVTFZSb74A:9 a=QEXdDO2ut3YA:10 a=efpaJB4zofY2dbm2aIRb:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzNSBTYWx0ZWRfX2DG/D92AICUS
 UNy3cp5HAJXAfCBTt9rj7kreNn/+/Uz/HPObB+z7mHXS5l4zc2LJIsEHg7SVuyOdGc2ZsNxq2wN
 ujh2hOeOl2V5ZLOEkcy8a3sPdpBvuET9a0jXh2jMXLLy22MBYFSg6dOhkX2NEY9mpyYCEZ2f+nQ
 rucvzm35PiKCcMsT6eUSGNH5AtwtSew9olS+42Uew+WhpPjoO6bp4D+SKVS2zCpE7pfZFpisTWJ
 u45o+p6i5xMmf5pki1dFY5YzL/VIftPeBai16eVkezObV/wbD/MHKv/3rufQVEz9Kd7f1RWl6dh
 jrHZ6lQTlKL5xJz70dRUhoQkszh+C/huB5YMGr6EvJxIu2iQ+nVKrz7PtXcwwMJzrCpE+6hlB+M
 WbJNDhhCnPQOLywE84ojQkO3cAeBix1dbBr/OfgCJQ+K6zQL7+zM7dUqwakkB2WratVFtV5SQs6
 QiJgBYO32S9Z15ucJIw==
X-Proofpoint-GUID: 7lpYgBDc926Jcg9ZKrigZuv96D8kmSxa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzNSBTYWx0ZWRfXxXZBt5qSifsb
 gjjP3hspI1bKi0HjMPhMubPVTRilATN50MXrN4Ks0lyTJv/JApvvm99m+8GmxvVO6qRfPzK8x15
 ySPdUOB0aB/tuGFUGv+CtiyUIGaNRcY=
X-Proofpoint-ORIG-GUID: 7lpYgBDc926Jcg9ZKrigZuv96D8kmSxa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130035

HI Bryan,

Adding a few more people from the libcamera/framework teams, as I
think their input and guidance would be valuable.

On Sun, Dec 13, 2026 at 2:35=E2=80=AFAM <bod@kernel.org> wrote:
>
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>
> A previous commit moved all of CAMSS buffers to use contiguous buffers.
> This was done because on systems without IOMMU we need to guarantee that
> addresses supplied to the upstream writing bus-master are physically
> contiguous.
>
> The problem is contiguous buffers derived from vb2_dma_contig will also b=
e
> uncached. This causes a massive performance collapse on some older
> platforms which wasn't immediately apparent on newer systems.
>
> Revert to the previous method where IOMMU is available. We want to retain
> the fix for non-IOMMU systems as the over-run is definitely a bug, but fo=
r
> systems with an IOMMU which is literally every system since aarch64 we wa=
nt
> to keep the existing cached buffers since the IOMMU handles physically
> discontiguous buffers.

That's not quite accurate. vb2_dma_contig_memops does not imply
physically contiguous memory, it implies DMA-contiguous memory,
physically contiguous without an IOMMU, IOVA-contiguous with one.

vb2_dma_sg_memops, on the other hand, gives *no* contiguity guarantee
at all, it is up to the device to handle the individual segments.
Our hardware can't, which is also why this patch only programs
sg_dma_address(sgt->sgl) and hopes the rest follows.

For MMAP buffers iommu_dma_map_sg() happens to produce a
single IOVA range, but nothing enforces it, and for imported DMABUF
there is no contiguity check at all... So a write engine may write in
unassigned memory past the first segment, which I agree is not fatal
for the host in IOMMU case (still a bug from sw perspective).

So there is a subject here,  rather than switching allocators, we should
keep dma-contig as expected by our hardware, and allow caching.

My understanding is that we should set q->allow_cache_hints =3D 1.
This lets userspace request non-coherent (cached) memory at
buf create time with V4L2_MEMORY_FLAG_NON_COHERENT, and
then let it handle the cache maintenance operations.

From a userspace perspective this makes sense, it's up to e.g.
libcamera to know when cache maintenance is needed. For instance,
if the CPU never touches the frame (passed straight to an offline
engine or to the display), there is no point invalidating or
cleaning the cache.

So I think the proper fix is not entirely Qualcomm specific, the driver
should enable allow_cache_hints, and userspace (libcamera) should
request non-coherent memory when it actually accesses frames with
the CPU, e.g for softisp. The same issue applies to any vb2-dma-contig
driver on a non-coherent platform.

That said, given we lived with the previous approach (incorrect
use of the SG list, but nicely cached buffers) for a long time, I
don't want to block this fix. It would be good though to mention
this limitation in the commit message, and to add an inline comment
saying we rely on the SG table being a single DMA segment, or/and
even enforce a single segment test from the code?

Regards,
Loic

>
> Fixes: b54a4c8ebf61 ("media: qcom: camss: Use contiguous DMA buffers")
> Cc: stable@vger.kernel.org
> Reported-by: David Heidelberg <david@ixit.cz>
> Closes: https://lore.kernel.org/r/03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ix=
it.cz
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> ---
>  drivers/media/platform/qcom/camss/Kconfig       |  1 +
>  drivers/media/platform/qcom/camss/camss-video.c | 20 +++++++++++++++++--=
-
>  drivers/media/platform/qcom/camss/camss.c       |  1 +
>  drivers/media/platform/qcom/camss/camss.h       |  1 +
>  4 files changed, 20 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/camss/Kconfig b/drivers/media/pl=
atform/qcom/camss/Kconfig
> index 0ba39ec7fac76..1a879c65ca70a 100644
> --- a/drivers/media/platform/qcom/camss/Kconfig
> +++ b/drivers/media/platform/qcom/camss/Kconfig
> @@ -6,6 +6,7 @@ config VIDEO_QCOM_CAMSS
>         select MEDIA_CONTROLLER
>         select VIDEO_V4L2_SUBDEV_API
>         select VIDEOBUF2_DMA_CONTIG
> +       select VIDEOBUF2_DMA_SG
>         select V4L2_FWNODE
>         select GENERIC_PHY_MIPI_DPHY
>         imply PHY_QCOM_MIPI_CSI2
> diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/me=
dia/platform/qcom/camss/camss-video.c
> index 678d1cae8daec..8b0c20e4f8f82 100644
> --- a/drivers/media/platform/qcom/camss/camss-video.c
> +++ b/drivers/media/platform/qcom/camss/camss-video.c
> @@ -14,6 +14,7 @@
>  #include <media/v4l2-ioctl.h>
>  #include <media/v4l2-mc.h>
>  #include <media/videobuf2-dma-contig.h>
> +#include <media/videobuf2-dma-sg.h>
>
>  #include "camss-video.h"
>  #include "camss.h"
> @@ -154,10 +155,20 @@ static int video_buf_init(struct vb2_buffer *vb)
>                                                    vb);
>         const struct v4l2_pix_format_mplane *format =3D
>                                                 &video->active_fmt.fmt.pi=
x_mp;
> +       struct sg_table *sgt;
>         unsigned int i;
>
> -       for (i =3D 0; i < format->num_planes; i++)
> -               buffer->addr[i] =3D vb2_dma_contig_plane_dma_addr(vb, i);
> +       for (i =3D 0; i < format->num_planes; i++) {
> +               if (video->camss->has_iommu) {
> +                       sgt =3D vb2_dma_sg_plane_desc(vb, i);
> +                       if (!sgt)
> +                               return -EFAULT;
> +
> +                       buffer->addr[i] =3D sg_dma_address(sgt->sgl);
> +               } else {
> +                       buffer->addr[i] =3D vb2_dma_contig_plane_dma_addr=
(vb, i);
> +               }
> +       }
>
>         if (format->pixelformat =3D=3D V4L2_PIX_FMT_NV12 ||
>                         format->pixelformat =3D=3D V4L2_PIX_FMT_NV21 ||
> @@ -712,7 +723,10 @@ int msm_video_register(struct camss_video *video, st=
ruct v4l2_device *v4l2_dev,
>
>         q =3D &video->vb2_q;
>         q->drv_priv =3D video;
> -       q->mem_ops =3D &vb2_dma_contig_memops;
> +       if (video->camss->has_iommu)
> +               q->mem_ops =3D &vb2_dma_sg_memops;
> +       else
> +               q->mem_ops =3D &vb2_dma_contig_memops;
>         q->ops =3D &msm_video_vb2_q_ops;
>         q->type =3D V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
>         q->io_modes =3D VB2_DMABUF | VB2_MMAP | VB2_READ;
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index ddf85e1b8ceac..3c47136da246e 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -6026,6 +6026,7 @@ static int camss_probe(struct platform_device *pdev=
)
>
>         atomic_set(&camss->ref_count, 0);
>         camss->dev =3D dev;
> +       camss->has_iommu =3D of_property_present(dev->of_node, "iommus");
>         platform_set_drvdata(pdev, camss);
>
>         camss->csiphy =3D devm_kcalloc(dev, camss->res->csiphy_num,
> diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/pl=
atform/qcom/camss/camss.h
> index 734023839abe9..bf823b2bbd8a8 100644
> --- a/drivers/media/platform/qcom/camss/camss.h
> +++ b/drivers/media/platform/qcom/camss/camss.h
> @@ -145,6 +145,7 @@ struct camss {
>         const struct camss_resources *res;
>         bool legacy_phy;
>         struct pm_qos_request cpu_latency;
> +       bool has_iommu;
>  };
>
>  struct camss_camera_interface {
>
> ---
> base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
> change-id: 20261213-contig-buf-fix-cced00135b79
>
> Best regards,
> --
> Bryan O'Donoghue <bod@kernel.org>
>

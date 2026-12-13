Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797169260;
	b=DuvAujWrF9rRT8wugKPbiFRUePFa6n9u99zQP0akR9coKL/JkaTQ5tGTn3uJqgspRdhy
	 YyJZ4Ixfjie8JJn8yCtkJgxwgZYL0xiw5y2LidTfFxnsxhnIjNbSwHznGJ2hqPgtBwQCM
	 7dfNdjHR65w/DYMbi8qFPOvJM7mTagccwUU5U/IU4rVq7SegkCE90e3+D2UWEsfStozn9
	 il8bbAqa48YlsOND6UivZFPYB6DMIEFa9gh1gJL9EVEt489HK8qpoBnqrSglwTaRypofG
	 Ik1nqW5OUGCd7xOEWyKcQDAisyBZT494JgMh/sEkhrgteIesotgoPBtaxNH1C3FDOPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Nvh3UFjIQJT9Tdx0OaGRqj7pNyBIz4pe/Cq5yZeRPIc=;
	b=K1QFu5CFmMW5F3ueUwmOPcr+4xyzmHk7JCbM2XvsU39CnDemmLPzGlwayH4b45peLVbV
	 x1SPSQTrHKu64CYuW/qWP2Da2cmG94SqsmfLf57/TGIoMJJdA6xU7PPo/S6vxeJkH+bMx
	 YGY4rwiRSMYZKG/pZXlaIQ5bTsyih3z4eYaeQ+amNcz3rCNiKQNZ4oeks1G+l5jwE9COL
	 7ywSa34LdIRLJxMXV9vXShCjd+M7zp47Q834PsAPIJknKQgc/fI90i+srAB1enzW/DcEF
	 2Qjo2daRleq7X+EUXs1wvYpZsUvodDhiYen3jGgPkUS+TypomcKlj8vlaJ1pigC5fSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y9yaiZo3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="FsyEfXC/";
	arc=fail smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 399B2606A32D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 13:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 399B2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y9yaiZo3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FsyEfXC/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDDD5kq2225321
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 13:40:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Nvh3UFjIQJT9Tdx0OaGRqj7pNyBIz4pe/Cq5yZeRPIc=; b=Y9yaiZo3hGcp76NI
	yHpXvzqxI0BsFd6WXPnHF+b9IG7NkQTVh08NuaoMDPh5pYAiI2JCLCk/ErUy7tPF
	8BkQAJaRzCAve75ifDj+woOb0jnHqpkiNSLYI6UWdzKvZQMQSIy+BzC3lwU3l/fV
	ZDF6DuSc3PbP84h1IR5tiBhYK1RTsk8+M52pEAHJ8c/P+f9X3VZ7yp6eEVS3w4kq
	2Sg+kDMyXywd1yw/lnn/Kw8iwzpdgLXJl02CReK9wcOzhb7XSNzRLCCJvIZRb9o9
	jL1oKh5l6M7R/W695Ov5TqyXH0yLQocAMm9n4MXqnyNx95L2yxExahOVSWYh8tSB
	5ZjKFQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrjrv4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 13:40:53 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923f23c7782so35268756d6.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 05:40:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797169253; cv=none;
        d=google.com; s=arc-20260327;
        b=HWt8d1v4eMGC0GXV1Qr2dhmJHMJNHSF83lOaB94SgxMNM4Kv7B3FrbxsAnb7+kYkI2
         ifP/grY3C+/sdsBrQG3fM6LzOdWMHn7CmnYR8D1pqtHDrbHZgcMkZfRVP0Lp/FonnrGD
         FwEFmoWuYZuvTbHz8TOu0c+Odd4z52UsA5b3ZFagSw1QCGRORJXc/rs7xxdPVEl/rxwF
         km+zpJNR8Y8xb2Z3KydTXigR285ywLmXNFi1SWl4LaBTmDUOf7X9h633StCnaufPH1xv
         lBGbGb8mq1IZa7iTfnWD/O6NiVcq50WNMJ/G+vyg6ENAx3gcy+LPu6KHEhtUffMtPUqt
         7+4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nvh3UFjIQJT9Tdx0OaGRqj7pNyBIz4pe/Cq5yZeRPIc=;
        fh=KWJ6i0QIO44hIuvkEdhWdaRJR79fDkKjE622NTDUWpo=;
        b=B5RJbjfWvE2Yyyu9539OU8f9dgPuCiqrx49gxL0CLK7ZT8a+qtQOyaw9pLTsSewcIi
         i04P1xjuqF6XY5vo0n6tm8YQ35V2kzArKP7zlozTX95fcsr+ZyTU9cXxScrEkP5vmqWw
         DASe7EpdRRWi5dlpdnWiGF+gk8zpyZUSCnXR50bwMMYYMS+ZxjRiM6w+Ic+FJnp2QDUI
         cvNWSA3n+GrZ7o398yQ31zLpqfCTP0Tz01iRXxQvxcvu/DWdMmmw9sWxYLoZDS3aTFet
         NgE9HAAA4I0oRFwF4wOxMa7GV9hBAc0dCcy/EzZqHg6irgHGYQYseu9BHAo3T6EgEiAk
         +xHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797169253; x=1797774053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nvh3UFjIQJT9Tdx0OaGRqj7pNyBIz4pe/Cq5yZeRPIc=;
        b=FsyEfXC/p2mt2Ltl2MCGCTdDy6hdIFO9AUC7VeqOKD8rlzX4vC1DvRT7HNEIgV2djS
         yMEVIU4AcFU0mTltoQ3D5TD+2bFU+hDTtaDgLs+fhAISItwn5DPnZCj4Z7XS7Ftj3oY+
         SZD4sAkh83OmnbyRkRdW+cMAAPZNf2tnJVJJDGVjE2tSpmwvDR5yHHcnqnocQFRbJxPe
         k1XK7i4kbj+VMgyDEtqBmp22sqb8taaILVsiQEcwS3QZFoT+aWiB4mHxWynVpPnEreEP
         sOkRDZkne8cunfpfR0EjHFCeVFaYMu22HAgO7vThAQJ6cOu0Q587RlH4PJl/nZ3C6D4n
         aYJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797169253; x=1797774053;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nvh3UFjIQJT9Tdx0OaGRqj7pNyBIz4pe/Cq5yZeRPIc=;
        b=VA12mkFoQo5aF6YjigUjpmx210mqqSBppv+1m97TTYFUlw3yMF7G4CtfcLviiULZRb
         ieP9cL7VCOHhIeZynJW7l8PQ8bS/Kj3ZTW2nWtqz8DT1MOJ5pvawZo0aQGDKwRBjx1Ns
         KOz2k8UDq6Sbdc5upjXAQVB/fsxfA0zQXjFh2naC+QrLVYBb0iqf/M5MzH4dLCH9sz3Q
         40MX5F3Ad3iDTvQcU4t/cbxE6e6VwkhAGuc71ulf1JbuHu1+agi4hmPfABGopQtxp/qp
         MzdPtR9xOpKsGoIUXNJ2hddoHMlPxHBhyOE9cUydXoJlMmldOEt+a0qo+YKG1b6IwXtP
         xSnw==
X-Forwarded-Encrypted: i=1; AL+hErFSKA98mqQv3J5CDyQv07SHFqxVlnwgpkOwpuDDz3zJWehr4oRTHubmuNRhqptvPWrMWYY2MdY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdugvEQpCHCIWQYRuXZfKUDhwIXNuCIpd/izFO93zGeLYTBg47
	rY6jD0nedI0HltMDuc5ahLc5Z/bxDZLIIbz05ItGr9Wn2cf3wpSfDyWdfVYBLHEvNJjrAIPkoMR
	jRNojKlLvDqGUyFfkEX/BKGKFwsRsqWQFPyPHPbQKUQwRAkRJRnV7KX5SdkHy2eJLIc0ZmP47TV
	bYL/jaXR3SWLXcLnSKDYdkbT4q1kVMUineoQ==
X-Gm-Gg: AZFdTZd2F6xT1lugu1LMoKS6JjyVULOgVvNXOQpyfvf5uG9ed8pNtvWAPnJ2A5DmLog
	qVYSi8CCa1jd6gZcWQIaOSzB36c5TueR9luXTRzH3Q8cmHUzoakI5LarFE244PxKcBOL7ttpJuZ
	U3uyaFJAyefgk8JeJDuDoJ38Zqp0xZoc6bcInOiF2cjI34+gyf9v0ipxkMm80evQ7uO3WNuQ2I1
	7NLOkwv2oKzfv/gJc3m747A40sT1fSQBGtxJaL4zvBHJn3pl1dJJ9ICwC5ODQLCvw+ZqebnKk8n
	q/yu6QZUbMQ7NCzSng5CUiuIAcZbsFJRoBDKvhU=
X-Received: by 2002:a05:6214:5285:b0:91c:67a7:1373 with SMTP id 6a1803df08f44-923fc1aae41mr67127726d6.54.1797169252336;
        Sun, 13 Dec 2026 05:40:52 -0800 (PST)
X-Received: by 2002:a05:6214:5285:b0:91c:67a7:1373 with SMTP id
 6a1803df08f44-923fc1aae41mr67127156d6.54.1797169251771; Sun, 13 Dec 2026
 05:40:51 -0800 (PST)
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
 <CAFEp6-27aHtC7JGcx7tp3tOGCuYTTs6DwCRxiQgrRS=gKcfEMA@mail.gmail.com> <9cc62b68-e3ad-4997-8e60-a166e1529c68@linaro.org>
In-Reply-To: <9cc62b68-e3ad-4997-8e60-a166e1529c68@linaro.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 14:40:40 +0100
X-Gm-Features: Aa3M54p_bXOeaHZbriaU8U8mrcBqw65cumCGS-5rtijXBjh--XW3En6z2uV1b0g
Message-ID: <CAFEp6-0q-gQkvNQDJdG1qmDxRnVCbEwfX5GmCMv4_YoHT0LvTQ@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Revert to using sg buffers when IOMMU
 is available
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Cc: bod@kernel.org, Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Allan Siriani <allan@fatecpompeia.edu.br>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, David Heidelberg <david@ixit.cz>,
        Frank Li <Frank.Li@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1MyBTYWx0ZWRfX2PbkkMA742Vm
 iZjXTsQB5ybSKTkw4JyxyPlMLWxyHeT/FhI/hHvNzTpoJ/b4bC4KP4dd+DLqJFSvHUTaXU6ryn7
 CPHRDGDG/mf23dFpgtskLPFIdsNPdQINhwsMLz73QM6aUJLRzbgOP1l/i3pP523fw3Ume/ZJuD1
 oc21pILGeOIfvRmfYU5wEZm2BSzx743N2LA4/xj6lNlqjK9NHXC6mzTAHEAxuAMz4tniDNzBpEk
 0s0qFGYIdES4xVx9DaYCdl+YlJX+vBK2bnQQuQ0RIdv8ZoT+MjP0S0hAW59t5JZ9etlci/jtUMm
 saYwnT/2OEfb2DQHtsqg+ZslQ1B9Xr7YNQwss7vwQpogCZ4dRrcFPZwVTjCdC1HkCygBaShpkpb
 bJ5w6wzZ6UiogMc1FSA088J4qS3csH1cASGG5ACKZtawW7CPLN7sj6abEUTbGdrboL9CChC1mUn
 oFLTGlP01Qm5fY1GAgQ==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1ea065 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=KKAkSRfTAAAA:8 a=VwQbUJbxAAAA:8
 a=0crbry5v5hbIC2MYcQsA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: _zM95xlbjKRAA8-fSr746ikSduBlWVsu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1MyBTYWx0ZWRfX4X8LUP9pscsa
 emHRowu/nDo0zVLu5aMDTM0PKiIo9yBWhTs4GBFurObLZHuWPiLnr/MiskQr6PzYtGPS0lyr5Gf
 eiDyMbNwSOqpBlRPu4G1IFqhxYqP7CY=
X-Proofpoint-ORIG-GUID: _zM95xlbjKRAA8-fSr746ikSduBlWVsu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130053

On Sun, Dec 13, 2026 at 12:03=E2=80=AFPM Bryan O'Donoghue
<bryan.odonoghue@linaro.org> wrote:
>
> On 13/12/2026 08:56, Loic Poulain wrote:
> > HI Bryan,
> >
> > Adding a few more people from the libcamera/framework teams, as I
> > think their input and guidance would be valuable.
> >
> > On Sun, Dec 13, 2026 at 2:35=E2=80=AFAM <bod@kernel.org> wrote:
> >>
> >> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> >>
> >> A previous commit moved all of CAMSS buffers to use contiguous buffers=
.
> >> This was done because on systems without IOMMU we need to guarantee th=
at
> >> addresses supplied to the upstream writing bus-master are physically
> >> contiguous.
> >>
> >> The problem is contiguous buffers derived from vb2_dma_contig will als=
o be
> >> uncached. This causes a massive performance collapse on some older
> >> platforms which wasn't immediately apparent on newer systems.
> >>
> >> Revert to the previous method where IOMMU is available. We want to ret=
ain
> >> the fix for non-IOMMU systems as the over-run is definitely a bug, but=
 for
> >> systems with an IOMMU which is literally every system since aarch64 we=
 want
> >> to keep the existing cached buffers since the IOMMU handles physically
> >> discontiguous buffers.
> >
> > That's not quite accurate. vb2_dma_contig_memops does not imply
> > physically contiguous memory, it implies DMA-contiguous memory,
> > physically contiguous without an IOMMU, IOVA-contiguous with one.
>
> For a system with no IOMMU it is obviously physically contiguous, anyway.
>
> >
> > vb2_dma_sg_memops, on the other hand, gives *no* contiguity guarantee
> > at all, it is up to the device to handle the individual segments.
> > Our hardware can't, which is also why this patch only programs
> > sg_dma_address(sgt->sgl) and hopes the rest follows.
>
> But we are disjuncting on has_iommu i.e. going back to the previous
> behaviour.
>
> IOMMUless systems are the corner case before 2015. When we have an IOMMU
> none of this churn is required.

I don't think the issue is really IOMMU vs. IOMMU-less. The VFE
write engine can only take a single base address, so whatever
memops we use, the buffer must be DMA-contiguous.

vb2-dma-contig guarantees that (and checks imported DMABUFs).
vb2-dma-sg makes no such promise, we only program the first
segment address and rely on the rest following.

Other vb2-dma-sg users with single-address hardware handle this
explicitly, ipu7 maps all segments into one contiguous range of its
own MMU (ipu7_dma_map_sg).

Scatter-gather mainly matters on IOMMU-less platforms with
SG-capable DMA engines, where the device does what an IOMMU would
otherwise do. That isn't our case.

>
> >
> > For MMAP buffers iommu_dma_map_sg() happens to produce a
> > single IOVA range, but nothing enforces it, and for imported DMABUF
> > there is no contiguity check at all... So a write engine may write in
> > unassigned memory past the first segment, which I agree is not fatal
> > for the host in IOMMU case (still a bug from sw perspective).
> >
> > So there is a subject here,  rather than switching allocators, we shoul=
d
> > keep dma-contig as expected by our hardware, and allow caching.
> >
> > My understanding is that we should set q->allow_cache_hints =3D 1.
> > This lets userspace request non-coherent (cached) memory at
> > buf create time with V4L2_MEMORY_FLAG_NON_COHERENT, and
> > then let it handle the cache maintenance operations.
>
> The LLM suggested this to me as it likely did to you but the answer
> "churn userspace to deal with a bug we introduced in upstream" is wrong.
>
> OK reading on a bit I see you don't suggest blocking on that.

The performance we had was a side effect of relying on an
unchecked assumption (dma-sg buffers being contiguous), and fixing
it exposed the cost of coherent buffers. The proper fix is for CAMSS
to enable allow_cache_hints and for libcamera to request
non-coherent buffers when the CPU touches the frames.

But I agree that from the user's perspective this is a real regression,

>
> >  From a userspace perspective this makes sense, it's up to e.g.
> > libcamera to know when cache maintenance is needed. For instance,
> > if the CPU never touches the frame (passed straight to an offline
> > engine or to the display), there is no point invalidating or
> > cleaning the cache.
>
> Right but landing the change in -next as is requires churning libcamera
> to unbreak things that work for users right now today.
>
> > So I think the proper fix is not entirely Qualcomm specific, the driver
> > should enable allow_cache_hints
>
> allow_cache_hints is a separate new activity not for -next. I'll post
> that patch, I simply didn't do that _now_ because we are close to
> release and the priority is to unbreak userspace.

Yes, my point was mainly that the issue is more subtle than it looks,
and that we need a proper solution, that could be enabling cache hints
in CAMSS and having libcamera request non-coherent buffers when
needed. That would also help other non-coherent platforms.

Regards,
Loic

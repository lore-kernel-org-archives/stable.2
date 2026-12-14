Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797260866;
	b=tjcIABsIDeY+HVTaJBu8zC76UfWYWZfRpMFJyxBtRtahF/oSO0My0jQ7YJqLStLkTpFN
	 hCKUgFlXMQVKriyR6tiTxnodM5MFqz7kz589u26p7e1P+lTflx8jcjG0Ch+brAg/mnygz
	 C0M6ZxVAuq+gEJUyFXFafuDXU4vZWzvJf+ySvnDPWEkSI2wIWhZ1d+kD7O9bhh0w2jeqh
	 NJaaY0QA+hGigY3v4RfmH5RYcjS7r6WkFsY7361lKTq81QXmyJmAPlJottlTYQi7AdETk
	 KESLn2ccEeE20bwqmTnKnRZkzAYMCR9JW1FKIROFbTxesCarX3yjGlhV6mfhDxFR4/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260866;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LGaGAO1LfJXpfx4wmPlKVBUUJpHHBvY3sHZuXHvmpQY=;
	b=klzOrIWvMcl49sZDODyVj94WoLav1jOfe0twnegrHVCIWoM0DaaDwWg7JQM0kkCuUPES
	 EKZbPa4RSQe/Vxa44jWrxlZB2KU63b6UQRA4QSuesQlwVCMhzj8t3faBUSCWDWW/xLPPK
	 UNOHG74UU3ocxfJ2MGzuTH+lHwBmGkRVXubCYP+Oqg/BxO1jWjTNNa4kdhSKLXlZ5y0H/
	 0rDD1YWkFYEwETTiXX9tsxaQWqqyAJmmxft4g1mYwklNq8MNqfZq5sT6OCamL29rQ+dC3
	 x+GwwxP9+SNMK3sHtqRyYMqX2X9rtvu3FoKWB36RM4+fLh1QLTIO1Sn9Tw0PwoTWNEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VErA41rb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BQgxBlJz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C32BF606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C32BF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VErA41rb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BQgxBlJz
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk9uf1530899
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:07:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LGaGAO1LfJXpfx4wmPlKVBUUJpHHBvY3sHZuXHvmpQY=; b=VErA41rbpINacFpC
	A3j9CpCP1chO39Op+El4sp3CFUeE6XlmfGjVv+QEaP3srF60oKOx9bP2QYgVywzp
	6rWQvMPgy0oZkTCdUal7jdsMmegD4q0nCfstcdwuyMLzfM0a7CFMJg4Rz4ejWLID
	ND55DE+GL2zIHlR5Gl9q/3HZXtE83i+9UujAvEE+NtPGvGgqTdqn58STbGiyN720
	4au4ygwRhpbJAoCwJNgSwGlaEswTX3Ws64BQ514obXIekltYjk6NPWCLUTIqCuFu
	6h1/E59gDKfbwVweHD6gs+JUgGOrcOgCKfd2PlN3i0yFVha6hfAG032RG638B+Q4
	jL78Mg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8vem-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:07:44 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-946038e22f5so827580585a.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:07:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797260864; cv=none;
        d=google.com; s=arc-20260327;
        b=iR7wdHN+/P1JZ7XUI2v1kpEbwTsHuKcS/2wyyUd3l7bLDT+hEOlz0QPZTs7iFcxq/p
         DK5GI6m3G5OdOPyS/14hbH3XcCGTD7RA0xlZ5iZbbRmLEBuj9LpKTb3bNnjr7jF0ujVe
         KFfdonFR/jR4O5EveN5BppR25om39Rf3PGEXmFVGSuFo4BYw/JK7WFGnmmPVlkoW0MuD
         psOZ/lVLFiQGsT79x6taa896kpqBlMFeh4+gLfMOfMFS6R3p4kt2zNjPCR2hAZqi/cC8
         te8F4yNlP6sUTCIlK2KRwAMJKqHo+BJm9KD+Xt3tReYusWx3ocdmnwD25+Ro8tVvw22e
         6Pnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LGaGAO1LfJXpfx4wmPlKVBUUJpHHBvY3sHZuXHvmpQY=;
        fh=Vb180oY6/6jcM3so0sv7fwwWeYIYhEkVmH7V+X+ByOE=;
        b=nAhgI0bSRspsNBR/+E2ShdEC2pPB/bC0rRyOsG/IeSLnZL1/BHPBrsdRpR2bEe785m
         XWmj09tlofpWn/1WxsJfm+Dl+hEuGRdWMtogUY8HRXY2rkwjqSSxNCzCAr/OmutDPUZL
         xTJhg4IiQuhfnwfUfaKhy1etwzss6ebmxdT0HSOr2CUIiZ5yJ9MwakX/bBwAX4+wZXn6
         YU50FMhKuVV1vLuqKKY0Nql0RAyM0FRr9KeoDO2Pno48oAab1psiMvyAWEsOt95wEpax
         DvHmqNoSrkceujUupZ4kwh0SOhH1IWouRownio0wsBjhS6E15H7g9umy742PetSC9EiE
         HfEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260864; x=1797865664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LGaGAO1LfJXpfx4wmPlKVBUUJpHHBvY3sHZuXHvmpQY=;
        b=BQgxBlJzym4VUau/68fpcL3+uLG9Y8m94Tf7dPJVPt/bfnxr+6TidSaJa9bqM0aXpa
         Sb5zliEuMWk6xRK07ap3/YQQEGPGEThhBafXGN5Q1JumFrBy+7po/wbtmw/3bsbGRpl8
         bQexi3tNXCiD/SpIJqWJJPDiqrLVcby8c3N1XpWZ60fCO9fTIu2tIjVH4wBNhVT5pz0o
         HcY+J1eG++pSuxKWF1ZrjQYDGZbmcGA+pzwgW6GUzfBuo/KQBeAX8e6CqS5TqO1rbF9d
         ksJzIAihy+EzJUXH1lTpopD89swzu4jDYUWIQpq6G6s568Ot9ufNf8SM8h4jEewhkf3K
         xI5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260864; x=1797865664;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LGaGAO1LfJXpfx4wmPlKVBUUJpHHBvY3sHZuXHvmpQY=;
        b=f1FIkPVbI3GTiJCC0UDJsoU4Aw+tawzwKYVSYSFFlgNOW1Wkp3AGwNQtfnaXzQz/IR
         8f0n2UUSV2HC8Z3/LXgIhA0EE6wLzw5z/llpxhFb00trFNgDREw0KdZ6oxcaXXqz1LuC
         oDWoeNnKQPWaYClNj0XZ93wGmPOJwOODBtPzQgYALOVT3aIQ4QA85Fuk/6qI9utEut2+
         F/1a1H34A1StSJmCus8bPwfmvpgAm3NC5AnRP+lOz+Uw1XrdMWW7o2fO2NIrHgxSb+NM
         R/QYgHvM9wYkdien/wg57zscYj06a8+1VGCuKtaXCzuKlV7bmaBDvsZMjGoqmafk2ioc
         4f0w==
X-Forwarded-Encrypted: i=1; AL+hErFCzhh5LmhDw5PbafneIaWVZMxpk1G8QeeuxECJzP2FZW/VJe3zSXyZJYBe+EvqGilqXHKqKOM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9O+PC2mGQAin/r+X06RBP9ck1Si/li/GfN0VvfE/yz0zkEBE8E
	l4+WrygR02F3KUsMXbtiIqESt5cSkFoyvdhZe2fB5tRgxDmrKEgvKJYJh6nYW0ciUXf3cDc1rXX
	FlxdD3aCNh7DrtxhlUN3RMvzzfrFdecLTG5iApN729B8UAI4oiRk3I1n7WNDWajtjYZnyC1lVxi
	kLpMPai44TcvuzDhbwBjBR/yslqmg3buDAfg==
X-Gm-Gg: AZFdTZdH+XE0SSQCj9K8ek5Pjh07woD8mXUyFbT6+r9zYM5DBXg72MT4sWiv+eLGKM3
	vlxx8AA1JFsOzwbOqpxtYcoeX+Am1wUd4GwPuZE3cUF54o3RxKbxPmyLsygPrHpoweXQoG8SoJA
	0r9PTydokRMbu8UNVw/dQYuJaoi6tLEUIWeO73KQK2Fvuk47qXqpnh9ZXarFi+4K9/9etAT/iq7
	BuOYsOdfPd5ERHPI/Ka4CjO844PzkhU/Lv7UHlV+mj8CnowAGWDU5SiMBc4taABuUOVhkolNciE
	vVoDFMdTPVcFs3c7H4pbDyTnKs85D67bZ1cC2SY=
X-Received: by 2002:a05:620a:294d:b0:949:686f:6267 with SMTP id af79cd13be357-94afdf4e48fmr1375209885a.76.1797260863850;
        Mon, 14 Dec 2026 07:07:43 -0800 (PST)
X-Received: by 2002:a05:620a:294d:b0:949:686f:6267 with SMTP id
 af79cd13be357-94afdf4e48fmr1375202485a.76.1797260863251; Mon, 14 Dec 2026
 07:07:43 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
 <20261211-cci-rpm-fixes-v2-1-e8a9a20df636@oss.qualcomm.com> <867b195c-81f4-4abd-b8c0-ab33704f77d1@oss.qualcomm.com>
In-Reply-To: <867b195c-81f4-4abd-b8c0-ab33704f77d1@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:07:32 +0100
X-Gm-Features: Aa3M54o6Fyku4370lR7uOn7sw45G-vTmJWzn_gMIAYQkjeRh5u8qdQ9K4wHhiJs
Message-ID: <CAFEp6-0sj6W-vgyTL4jJ-1FPe+D-kzFhYgCR_=fUr_KEBJvFTg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] i2c: qcom-cci: Hold a runtime PM reference while
 halting in remove()
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX/AnK/My5pwE/
 YtUYsFDr4b2A//g5XhmU6zI1+PTIlFD6JP+Cd+3v+SH4Sx40tPI2eev0sh1YGkL7RlOFUs9lvgg
 wpq05tXGR0fobOa+hFAFr9tFq7nwbGb/klwSZm9M60TXKVRWUqJ5vBOLPFl0J3MzLYqC4scNeBn
 ihBOvrRZrzefUe279+TJ2h2xfyZlJ+OHckjH4ttOZEHVBlVUeAyj5YWrTcw76SSCQamYKK9WOX+
 zWfErAPVRBVtl5O7I5XvBnf5P/M4CwNzb3P1YP8UdlR0tM0ZUpJTdYLB3K/ZbIfNAVNfuTJfNkR
 49H4L8+eKWCmrePiFczjbX5L7qNhwRmn4fb2lXM3kDDolWdV3bJc1q31Zl8ogJ7pDsSZ/JpHQd3
 MmZmLJm6TTHPDnAXhUFoM3p2klOL+0lAsW4fV8yjhlJgtKTPhv/Hb39nqSLiKRbOFqi8CaBoS1r
 597otqhhAiaGvezeIcA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfXxdDV2BfRQIjz
 p970+ab0nSVQrxmiIuWfEQWrGW8BJa8QSiwiZ9DEMh35gM4ioN3NCznI+7ebprWtlJwrJHAhYs6
 PJyoB5ZsLXxvGTP5QOnkUVivW4p/Efs=
X-Proofpoint-ORIG-GUID: sQ9TfmQ1XAUXe9jD_IEbB3qW6HVKvoMH
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b200640 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=w09-py6kLq4Hnh9PzwEA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: sQ9TfmQ1XAUXe9jD_IEbB3qW6HVKvoMH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140060

Hi Vijay,

On Mon, Dec 14, 2026 at 2:52=E2=80=AFPM Vijay Kumar Tumati
<vijay.tumati@oss.qualcomm.com> wrote:
>
> Hi Loic,
>
> On 12/11/2026 6:16 AM, Loic Poulain wrote:
> > __device_release_driver() drops the runtime PM reference it holds for t=
he
> > device before calling into the driver's remove() callback, so by the ti=
me
> > cci_remove() runs the controller may already be runtime suspended with
> > the CCI clocks gated. cci_halt() then does an unclocked write to
> > CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.
> >
> > Resume the device for the teardown and drop the reference once it is
> > done, skipping the halt altogether if the device cannot be resumed.
> >
> > Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >   drivers/i2c/busses/i2c-qcom-cci.c | 10 ++++++++--
> >   1 file changed, 8 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c=
-qcom-cci.c
> > index 476526b099c3504243fb5c9ee2031a68b8acc02c..9f6d5c3a28e59df6d206d59=
9a71b9c60f678c2a6 100644
> > --- a/drivers/i2c/busses/i2c-qcom-cci.c
> > +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> > @@ -814,14 +814,20 @@ static int cci_probe(struct platform_device *pdev=
)
> >   static void cci_remove(struct platform_device *pdev)
> >   {
> >       struct cci *cci =3D platform_get_drvdata(pdev);
> > -     int i;
> > +     int i, ret;
> > +
> > +     /* Ensure the device is clocked before issuing the halt requests =
*/
> > +     ret =3D pm_runtime_get_sync(cci->dev);
> Just to understand the history here, was this path never functional, or
> were we simply relying on the autosuspend delay keeping the controller
> powered until cci_halt() wrote CCI_HALT_REQ?
>
> The commit message describes the outcome as a halt timeout, but on some
> Qualcomm SoCs an unclocked register access raises a NoC error rather
> than being silently dropped, which can bring the system down. Did you
> observe only the "CCI halt timeout" message on unbind, or also a NOC
> error/crash?

It's because of autosuspend, if you set the delay to 0 you'll hit the
issue. If you look at generic __device_release_driver() function
you'll see that there is some runtime-pm toggling/logic happening
before device removal, with large enough autosuspend, this means that
the device is still non-suspended during cci_remove.

And correct, it causes a platform hang, and watchdog timeout for me.

> >
> >       for (i =3D 0; i < cci->data->num_masters; i++) {
> >               if (cci->master[i].cci) {
> >                       i2c_del_adapter(&cci->master[i].adap);
> > -                     cci_halt(cci, i);
> > +                     if (ret >=3D 0)
> > +                             cci_halt(cci, i);
> >               }
> >       }
> > +
> > +     pm_runtime_put_sync(cci->dev);
> >   }
> >
> >   static const struct cci_data cci_v1_data =3D {
> >
> Thanks,
> Vijay.

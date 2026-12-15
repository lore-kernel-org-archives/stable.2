Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347719;
	b=DCigTpC5faQ6r63jaF+1dw/CC2b2lZMPpKPwXpZYJRjrP2w+zoZn06BQMzTn8nXxnvb1
	 vtDeafU7qoOHK0eYvI4KKcd4p2bmGwejXSaHecbaBenRE3tve6T8bFzV/6WwKSA7PbirV
	 +S2n2Jm0xXvPeIKOe31djjeI7/oJsOFowKltwWn9CPMADLSgTXDMq9YYNbwZJlg7OMLU2
	 4sLYlCbQgjPq43jlH8/2rE+1D3pOZuyXrePAD/JGYCWgBaDETXMtvtIDy7lOenSYHmib3
	 OE7r/Ox65oKIHEHLEGI2p+zUypZanZmaI/QQT/VoMsstFhWLf3+94OLbMDUk7cnKasQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347719;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sxS+nz3DbAJ5g73t53u0MOibYsMdPAhpoZt3ygcnqtQ=;
	b=xFhBQEFHF8LQy4zBGRLCI9JbUSrlyulNhZMJw1yqtJkNfmJ4i4m3UcyaPeujIrwhK+fO
	 b/RrenIcl6m4vFGZEtBDqi4q4uYiJPtU1nqFTeurbbHGfWJRcVN6m6+YdfVc+X/j0pDlA
	 KihIRZnIJK7tzzImF1xAihDasuJW1j9pV/n2CDi07r7Sg4CFQKI1HNLYYxuXLs4v1u0uR
	 /pIdWwyKLuKVDIFubDstKJuMUqpeJwOaOpPc6YfQxlMeopYeYVKdbgZ39ehc36aDRJLag
	 oWZJAATimUJ4gP4YvcAutITkjPxB/mJT4HOtDlchHwohTXZ4Pdg9EXT4kSpCIiKTnAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yghrcf6X;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Wy/kBcJ7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 988F7606A324
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 988F7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yghrcf6X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wy/kBcJ7
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD15Z53191574
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:15:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sxS+nz3DbAJ5g73t53u0MOibYsMdPAhpoZt3ygcnqtQ=; b=Yghrcf6XE/CTCyq/
	qmJLCQGMOHlDLlYFr7gw42XQJHv/DSyv6iT1wXt37lRuAFcioWgcKmJIZuaTZ/T/
	t8lwdPUELaNks1jS9mcru9z4V415xlB+Vd0c/yoDvxsyWlDIM2eY8smvzVf3YXSP
	Gh7TPXfWPmreZvAHI6W1NmOFPE+/m7/Ok528g3Kw8MSSicY6HL4E+5XUoPR22QTf
	Bu4Vg0+IlN/OUcwpsQtcYUJRTjhr1t7epdA3DGGHj8ca8oKk4Gxgah3rKM769vTz
	1RkpmfxKOIftupmt0uLeMwKP9BWpSgUf6JbDMFRG+4hB7dh/s8Va9zL1GHsN8MOs
	ukTNow==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e21rm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:15:17 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so1322200a91.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 07:15:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347717; cv=none;
        d=google.com; s=arc-20260327;
        b=japVRcSxVw9HgaPosm/QtoVvQ0S8b1jVZh/bfhwpfpO3slnDaCAMtgs/7L80MdzZxz
         RBaJl5mIpglXNuNcSCQr8jSiisKe+GpHX2idAzp9VGliXdltCrtXUG+Pdfu+QDpkWfxA
         CDCNOoO1mgMlyc0CBwzgNops8ehL0FsizYkV1Z6FWgh3Nlby+yHagC2wsdgHe6zSCgXX
         va8yliDKVmU3sV3Xtu0gp+jEo7wPmprRjRF1Qqe6cUljQiLyef16wf5CCZRwB3Bl4XdC
         7ZYuwj4Rk4v/6w2OEQtL6FFtpvliG4Dz84l/TVehhvk/S7RmaMSrwIEt8MFf5Tjyumpn
         qOUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sxS+nz3DbAJ5g73t53u0MOibYsMdPAhpoZt3ygcnqtQ=;
        fh=d1qZdSnuiLaYOf51yLBgz2S5Rjcqlx4rzYFA0xwNnNk=;
        b=crsBVJFQiA2OfgsvLVlg5tcAhB95fk7Stztx3St1wrjymPsqCKJQMIY0YnEcnNOH2u
         +l1Y0COOON9n++y0BS8QDcF6esVu57Y+rEnHkqR9UPHvLA2Ub8p33JRyj7hYa+AT8aNm
         MRWp6xiy7cdZzfFuz6e8ZNXERis/6tltrOO0NFXvJb2hxmnPndU7OPIuBZnvqrUpe6+E
         NpVGkWNCXgBzxExHYKHdBf5ca8Kw7C3wcvNLxYxRCFgRXT9S8ZCvo5HJwHvAo4sDnM9G
         oiLrdAAXSGtav/BkgreuQEHzrmJ+Xa8NM01AK7ETCCrGPRK0jDEmDX740a8wkWcwLVA8
         CwJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347717; x=1797952517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sxS+nz3DbAJ5g73t53u0MOibYsMdPAhpoZt3ygcnqtQ=;
        b=Wy/kBcJ7Y3o0ttrCiZN/jZVk/Ab2QoiYOx8AAUlk1N+XTTdYM8NypvqInHRsD53quv
         65tXA2IfebTEYyunXY/j9jSNEw+aLrNAljma5IHe93d/jhe4NA1Z8AVUyIvwnIwJnev6
         s2W4/HskZ6vODYkJ3BkI6DgSIxZw/6+QUTiOg7xMRe45YvTHSCRW1c/8YNnJESRDIbVR
         gfUqqxdn37IeGrUFK/YVBapAM7PRdo1Ku1lfPjBn3KLgM2M8Mt89QiJtc8+SHvaZayyy
         PfLgHah303xadSFnlp2WnCflQl5bOyJIPu/22bZNFYg21AIVBQxCO3Zk0xApRVBLYVLR
         Eesg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347717; x=1797952517;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sxS+nz3DbAJ5g73t53u0MOibYsMdPAhpoZt3ygcnqtQ=;
        b=s9Kg7pwbE7/DLTPHKEIhPjI/IoZKMO6sEIvN5CBBioWBpo22/zBRR/6/hvyPdtQXQ9
         rVBIw1343jovzIzBhWzheo1NE4tSMbjsxDTKINYJz7hhRJ3xnTgYdQJ0XuTL+bNoq4y2
         0VW4iMPP9SeZWuW9hcddx30of3vnFZGG73C2FLx6aa/uVWzuuNXp7AmOhtspZMwCD8UA
         d46jv5cI/P9TYyd5EWt0Wm8UHIxzVRxCL+Gs905ngEJBci5m8Y+XAfnUf8hhD9U/Q18F
         DrJ2aKdti1aWKsv6RP9rxEu0oHjRwuCsr++hWoxMiuqPo3BbsspuVcl4GV8a1B+ZhrQP
         Zq3w==
X-Forwarded-Encrypted: i=1; AL+hErHyEYPhzbaNg3zRdKttr9zh6ku1eYoMdNIEaTEXmDsMXlrzk5LRPhK4uiNOu4nlwKH+n4oDPus=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5kxRAwqUFmeXXHMrnnvCp82hMeUQiCsI+bxJY9uKBpXVniauE
	iiq0GIImp0Pe7QtHgrIpwN+CMfEDa6x7OjgM58O0FP4B5J1FFWTZG1HVX2vY/9KFeYy10OfQ3nU
	Fsv9tmvXGJZz0qCgs8iqoiUu+DPp+KPPmHOAoV4Xpx5jsekhr0uR0dms/bxRnB9h7RJcG9l6jg9
	IGMSykjo5/Vh9VxDlTSYynSfavt8INYyHFoQ==
X-Gm-Gg: AZFdTZe2MK2rDPs6MzkBGXEj6OyMWKryIwUGCO7sco5ipTHPouIL3rzH29ZTPMVeWgM
	QcAhFusDgq3TQ1wThSRAzmqGQVRu2sqBWasWt5EVztUHVZqv74WxVXacRY4Zclbv4/0qeDyUpJT
	HTebHAkFEme06G2bIaw52kTJkHJYVdI+rGaGhiCHHSHWRTXh65w5Kah/WScv88et/3D5oY
X-Received: by 2002:a17:90b:3b4b:b0:3b5:cf2c:be6 with SMTP id 98e67ed59e1d1-3b8ea0305e5mr8446510a91.64.1797347716821;
        Tue, 15 Dec 2026 07:15:16 -0800 (PST)
X-Received: by 2002:a17:90b:3b4b:b0:3b5:cf2c:be6 with SMTP id
 98e67ed59e1d1-3b8ea0305e5mr8446453a91.64.1797347716237; Tue, 15 Dec 2026
 07:15:16 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208142201.19467-1-francesco@dolcini.it> <AS8PR04MB8820E6C86F3E51D20321F60490552@AS8PR04MB8820.eurprd04.prod.outlook.com>
 <20261209122313.GA73904@francesco-nb> <20261209124154.GB73904@francesco-nb>
 <AS8PR04MB882067CF6BCDD5F1E229909690542@AS8PR04MB8820.eurprd04.prod.outlook.com>
 <20261210105221.GA52368@francesco-nb>
In-Reply-To: <20261210105221.GA52368@francesco-nb>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:15:04 +0100
X-Gm-Features: Aa3M54qixYAbarkOvymotEZdB40pw5Ads7VIixYb3L8yYJ6frVEGooKB6eyLMi0
Message-ID: <CAPx+jO_c4m68kYAJASZq8mYiYLzpcLoxSgTHKPk8DcPSREukvg@mail.gmail.com>
Subject: Re: [PATCH] Revert "mmc: sdhci-esdhc-imx: remove duplicate HS400 bus
 width validation"
To: Francesco Dolcini <francesco@dolcini.it>
Cc: Bough Chen <haibo.chen@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>,
        Ulf Hansson <ulfh@kernel.org>, Frank Li <frank.li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        "francesco.dolcini@toradex.com" <francesco.dolcini@toradex.com>,
        "linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>,
        "imx@lists.linux.dev" <imx@lists.linux.dev>, dl-S32 <S32@nxp.com>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "stable@vger.kernel.org" <stable@vger.kernel.org>,
        Luke Wang <ziniu.wang_1@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXx0zgjKpW+qMK
 VFbN81AdIr84fHEY1sOUjrFCsirGhE/ZdoeI4jtkHkxvwowDF/0klsAD/5yLZn5vIN+phqomfPg
 J1t1h+hUVSprRyJt9fn8InWOeGtGcZs=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b215985 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=72X6XYsr2L6ys7SOXK0A:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: 9J-6x8Yu5TFx9oHHDtMzS01Dp40jEmbv
X-Proofpoint-GUID: 9J-6x8Yu5TFx9oHHDtMzS01Dp40jEmbv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX1PBLgz9vpK8P
 670ql6w2yP7gol2AyGfRyxCUx55qQJBrsi1cJ3T5US/2wgo+lfrzhtA5ovs+MvM1MHWJ5tTpRrz
 2cD6Q77A+jdNkXHDZD14vef8ehM7MbpV7xr6wkLVnD23iIgj1nagzO/hl3ANOmhC1WOLUPJR85f
 HmCcuDg/Hwi2jOiw2924l6IhMr8NSV0q3LwmeXecJomDqxMKksbYtkBUdPBEdaT5+bff0sSM5I8
 ZE9BnOjiWptcCQDwHfhtGni8BDfKczKgKcAEZhEEoX6mR2vxWxTPGR8PTQlTprMlOiYiGmHku/m
 4YOy6euEODT/7+KEtouDUzJTbpZTgYOi4lJJ4AW4BEWEklljTMmhhky1+bMnAVtU2RP5wklC/so
 PfzF7fZeWVSHlhfUM0oQGkIdiOh/KXhm8RtGAADAgSuZIxIa2ZePDyo7XMlZ9pi5msgBzeeVYgF
 gbpslrpeN+j8iCWhHsg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

On Thu, Dec 10, 2026 at 11:52=E2=80=AFAM Francesco Dolcini <francesco@dolci=
ni.it> wrote:
>
> On Thu, Dec 10, 2026 at 09:11:31AM +0000, Bough Chen wrote:
> > > On Wed, Dec 09, 2026 at 01:23:13PM +0100, Francesco Dolcini wrote:
> > > > On Wed, Dec 09, 2026 at 03:34:33AM +0000, Bough Chen wrote:
> > > > I disagree with you.
> > >
> > > To add some context, this exact warning on this exact driver was alre=
ady fixed
> > > twice, both times with Fixes and Cc stable:
> > >
> > >   1ed5c3b22fc7 ("mmc: sdhci-esdhc-imx: Propagate ESDHC_FLAG_HS400* on=
ly
> > > on 8bit bus")
> > >   81dce1490e28 ("mmc: sdhci-esdhc-imx: make "no-mmc-hs400" works")
> > >
> > > Some previous comments on the topic from Ulf [2]
> >
> > How about change the dev_warn() to dev_info() in mmc_validate_host_caps=
()?
> > This will also benefit other drivers using mmc_validate_host_caps().

Yes, that should be fine by me.

>
> This is an option. Ulf is in copy and can comment. I already linked the
> old discussion on this exact same topic [1]
>
> Francesco
>
> [1] https://lore.kernel.org/all/CAPDyKFpYDSS04bbWC4AKv-O+tEwdeqWNWrENGo-j=
2nWOcaQWzw@mail.gmail.com/

Kind regards
Uffe

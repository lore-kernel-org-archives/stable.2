Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798476704;
	b=Vfcqe9uKFJznWIQLsoCr7Fj1tw8SVrWa34HRz0vr7Fsbpq6Z28iuRyuwINsGY1pLZbaF
	 NDKgUWoJYpc46TWxsFbqzM0ugTcqKj6Cb3tJAuhHikZqG5p4exOq9pI2LI4ekVzO7S01K
	 Lc+bi2otIb8kqGb3vKd9/88g5LeZUj1wC1eUwmkkIJUvKoGijMEYBgNXuMQp9Ly3YdnNJ
	 LzY/7aZ72S0e8hPZKynsL7N5mKDSXng3FTVHQoj07TCgd820akCLLVKXdEFUi+nOwoNrZ
	 NyBvmoD7f8T84tHvgNy7fWClEaVq2XrTuLSgySUUVuMVcIwWGnvRxr3n6FNdY0cKH8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=qv96egcWj0Aw4zj8C+wEPmvF0Acgn9si79tE3ta76so=;
	b=O4EPSfHY+HSQYr4CRq6rvDLN6rO8hoyH2ibB+0pSExCzH2rH4vNWtp7Ac/wi8bkme1q7
	 tv45grsqRMppXxBRUT+eHTBM3j64J/oRWuGB30fNhuegjApd41N57KIef09qkBGvM5tmK
	 XzEFG1WWk1BVjNxRqS73lf08nRc6dFWVfke6nKn/9IOQ+S/NmKE/o5yGXbD0XU0AGmtOi
	 Y/D0OUDvmByLeLI7fuHdmZJc+oYCaEkZixhApO9I8JWEhJX4BO7XkHsbj7kKIZuLNwQaY
	 GLDR53e0NRlJLckmRdjXkmGWUYdZa20CvuwVnW5mEWoano7nGxwCyp6BWR+im06cdVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=mdUAeO8x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF417606A335
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 16:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF417606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=mdUAeO8x
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BSFmKN73283450
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 08:51:42 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=qv96egcWj0A
	w4zj8C+wEPmvF0Acgn9si79tE3ta76so=; b=mdUAeO8xbigCJQMipoCwicFFbQz
	0zAjyevpATsDCctTcXI1mWVLAjr2L96/PAQXJIuXFenOk4wVJsAStvMPoEqJLmrF
	tITMVnuaCqXjLoHIVWTk73BfjKUNh0YWhswtPr4mhfWD2I7s5zMYqNiHwz4XqOAj
	ftXGiq+CMaWA91BpSfdyeqNMmtIJqeBfA3O3OUY+TQOScWrY+vHerPnOxHGuZqsY
	Pa+uhDTn6e4pYr9Mhf4kmjQZEnH4vWO3BqQzb06hC8xJEbGzdE4/cvXOVvyAMkJt
	8Vsw4jZCDL7KMLdTdDelyT3QCZmjHowOAcsuD2shWr076zPrnLH2OxIy/8g==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jta4bsk3e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 08:51:42 -0800 (PST)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4ab4f652f9bso3702129b6e.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 08:51:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798476702; cv=none;
        d=google.com; s=arc-20260327;
        b=WVKwTAEM37am08gFhiFMrUEsC+sO1SoICIlQWq11n+us6SEW6uW9GQJJw/nL766jvq
         iaPCTZAMk1pxLeTSAtbmljouSrw0xBfxuA19ostFsu6LPNDh3YYJz80oRE5fDLA5jrta
         ZajO73M166UijqOWZQiaTaXdWabY6nLjFKtOMpqORWig5WXXoxSUgXLbVYGkthjbns/A
         jtSTGcY9phzNuDtvMOlYgTBLPBGAHLcnDBFWskuJ9G079jRt7kwxj0Nf7Qjzw7IW1U/Q
         JwUz/TENwtXF9MXszzMrnaL3cF7E+bJ6Yifh8bfOktSa4HtzGk9rKcMROcyH2X9D9jG9
         BvwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=qv96egcWj0Aw4zj8C+wEPmvF0Acgn9si79tE3ta76so=;
        fh=nb6iOV36k8DHw9d8/sn7y9AKENSCXgpYxoAkHmwr0rs=;
        b=mxv/rww0ujTFbDezOtBid9S0olumkd/AuFwgfs3Ibqm5IxiMylp1Z3Ygh2J5Zdp4hJ
         matBvqn+U/y9xnro/rq7YKan6XbRQ+VHiFZ5EqyP8bZbSmv4X0dOwbCsWTxRLFBmtcTz
         7xDxTKALRk4BcMzifioutvBFUaP/44Zii3BrrEKnZr8a4Cp9z4to7WeJ9WPrLKbU+ibL
         DEVZIbD4ie0qES/MCPV0nimEaPRLq/7r09e5gwMSYLMIHvNmQsCvWmJOQ9ogc2laL43I
         OdWO17tgCatmhZFUWd4QJe52+nCGNQ4F+EAOPgNihYCvSBfJlwpA9F1zAxCIdCuqdkAI
         uDrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476702; x=1799081502;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qv96egcWj0Aw4zj8C+wEPmvF0Acgn9si79tE3ta76so=;
        b=uvs/cnIeiWunyIcxFVfQz52kiKbIApxz0ddVHqR6kAwH1+1QfEa+SzlTH7u8D/k0bp
         03bwedl0G60V3W/3EdnA8JNL5WGzGXULTy6t/w5N3bZxwXnX5d3Pg2086HTBO+qKC7HN
         H8K+7DsOa0VfkdOh4rRtOZSu1MIyE8cOeowmfR1w/dSCwZfYqMH7Wnn05XJAcBjhbNVi
         NlxHdTZlIyhQjv9ERBZAMmWX3rnLXz+qAGx7KVk6ebX3eFC06xT9xc8H9vUlsJ73ayJO
         HUcQGxSxwd883VHE+2o0Zh1XCij7/CpNxuuEhVE+p5JP42brNstGDel/XvTVnfiirF8i
         QDXg==
X-Forwarded-Encrypted: i=1; AL+hErF2GBUWcjU1+H9R6aNOLidLw54CtI02Ns1ck/P/GDt9kmdxokgih8xsE1upBfi7cSimh0hydWQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMh7Pl5Z7LI5JIr4wqNtTqGXv1yzgBA7pLtXNYksWCTk3RDBDg
	WtMuZEO5XdOUjCMva4hpp8v3XG/hAOVIKvQWlC287rpXcwS7mLmnHGLf68sD2rW/Reldqo9qJdt
	WMO/eOWrsojUOAES3BKiwlatJJWkdEMHGR1jDbc/iRpwHUbVZzyPwhFbpOZD9a5YvHNJh5CP+jz
	Z5Pc1ps/OQgAQAydS5ln/Tcyozo/025Ao=
X-Gm-Gg: AZFdTZdElp9vjSA51yb48OuK90pE8oeiYQhVXMBN5vS8j+KzyqbqcX+00PVADpxRu+N
	u0rgIH9c809iASkjgVX0AEjgb7byf4N+mQoFwgjtRt1L8QGc7CdPHCjbNP5OLaruY+DSTNwfTRW
	oOf6XRjKrtHmVZVPDl++/Tv02IdElNR8v/09gZ2uKHyjbRjLxMSQc/SudqG2/Uq/Vb0g==
X-Received: by 2002:a05:6808:bce:b0:4e5:2f2e:45b4 with SMTP id 5614622812f47-5899d8b0da1mr14897646b6e.21.1798476702027;
        Mon, 28 Dec 2026 08:51:42 -0800 (PST)
X-Received: by 2002:a05:6808:bce:b0:4e5:2f2e:45b4 with SMTP id
 5614622812f47-5899d8b0da1mr14897602b6e.21.1798476701533; Mon, 28 Dec 2026
 08:51:41 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227035219.91079-1-danishkhateeb03@gmail.com>
In-Reply-To: <20261227035219.91079-1-danishkhateeb03@gmail.com>
From: Alexander Duyck <alexanderduyck@meta.com>
Date: Mon, 28 Dec 2026 08:51:29 -0800
X-Gm-Features: Aa3M54pTd-AXPby1RVoIFj0emBmB8Km1CMAbo3oeL7lBNnd4qL9nLYSK9CYSZgk
Message-ID: <CAOqJK27NQgtqEBTMQ2VXrhQbvSd81vt3GonJU-t8wNMY-qyJGA@mail.gmail.com>
Subject: Re: [PATCH net v3] udp: gso: Fix checksums of tunneled GSO_PARTIAL packets
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Willem de Bruijn <willemb@google.com>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>, Gal Pressman <gal@nvidia.com>,
        Alice Mikityanska <alice.kernel@fastmail.im>,
        Alexander Duyck <alexanderduyck@fb.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Tony Nguyen <anthony.l.nguyen@intel.com>, Phan Son <sonunix@gmail.com>,
        kernel-team@meta.com, netdev@vger.kernel.org,
        intel-wired-lan@lists.osuosl.org, regressions@lists.linux.dev,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA2NSBTYWx0ZWRfXzQnDq083qa2e
 BztfLWLTmZ2PlI86qe4PTUri5f2H+eWq1qK02lw2Jan0Uwt9Wsl59CswpL0zQpo/3g3cjZnAxRo
 +HjfTtOSK5OR/9dDToaiJ1q+0DHJBPam+7Wxeup2YjYQ9YKxC7W8sB+6ZzfsJdavAtSJ617KGIJ
 79FYRC7q2qu/iSTDYFJ9lw9l8ord5EHoXrdVNtSgjPNEBnZA1vOOtUwyqAyNdho5qcI7MMw30oZ
 l6rh6nWgBaPgHnW+m6faUBComBoSmN/A+55Inm0EJu85CtdTkLpee/FzhnjhA+34d5Wt8Mf/1Dg
 fe7sMRNFwFc0giiWbL02l6K5LEVCRI5f+cYi/499GoDBFe062WkLCJ37+PjE7TWudjx6K+FIWVU
 J6nkAK37eoS969IC2sTCuu+vTM0uEF72eJ6Q/UxgBhCn/xl5CGaRjaj6esnh4ejPyBE4U5ZrE6H
 HedpYVWdFU6G2ONzTVg==
X-Proofpoint-ORIG-GUID: YsSJ5y1Pf5-6NP6Cq4dzdYMTLnJomqTJ
X-Authority-Analysis: v=2.4 cv=FPyOVOos c=1 sm=1 tr=0 ts=6b32939e cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22
 a=FOH2dFAWAAAA:8 a=ZdOJq5TVHUfLlYI95PwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA2NSBTYWx0ZWRfX/Mzg10UPN+Yc
 vn9AfqrJxxUnN/+6MPtreL2e8aNQpFLrh6UHdURsuccvPnbhO58WAQOcaRSmBFn3Z6GHi06Ap4w
 30YDcSzOnd9sf4APK3/qUcfIA+/tBSk=
X-Proofpoint-GUID: YsSJ5y1Pf5-6NP6Cq4dzdYMTLnJomqTJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01

On Sun, Dec 27, 2026 at 09:22 +0530, Danish Khateeb wrote:
> Only GSO_PARTIAL needs uh->len to be one segment, so go back to the full
> length for other GSO skbs. mpnic relies on the changed checksum, so
> adjust it too.

The mpnic change matches what the device expects. Its segmentation
engine wants the L4 checksum seeded without the length, as for TCP,
and with this patch the seed covers the whole skb, so the driver has
to take out the whole L4 length. fbnic already does that for UDP, so
it needs no change. It is the driver that currently sends the bad
inner checksum.

I ran this in QEMU, with the mpnic and fbnic device models, on
mainline a79543c10b20 with and without the patch, and checked the
checksums in a capture of the NIC wire. The traffic was UDP GSO with
inner IPv6 over VXLAN with and without the outer checksum, over
GENEVE (mpnic only), and without a tunnel.

- mpnic: every inner and outer checksum is correct with and without
  the patch, since the driver and the stack change together.
- fbnic: without the patch every full-size inner segment has a bad
  checksum and only the short last segment is good. With the patch
  all of them are good.

> - csum_replace_by_diff(&udph->check, (__force __wsum)udph->len);
> + csum_replace_by_diff(&udph->check, (__force __wsum)payload_len);

On the Sashiko point about padding: it can happen, but only for a GSO
skb shorter than 60 bytes that never went through
mpnic_features_check(), such as the last skb from a frag_list split.
mpnic_xmit_frame_ring() pads it, and the device then sends the
padding as payload, so that skb is already wrong before this patch.
That is a separate driver problem, and fbnic has it too. We will fix
it in both drivers separately, so it should not hold this patch up.

For the mpnic and fbnic parts:

Reviewed-by: Alexander Duyck <alexanderduyck@fb.com>

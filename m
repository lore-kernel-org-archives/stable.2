Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797036455;
	b=Ui6PhMjt+jscRYXVrPDyMofSrRIgsEwV5ysHa/gXuhTFA2JC4flZGAhdDBQcWnBBev2D
	 ERa4NX1//9PW9HGN1aVbBAuFqgHRs4q1HKqGYurK5TzCNCvZl4rGK/3KmcJCdtIB6LNMA
	 w1N2dLabD0s3fM+JC/9dGtR03z3HCF+Sn93H3O9/bOKvXfhRCBbmR8JrCj3tEn1RNdxRK
	 7qk2/x9gYqtYPv4cnwzaAizkrqdetsQOgEpYeAxnavUcbK9xSNNv834tHqHuIXxA5120F
	 gl12F0LXK9O24k8ItqjjllEQsnNhNHWs7X02ISauD6r5xUeY62bIm6oaTARiToQjPUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=yA+7K8p+YBNhUDq8Y291nbfhbSatJg+BaJcsTT4JV2w=;
	b=MMaGAIM0gZOAdvWsnIX1OzcJaFtis+y9gWkRU10NW7mQSlZDph+/7lKU4xzPO4LHEa1W
	 yE7mniXu/WHQgTp0PrsmuEjzaeQVK10+7NSzdQrl6SSErfi46vLdRhzan+FAutf00puk7
	 QI+d+M7OZALHzuUeyt6p6gylLvpCeIbbjV2sFyAREuE8UbBzKw0YTwehI+4g8AnaPksNz
	 0qsbxaWFRIGZUUQFLt6BaXVOiI1SfCLyw75PpuSManQaJVYtJMDEK28C9NSMEsPntXv47
	 72J3CgVCsWLAv2IWzDl+f0OommM9EITj9AA5JTeXR+x/4R5x7QGaF9/y3zS3VQpHgNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=EF3j2z+r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDFF2606A325
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 00:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDFF2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=EF3j2z+r
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4b8587b395aso824540fac.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:47:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797036454; cv=none;
        d=google.com; s=arc-20260327;
        b=QYGJvdlzWXncnfXurRerifYFJIjLM2HsiwcGMWbWgQIZ/YLCFzCnkOoKzmy479hZLe
         Xegtghtl4JGcf1P04qvxLdQF/H0LlhwzmU/r4yWmurnd9bL+se4iIqh3vCME23bGOHoi
         7Rl9J+VbvXdQnUc7WLvCaiH5RT2IzmPimEO/3ojnEJU36SCQO1RlLSmdOciZX9prCeW0
         tentCkd4caJeMsnc14Qds6p6XZYYa6SXF/LB608dw5SNebbZ897oGuxuav1zi1agZQLW
         hflbk1ps6cYqVUiTRBYLVfHHRM55Xs1QRn/Vc9500GXrlXEjj0NSWFNun8aKl5qVKyN4
         V4ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=yA+7K8p+YBNhUDq8Y291nbfhbSatJg+BaJcsTT4JV2w=;
        fh=ZfymAYU4GuuHb+5l9HdRdFba2spcq/D6UCFFyCxlwgI=;
        b=V5haN0mTRfjTBi/e87lVSe6nadx4oiOCi0nLRdRP8oPVPOHKLM2uOjp54Q1jmTZwn2
         Sr4ZmRD6njEyOfw3LYSbWfZzLka9nCpYxavIry0OFGR1Yt/ovq0xzZLkTEoiLBTdI9wn
         xgoWoRo/kzH+Fa1ySXaAU+uueafMlc97vUSXBtzzAGtWX8bgDocjKBAkqDUSli8+fKSD
         1pUAOxJiMJ3zJMDcCT5VzlWtcRLoSbPTqKy3vnKC5tgZAWoER7YhcEbxqIfx0j7akxbQ
         YBIkMKG6NGGiP/dqSYMcVYw2UwH2kqOWj4zPYJ3oEd5y/OZPs4BGDYyRzD0UKTkrNpDj
         mbxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797036454; x=1797641254; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yA+7K8p+YBNhUDq8Y291nbfhbSatJg+BaJcsTT4JV2w=;
        b=EF3j2z+rKaVewsfTdKgJV9eK+uQ73N/KdYtJbzzGQ9d6n8aU/SpmyQ9zsSybh7FSbE
         Ca3atkCJ3SgwD2xbckqlMC4D3/KsK3HurEHnOhBHFf7wSIzH2U7mpSj4ePetl59TJ8Wa
         mhwqvcNFosPYcNRjSun/QhxUaaHR+r6PkW16vJPRN3hVDzH5beTy0nisZqxCrsPntuBS
         Udf5uPcehXwNczM/TwLZsmYGkLhtkBZErvVzdjgYtvXHpsRr7baDSrcQFDSX9ZdqXpL5
         K6Ltx6lXCukhWIJSo6guo9L/BhWsD1J/WWVII3DC6EwYoVuBEOncuLmP1/j7Wsr2l3p5
         M30A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036454; x=1797641254;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yA+7K8p+YBNhUDq8Y291nbfhbSatJg+BaJcsTT4JV2w=;
        b=kPrzlxR9BoN+K0SXO/neY7bo9xjo9Mf6WuVrGo9tqG8Ywx7MDA2ry89s2aWbOGVHyS
         HPp7+1WfeguvFE1P/vXqBzRhyMQ9TjgMBitBvsc4igI9zrSleqFyPRVkucJb3goi4onv
         KxrLf/3Kh+PNczn1i7gcwII6gKhEKO8cc0ZsLxSJN3/oYf3VkyXRJkwkuEbKBlTcnWYa
         uqlzWAPqZFNI2iSI7RFqaZve2mjbm8PXrWgFIKypOMph6t99+JqIEMX/RZgzGqnNPXQV
         OG3Uo3zD6bFNUGv0/3lafxmFrdx3GhWvfLSkUQWOx4YLYq99JKYLfxkbjeOeYXx1AEYa
         aB4w==
X-Forwarded-Encrypted: i=1; AL+hErETetlS7QxWjsCizSyezN4rmA2NdOSEktAfabDUQl1HLkvLwBciOBn9f/p6rPnMjsjAJsPThKE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uUAY02L5yqvCNR12KdbC7PWHypfBKiiBAQSlYCougQa29el8F
	pDftNKgiPkHR32jJBYe9mC29gBV7eoLRz52Jb6XRXQm86fCV7Iu5bmunKN9105rnp5tTKfYozR6
	a95jwFw8OImF7qWCZlEwxs+GpicnbfVvXRCSY624SwKE=
X-Gm-Gg: AZFdTZf0b3RUlnL4TsB+sSRx1I7tFWqSPqhWbZiNd+kbMZzCewRj5/thGEptW34ygG5
	wndu5sIi3i8gOD6TK8MN4IDLILG3matfkcyC4/IO3movbgmjDVeHucQk1T+k/5FHLoqmUosoQW3
	5nfO0Rhu6PpZ2z6ftIsetSaO6gaVmDzbMfhXntQ+rzK9I2KKGPAas7Cc+jCoIUQ64pRe584G+uq
	nnwzUGG0qn6yLzjvevGV3sBVR4gk5fYY3iLYpiNPSKjFclpHsWrB5DKRSzFQrmABLPsEqXDqnKr
	6Cnhe33za4/+wbkLWFkjQ/AEDkKHZI+KYjJneRxLcWN7m0jtZPnfEm4xtZeI+vG4CYsQP4e6rKL
	2RbPDHZsLtPJnBwhHIvA+uxRxHeBv8uXT5NRpr9fMWZwtBzPgC/w2rTZHoOXG5YLEn1AelR4XTa
	U9X6U63WqrKSU3fQOoajxb2LyLfBFJCFTmQn24n84kkE60cu9KDVbW1OCmyXicIO2t2eRHlpqVj
	bVFehDxETkb
X-Received: by 2002:a05:6808:c16c:b0:572:75e6:1cf3 with SMTP id
 5614622812f47-57fc6123d0cmr5219920b6e.35.1797036453898; Fri, 11 Dec 2026
 16:47:33 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 16:47:33 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 16:46:57 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 11 Dec 2026 16:46:54 -0800
From: ryosuke@ikotaslabs.com
In-Reply-To: <axtNxp6WIfuV-BAi@chamomile>
References: <d648a02b8a1928708125e07b.nf-v3-ryosuke@ikotaslabs.com>
 <axacyZjVlwiXcSE1@chamomile> <CAN2NGG71p+tjvaRpO30RrduiUTAn1-H14y-ufrWDgAyrjHJrtg@mail.gmail.com>
 <axcTvj2FjboxVP8A@chamomile> <axdAAx_O3td6Syw6@chamomile> <CAN2NGG5uWSPm1PmstPg2kpgtzyJyS4Ekvo4QWcS3ktsMf7FD9g@mail.gmail.com>
 <axiXHpAK8oAX9PTA@chamomile> <axiZTO_TLTLVof_x@chamomile> <CAN2NGG4zJG7t6VCUZM1UTYP_PFgbGQHoSOxrW8uJ-hoddRQERA@mail.gmail.com>
 <axtNxp6WIfuV-BAi@chamomile>
Date: Fri, 11 Dec 2026 16:47:33 -0800
X-Gm-Features: Aa3M54pgCbs1Gkff83NCK_UFz7PcWUJUhVk2Vejb78TmETkmRX2du9jyrV9Esu8
Message-ID: <CAN2NGG7ptVsTFq=CntwfOfYuYsf6FB=rO57UkbFcyWydWrSo5A@mail.gmail.com>
Subject: Re: [PATCH v3 nf] netfilter: nf_conntrack_reasm: fix IPv6 transport
 header offset
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: fw@strlen.de, phil@nwl.cc, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, stable@vger.kernel.org, n.fellner@logics.de, 
	yudai@ikotaslabs.com, satoki@ikotaslabs.com, yuichi@ikotaslabs.com
Content-Type: text/plain; charset="UTF-8"

Hi Pablo,

> If you allow me make a suggestion, I'd follow a similar approach as in
> act_pedit to make ematch matching on layer 4 more robust:

That makes sense. Addressing layer 4 offset handling in ematch itself,
following act_pedit's approach, seems much cleaner, and I agree it
should be treated as a separate issue rather than adding a workaround
in nf_conntrack_reasm.

> I would really prefer stop mingling with the transport_header from the
> conntrack IPv6 defrag infra. I think nf_conntrack_reasm should really
> do the minimal adjustment/update on the transport_header after the
> fragment header is removed, as Dec 7 v2 does.

I agree with keeping the nf_conntrack_reasm change minimal and only
adjusting transport_header when it is already set and points into the
moved area.

I also saw that commit e048a66805d89abb1694a6cdb3353a0ec2322792 has
already landed in torvalds/linux master. Thanks for finalizing the fix,
getting it merged, and for the credit.

Thanks,
Ryosuke

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796708659;
	b=0vviwVOm6kSHTusHYWEY42VB2ZG8sV8JpQglCBNhik4UDSwNmrYNn+vh38wgLY2GNPuD
	 B0nsbd5J+6ybU2Puh2jJqA3LseE9CkKWNYKGcM6z/L7/0gvvL19uvHBxTDxkIJkGmzkiR
	 8RRBwsUdA0HHAOfAbgxvbN7t3M3kSgehQ6apObBk3MKlwRpcPsktPY55HmZeqLcvLVx5R
	 lqmzHrK617eqkjoGZNbuN+3C1764p9mrLOx53EkrLFNKlgHb+EXwOaGAff+ObI7yFleq3
	 sozgZ7On4NfeL3qP4IHSrVcrYq80plNk6ij9DEWy7GnEeZRXalWU4UScWMM5EYBCqgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708659;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=xSNS1p0t8YPHjRp2CvVUxUHTrVqHDdR690VZKRtsznQ=;
	b=11pEDIhAHOijhVi6hZySYghSBeCmx0G+rJSb3DTFzhhHxhoyS6xXZaGYJC+THOUpp+Hp
	 fCCCztBqQ6K8ljzFb6P2So2Uf/eWEP5V+4ma1wzUR9ypZxr2dp2dKj8RzgCI4E76+Go29
	 JQuNRAyojZmr/CbEQ3VytJdvYGbp04dvuI4qcKY9yAjWMAO4WWUC8TaygabkfBtqbf95F
	 jQunM57IHpPCewrgXLe62HUBNAJoKu4Sf5+LcrK6dJAa28YkAPkNAbk4VMD3MR1ZWUUXI
	 tqi1Yy12M8K4Zj17vBjurZGruZO9IWJFNspqEer4sEPkZc/mYUrfcRKsNBjaEUqqTcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=atZt6X53;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F79606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 05:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98F79606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=atZt6X53
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B847d3q2686343
	for <stable@vger.kernel.org>; Mon, 7 Dec 2026 21:44:18 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=xSNS1p0t8YPHjRp2CvVUxUHTrVqHDdR690VZK
	RtsznQ=; b=atZt6X53q2fbKEYbtpASuaP0dEGX3OUZVA14rZiaBkCr9ZYcv7cWD
	f12OjkyFO+bQGamUPdrqIWLfmMctvRcGpUgXwFrf86CeC0i9YxT+Ywp01jDj1+hD
	z171u30laN9K1NQ1crtM++/cLU9sDd3FKJs9v+5VojHyn0EQQbolg/LRefWY4IzP
	NVH12pMF1UrttqXOFtj0zIFVRRGsCwsjbB05dIsSW4Ias9CiibFyHJd1QhKG6052
	jVCmouSaEgP9Wf4Exwufn3wVyUKl4XCujACmj+u+JJG6cuEwe95jmr3EUHs/6em3
	PX6AEz9sHDuvfzQqT3+3LvgKtJa5ecx5A==
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jcgk9xuak-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 07 Dec 2026 21:44:17 -0800 (PST)
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6bd7b85773fso121151a12.2
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 21:44:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796708656; cv=none;
        d=google.com; s=arc-20260327;
        b=GIun6o1c0s8Qz1hcGtD/W2opHnFzyMd9pdEepdWPsXOROSWJhk4pnu18CyVYORafs6
         OFy6xAZDC5+1ti2PDqP7Ozk2flb8GjC7XFl/LCVMf89JbH7iFiBu30YL6nenZBTNlLZL
         y+TmOn0ZfW7fT+8cVYkqGdVcqMf93mhXUlXZ0wXUX4M93ZsaKKNGSES6tNpoLf/k41+i
         SIcpe+IWdsq/yPx32Wa5FqeNAgUD2uMbkRsGeAIW+S4vUqkZ70zuqRLu8NPg1I626uCd
         2zroVO0YtoVbq/EoFEljIKi6yC1D1s8IOYIjtjz4ZF/b1o66TxqhGBuVyDS2vOvKvF7y
         g36Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=xSNS1p0t8YPHjRp2CvVUxUHTrVqHDdR690VZKRtsznQ=;
        fh=G0Ksds8CLPiXsuHWVEY3djUVyjQrqhP00QL0V3Xxmfw=;
        b=F/WCweiJh0Tq9BCVyxssjTpZ/K5RG5hBMuDPvKDZ6TEcGETaI1tOC2ArScVpLenquc
         KXVe4uAxBJHZPlUjOA9UCaUrpGuOjngTLP5q/1dR/kIUk9RassbeTQkkDfQEHuvOvlf1
         t2FSYmI/0n7aHQYWvshl3aSdr32vC9hEdJeupD+8QGvHnCikbdW7ylLIx24RzuARQsnJ
         PufEhPc1Jv7SM4seswZKHkwbTGN1hTdOEm1AM20oSczKDrlKdSCFuvvQhNydErsFOEMT
         N8ZH7ZxyVis/9TCp8WdDAnUIRNI4Epb4D3ImR7GLCv6d6ZgpGyryqlsbnOzFvsM01JUL
         oQcg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796708656; x=1797313456;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xSNS1p0t8YPHjRp2CvVUxUHTrVqHDdR690VZKRtsznQ=;
        b=ooakGMIOn9UqYh3j0kKEmSzTTOlNMr7z4atEnhhlj2nThiO6jrq7UTPyIcSMCiXSH3
         TebxJGz7s4hk82xk5YvueDRDOd39E9yUfmZq6FzK2JOqAqoNADDf1pVhrvS9Y4eHRUNg
         GkHiCtgt77K5uZSk7HRbr/HhrLVBdx6L1nmokm+YILpYq4z1x8g9vJDIIpA9QdnpPHtw
         0WuHsZPTkL1Pna9LMuimjbcniGbQa9lgz2qepW3P+Ox7IKJ3lFcbOpVF5irIYcIm7rfa
         8yA2lrK8LvizuXDyMicJ6UFYa7q1pUENWpzjRe+B63y3snU7BNmxqH/Za6NgukSg6dwx
         B4sg==
X-Forwarded-Encrypted: i=1; AL+hErHJcCKAWoo0ytnCF3UwZ3h3pzRvb41RH97+nlQqlaRtQrhFRZTJ+Zw6q5LMnuP1+3G7jBzn+4s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoRp4smWuPOn8mprOF8bpD+/8Ep0t7Uhdi/hQXLa8q5SVAhMTe
	AIMZV6WXbrPpZfPbhjxA4LwwIOlDD4AQHrtceVvo1VZPCOszo8TURGw6LJLyJ+pKq8w26KvO6yd
	pM9n7MkYwOT2KszDfuF/MChLZ1ltutZuAoGKPg3CdMJJCeiWHNjVpHmTs5jrHujeY8kYjA8K4pJ
	WchSDmfbE6MjoZTj51HSyR41zCbf89pGk=
X-Gm-Gg: AZFdTZeMWat/lPN9JrS0OUwqCYYn/1sgPy8pIX1EEPEtrm4P7DcYQIk3jonFgjicoqN
	+Cth786iwGpl5Ze8rKe261LZOXRGuyakyxYp1d5ZWKB7SoAGObuRu0aqFBCdaLYfDsvqV7HbF1H
	yKseME19Cjle8vax9BqVQmJP+T8to6HqixK6PPAPNKZBA1iqDZY+z5U2B+
X-Received: by 2002:a05:6402:3645:b0:6b8:5823:1ccf with SMTP id 4fb4d7f45d1cf-6bcc213f1b1mr7961750a12.28.1796708656445;
        Mon, 07 Dec 2026 21:44:16 -0800 (PST)
X-Received: by 2002:a05:6402:3645:b0:6b8:5823:1ccf with SMTP id
 4fb4d7f45d1cf-6bcc213f1b1mr7961729a12.28.1796708656044; Mon, 07 Dec 2026
 21:44:16 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206112432.2391601-1-tahsin@meta.com> <dce8c962-396c-4ac8-aece-c27926dd6a54@linux.dev>
 <axcE7UxW/ZPPvqQ4@devvm20253.cco0.facebook.com>
In-Reply-To: <axcE7UxW/ZPPvqQ4@devvm20253.cco0.facebook.com>
From: Tahsin Erdogan <tahsin@meta.com>
Date: Mon, 7 Dec 2026 21:44:03 -0800
X-Gm-Features: Aa3M54reCeL-Q84ovGbwIXrx6GP_WWI-UZOu5gj0dib20OHsKWVwDoNmaHGq48E
Message-ID: <CAC06M+XbbTX7qOE_8yrUceY5fLuXZv3VtruKA8v+49c4oX1Jsw@mail.gmail.com>
Subject: Re: [PATCH net v2] tcp: fix scheduler starvation in tcp_sendmsg_locked()
To: Joe Damato <joe@dama.to>, Jiayuan Chen <jiayuan.chen@linux.dev>,
        Tahsin Erdogan <tahsin@meta.com>, netdev@vger.kernel.org,
        Eric Dumazet <edumazet@kernel.org>,
        Neal Cardwell <ncardwell@google.com>,
        Kuniyuki Iwashima <kuniyu@google.com>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
        Ray Zhang <sgzhang@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: Qb8Cc1VpJ0DyNR52Vs4d2yOwYpJ3hatP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX9dbHe3QIaXXY
 fl7MKdaY1OZ0tS6x74PEceV9H4XVd4n/qoqqKcWh+bzBKtoJChZh+qP7/wBVkEyf2zI18oD1mr6
 Bllkvj1EPwt9WyaxXNOto7GrRaiGjY0NrIysIcjenZJOFeXJx4sDz6efJYHUt4hoo1L27WIlv5C
 WHx3ekLjtrhRx9qGsOJUwpaNWZxC+cN6wTVmcqzMK7kebffS/Fm3qztxCFSNs2rIjn3lwY2D//0
 PodhxPuNIjIe4iG6W7gJkEBJEeE9ZR2twN2WISsmZj+M6QggP3Lh96zVW4GuJNvjS9qrKxqtGBe
 snoW4cBFuaXLDbqhJO+z917SP0ZEmoVir5cfdm3SXEMh0dWBa6bEHXR0eKt2pE0v9AL8I4odBk+
 EH7YtihO9X5Xx3gAZcg2zMH4Oyy1oduLOWnI7m7chjiWAZoKI6x3WXd/Iwb5/2tQjJ+fC8WbqIM
 B7krgxkwpWKShIr7Xcw==
X-Proofpoint-GUID: Qb8Cc1VpJ0DyNR52Vs4d2yOwYpJ3hatP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX0zUJ1dFyuGW8
 2dUvQroSR//tM/y8RYYkprv/DwLdYiUUiWZmAmp0E0erUYeHlGM/7rmK5LnJky7NPyjOTT8ebKo
 LG08w7aboU7R0apsKc/YOU0GteLn3JQ=
X-Authority-Analysis: v=2.4 cv=cPJ1IVeN c=1 sm=1 tr=0 ts=6b179931 cx=c_pps
 a=9KvDgq78n9V61H3VJbnhTw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22
 a=TVm1I9kV9iBwHKuEtE4A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=j5kO0B45gQVIxiUYEfTy:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

On Mon, Dec 7, 2026 at 11:11=E2=80=AFAM Joe Damato <joe@dama.to> wrote:
> On Mon, Dec 07, 2026 at 06:48:33PM +0800, Jiayuan Chen wrote:
> > It also adds back a cond_resched() for small backlogs, which is what
> > 16c610162d1f tried to avoid.

This is a valid concern. I reproduced the workload from 16c610162d1f as
closely as possible on v6.18.66 with PREEMPT_NONE. The baseline with
commit 16c610162d1f ("net: call cond_resched() less often in
__release_sock()") and the v6.18.y backport of c4e4056b2135 ("net: count
last skb of each sk_backlog pass in __release_sock()") was nearly clean,
while applying v2 brought back the retransmission, loss-probe, and DSACK
behavior that 16c610162d1f addressed.

I will not pursue v2 as submitted. Ideas for an alternative fix are welcome=
.

pw-bot: cr

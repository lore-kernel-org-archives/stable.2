Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.219
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796470378;
	b=cZH1Dsv8l+46n7uY7Gp+vx4EvTTCccVvsAu1cAmUWwtoGFjqBp3P4umlgzKR72Ub/MKq
	 IVm3duEuPEZ2urdcoslglMTlYMiN2V6nr2Qu9lOlzvAltu9XcSMi6gaK/azHZjvwiiELy
	 LpwgYEOJ+JWz7USCeexCvu7GCPKDH9WhaerCw/7EfRViGSOdE/GqISLIKuZwU5djlYjbm
	 PugizZr1WW8JNzhq1l10YJSYhIbzvHZv8l7EmOz6MZbhNVAkLHUbvKT/JdxJqPRwtN7Sh
	 ZjWGS0MwA2c6Lg1OsH7Wj7GelmpKTh5PihSSpGGqspgiUluoEtyznh065ZWnM4uB3PA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796470378;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+wctcp+sC+o4tP8iShW76xzqb9m/2FITKjDTGNOD15M=;
	b=lC8AnUSnjaVAjBsmMybvOm2EPaSmwIB5Mz73oOfW5sA2tMhgAqiUa+jff99tawdLZqHU
	 C+TIZH+m+zmyDr8q1oZ3Q5da2+mBMZDBeJB60wLdvpswjP+SIBg9zUJTz449bJS6bCJUY
	 ojjUnENhygvJDaRA70s7ue9H+M1lZrMyNYsYSd49Ufay80pRGWcSPcviVDrbKQY3MCv9K
	 4IFCBGgJ45+r4ukqDgMW5z65gaQ5EPbt6owefZLdtPk8nuZJiRt1HR5F224E9YrAGx8by
	 yP/SaWi48OP287SHypeA8MiG5fxYGKolW+dPAnm3lC37sh39FA+dPOdmKh3iBXrIQrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=iad12F0O;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=GYYt5+UM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.219
Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [81.169.146.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C443E606A322;
	Sat,  5 Dec 2026 11:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C443E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=iad12F0O;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=GYYt5+UM
ARC-Seal: i=1; a=rsa-sha256; t=1796470368; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=gPyZ/pK2aSRqinJghMqlpk2vvkhvhSnXlFx1p0zOBPttDC+nUSXGUIECQKaAfU7Fb+
    rat9qSFL21rbMG5sRwNnXZfu7fAAMdv4O79Bqua+mNhzIEsH5Cz/vGQlWvC988payRq2
    fwUjd4VOPFh1N8MIxYLBE4qPvdtNmQQcRd/aXtC0Bb1HKRa5FynO8qQcEgBrp+Zy8WV6
    RlCXJ02PdKQgokCZ9zXx364HP1Wa8SttkPggrfCiueGsG3yt4bssNYVav9bvd0iA+ngy
    x6RfxKLHMf2hY3HGnwbCr6+UKRTsEV9gQkzxcvbyOcnFOfJGH/pS9LJsnO/vkW0QtotW
    l0QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796470368;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=+wctcp+sC+o4tP8iShW76xzqb9m/2FITKjDTGNOD15M=;
    b=PXA7KxD+nvgKQkCvsbayXeJSPBvWGeZLw6fQejkf/eJU0Ez1+HWHDWWdKTyn6Ikusx
    87HExUsfahkt+2uMuc5NxhZH+E5Bi7drA8lcJL9Z/iAnSqwAkmUy9wvMxVoX6BLz+EY6
    0N0meP4g0PTFRfaYDUmRCDRS6lwzdBvfquT93H+MMvrYEPCL9qjhND94k5gSmr1L5ZvA
    FEtt3yBoSu/mUzKhrSjBp+2Kt7f4nc63pIujubh5esuYv8C+x9cQ7mf+EJaFOcrChPPN
    Sz1YXze9vQVd2tyeG5hQ3VGGg26ulnjIGAtHAWrCFbc9e+7yUPtuaAkNxC1wq4Mzsozu
    4ODg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796470368;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=+wctcp+sC+o4tP8iShW76xzqb9m/2FITKjDTGNOD15M=;
    b=iad12F0OXY4/l1WZp0OvepOgcwwZbBrk70W+XENcvXlrckg3kY4jjm1xtvVGRcAxzm
    qH5Ducwmrq+QRYTmQg8s68r6kExaYUtPaxfbP1aCslD/dETcTb3hx8lRoRp7NiRhkPys
    Nh1EWHUWbH2JQqj+mdwnYPQ9t9jcAa0eU+jGd9t/Ov7rG3nWDI2o8BMf4FJIIa50qhkP
    pmhPYeCcnueKvQcmteZgLtkB77CJ22FVF3N2beAPjupYypwC1KyC58gek95ccg8PUgEI
    JWNb2H0n+kHWtbzTscOJt9NKbUOchJTUAlN17wB0fBDQLwqFs4xHHUmdcO1VK60RFdUO
    XCAA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796470368;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=+wctcp+sC+o4tP8iShW76xzqb9m/2FITKjDTGNOD15M=;
    b=GYYt5+UM3Lver8UmLkAqpMRodgC3QpUv6OcYJnF26ij8NNH1X5VXilLQtG+9S13e1W
    tt8Jrcv7C2umBVWd9sBA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [IPV6:2003:da:ff08:8b00:87e8:c3e3:a40d:9dcb]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5BWmbZK
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 12:32:48 +0100 (CET)
Message-ID: <76b340aa-77d8-4168-9846-c33f68c25a9c@hartkopp.net>
Date: Sat, 5 Dec 2026 12:32:43 +0100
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
Subject: Re: [PATCH can v3] can: gw: reject frame format changes in UID
 updates
To: Hungyu Lin <dennylin0707@gmail.com>,
 Marc Kleine-Budde <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
References: <20261205094741.38176-1-dennylin0707@gmail.com>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <20261205094741.38176-1-dennylin0707@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 05.12.26 10:47, Hungyu Lin wrote:
> UID updates replace only the modification rules of an existing gateway
> job. The job keeps its original flags and hop limit, while cgw_parse_attr()
> selects modification functions using the flags supplied with the update.
> A request that changes CGW_FLAGS_CAN_FD can therefore install CAN FD data
> operations on a Classical CAN job.
> 
> As in cgw_remove_job(), require both the flags and the hop limit to match
> when updating a job by UID. Changes to either setting are ineffective
> because the job keeps its original settings.
> 
> Fixes: 456a8a646b25 ("can: gw: add support for CAN FD frames")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>

Acked-by: Oliver Hartkopp <socketcan@hartkopp.net>

Many thanks!

> ---
> Changes in v3:
> - Also require the hop limit to match on UID updates, as suggested by
>    Oliver Hartkopp.
> - Add the stable Cc trailer and use the CAN tree subject prefix.
> 
>   net/can/gw.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/net/can/gw.c b/net/can/gw.c
> index 8a5327d8a00e8..a46f781aa67fe 100644
> --- a/net/can/gw.c
> +++ b/net/can/gw.c
> @@ -1123,7 +1123,9 @@ static int cgw_create_job(struct sk_buff *skb,  struct nlmsghdr *nlh,
>   				continue;
>   
>   			/* interfaces & filters must be identical */
> -			if (memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
> +			if (gwj->flags != r->flags ||
> +			    gwj->limit_hops != limhops ||
> +			    memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
>   				err = -EINVAL;
>   				goto out_free_cf;
>   			}


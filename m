Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797530999;
	b=m1S4ZZsVXKt556qXL6MwCFKvojW2ZwzNTbB0itUoJGWp+J0CNN1TavIGDJEtMSe+B0EO
	 QkOqxf/5tDWfxW+wrrfbd2PdThX2dmk2kshAj2uY3ON/3tW20SqH5Na4wz4zH0Eq+skTH
	 o4yJoV+DSH6OJlxW9jCtxaS0ZJocD7KNTFiYl2QkLZMJT8+puV2cxeB18eKq85zZLMYrw
	 wsdwm/YoAIoQs51/caPbU7VNb5C2Wy7s15CqbXlMGwq3wtuKy3Di1jNS5ZuoLDFYdx9NJ
	 0Y22XPHlhhAORzxbDxjzdFuPGQDRwxjNBrXRnj3eGnV1xrcU4Jbs1W0jMAyWEvEtjpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fde0ZDsT0yWw9Esz/vvTcvUVKeOhVkKp2ADnJa50luI=;
	b=unwbwFn4FWU4J6EQ+OTANt1xm0Ug8t8vdVBUwBlmF7e/NwMksNwrtGhYUqLW/cE2Lubz
	 ODAaK+fvw5c2M9WYNQ7CoJxKizFGD0+GxlrVIHC+yhDr9QBcvf7vrwKPjs8cOvjXwxDT4
	 mLiDfism5lKDAQnw8hMbsiyzIDcD37zilpPMIdW016XQKHqas0RnZiaYW2uTNbZzQ1u1O
	 rou4hMdUGWO47Jku7honNwBjDeiIfLbP323R5b8Fx5j0sHjJzdAsB5Ndl2Pobk16awh6f
	 B0N9aMml2hssqLgy3ve8yvqlXMnWZKZ/E0B77XQw+twudN9qIJbePqMyS/XGjqMuceA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WtWhoQyB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF8B606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF8B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WtWhoQyB
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-54492d8a988so62941cf.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:09:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530998; cv=none;
        d=google.com; s=arc-20260327;
        b=ZngeNk+RT+rVzTcNyRze2IB7W/H13T4c+5y/EcuholXDLgSd2cyfBWFsXLbwl8HT1N
         77/k9qjBUsndlPOzMOH7hBAsp9S4BBt29iCEZLAX7UvyXDBN7beJWwiG2p+pC6c5BmR3
         z0Ga8wmlg8GVY13ZR/EMaqlNiauL3Anqk9xQPsJo8LIm3xGz8b0z4hLmNeoC1Ka9pCz2
         7egFWsD/q46b146STGI2q8ykYoTPQz5UUC/dIAhHSNM8Qd78+zod1Z6gATWaEEprPFvb
         GBEFGqvh8WgXCbyfsL6XCBaooxv3nSnLJrj9lENSNGI7N6oTVMhX+zTlSLjKmJ++ZPWJ
         BHUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fde0ZDsT0yWw9Esz/vvTcvUVKeOhVkKp2ADnJa50luI=;
        fh=0xBXQySJD2IWE565YsvJe5+JFCoC5mm6shBTjt2r2D0=;
        b=gzim35yMRHmMmVGIx4oqEdvYAIlSbxV4XV6gE7TUs9WAdz9vEG32HX/sAe4wcW55yl
         LK3kcfPECkPXchPecpEMPwUsNvqPdsF3832oWHSCkKtiuIJawQj6VR6w96b/Un/JzsrB
         bHxAXPBPIxGXBhMVHnsZil6WNlM82jdjsJMNQ1ovjyaUx2B2AHdjOH+jIiKvDiI+Ho1C
         X2uzWCgm+TnwQooXQOnX4wVF8YSl9E3peglL7f8RTO2qxYb55TAoc3Va8+a/AME/7VhO
         2crq2TZQih2DAFHPBoze1Lc4aog4S+LUyGuvf9yFUEThDIIX+eJ0e76lqmdDmvBJrk2Q
         Ofjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797530998; x=1798135798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fde0ZDsT0yWw9Esz/vvTcvUVKeOhVkKp2ADnJa50luI=;
        b=WtWhoQyBLtl97fQnMQOAzEPNPrWgxHDlkXk/9X7Ly7T13tFg2b93Go7Fpyu+2Vb0No
         6UzNb90Qz1e2cFFdjgOUINY7zoVGmY2agygnlTJuVFj+BIAAkhuUR133oxpj1x8yBow+
         8QEcVi1b1/wkfGl/cWktS6CzzHVVHGOLfJuZ19lzwkPr5U6ikFBfqzvaaD+Wk3HWWmzU
         Jdh2rs7FpbgWbkJ7/xnxm3yiniA6duyZul3bbFFzaSBMpF9yKEsDl5YJNKEO3VOKZYYG
         ZHSRpwFtQQMY/sCnkom9NBDhc9x3Jqk8qYe0LWMnZPVQ+4kTFR/7X8PgQVsHA8/Dlx3V
         ttSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530998; x=1798135798;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fde0ZDsT0yWw9Esz/vvTcvUVKeOhVkKp2ADnJa50luI=;
        b=mSRh7egmcsSSbfiaw61mm5hUk8RXp816NjrovQjYV0DMEev8FW+jDPrPVCkH/HwMPk
         EYKiFTXY4kKWps+CVM+aNNPnnlKdsnfrEgW7yNDX/ojozJkZ+nE7O2yHMHvNAbu/G2nM
         EMFWw2lKtdkodHqAw4QbwY8pLgli+jUR0layN5nxMtuujbeFd/g9fFy90SfufGWJfjfv
         fRnfvsRyJQymadxGaJavfwCNZWnzqcl6qU7b7pXQ9IMLU5E4GpywYWeUZ3PHJTxcmx0B
         zLa2v3eOr3qB58vIAnKzUdKMkaSuCvlh/xKkGQmgsHEyFgiMC9/jYtAH8lI3R1reglbf
         9ucw==
X-Forwarded-Encrypted: i=1; AL+hErGzsPqmYzYATbtaCuR1+OIlKHJJUPv+uhpFUmGCOZtbL7HNJlDksF4IpVARIr92h2DTlsXwawg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDOk7y6+myO4Rmro6wCT/AuTTJq1uKdSnFEkx6t4UQ8yxM5MP4
	tLmaPRRJLmh+Yj1e5glOMjtDh1Z2ZUsWNRAXGcZfEfH4UkoU/FsluWDkvEb/QgHX2sz1+1TBaEh
	08XQXPRWI6qyGKw6ZnzbULXBSfQcuJVcCpTUMVwMB5X8zF1avVS0eJUR3
X-Gm-Gg: AZFdTZfy/9CIeI6sRBkJRvjTh8LjOaY/xK0y+l+wQ7KrIxQ4AqRl8PQhHZYE6P9tYTb
	7Ds43t3rpF5hu2Hn2wEa7m5QQ8nXJshED0L0tT7oCYPoz2ppDdSRHvmXvKtuUD5zPS1KqcvJYhw
	1JpOey2BjzxfdncSlP6U2+2O2La9+XD/AJva77hD0TLATePF3deUtri15+yKQnAXcm5VMau2Zju
	ixxmBol2ETCBUBcBThNdkQ9aqi86GH74849GCMlAUzsocpn3cx9lH+HXNxSHz+luUwlLkrHqpff
	U9FvA36r/lgg2gjlK2Dk0zmjeEPf6/k+4HSnjiuMwPH4nNKJdz5/XQiGSae4IEs7pNo/x8h1kho
	jPVztD5SGaHMc0QET33cH/BgHVPi6r/HEhcQByp4oY3V0hXNger1wklkIzLEoUOZffkwUaP0I4L
	Hfsj2wzL4xjxsZceJuJf0rtdvZ42jrvVzlPP/qN9p0hwkIA7ynVp3clNUGf8LoU8aRZCRE2Q==
X-Received: by 2002:a05:622a:8441:10b0:55e:36e0:29e3 with SMTP id
 d75a77b69052e-5605abacaadmr1412351cf.20.1797530997732; Thu, 17 Dec 2026
 10:09:57 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217034734.253531-1-jmaxwell37@gmail.com> <CADVnQy=D9n4z3CpU0GAVAyh8fQmUd_=+zR=Qr7LMnAXnAx7tuA@mail.gmail.com>
 <CAGHK07CPCU=Y2-wTzG8p9AT2BVfvdo9UeSfpxyLRiJt4aVFJUw@mail.gmail.com>
In-Reply-To: <CAGHK07CPCU=Y2-wTzG8p9AT2BVfvdo9UeSfpxyLRiJt4aVFJUw@mail.gmail.com>
From: Neal Cardwell <ncardwell@google.com>
Date: Thu, 17 Dec 2026 13:09:40 -0500
X-Gm-Features: Aa3M54qFDzRJ24jZquZ0B-IcjqqpHfW4T3nB0Y_h_FEAB2Xg4En_LpBCYFmRjkY
Message-ID: <CADVnQy=sErgwaFYehXcvYHi_jLqh-kzR9hq-f+kSygiZ2zb20g@mail.gmail.com>
Subject: Re: [PATCH net] tcp: fix tp->retrans_out leak after non-SACK undo
To: Jonathan Maxwell <jmaxwell37@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Jian Johnston <jian.johnston@gmail.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Yuchung Cheng <ycheng@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:37=E2=80=AFPM Jonathan Maxwell <jmaxwell37@gmail=
.com> wrote:
>
> On Thu, Dec 17, 2026 at 3:25=E2=80=AFPM Neal Cardwell <ncardwell@google.c=
om> wrote:
> >
> > On Wed, Dec 16, 2026 at 10:47=E2=80=AFPM Jon Maxwell <jmaxwell37@gmail.=
com> wrote:
> > >
> > > tcp_mark_skb_lost() only reconciles tp->retrans_out when the skb is
> > > already marked TCPCB_LOST.  A spurious-RTO undo, however, clears
> > > TCPCB_LOST on every skb in the retransmit queue
> > > (tcp_undo_cwnd_reduction(), unmark_loss=3Dtrue) while leaving
> > > TCPCB_SACKED_RETRANS set and the skb still accounted in
> > > tp->retrans_out.
> >
>
> Hi Neal,
>
> > Thanks for the report and patch!
> >
> > It seems bad to do an undo operation while there are retransmits out
> > in the network. That's because, if some of those retransmits repair
> > actual sequence holes, then that means there could be real packet loss
> > that the connection never reacts to with congestion control. That's
> > why tcp_try_undo_partial() checks for a non-zero tp->retrans_out and
> > bails out if that's the case, rather than actually performing an undo.
> >
>
> That also explains why tp->retrans_stamp is not reset to 0 there.
>
> > Do you have a sense of how the connections are performing an undo
> > operation while there are retransmits out in the network? Do you
> > happen to have traces or packetdrill tests for this case?
> >
>
> I don't have packet drill tests. Jian reproduced this by introducing a
> partial ACK
> and observed that tp->retrans_out leaked and then the connection got
> a premature ETIMEDOUT on the next retransmission as tp->retrans_stamp
> was stale. So the main outcome is the connection dies long before it shou=
ld.
>
> > I am busy with other stuff right now, but will ask an LLM to try to
> > figure out what might be going on in your scenarios, and write a
> > packetdrill repro test case.
> >
>
> Thanks please let us know if you find a better way to fix this?

Thanks again for finding this issue and sending the patch! Gemini
constructed several packetdrill reproducers for the bugs you
uncovered. The blast radius is quite wide: this problem affects SACK
and non-SACK connections, and impacts basically all undo mechanisms
except for the Eifel/timestamp undo of fast retransmit (which has
protections, as discussed above): it affects Eifel/timestamp undo of
RTO, DSACK undo, and F-RTO undo.

I am building a patch series with undo fixes, undo tests, a version of
your patch for catching and fixing the bad retransmit bookkeeping, and
some patches to add WARN_ONCE warnings to catch these kinds of cases.
I'm having Gemini review the series and run the tests. I'll send an
update when I have the results.

Thanks!
neal

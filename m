Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796093830;
	b=1NE2d58VJd1eTbsZtUBo/Is+JPAwA9g5KoM13eXru8IdVaZ9Zesm2kQUxjGG+um0B/iW
	 aQ8oT4nTEtFu/dYFeCfeFLNGWfKQtqfLVinZOZGI8+rgJZOvpzoHJj2+MUInYqtGuD/m6
	 q6Wfmap7svXUnRb8JpwLF/yX92x/BivUaekiJR8kkXtNaZyvZhqrz+ef7teyifbiF4oca
	 YLMsUR8obJXQNCkVxbOTBs7SVMK0rM8/n69orJmo2hOKdcc6JLlyaPfjjc02KmYrDlv3h
	 u7hqfuDCWNi8GtMBQCIdmovrrjC3bAxWE2fuiYga0iqmyTfvJBMaZLzP+Hp6LZDC8DQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=doR3v1aR8qdLcspSbr+mWAizDo7OWmoPaRZ+X7UkHLU=;
	b=XnZ/q50yLfcySm3IWeoJiAI0QE1aXAr6c2h/H2YfNUVKbMf71BnyroMcdDaWxNNkvoNC
	 7KNdj1SZOvuxh/gKc7oi+ZlLCJJ5aO+DOYCGjpNKC+iKc4DCXflPt86QeJZHkSrBts56h
	 M7grjSEfIb7EsugRuOY8/04NGWqeuRvVel7S3as+q1pVGOwqyokcoBLD/R7KqzZ6uTBxe
	 8o/kC+et1dKTGQpix+k+WD8XUNCAkRi9fMV5W67DJml1DY+a9qqkYf/pJBggMP5YblN9Q
	 v9f2EQzNkaUXsKO2MGMSNXZz2Yv0lzGb7RKjnz3iRU+SCKR+6em0NoIIQULtbcjj6ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNphWPz2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 409D7606A32C
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 02:57:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 409D7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNphWPz2
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c344258d79so2017523e87.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:57:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796093828; cv=none;
        d=google.com; s=arc-20260327;
        b=Cg/hfMd3CafgfN0Y5wqM0Q+TaC/8S3LhaUYrUF749fGN3tUgs36r6Pzo68LiLWma3k
         ql1Yysl8s9iKwtDio0vYCo1KALjtMqz37Y/aI91gIksFLgYQeLNgC+Ip4GOQPp4qTe/f
         fvI8eWoAq6xsRTadMvANvr7j2ssj6N+eOj7ejmiV4f5WYUtKU69C1H0NRoRceljfj7/+
         cujtimjdgJeE7yDczmNpvwPMWLMOIc0IFm7p2/awhzS1yzSTssNMs+s2JxCad6Gsinqg
         ZUymTOHUW8OIX0qv4jQMW2Lx+b+OhIGES8dvNcdCzqZDx/DybMFEpmZdE3U4+GOI5J7c
         VqJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=doR3v1aR8qdLcspSbr+mWAizDo7OWmoPaRZ+X7UkHLU=;
        fh=YNOFq7neIZ7grFRrRYwMLvTOXT+hA9SVmwFddVtH7c4=;
        b=Mk7//HmMkggAarR+Q93VnKxSmZMK//4usNyetrVoYtd6YrcijSzhLNUkIxQzqNlGRh
         d7RJmCPTmP4Bm/qU3//+pOmC4eLVJXvaIjofcE2pmCIaFgQuQ7L3dKscUx2s8/ehWFj4
         /NZn544QYUDKfJYZarZm/trwiqmbO7/kkAconMiFv8fuaEwdybA91t9FTirJTTqiuPXA
         MyAvEWRWqoTBmZtbzDfpeaGL6paFGRSu0BShDdj4CvVnwwUChSTW4snUgKLdi1vzr1sN
         DE15e/FLScmyni0TAUh4AdaQbJ0tqB2FqiXkqSfpTL2WHSRD+6duoaXt7qnbmrjPiuR9
         VhVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796093828; x=1796698628; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=doR3v1aR8qdLcspSbr+mWAizDo7OWmoPaRZ+X7UkHLU=;
        b=wNphWPz2XnUQqGH8jqSo/tXud0bU1sjTgemU9vylfL/TrD0dKxb9jxVT/aa/8h0M9c
         zwjHykebNgHwotyFxM11HmnfddfzspQFtfAyM20URSrWl8ls7txYdlvvJdkomH7qPey9
         6WBViEqi7dUOOVnH5J4YL7bJRr9+Ru0+DmFii1c1iw/+mwCZFwGDRFMLgbNIpEiqN8rM
         QwCHZpNhA8KBbdBVex7upDXooqux04rbCY0K7WzZ4dty9lMeEAwgKA2ZRDj9aM882dBA
         lEWr4om6Bo3jsc7nwFw6CkYeR701MVePrgnyx8ZDIO9J08D05G93AdObthxe5I2hMGp1
         /7Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093828; x=1796698628;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=doR3v1aR8qdLcspSbr+mWAizDo7OWmoPaRZ+X7UkHLU=;
        b=uiPumdYLngVVUkOrGRqsWH+R7H4XD9vY5HOfGS6ux9JAKqvqwE6PCLzcHKXifnFUDE
         czDR3g+SSpFk30q4pfTcM5psUD2EcEwhVcFaHXgwcvWod+CCoMCRJ0/OrX8CVHM085Pq
         xBYo7nQGvp58CoQqqMQBFaF1NbukTgwjrwtcJVmOo5A4K/3c6Oht4CEDdREIrZ8TYw7E
         yh7qpbB/zANEG3txiuwFvZaZhJGirNGqSnHBsSR3n7HH/fhRQV53C9MWnaj0xb4euNOX
         tRzEq1F2KX982iTQsr8PGQKULMtsvnpv6b3UnEdVQsdAtHo8JHUSGbKSk7lf8m97BXBn
         v2Sg==
X-Forwarded-Encrypted: i=1; AL+hErEUMOTOZmAhgQ5BJmsQXawCVvSso3u/Zcg7An1qDXEM3Dc1cfQpVHv20qeWgdnSSUK1rimFAe8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1uLtNzWXUFORO/DvR2vTkFjPkTQuqoQrji9I6dXt1i9DNophX
	8JJ9bRLT6WTXoQK2sJgB2PqzQnMFbY+E8mZeFBsVAdUuWStrt9ipVdH+/7DHgirEailWTkzPcru
	0grzdlC/JlQF/zcbx1VkMQeLa7ClXgM8=
X-Gm-Gg: AZFdTZcqoRCAVot2b9N6jgH6NYU5qV1G158qrSTYMrtNYpCiapj+g6NdNhFC9ZUXKEa
	GDXFIUH8svEtHQk5NqMClWPkpgTzG7KufJuQF5ExWTwzlMAfUy89ICHuFGX5VQhALUYoizwoSAm
	YzcTNMO7HMO/4DdN9mRWsHueu2an1tJghQBDXPvb+knbx0bAHkxgSfk0B8ebxKLUCxOFFLhcW6g
	+Dl4a3xKyoMswnaoqKB79V6JU1zMP2yRc8NT5MDsNEjMCWyuzqo4kLLnQTuqE+uF4cvXgvzvl5F
	FfUs4OiP4kLwTW0ACl1IoZYloUEs0BY3X95PuAEZBsyGhHeKKk40Yeeo8/rVM6+aFO5Xu4inU8b
	b/j9OaKs7SqVPW+7QPNk4tSuNrE/3T94XoP0JKAaMdg4v8aHmjcvd9TciIwPbjWEhCZBTrQrm9M
	KmLVkyvFRO/yy+gRmbhtHrliJYGul2qdNCi6ODhg7nj78ATYAXiXE=
X-Received: by 2002:a05:6512:158b:b0:5c1:5b12:1f87 with SMTP id
 2adb3069b0e04-5c1bc8f4c81mr9211473e87.26.1796093828181; Mon, 30 Nov 2026
 18:57:08 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129111056.11124-1-kerneljasonxing@gmail.com>
 <20261129111056.11124-3-kerneljasonxing@gmail.com> <87tskyyu3b.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87tskyyu3b.fsf@all.your.base.are.belong.to.us>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Tue, 1 Dec 2026 10:56:30 +0800
X-Gm-Features: Aa3M54rDOen2bcR2ZqCHNOyOjXX7ps1WGDsKWIreZ51ziqr3q_Ugd1UFcUJ130w
Message-ID: <CAL+tcoDPcWeawPzgRpKepGLa5d8-CXtPRkKED4-yUXTzHKtvkw@mail.gmail.com>
Subject: Re: [PATCH net v3 2/2] xsk: fill in header offsets for TX checksum offload
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: willemb@google.com, magnus.karlsson@intel.com, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	netdev@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:53=E2=80=AFAM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.=
org> wrote:
...
> > +     skb->protocol =3D eth->h_proto;
> > +     skb_set_network_header(skb, nhoff);
> > +     skb_set_transport_header(skb, skb_checksum_start_offset(skb));
>
> I think you can drop skb_set_transport_header(). The core does it in
> validate_xmit_skb().

Actually, no. validate_xmit_skb() calls
netif_skb_features()->ice_features_check()->skb_network_header_len()
(which uses transport_header to compute) first, then
skb_set_transport_header(). So if we remove this one, ICE driver will
run into trouble.

While trying to fix this bug, I found the contract between the core
stack and drivers is a bit hard to read. There are so many cases to
consider carefully before getting my hands on it.

Thanks,
Jason

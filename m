Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696573;
	b=iF5Cu63o0ZkvnopkTHkie0RS21TSv4nQAVfr8Vbv1pFxRT5FtmEQ9cuOthNUdYh1L4nS
	 sW7G3EHmjQh/Q2DcwzA/D6taTuG2ycKg32OpVI85OBlqpfWgnYzymbPGx6jbiQZrnOLne
	 dFIiqDYqFgslrfO1+j59VUM3V9YnbGyNzOMVwQuI1vObkPf7PY69zE998WaPrQoVU4MlR
	 AQ/g6/dbooB6Prn+knrF5bXcrIdJRiXr8OOCNsmr1JLuMbHmNK0ywqVvF7LgxBmIlk0Iq
	 y3AC/O7gu3J+B3a7U1kb8eefCQNl8M51P0wwQmQ8QZa2lyKLfGqpyN3OzGC9tZ3jSQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=0SZkBEiqdLHF53c2/tDTrFmbN0xkNrOSMfOXAOepTaQ=;
	b=iLr9eDmoBHo2kUYXMUsroz+s3n/44JdLqa0RM/6+fEAEwSFNjnlYG6emp7djdGc+5j3p
	 zMjRvrLlEJQ43XbWv7+B7FLSCBwkVpRHcqPvOqfcVGDN1Rf53YcNVY21yB0MGohpwhv9N
	 1cTtVXRR4wsrVpjmxcwHCc5G4glX0aJaLDwZHonXdkhP2UvH7KxxjLDKo8bzqIRV3T1kV
	 9Nm5j7/Y7pi1luPIfB7x9giqWpujBb1Xpa6DGlnxNGUOyT6Pwhfx0BkfucupVJI5A9F3G
	 4U04HuGIGXzU5ZSe5QzZKdzrWAnvrGZfyOkwMZsaO1V1yn8e1g39wa9V/fWYx3d5++g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="X3IyR/ph";
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82234606A33E
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 02:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82234606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X3IyR/ph
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e498d47efso49455471cf.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 18:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796696572; x=1797301372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0SZkBEiqdLHF53c2/tDTrFmbN0xkNrOSMfOXAOepTaQ=;
        b=X3IyR/phVqNBO/hbC/LNrXjeu023A14GwyaNXNimEt31d9AwOE6eX3uto5k02eU14G
         X9K66cCuU23e+QvBAPF0awAoBq+2V/jQ7HvXX/RfmP+uFAP8UVGt29QZ7J27sxTcvga1
         2edf3ycFvhtD7hU5ZC3YjShhdmWJI50jOGo6GziAyNnCzjMkhdCAdlVrs6eAMPV4nZCU
         JY6nNWHjfPFyDTtEiuVY/mPjZg1KRkpyLJ3Td9tkDsyEpSuOv7hCgmPf1I/eWOWjCu2s
         TGGwqBEIB0mdcFDBWhlYqdzYPSOgGqbEm3mMWkV70D0PSLScxBgeU/s4yWklHeWgdbPU
         ewcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696572; x=1797301372;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0SZkBEiqdLHF53c2/tDTrFmbN0xkNrOSMfOXAOepTaQ=;
        b=BU2WtO6GYHcIPtqWHJejg7O9RFDfMpH2WyG2K4sKZSa6ZzAskibDoH72EbvDNsAUTQ
         wUdYvojaqJIv+2pFuZu0vSnXsfJ5Kr5HEYplfYv0snSklPG/xBNnCFbilUvRXOVqI/SE
         jswj5enqWNYDV6hAWbYKUEpx8B8pNq0AnhPEQvyGIpNRSnG4YXraONy7FwN3gty2YF0c
         RMwrrgmOLpeff7KWPk3haaydUWFwOGAw7rjHYecFnR24y4jT3fG3LNdL1b8Zf7Os4o3z
         P3HuIwi6qYs4EpKQvcH8DD4nSyoGXpp2nMXUkxFEUTS1rb2lIwszDOWY4SK3zSjb7uq7
         0PqQ==
X-Forwarded-Encrypted: i=1; AL+hErGd+8cJHhbnyHoG8l9KDJBc9XpQWbUf1Xb7PCTUjqp2D0Wl6lqD0F9Zl8eMAz4SE3fp7lzPdL0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/F1X0o9E6swFg798W1xVjBVcGaHgynUBfn6fgaNnvX81vk+1dJ
	8YjuHfc49+8JvFStpJ8ORnh1Hr01cBqaQ5fmI1BazhndsqlL6EdnChjN/xO1JfNFNAyNn/++kzN
	dw9cW6lzWkQ==
X-Received: from qvbbz8.prod.google.com ([2002:ad4:4c08:0:b0:921:c28e:1776])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:5e19:b0:537:5818:185
 with SMTP id d75a77b69052e-55e385b0187mr175312281cf.8.1796696572271; Mon, 07
 Dec 2026 18:22:52 -0800 (PST)
Date: Mon, 07 Dec 2026 21:22:51 -0500
In-Reply-To: <179608303318.3146.3152537105022972219@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <c3d49b69-bd8d-4c34-b02d-60b64d175610@mid.andrii.net> <179608303318.3146.3152537105022972219@kernel.org>
Message-ID: <willemb.2492d2d4eba8@google.com>
Subject: Re: [PATCH net] udp: drop skb extensions before deferring the free of
 a consumed skb
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, opensource@andrii.net
Cc: willemdebruijn.kernel@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, sd@queasysnail.net, 
	steffen.klassert@secunet.com, netdev@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 (1) =C2=B7 Medium: 0 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The new skb_ext_reset(skb) in skb_consume_udp()
>   (net/ipv4/udp.c:1869) drops extensions only on the head skb.
>=20
> Pre-existing issues:
> - [High] TCP has the same deferred-free problem this patch fixes for UDP,
>   and it is not fixed.
>=20
> --
>=20
> udp: drop skb extensions before deferring the free of a consumed skb
>=20
> This patch calls skb_ext_reset() in skb_consume_udp() before a consumed,
> unshared skb is handed to skb_attempt_defer_free(). The goal is to stop a
> datagram's secpath, and the xfrm states it references, from waiting on a
> remote CPU's defer list after their network namespace is gone.
>=20
> Link: https://lore.kernel.org/netdev/20251014060454.1841122-1-edumazet@go=
ogle.com/
>=20
> > diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
> > index d784faf939c3b..365d924c77c5a 100644
> > --- a/net/ipv4/udp.c
> > +++ b/net/ipv4/udp.c
> > @@ -1862,6 +1862,11 @@ void skb_consume_udp(struct sock *sk, struct sk_=
buff *skb, int len)
> > =20
> >  	if (!skb_shared(skb)) {
> >  		skb_orphan(skb);
> > +		/* A deferred skb can wait on another CPU's list indefinitely,
> > +		 * and its secpath holds xfrm states. recvmsg() has already
> > +		 * used the secpath for IP_CMSG_PASSSEC: drop all extensions.
> > +		 */
> > +		skb_ext_reset(skb);
>=20
> [Severity: High]
> Does this cover reassembled datagrams? skb_ext_reset() drops extensions
> only on the head skb. Fragments that were not coalesced stay on
> skb_shinfo(head)->frag_list, and each keeps its own skb_ext and sec_path.
>=20
> In tunnel mode the inner packet is fragmented before encapsulation, so
> xfrm_input() gives each fragment its own secpath. inet_frag_queue_insert(=
)
> only checks that the secpaths match:
>=20
> net/ipv4/inet_fragment.c:inet_frag_queue_insert() {
>     ...
> 	/* The reassembled skb keeps the first fragment's secpath. */
> 	if (last && !secpath_equal(last, skb))
> 		return IPFRAG_MIXED_SECPATH;
>     ...
> }
>=20
> inet_frag_reasm_finish() then links the non-coalesced fragments into
> frag_list and leaves their extensions alone:
>=20
> net/ipv4/inet_fragment.c:inet_frag_reasm_finish() {
>     ...
> 			if (try_coalesce && skb_try_coalesce(head, fp, &stolen,
> 							     &delta)) {
> 				kfree_skb_partial(fp, stolen);
> 			} else {
> 				fp->prev =3D NULL;
> 				memset(&fp->rbnode, 0, sizeof(fp->rbnode));
> 				fp->sk =3D NULL;
> 				...
> 				*nextp =3D fp;
> 				nextp =3D &fp->next;
> 			}
>     ...
> }
>=20
> nf_ct_frag6_reasm() passes try_coalesce as false. With IPv6 conntrack
> defrag active in the netns, every non-head fragment therefore lands on
> frag_list. ipv6/reassembly.c passes true, but skb_try_coalesce() can
> still fail.
>=20
> skb_attempt_defer_free(head) then queues the head and its frag_list on
> the remote CPU. The fragments' xfrm_state references are dropped only
> when that CPU flushes its list:
>=20
> skb_attempt_defer_free(head)
>   ... remote CPU flush ...
>   skb_release_data()
>     kfree_skb_list(frag_list)
>       skb_ext_put()
>=20
> With a UDP datagram larger than the inner MTU, can the
> xfrm6_tunnel_net_exit() warning and xfrm6_tunnel_destroy() use-after-free
> from the commit message still happen?
>=20
> Do the frag_list skbs need their extensions released here too, or
> should skbs like these not be deferred at all?
>=20
> >  		skb_attempt_defer_free(skb);
> >  		return;
> >  	}

You responded that that is not reproduced. But if it is reachable,
let's fix this in one go.

Also since the TCP patch is getting a respin. They can go in the
same series.

Unless there is a smarter way, detecting a frag_list and doing the
same for those skbs is straightforward loop.

pw-bot: cr

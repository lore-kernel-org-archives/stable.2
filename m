Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796852995;
	b=GPRKSH9D/0Jvdsfiu7QDdvNUQnmE8mqTB2hRBRjEMOXR1iIjBa9qqw7r+ENYeaX4uMB8
	 9Gz0q5tx7MNOR4Y9o7GsVPAy/1piI3xKUq40HOPfNHwLh+DeEpInaCjWxoPsRxkcOmtIc
	 5Q0VuCXbovkSo2AKbGdboKb6sv0bEdViSOpeIfjdruFPdWPsz4cmnj+pM2Fbr6DnIX2oK
	 bz2fwGLVUteTf+1dj6/GGazM/MyihdR21zen9f88yaeMENS+g0xe99/t+ipJNsR6y1Uwf
	 +x3Wm3VZ0r8rSz+HpgVJfRzHxKJkuGxV+yZOoTkaUtpxQ8d2bC2Sy+LmR9hvLAvGvNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KXSB4PeTBM6vBV0D3QdntZWBojv/mBAaVnpaAgbbF6c=;
	b=KDRNlaS6FC5EHkB0jQrIxXBCU02z21qMXWm43Sa4nTrnk1B6uZz3q0FT5AKvLlgOicYU
	 VDuKoaaEGjouqaZE+dfAyO/+nFZ7H+hsT2mN9ym8eTcaJUmC/aZV6BHnxhiIig3Oq8fob
	 /h5Ld3kzduG07kE8biWwEIzYp5LG+iBrhz7jkrB+kr0cJ8RDEIfjmsUYBbIXaGP1aYeqq
	 Lev+OgSCXKb1O8S5V7zth+dsm7qXfkAnlSwOZaUzoNs4WgwN4qPuLPBT73vagQ6rU2bAS
	 TYQ41AJ8z8GDj/YQbxwH3Gb8AuL2L1/fEBy/A8fBbQfRfYxhO05PGrrhaFPcF+2N9pA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=JOGfCDVA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F414606A323
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 21:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F414606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=JOGfCDVA
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-9906870a9baso636703241.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 13:49:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796852993; cv=none;
        d=google.com; s=arc-20260327;
        b=ltpy8aoBfDjzJsCgGap2J7UpWp6kNLMZuozTOB4cdtgZmHJ8J/SiapXcp5sKpP2WkY
         TeMZrGn4aoKNSHTHlQKt0Q48eHOyV3t7VW64F+na6wa8fsqayjqbKUjNisV4Rk/AfzBX
         fUjj9y+RY7jJniQeG3RKJPxGai/R4vwgX9aemP/oIaU1ifP4EZFNjbvULDOcUe9xyW95
         AafBP9hzMpkxM/IhkJpEn4tfmWbtVcPyba3MrunJuR/A/Jz0V9Ed0TLVDodqiF/drk7s
         LPaZMhdpTbhoG3NhkEjaVGu1Ta9u+ZBiiKwIHPBgTKFA4ipG63CTvfXr5dkCxgFhhkp0
         2xgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KXSB4PeTBM6vBV0D3QdntZWBojv/mBAaVnpaAgbbF6c=;
        fh=p1niuK3nfIbE+kFr1WlHkmI2mq/ryV0Ehkjkzt3gYAo=;
        b=F7aIXfqR6x5DERH0lxuxIhbQAEoUIe1mWvSlf0QUkIbFIO2b2sw2h8yi9nD9nElyz6
         fZA0C176Zxr6GK0/dEcQYqXtACMIsCQh5wFVzBVhuM3P87V0Kjv01ar8QphpS0kiZzBh
         BnDN2aLzhnSvBvZbFWBEyawZrARLL5fzwjjE29/XGaoP0egTRMiuf8Yk66FDZlHB7Q8L
         LkdbkRoEcT8iElDvpnnzLx3Mf5meDNzy6zse64PZj5oT2BVVJBifM2BbGlO6O9drJC/4
         NyhVmw39GOc1ySDEl2yLE+hlr9DT5ed4N0o3WzE/L9mD1hSDXE6uel/dHZSRIZKWjxnZ
         QeTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796852993; x=1797457793; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KXSB4PeTBM6vBV0D3QdntZWBojv/mBAaVnpaAgbbF6c=;
        b=JOGfCDVACZBq5vdiy836Zi9vJMq44+t95I1IRSnzBN/j7Yh6tSZQ+Q41hzioy9glcs
         f/iYHLLl9B1I5GiA87xKRCv8h0gssQ3VcxABlYh0pgLpaRSi+CDkUWLPgo8USdb3Ky6V
         rK0NKe1MoZDpswq/dFge/G75nf7wt55nHfIPYt7IfdeAqqYvtEwBDjOJSByIUXvCcBEE
         jzzdI2PE7sihZBJwd/aVbMTInP4dw5pqzDb2Abp2HIF3bE2HHnoKjbfQK9cxTVQ6fmcm
         cv2cgOKgP7sXlHC/2J6e2LBO4gRf5tUfg/ub/tnnt51hRGcmLuhcXDK4h9CWzLns5I8Z
         JoTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852993; x=1797457793;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KXSB4PeTBM6vBV0D3QdntZWBojv/mBAaVnpaAgbbF6c=;
        b=N+v2pBfuiysSkqApfnvyg+XES3b0woBAj+KpsVZlMJHMFUi6U1X1Xy8OslHYl6Ht+y
         VGbYpwAoQcMLwNyeh56L50gnlp+pUIxlpNotV5GnjzH9P9vWZekF8soJrYVZ0DgK6pvb
         8SIC5jxzvwxI8kbi25UdctWrF4dLX4RgIauRcyqSkku6ojBEV9V07kS4MMJ9Phvs/pgY
         SLsAO71vecEvyZEPCQP1quGE0pGHXwja895WEjY2qIuV9+id7RZotTBFuJ4GeRl5UYhR
         0RppNGk7c9DSLGyvBQbANBzSqg7lNdxM4m8kBev85fw+SJpLX31NxVeunP2VVCawFsr+
         dS2w==
X-Forwarded-Encrypted: i=1; AL+hErGD8SCSJhCGkfqeomLpG4OK2nzAhUQDKAaAsQmGVxfwmeCJOuFWPRo1Vrd7IJh3Xf+psl3+z5s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYpFlzOP9G6+hBjHtDAlt0sGoyQfVmmJh9ZkEkDN3IXDMru6vu
	qbXALwgV08U8iuGte2So48AFmaOVpsZDETrgK9YQ6BtUjZ4L+bBu67ArjtN4+g2oftpWIys8ogc
	YkaDwmkRJdLwlR9VqkD/I8263chMgZlMrt1VxhQHbqA==
X-Gm-Gg: AZFdTZdmQAJ4JyoKVzTUNSDdWQYUIqu2KrSfBT/Jb6Ti9yRZESRkqMotrpQ8xdpOzEy
	D6PcSh2SrLt6h5iAZQ8gDk+5pBEh1o6p6v99YYYcg/Ceg2zb/TxBle0kzyKJY9JywLX3Z15ICrT
	/wXONr2Z0xzfXplD8tkZiv+32AuCoETmKUudyjnG4wEtzkB85VJueUI4kyYYI2sIjzdODsI7x25
	rn+aLStNy18QK9OCb5UjTvMGN0KhqgVZOQLGP87eEVlJcXxzrerzzcYTqEFraJKNS0X5sL0NkO4
	0FHyLvBfYMVleyE3Hmc/zxiFIh8AnDBmJ3g0SKwRnIuPmHCtUWFrzsOG9/C1N26gBcIiCqbo8ub
	WMuba5A/um7F90c81gCJkoSO1Nyxi1xY2OEmtV80NLYqA53e3Sw/OagIk9NiwA3ABA0LYdQX9eV
	+k/vmJ+iMcJgTJSosfgMfI8A35jP//15k8G4pJqB5/P4fryK0D2BFUZDxSroOCuZPOPTGtdY2fI
	bi8x0zOdGPjJvehmpa0N3rNKbPfbMBBIiw8T6PthJtZJeA=
X-Received: by 2002:a05:6102:2d0e:b0:7d2:c903:515d with SMTP id
 ada2fe7eead31-7db48eaebd3mr2171589137.7.1796852993278; Wed, 09 Dec 2026
 13:49:53 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209030310.1207320-1-rjethwani@purestorage.com>
 <20261209030310.1207320-2-rjethwani@purestorage.com> <1796814038.1.18709.0@kernel.org>
In-Reply-To: <1796814038.1.18709.0@kernel.org>
From: Rishikesh Jethwani <rjethwani@everpuredata.com>
Date: Wed, 9 Dec 2026 13:49:42 -0800
X-Gm-Features: Aa3M54pNeLK5f7wsbMebrr5jaZShyFad9VHDehSqyrclwSMr9DObxOKEaRS1hmw
Message-ID: <CAKaoeS1Z0tC8Z7YFC-UrmMdR_taGLLXG-rNAe5ykavFxUmCh4g@mail.gmail.com>
Subject: Re: [PATCH net v4 1/7] tls: device: keep tls_sw_fallback() from
 encrypting its own output
To: Chris Mason <mason@kernel.org>
Cc: netdev@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, 
	Sabrina Dubroca <sd@queasysnail.net>, John Fastabend <john.fastabend@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Willem de Bruijn <willemb@google.com>, 
	Tariq Toukan <tariqt@nvidia.com>, Shuah Khan <skhan@linuxfoundation.org>, 
	Jonathan Corbet <corbet@lwn.net>, Stanislav Fomichev <sdf@fomichev.me>, Joe Damato <joe@dama.to>, 
	Alice Mikityanska <alice.kernel@fastmail.im>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:31=E2=80=AFAM Chris Mason <mason@kernel.org> wrote=
:
>
> On Tue, Dec 8, 2026, at 10:01 PM, Rishikesh Jethwani wrote:
> > Make tls_sw_fallback() pass unmarked skbs through unchanged, and clear
> > skb->decrypted on its output. Backport commit 7a4b2f431908 ("net: don't
> > fragment decrypted skbs") first: otherwise fragments of offload
> > plaintext can also arrive unmarked.
>
> Hi everyone,
>
> This intersected with some TLS fixes claude was making and it flagged
> the patch.   The bots claim they made a reproducer, but I'm not sure if
> the race they mention below is expected.
>
> [ ... ]
>
> > +     /* Pre-offload data or tls_sw_fallback() output */
> > +     if (!skb_is_decrypted(skb))
> > +             return skb;
>
> It looks like TLS data can also be in an unmarked skb, and this lets it o=
ut in
> the clear.
>
> If one thread enables TLS while another one is still in send(), the data =
from
> that send() goes into a new, unmarked skb.  The next TLS record is then a=
dded
> to the same skb, because tcp_sendmsg_locked() doesn't look at the mark.
>
> The bots tested this with a module that makes veth claim TLS offload.  Wi=
th
> patches 1-3, the TLS data was readable on the wire.  Without them, these
> connections hang instead.
>
> The same race can also trigger the new warning in patch 3.
>
> With the change below on top, the peer gets all the data, and the TLS par=
t is
> encrypted.
>
> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> index 80de376a9d2ef..63b91b8403e4f 100644
> --- a/net/ipv4/tcp.c
> +++ b/net/ipv4/tcp.c
> @@ -1253,8 +1253,14 @@ int tcp_sendmsg_locked(struct sock *sk, struct msg=
hdr *msg, size_t size)
>
>                 trace_tcp_sendmsg_locked(sk, msg, skb, size_goal);
>
> +               /* TLS offload data needs an skb of its own. PSP marks it=
s skbs
> +                * without the flag.
> +                */
>                 if (copy <=3D 0 || !tcp_skb_can_collapse_to(skb) ||
> -                   unlikely(skb_frags_readable(skb) !=3D !binding)) {
> +                   unlikely(skb_frags_readable(skb) !=3D !binding) ||
> +                   unlikely(skb_is_decrypted(skb) !=3D
> +                            !!(flags & MSG_SENDPAGE_DECRYPTED) &&
> +                            !psp_sk_assoc(sk))) {
>                         bool first_skb;
>
>  new_segment:
>
> -chris

Hi Chris,

Thanks, the race is real. The application's own racing send() going
out in the clear is defensible, but TLS record data must not.

tcp_write_collapse_fence() only fences the tail at setsockopt() time,
and tcp_skb_can_collapse_to() checks only eor, so the next record lands
in the racing sender's unmarked skb. A TLS-side fence can't fix it: the
TLS push itself can sleep in wait_for_space partway through, so the
check has to be in the tcp_sendmsg_locked() loop, as in your change.

For v5 I'll put your patch first, with Fixes: e8f69799810c ("net/tls:
Add generic NIC offload infrastructure") and Cc stable, and reword
patch 3's commit message, which assumed the fence was enough. May I
post it under your authorship with your Signed-off-by, or would you
prefer Suggested-by?

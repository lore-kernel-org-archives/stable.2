Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796045609;
	b=FcVB7PmcftR+GCVGN+Y2kBIaZYmebGr02gaB++vsp+lwf300ijxvJqJhy8u7gciiCHQn
	 WL1caxY4DrK29/efV9W2CBxd+GKbSz1gtJmiCo/INIVef7MjioVzbE1XdBWgpdFRWOAh8
	 LRsSp0pZ+8BMZx0ea7CssPy4hgjtKO47zOUO/VQBXJ15QYPRiY7MiT8IMsx0XeHIc05xc
	 DHVAtVCNZmIDaXr1UX6kUFnU1E0ktEZgaODc0JRBUJKr0Txn56A7JnRA4nFd7ZbPrD2fd
	 hL1UOYtblu/rTbZAovGMT9MfG4pFC2FCnys1mUCJRZ5fzAqaPadpfJa9kBI6CZgylyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CBQDuzfrWXPZrdL1wcel2KmCxJRh9OOViil+D1albTI=;
	b=whoFnLaHAt1YIid/3v2bIHkBEkCBQYgDbzpuTDGdKroWO2f2iSsOmVJGFvbYERbLyXVE
	 5iSqv+fxo6E1meF90Tl/LNCu8iYp2HlcwGhq1szkGKTPLIa/+SzHUplxPmjKcbFa+qjuA
	 IMOqd7L26QAMz8FzjyInv+/k2TKSHT2oUI5mqGIqTMJDmdXsOY+VEaAYWvFqT6OJbW1/O
	 cr7M/k0kUj8mMiSpJDF3ShtL/lDXIY4V088u6/xeROy8+YpOdD4XxrAxMq4BXPErJv9uX
	 GYUhxIQV8KFt3tlpJuDLVvUdUQGwq2TffetnBWWqG/vrrVg4wkWcCkb7CbAi4U2KEzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=fcD8I6CM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B2B1606A32D
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 13:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B2B1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=fcD8I6CM
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c511c0e2826so1215919666b.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 05:33:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796045608; cv=none;
        d=google.com; s=arc-20260327;
        b=rW3EqWaJf9tr2z9AiK+7KVXQlfjr+vciMZtNWLx7F9ymrtMSBHVAYjKF12X0l2eupt
         Kxixqs9WflA4HF71/8pvt+l+G+FsibH9o13QnooDeVUtc6AEIIAIskQypCx57TTSHNyU
         19naqyPoyPplEnek8v5S6TFhW8yRDoUEhko+oFa8FYdwDhsFDqab0wDT8ZNlrp5GJLxS
         OEE2cHjDL5eqgO9KHQECjgDzv+8hMrG5j6osIMNh6Zgmaxpb78DIKt9yNqAIvfYftj+o
         XU3HTiB9JTBEc1ZDblGq3jK/8mFrhRoefOXZuWdWAVcqpRnROTnpstLRe4NyK8TAxayv
         Kmgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CBQDuzfrWXPZrdL1wcel2KmCxJRh9OOViil+D1albTI=;
        fh=x00xAx63dL86iHKODfCGALyWqaA/vYDhCP2SwKsHxYA=;
        b=nVVggJphZ8gZECtT8Ma9d7snv+St4i4q91E5vB2qEbeUg3o6UYeWvceq8JRfEWmRm7
         qYnQB4FTVVUw6l7hGWCSeW75FG5vhiYy5kk6Ejs2xQFwjQzY1cH+ygToaFtnKG9XkzBA
         33iT9ErQcPIEQiOu5iXJkIyeslsMisR7APjhEZED7lmrkG8GN6IgV8qRoc9nZC/ovA34
         JQ96GyLhnWQb4gNxsZX0gEqgILrpljyp3GUTc0cQ5w0m3Ivco1ZG/01fAlSe7LJ3AOvd
         znL8c0DE0OscTZyzmzwP+yP/hj9O2Vo6g6LFCX87Twt3RDbKllgWUVdO671KZ9ISPziN
         Gmsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796045608; x=1796650408; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CBQDuzfrWXPZrdL1wcel2KmCxJRh9OOViil+D1albTI=;
        b=fcD8I6CMKzUy7ACcYITKxhthkBFfv5KDrbaeqY6dBSZeHRdYNi0PW/hovDmlDM11rV
         jnznU/1bFbBOkQ9x5zI79CJpdCj+4T3A03oP/XXyKRSu/QFmdeqAgWy/96xrYAuhrke1
         CvgWLj6uilePARbNZ1RA6U9gW2I4zPi1xhBbfcQmS3x/Jq0bFvXEO1u3Qzw2F6gVyBfY
         OMUPsYnagkpCwvYIwtzSvMoBYOAqKbvYF8skhQ1gJstcOGE5DvhA27/j4vKj2Lj3suv2
         ve56WmrlP/6kU33Ow2aWBFgVxTTVZIAPdvGN7AN0b1rZVc8E0MVuRF8SHoaqAx25Hhgt
         YEuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045608; x=1796650408;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CBQDuzfrWXPZrdL1wcel2KmCxJRh9OOViil+D1albTI=;
        b=GIdWFyB4DYJRGBPoiBVXtTzC1S5Ik8vxAAXEwOhbaFZhpjI2wxkLi0BPBZy/itzcV3
         qel23LK8lhT0/HqL2JBf8uSnBQagMjX9HRiz/VcsxjaqLC6+D1IDkm1VuB2ydLOQsOwN
         IZBxcDVOdxHIjku+I5KGe7dFjkc4wEwFRjXJko8YTeTM/HrWfONp83h05PXqWGP1noij
         /5ftwn3GAEi36vBoyJJPaET5eUOV05HCoH0LI+Dfvl2jrpGPiLrlPO4fsGXXrnjqxOpd
         rxenHxjgBAx2uRi/QQiRDn3qUNbC2W0pLX6606Uv0Gw/0zXniFXaqrkD/0FpiBVK8N+Z
         0u2A==
X-Forwarded-Encrypted: i=1; AL+hErE5xquVhK+FKjAWEtXC2mluLEl5MYM8QX8HMyv96x0dTuK0Xd54LD21SvkLqE5gFV+k3XOfx00=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UZH45MJegYM93NUCFCpePf1E0+OiCnArGjTUXxi98C+PMg4L2
	MuW7SCptcpgS12wrmnePVwnmcynrkWeQbiZYlgKOSijUIIynishshzBk8e5cm6m5Ly8/mdG0w1w
	5cMKA6//7b8q6TvaFNQhCqc2VtzH8Ah6479ZP1oVX/w==
X-Gm-Gg: AZFdTZfe5s7dFzrujDKegs7mId3H7MIFEtemv1EFq/MjIIWUfh/oL7+I1nA2Z5tBrH1
	mI9BtAk/9fOvZiTZVtbFX5UTmhQ/eIcbQF93wcxH0w9ES1EPP2fMwE8IqZbz26t0F9kqXQmQu5R
	H8YvYDIH+4RyL/Cf9lhoDJeGw95dcyOq0il3Eq2lS16bMMa4rOxRGXLG7xsAyRfAJzMtf1JfeJ6
	nVsLk3US09U8wdSF3wNWLEyFV+knAqBkF5qq+TfLRqGogzvm3HN2ZCRh83/2+rYDKhOuutwBN5W
	1j0Ea9yaf05xLJfqYaskjm9htGwpjiCWuHbnrLVNIWN2tduTF0sXYoTXj63vVaepG1ixdI5/K9J
	lsCYqUgRHzQUh+isk8sl+zy/b2psPHbf0FhgTxTbh
X-Received: by 2002:a17:907:d01:b0:c51:8f06:99c0 with SMTP id
 a640c23a62f3a-c518f06aa3dmr1652696266b.25.1796045607827; Mon, 30 Nov 2026
 05:33:27 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127142550.66326-1-rmustafin@cloudlinux.com> <179587778754.3135.634434342885030903@kernel.org>
In-Reply-To: <179587778754.3135.634434342885030903@kernel.org>
From: Rustam Mustafin <rmustafin@cloudlinux.com>
Date: Mon, 30 Nov 2026 20:33:18 +0700
X-Gm-Features: Aa3M54rlFEIjMRRyTihH3aojSExmxFfChG0_R0uIqWVbhsDFw2OFKs5KOAGCOVo
Message-ID: <CAG6=z5vmGYE3qziF+0o5KVJESDZsqzSrGpiTyfuLNDsfMghx4w@mail.gmail.com>
Subject: Re: [PATCH ipsec] xfrm: iptfs: report the too big error to the
 frame's own socket
To: netdev-bot+sashiko@kernel.org
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, chopps@labn.net, netdev@vger.kernel.org, 
	ipsec@lists.linux.dev, linux-kernel@vger.kernel.org, sashiko-bot@kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Nov 28, 2026 at 9:56 PM <netdev-bot+sashiko@kernel.org> wrote:
> > @@ -1832,7 +1832,7 @@ static int iptfs_is_too_big(struct sock *sk, struct sk_buff *skb, u32 pmtu)
> > -     if (sk)
> > +     if (skb_to_full_sk(skb))
> >               xfrm_local_error(skb, pmtu);
>
> This fixes the IP-TFS caller. Is the same NULL dereference still
> reachable through __xfrm6_output() when the SA is a plain IPv6
> tunnel-mode ESP SA rather than IP-TFS?

[ ... ]

> Since this is tagged for stable, could __xfrm6_output() also check
> skb_to_full_sk(skb)?

__xfrm6_output() is fixed by the earlier patch, which this one follows
up:
https://lore.kernel.org/all/20261123104236.4179425-1-rmustafin@cloudlinux.com/

> > -             if (xtfs->cfg.dont_frag && iptfs_is_too_big(sk, skb, pmtu)) {
> > +             if (xtfs->cfg.dont_frag && iptfs_is_too_big(skb, pmtu)) {
>
> This isn't a bug introduced by this patch, but can this deadlock on
> x->lock?

It is pre-existing and this patch does not change the locking. Whether
it can really deadlock needs a separate look.

Br,
Rustam

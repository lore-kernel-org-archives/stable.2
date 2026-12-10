Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796901823;
	b=GV6tqYoORW6VMrX4HaaPZPCcB93wi5qRRZFMCCKijKryMfD1CdnTA8/U+VdRTLebM0rG
	 PN+E2j93Gfq9mbfRgPPNwc8zPQ6RBfqGxpW06TqW1bIaxSHz+UAghfx9wWfTG1UmJyetC
	 SFBlsLRUw71LgvLdHGgCSNl2/oqxi0DgK2ScFG3KRcq6LmPcixayydqWrRVqjQRpPB30P
	 37fTpxCMiPfJCd1prv6D1gR5WaKV1gutPxOHc9APU1pTXsN/5GPj6bVBf7bS4SsO6emkS
	 1SU6+KS9lV/8lQXlkQ9XH0PpYGSFkh38T2iaJQOTJQXza1rZkH1ResEReLqEazCzPGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wjx2NhL31uLxuKRI5KG6ksFkbrBiTCgLh3yc324aHFI=;
	b=KB1PnUvSbyyhmu5buJph4mLUQ8+ZN8vlWoHS7KC9M6F7FEMFzHAbzWhZIDJxdrbQT9kK
	 iOoo0i3Wr4xngnCQ1C7E9qOtFqwCCf5AL6E8khwzjUALnebmGwz2BemQXgvTUKhf7E/ot
	 QnWZeu31UpCpGxZJrMRNKgne7zUxidX6joaRJL7uaqe+l4Lj+/mU5PHPPJ4DU3blnXQF2
	 3+a2W5LHfepMGpkpB3CstQaTsEUrfwLZCIjSJrYE2zveVc/CvKWAozSVgaIC5j7S0ZVo8
	 lbV4+DAkRyz10mkUoIhRgBAxFE9TmEK77ISXuRBOjR58ZKfs1+xg8SDWkl3GVdxN4iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=cEtdgCIe;
	arc=fail smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96CC606A69F
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A96CC606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=cEtdgCIe
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c516a574bffso309562766b.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 03:23:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796901821; cv=none;
        d=google.com; s=arc-20260327;
        b=pxxjnXeiODZPCoc6KB4QpZWHRjmnubuzDMW2U5v2TKmZh1w9Nnuf9IVSmqDdopNxfx
         TNTDbEiiOGdQO6tC+MhrHy0UMGjsIVYdsnwjCrF6u0BIgydVDcFekLLk1oaLw2gOyJTq
         D6prOprT1Q4vHStTcaaQuQGthQRyk1Eyv5jdgcV4QJLLNaDO76z35j5UKNDt0hbd9oEa
         pACeCoq8rxoOEhU2INVyOaureYuweXLCb4FMB3lRZofXAhj5UPARkHv4mHcl/akPs+2W
         m/+WT3XoIAh6Ew0tRrXH9dDint3Rk34K+vM9xPvjrQAVnv5PKJYCWnsA809zrNv/497R
         Bh4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wjx2NhL31uLxuKRI5KG6ksFkbrBiTCgLh3yc324aHFI=;
        fh=ZuBYEP8gkbMI6UPvFrQM2uDT4fcBKMh2zoAtqOYSlGg=;
        b=aAt4zH5ma1biDTREH8GIAmasAFN4PzIiBEiTwD/GWfwguFjqAOUISXIWDy1v5X9zYS
         X61EWZEQ26Hi9taa2fs/cIxTfDHa0gNobDItfxSt3tk9lW5m4SvS3vR3hOe2Dvp6LJUk
         WhJVLqv+DFZZ6Z/0N/+RmP6ZSI7SMyeInBn3HF8Zw1G2houFuDnQqmUHISZAsYevGYZA
         N20hE3W91J1EUAnYCh9OvZrbxdRvKgFl+8kNzovdHGA30dwwbCM82LQqb+hkYAeopXmO
         QXcvpqVr/NTsQDZlXTmAJN07n+HnkFZzisTHvcapsfVAG5m6uukNJyEYXWkXoPXssf1Y
         Nn0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796901821; x=1797506621; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wjx2NhL31uLxuKRI5KG6ksFkbrBiTCgLh3yc324aHFI=;
        b=cEtdgCIesEF6iW6eertBOtIC0sT0qi/gpU166ivS/hucRJXNPEY3/MtLVgBVEWc7z/
         uG+S0zLhRvL0J+h1GajLnX7s+WApFGWUsVANdg/4cILIM4fFUFYDR0z+WUZ93Kxy6Beo
         4r/eP2eIs/9900R7N4Dw87/+TanfgVgQY6K3yMP6WfQyTfqHzTirzvUrHVdI0k3ltWOn
         RIyaWNamtYmhIktp1JG+UbTMwQK8UXOBM6iOdIBP9WySgnkdEvLNCEK0b5ZqnSsZBdJr
         cnPzs4I9+7YW6MTonucjJb//hHloXaxG0st85Za4mt4ZzFJ6/hkYQjqc7De7Ev90EfJZ
         Wq9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901821; x=1797506621;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wjx2NhL31uLxuKRI5KG6ksFkbrBiTCgLh3yc324aHFI=;
        b=SpEb9BCs7FgOy4zQ9GZkBS8xklEH/uQBf4FLjXHSwA0XuomfdX3DZ97LUPcSqUq1Ue
         iliU+tF5x3/07ic9QD/G85AOWHZ03NlTTxKsZzLb46fP5Jqno3X3LzPUJRG4SGLslN6k
         U/YGEJHytpEjXoMBm66629I/nnqjSPpVn2UN9lX/I+Q6QC98tspLClekhrJjpO9h3uu+
         81ZDfIB37lBjBeSngHMM28wm7ZK0vYATzl1cdSrKcq+k7tv7Q3EAIZEcvjiShEN4kZAV
         tfOrqI60Xp7qrkeKDtcIue6San+9EZ2SGl9oj1je2TlLTuzD5KG8igRBOO+yXqJV1TIx
         p3og==
X-Forwarded-Encrypted: i=1; AL+hErHGfDzXMvwuvYvpkVDw1sU2ITeCqwCikC1AbVCsrOyBmLTYyK4L0AhQJhpBAxh3eYRPYOvPdag=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SbRvfotYpW2EHtSbMpSznFAl2TXn/w/66+bqVV468dWuzc2ak
	1W1kOgU15FlLblTFi3UNXOWxqoqO4FYnVvP+lC1oNSRvP2cSo8S/qjHbGGaIevwba3TxaNPOHvc
	go2gP7r5RPVuVhdk1rjWBvRtPRlHhh8cZXhJJK5Qgbg==
X-Gm-Gg: AZFdTZe7nSVu9RSPSmaesiQp+mqM+WcqqksPcLYu+m8E6l5kUnTqpQihCe2umhsI7La
	gL6BRazs1V17EmgGQt7rZoThqmxI1uwfQ/wKjNTASa5Btu5wlIGf7HDHaZ25O1384dACaPcsmRH
	gri9UHEvUbKtm9R4jLvjgWbi0m/0Wzgxb8mhyDMbpDzzmfPq/CxqqVCkMwMCd5sQo4ZPAPnUGWu
	ETy4SpvvD+1Av6rCWHd4WLml4+vL6v94ry7dEUUxaXrad3V1DBBKXPghRlXzXfCCPCwv1+kYgIO
	b86lgFeHNG2dRHZYs0dMAIqlbPBwPN10vUGljRWoDJRgmcTXJ1xO8X4SvsXBf4gGaLEYy5Np3su
	kmM/zctUX4fVoRMuq1bUrwnWQh26vMd4Q018=
X-Received: by 2002:a17:907:2d87:b0:c55:83d9:9817 with SMTP id
 a640c23a62f3a-c55965d5910mr387066166b.9.1796901821062; Thu, 10 Dec 2026
 03:23:41 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207141707.927138-1-rmustafin@cloudlinux.com> <179689067351.3148.33244166449591959@kernel.org>
In-Reply-To: <179689067351.3148.33244166449591959@kernel.org>
From: Rustam Mustafin <rmustafin@cloudlinux.com>
Date: Thu, 10 Dec 2026 18:23:30 +0700
X-Gm-Features: Aa3M54p7-HH3h_6ltbylAQBnO7YOeBJwojTUnhTSDlU6qVDPOb8iNVLDMNbyc1c
Message-ID: <CAG6=z5tduTROp8JKLMB6PGEtz1Kazq-9B2opPj9AEutiajtQ9A@mail.gmail.com>
Subject: Re: [PATCH ipsec v3] xfrm: use the frame's own socket in the too big checks
To: netdev-bot+sashiko@kernel.org
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, netdev@vger.kernel.org, 
	ipsec@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 10, 2026 at 3:17 PM <netdev-bot+sashiko@kernel.org> wrote:
> > - if (toobig && xfrm6_local_dontfrag(sk)) {
> > + if (toobig && xfrm6_local_dontfrag(skb_to_full_sk(skb))) {
> > xfrm6_local_rxpmtu(skb, mtu);
>
> Can this hand the outer tunnel endpoint address to the socket that sent
> the inner frame?

This is pre-existing. Before commit 1620c88887b1 ("xfrm: Fix the usage
of skb->sk") this condition used skb->sk, and this patch restores that.
The outer address comes from xfrm6_local_rxpmtu(), which this patch
does not change.

> [ ... ]
> Another option is to take the DONTFRAG/rxpmtu path only when
> sk == skb_to_full_sk(skb), or at least only when both are in the same
> netns.

Steffen, taking this path only when sk == skb_to_full_sk(skb) would
avoid the outer address. The ip6_tunnel case from the v1 review would
then get EMSGSIZE with the inner address, instead of the path MTU
report with the outer one. Should this go into this patch or into a
separate one?

> > - } else if (!skb->ignore_df && toobig && sk) {
> > + } else if (!skb->ignore_df && toobig && skb_to_full_sk(skb)) {
> > xfrm_local_error(skb, mtu);
>
> Is the fix complete? The IP-TFS too big check seems to have the same
> mismatch between the sk argument and skb->sk.
> [ ... ]
> Could iptfs_is_too_big() be gated on skb_to_full_sk(skb) in the same
> way? Alternatively, xfrm_local_error() could use skb_to_full_sk(skb)
> and return on NULL, which would stop the oops at both sites.

IP-TFS has its own output path, which this patch does not reach. It is
fixed in a separate patch with its own Fixes tag and Cc stable:
https://lore.kernel.org/all/20261127142550.66326-1-rmustafin@cloudlinux.com/

An early return in xfrm_local_error() stops the oops, but the frame is
dropped without any error. Gating the caller on skb_to_full_sk(skb)
lets a forwarded frame get the ICMP error instead.

Br,
Rustam

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797363805;
	b=C2FvyDR94bAVSXAl/XR+7ElbXpEfQxfajmWKV0iJq4zV0DsUteH2G/NOFh9E9VlGtwuR
	 nO6rGO6zyCzFhtpHK1io+qPMpXSo6gwEJISqTVdHKqeRO+z0T7KVMyHP0eZecSHLYkeAG
	 KrhW3jgRKDKPRmAByGKc9XqniroNISiC6IzBazRkRTLvpxiegjKKSNVKrRrLdH3idaTxK
	 0pJ+ig6XpzjmvvNszNxYjzdx7efATe2oFap5TLjPkCt8AnJ6BRdKCBV50CCMOrLqDJl9p
	 4CZ6JqKUjTA3puvUJVtRfU9+jt3pCJbE5oMOTWyddteAA0PKq60kul0wYRan3g4oAZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=AQxn4CMPt1+sXJeQIFbvqje3d7gsK6QCDPs36OALRqA=;
	b=yPAmOuV2aqcwXCQ6QGHqFkC3yk5BIinZN63LB9cuinSPk01kMJ8l2+IeL3HXbtdElKh9
	 zUwmRqqZFFOO6fbzOSoid9IVTLXNd0sHqdeANeNRS2AlXtsxkWg25XHTpfZlvjyFqR78G
	 wP9vaf0Cxo48Bakm4zn+SQacHuOrVOzhC+m2a1lG50iyirIk7BhjwZv31uDuH42s9QhF3
	 8tXRGmv/AwfDwbK+al3/QEtzScd6KmGrObTwEuZTIQK0rgWdv+HKOBT7lXJCHNo4ojg82
	 5D5oqrpg/5taL0LcLNQDFTT2axBxyBoJ9LKYgv/IJY13JRu/knZmxad2BH58ssI6OjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WXFWxYgw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D640606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 19:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D640606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WXFWxYgw
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b02426c82cso12159911fa.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 11:43:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797363803; cv=none;
        d=google.com; s=arc-20260327;
        b=oe6lj1/15Iv6xXCf3shFxOS3uGxOlHgwEF1ViN3q1/QQva17rcnvthxlVd5m+hIkEm
         lAIKoRKD+g8rXlq0G8wIlyBbDzyuGBuuZJZ7KMcve/MaFkwczqPvn5g+80wsjhHZWa7O
         ycD3+tYn03mzVHZNkksWOgSi26lFQPIuHaP79jukAwHXprkWHXwayLzRjX+pP3E2c4Ll
         e3z5O6Fpe0B+Y5MeCdMTCnNIjoeIFtj0EIXAe9TEXffcvk2knykMAevlEEEItYCuHfm3
         OAT/CmjgoxCEnKp6niLv95VdzAyYiG4rLDC9Ro6SxB+sNv/WFS3GElWhKbpqI2BsVnlV
         Culg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AQxn4CMPt1+sXJeQIFbvqje3d7gsK6QCDPs36OALRqA=;
        fh=FiNqYEFsqPrgD/2s1JanH1LXfH8eCskENzV7Z1Y0Oos=;
        b=Mml0I2etuwjM/OPCLA3xvCXIz2krbOfoe/lAIp2Z4HEX3MtJwDjQh4XBUwWpfjoyxa
         OEyFLbGAYzdWRVw2UkjbDW4SzuROAFG9CiZgAHUZwns2YlG22yum8Z8Ys2U18ufNA1d3
         Qak87tNcZlBih+6mMnD93bgyl8I0ruxinq7jxOandKDED2lhjax2+epuepnY5zk6wLiF
         /K2Gscmf5q2DyoHexqhJgh1VRX7413QdAStwxa0WI+5Uiss+fiYOInUPh0dqvgyuozXl
         C0ASwUjoTR7+wBJ58os6btppuyi0gf3Zn/jSRA9YYldHyJlBLPZrS56WJ3miF0jgarmY
         20kA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797363803; x=1797968603; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AQxn4CMPt1+sXJeQIFbvqje3d7gsK6QCDPs36OALRqA=;
        b=WXFWxYgw/gRMEHPjfhgUQALA8HpNJpJRi0atJ8Gg8eveOgJXYatl6Cx/kg1B4thKPN
         bSNCNpq6XllncOfV7mwe6UjjBeS0MSNBuKDXiRMO6ohypwrQDJ4dKn97xTfYd/yO8A/P
         CsF/XfdnZ+mz/3zGNstdWZcY2ckEURYAGfbXrBYYIw1KvY/fsUrvUS3QD/IgdD+IFuv4
         dGK/IZTH5w1gVwRTYyN7t4oT6KmcMB06/+LYg09bLOK/xK4ldlgwoK3Ax1R26Ek5gbnS
         VNJAFJ2DBr0AuGBlveI2QpgkXfbp2GXGBFGzKvv19Tg700IPYVtZh8NCKiiprdutONnU
         MSBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363803; x=1797968603;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AQxn4CMPt1+sXJeQIFbvqje3d7gsK6QCDPs36OALRqA=;
        b=DJgLuDq23rfCcNKBz6hCTEQ5aJ8lGS4bVvMrwV+vxeJ4grqlp9lR64t03f/mVsBnjv
         7P+LQ/vUIIREU58Ko+mF9NN3JCjoRYBi5vdFByKxzfeLKWI61cKGQEumFgBuvo7mXDqI
         1fGCMjHqoSFgH0KhLpnyjUiABf8AQavElL8LvGmizUC91A16PMo8BVsmSOqa9KGrFM75
         4y8xdTouI6RsS/zuMw706ObFmdZ+405eeDk3qo1rFWV5tU7YsWYaNbWALWUcwI+wBqpH
         jh8nB8xxox+zbzWwfrI0IkjfRM6uYG5JIBS7nNtgfkI6crQYPXn6nXZTN49jW25gx9A9
         l3Gw==
X-Forwarded-Encrypted: i=1; AL+hErHJ5XLWdD3NVv2GtidTJHfcLrH7JHzgSWxi5qiZyTgCDYACUQdNj67ddR5iQHtO6BrnBE0dKZg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOziupojTtZvSEQpL/CdqjdjH9OVK7TkbMyxQT2GPbttyNurQ5
	zwQnmtrFvriOxMZJDULo78OkqajkBGlm77i86z3NTEmRIcedzQGsL+qixV6PHDvWcCaoEjF6yFd
	Qkkq9VLkQULoaf/mhm4Uv1PJ8uH3cO4PHM8dMNc1G8RO509k1JDDBD5Q=
X-Gm-Gg: AZFdTZdGaDbSharx6hTDlYe3EOcFrXJ2Of4Uhz9d0txlrkfhfTJnxX0sdHKfXF4xcG/
	hxjvlyWhLbKsha2tzqci5WG7iQkGqaNX2R/j4dsR9TD6YWtyJ/vQBnmPtZj/JoWgSndhm9fTGYf
	299WAEovkOcHNYGEj3sWXxELSmh7vlucvo2z2U4PH03YZ2YZ+EzJstkW2gXx/WvYLZY6MP5Pauu
	szD38bIYKPtwaRPMYlVenaHiK7LzvTwX+g0wG1FkdJYL3vyyt4Ay0ws7yB+NblrX0NJ9oyIi/9+
	Syz6832AmbtZmvGZbu8BsYaTh3EXmNyc0qlhlN6AhAaGxKIShBN98/2MCgpvZE2odG09k2hSnOF
	Fex5Ko4qNIG6LQYqRUcM11hRQim0OZo1Zm9R9upLeKpU62pXOwGoYF92eqoJCTJ1DwvP270xQ/6
	/oP6dGbU1wIOy0VrFmCV09M4+w9DZVhhkULwR3ftz3hbQ=
X-Received: by 2002:a05:6512:4205:b0:5c3:9936:bad1 with SMTP id
 2adb3069b0e04-5c54bfdae5cmr70826e87.42.1797363802949; Tue, 15 Dec 2026
 11:43:22 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215193751.1607768-1-rkolchmeyer@google.com>
In-Reply-To: <20261215193751.1607768-1-rkolchmeyer@google.com>
From: Robert Kolchmeyer <rkolchmeyer@google.com>
Date: Tue, 15 Dec 2026 11:43:10 -0800
X-Gm-Features: Aa3M54o3jymCmsHZnlceaR3XMnMx1yyjYvzKprvVWOugI_V1fcSWIl3NdLLUJ_U
Message-ID: <CAJc0_fxND-sPpi-9APAQSTk=RX888-K0DCsYZ=OOWAkzBUozcw@mail.gmail.com>
Subject: Re: [PATCH 6.12 6.18] idpf: avoid double-free of rx_ptype_lkup on
 vport dealloc
To: rkolchmeyer@google.com, stable@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, 
	anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, 
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
	emil.s.tantilov@intel.com, aleksander.lobakin@intel.com, 
	Kevin Berry <kpberry@google.com>, Brian Vazquez <brianvv@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 11:37=E2=80=AFAM Robert Kolchmeyer
<rkolchmeyer@google.com> wrote:
>
> Commit f6242b354605 ("idpf: fix memory leak in idpf_vport_rel()") added
> kfree(vport->rx_ptype_lkup) to idpf_vport_rel() to fix a memory leak
> during reset, but left the earlier kfree(vport->rx_ptype_lkup) in
> idpf_decfg_netdev() before unregister_netdev().
>
> Because idpf_decfg_netdev() runs without holding rtnl_lock(), it can
> race with a concurrent idpf_initiate_soft_reset() holding rtnl_lock():
>
>   CPU A (soft reset, rtnl_lock held)       CPU B (PCI unbind / remove)
>   ----------------------------------       ---------------------------
>   idpf_initiate_soft_reset():
>     memcpy(new_vport, vport, ...)
>       // snapshots vport->rx_ptype_lkup
>     idpf_send_add_queues_msg() // sleeps
>                                            idpf_vport_dealloc():
>                                              idpf_decfg_netdev():
>                                                kfree(vport->rx_ptype_lkup=
)
>                                                vport->rx_ptype_lkup =3D N=
ULL
>                                                unregister_netdev() // blo=
cks on rtnl_lock
>     memcpy(vport, new_vport, ...)
>       // restores stale freed rx_ptype_lkup
>     rtnl_unlock()
>                                              unregister_netdev() returns
>                                              idpf_vport_rel():
>                                                kfree(vport->rx_ptype_lkup=
) // double-free!
>
> This causes either an immediate SLUB freelist double-free BUG_ON in
> idpf_vport_dealloc() or silent kmalloc-4k freelist corruption leading to
> delayed GPFs in unrelated callers.
>
> Remove the premature kfree(vport->rx_ptype_lkup) from
> idpf_decfg_netdev(). idpf_decfg_netdev() is only called from
> idpf_vport_dealloc(), which unconditionally calls idpf_vport_rel() after
> unregister_netdev() has serialized and drained all netdev operations.
>
> Mainline is not affected because commit 822cd0923344 ("idpf: avoid
> calling get_rx_ptypes for each vport") moved rx_ptype_lkup out of
> struct idpf_vport to the adapter level and removed both kfree() sites.
>
> Fixes: f6242b354605 ("idpf: fix memory leak in idpf_vport_rel()")
> Signed-off-by: Robert Kolchmeyer <rkolchmeyer@google.com>
> ---
> Note for stable maintainers:
> Applies cleanly to both linux-6.12.y and linux-6.18.y. Mainline fixed
> this incidentally via the larger refactor in 822cd0923344 ("idpf: avoid
> calling get_rx_ptypes for each vport"), which is not appropriate for
> stable backporting.
>
>  drivers/net/ethernet/intel/idpf/idpf_lib.c | 3 ---
>  1 file changed, 3 deletions(-)
>
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/eth=
ernet/intel/idpf/idpf_lib.c
> index fd41d4bba8e7..ba9fa3c17752 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> @@ -1050,9 +1050,6 @@ static void idpf_decfg_netdev(struct idpf_vport *vp=
ort)
>         struct idpf_adapter *adapter =3D vport->adapter;
>         u16 idx =3D vport->idx;
>
> -       kfree(vport->rx_ptype_lkup);
> -       vport->rx_ptype_lkup =3D NULL;
> -
>         if (test_and_clear_bit(IDPF_VPORT_REG_NETDEV,
>                                adapter->vport_config[idx]->flags)) {
>                 unregister_netdev(vport->netdev);
> --

+cc Intel/netdev maintainers and lists - apologies that this got
dropped from the initial mail.

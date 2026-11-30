Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796066296;
	b=jMo27H3/9RnoAA2+cq54N1NVfIkRZL2yZlOxpJtTZ521X7BA0sWDoDuCCjIdchCs12Dv
	 Zp+qCq2m8FekZVQN2+R2wuoPHP0b/s4u4HANy9xq6slYkC22kETKuAQJJK38a4jDllrhE
	 Hnrl2Clg+kmfHeT7srO0TGPVmFmDoMl32u36Ha6bpkPWkyKTCnig9aJ16v+ZCBlfjAbz1
	 weHspJVREdeEKd4LxtHwGDl4shABi5kee30nvl4BbUVMiVQ3UIoxZPU11xsIMQkhWDAg4
	 yPcxFB5vi7z0T5f72J8eupqFI4i+Pxze/Pc9wG+vQ8svkq+SKrMuzPgpbEl1M6TbxaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Fay5FQ9QhnJcR/mPPJnNeD1B31WXVezelAeUfsQ9BEM=;
	b=ClPFOOtLiyAqjFtR3dnqBn4KTHHmHbcKmKh5PuW7Xvh6qIbNoZb73EeEKYzeGu7qC0Uf
	 mn+sBeVvZueMKOK8R1yz2V+8RdmHxRpv4m3H6/jXhfrnO509TwKqXsN0gmT305OfW3bFZ
	 Q1Ll8nZzOvSggnz4xWyKfOS7UIdbolMj67gdwBr8doEh/wFyNWlLqX62zeSflXqBWO94n
	 x5SZhBu34XPKjTr5f7L21N06g79EOriu50bdRqswRhzzxlz6xhcvaInlkQtoivnGt9Mam
	 0+BJhRhkB6BDW2Q7rD6CZVmCWkadP/nDMqIBng50PabA7p/vwyZOZSOXhVIWH4pNDYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=exKm19No;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA832606A68C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 19:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA832606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=exKm19No
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a052aff9e9so7730888b3a.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 11:18:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796066295; cv=none;
        d=google.com; s=arc-20260327;
        b=jODjYlzZZLKr7sPERLH9ECufNhW2HPUT97amIZW8IhpRt5wAxl0nXqrDdpzC6Mikt3
         bWpKa1biEVrM3dJDvnavWz8iOXh3ye7SHUruFmdRry68b8r7N7bmbeXXh72OckIDO2ti
         Sd+T5qS0ua0+Yh6E+v3ikplTKAEItO300G9U/k4f7zAWtv3piDqHLbAVZl7hXam3TGwB
         Qp3V8ZaoHiUSdREbM00+b0cAZB3xLZugipqe2LucBtvD3VkP4W6kOC9Yv7bbNr2u1hC5
         zCTR7/mc+GTz83oK9Jv4hiVmTLlP3w3t1Zn+EaUGTnQUW/fbzZLspKfzNY9ds+uyWg6Y
         /mwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Fay5FQ9QhnJcR/mPPJnNeD1B31WXVezelAeUfsQ9BEM=;
        fh=tlEyZezh5+QJHEDNGR7V3D364YkLLfPayOs9X5ORDu0=;
        b=e93gyVxWjARp7nuWtl9nIwztUFmJaMP3eeUB0gCgzTDeAo5mz/rcqyX2s8O4QWy1Ul
         wbNco/YgegJid2KUqdg6TLvSDIfO2qm7KNux0CZfsqRLu6jz7kajJTdFrquMVc1Emmbz
         01djsRIqkpGmrJyghwYM6f+zBcFlSJknxq1vzYxnyM0xE/0vDlyy+cS+iRhIIBkQdBux
         TldAm6b0W73ozCN7x+QEdBJFQ4ggW8vt94JarVn9NND6sg41KgLNPB0h3JuL9PfdZFrZ
         z5cwojTX14lHlDklKBfNFXmWcMgI1zJXiC9TJfXktuv5MjBifdVMKnMXne/xB8JvNm9N
         k/jw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796066295; x=1796671095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fay5FQ9QhnJcR/mPPJnNeD1B31WXVezelAeUfsQ9BEM=;
        b=exKm19NoMekRxzCc7dJg2UDneW2c6mY3VGxW8k4sYWXs2dICoOQJtIsOd8bXhKYAy1
         sXq+nCou0d10vV7mB78AceT++wRNqrCJHCVhOqLoQUVKBmSRttcIa9ameFWrsbbHGrQb
         is5E5QT4pcuKuJlH+HALX+I5O2r3o1yqAMcW8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066295; x=1796671095;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fay5FQ9QhnJcR/mPPJnNeD1B31WXVezelAeUfsQ9BEM=;
        b=FeZJby2Q673R/8xgyMJFL1jcfhx8nclH8wHbh678cr5h8f9zZ3JfaLsNJeDzuiKbg6
         AfriFayRhGSknYNaETjfL0LWhJpFvXLEu6kvdnx1pBGdMIGNkb06MRcHPqZn1//C71dw
         WE3DRtFiGT4p2pgM/R7GRDrH1Lo3FEOmGz/RcEX0sTtcpYb7qLFfM+PE+z+b+JKu44dG
         XI1kZBOymFLp1MIE0BN49Mqo2mSnDTVPnm46x76DjOqwWJ3BSA1C+oTGVJdg7dttKnZG
         w90tFM3rhVyMqvNMbGYWYEpkHehBk1VPKK2qFBKZ0ZUp2FM6IjPnu7sz4q1kanNKu77g
         YrsQ==
X-Forwarded-Encrypted: i=1; AL+hErHIKhTln1nWF5kEXZ9lTWPUfmOgZLoJS9/4ekfJPa3NwC8whr6UQgYvMGajbx9jSgvhV8fvhZs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vanJw2rymUjanautrI2VuUdLtbAsfO2tQiVWFV5+FKfQMvz0o
	CYhAozT/IK4X0CV/oX5uaw/Pwq3GDEC2ZgtZiWT/iQ6m4HeVmZ2yK+4sqKcDQ4SFvOD9qS0QMYc
	PJTZFq+KHoiAjJ0LwxxUcySv6rxMyvzL9xFqjxZ2/
X-Gm-Gg: AZFdTZenJxVW6sP73XUPATczJnCThSG+oyPMzdUU+vMK5kHwdhiWqysWk7hj8LYxio9
	Ol4xnxbBvD7OxbcjWAAAYId84yuZlovcpqBjN0elXuKJHgyPs2MNwt3z1Be5VvZItDm8NwVivOr
	wHG2eInREO8IkkbyrG16tkifsfgMSiw97domZUXjHRyPQqBar9AJx7RYxAZQRmioN7aXqb31EVl
	dIp9/auHczNRu15XU8TftWMBH4NEWrmOv0QlTlHZ8VlYW+pkDg6Bay8ppMTvSTutL98Sak8Up8D
	NgtuJYW0CGP1NYk0eBuyav5+PTJvfePFFHLJu7HYSUAKczhTUJNc/PHlrAycdde4N4OHzfwYwBO
	9t7pt8pR2wiHMEnaySCljILGnWUhm5hWRRXFuXDtbEQA6t0DAL1WhtGCgxwp9NlVHHEUwqb7zu7
	LTF5vO7bPsbXoweR+YG/jDjS3OQTSfnCy/+FCKkAHAiEJvKvTIcBBVwznXQB+OpltmhXSwF2x8q
	xxUdlQDrV4=
X-Received: by 2002:a05:6a00:1994:b0:89f:454d:8e6a with SMTP id
 d2e1a72fcca58-8c87bdb4398mr35037263b3a.10.1796066295136; Mon, 30 Nov 2026
 11:18:15 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130123028.516696-1-jedrzej.jagielski@intel.com> <20261130123028.516696-4-jedrzej.jagielski@intel.com>
In-Reply-To: <20261130123028.516696-4-jedrzej.jagielski@intel.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Mon, 30 Nov 2026 14:18:04 -0500
X-Gm-Features: Aa3M54oJu6ZmczpF5UlOrXgOyXd4ba4nMNjgIc5ZbzizGngCluYODtw5EC5_n_0
Message-ID: <CAM0EoM=yfzeWGjRKwJ9DYd4zxn8j0660dMSwRs73G_EPJo_hmA@mail.gmail.com>
Subject: Re: [PATCH net v3 3/5] net/sched: cls_u32: don't remove old HW rule
 on failed knode replace
To: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com, kuba@kernel.org, 
	jiri@resnulli.us, edumazet@google.com, stable@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 7:53=E2=80=AFAM Jedrzej Jagielski
<jedrzej.jagielski@intel.com> wrote:
>
> On knode replace, u32_init_knode() copies the handle of the existing
> knode into the new one. If offloading the new knode fails,
> u32_replace_hw_knode() rolls back with u32_remove_hw_knode(), which
> issues TC_CLSU32_DELETE_KNODE for that shared handle and so removes
> the HW rule of the old knode, which is still installed in software.
> For a skip_sw filter, u32_classify() skips it, so the filter matches
> neither in SW nor in HW, while userspace is told the replace failed.
>
> Add @new_handle to u32_replace_hw_knode() and roll back only when the
> handle is not shared with an installed knode, i.e. when adding a new
> one. On replace, leave the old HW rule in place, in line with
> tc_setup_cb_add() treating a failed add as non-destructive.
>
> This is a trade-off for blocks with multiple offload callbacks.
> tc_setup_cb_add() stops at the first failing callback, so callbacks
> which accepted the replace before it keep the new rule, and its
> link_handle may refer to an hnode no longer referenced in software
> once the new knode is destroyed. The removed rollback deleted the rule
> on all callbacks instead, including those which rejected the replace
> and still held the old rule. Since commit 695176bfe5de ("net_sched:
> refactor TC action init API") skip_sw is ignored, so the same split
> HW state is left, but silently and with the new knode installed in
> software. Let userspace know via extack that hardware may be
> partially updated, without overriding a reason set by the driver.
>
> Rolling back per callback is not possible, as tc_setup_cb_add() does
> not report which callbacks succeeded and drivers identify u32 rules by
> handle only. Re-offloading the old knode is not done either, as
> drivers which reject an existing handle (e.g. ixgbe) or handle
> REPLACE_KNODE as an add (e.g. cxgb4) would not be restored by it.
>
> Drivers which destroy the old rule themselves when REPLACE_KNODE fails
> (e.g. stmmac, nfp abm) still lose it, which is not changed by this
> patch.
>
> This is a forward fix for currently dead code, which will be uncovered
> by the upcoming patch "net/sched: cls_u32: feed u32_replace_hw_knode()
> with correct set of flags".
>
> Fixes: 245dc5121a9b ("net: sched: cls_u32: call block callbacks for offlo=
ad")
> Cc: stable@vger.kernel.org
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/2026081312224=
2.1690024-1-jedrzej.jagielski%40intel.com
> Signed-off-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
> ---
>  net/sched/cls_u32.c | 13 +++++++++----
>  1 file changed, 9 insertions(+), 4 deletions(-)
>
> diff --git a/net/sched/cls_u32.c b/net/sched/cls_u32.c
> index ae1b6476f921..bf4dc4244b84 100644
> --- a/net/sched/cls_u32.c
> +++ b/net/sched/cls_u32.c
> @@ -548,7 +548,8 @@ static void u32_remove_hw_knode(struct tcf_proto *tp,=
 struct tc_u_knode *n,
>  }
>
>  static int u32_replace_hw_knode(struct tcf_proto *tp, struct tc_u_knode =
*n,
> -                               u32 flags, struct netlink_ext_ack *extack=
)
> +                               u32 flags, bool new_handle,
> +                               struct netlink_ext_ack *extack)
>  {
>         struct tc_u_hnode *ht =3D rtnl_dereference(n->ht_down);
>         struct tcf_block *block =3D tp->chain->block;
> @@ -576,7 +577,11 @@ static int u32_replace_hw_knode(struct tcf_proto *tp=
, struct tc_u_knode *n,
>         err =3D tc_setup_cb_add(block, tp, TC_SETUP_CLSU32, &cls_u32, ski=
p_sw,
>                               &n->flags, &n->in_hw_count, true);
>         if (err) {
> -               u32_remove_hw_knode(tp, n, NULL);
> +               if (new_handle)
> +                       u32_remove_hw_knode(tp, n, NULL);
> +               else
> +                       NL_SET_ERR_MSG_WEAK_MOD(extack,
> +                                               "Replace failed, hardware=
 may be partially updated");

Nitpick:
The extack msg is a bit misleading saying hardware may be partially
updated even when the block has no offload device and no callback ran.
This can only be true if the block has more than one callback and an
earlier one accepted before a later one rejected.
On a block with a non-offload device, tc_setup_cb_add() returns
-EOPNOTSUPP before invoking anything, and with a single rejecting
driver nothing changes either the common cases get a false warning.
The caller can't tell those apart; i dont have a good answer but maybe
add !block->nooffloaddevcnt and word it as "hardware rollback was
skipped"


cheers,
jamal

>                 return err;
>         }
>
> @@ -951,7 +956,7 @@ static int u32_change(struct net *net, struct sk_buff=
 *in_skb,
>
>                 u32_bind_filter(tp, new, base, tb);
>
> -               err =3D u32_replace_hw_knode(tp, new, flags, extack);
> +               err =3D u32_replace_hw_knode(tp, new, flags, false, extac=
k);
>                 if (err) {
>                         u32_unbind_filter(tp, new, tb);
>                         __u32_destroy_key(new);
> @@ -1189,7 +1194,7 @@ static int u32_change(struct net *net, struct sk_bu=
ff *in_skb,
>                 struct tc_u_knode __rcu **ins;
>                 struct tc_u_knode *pins;
>
> -               err =3D u32_replace_hw_knode(tp, n, flags, extack);
> +               err =3D u32_replace_hw_knode(tp, n, flags, true, extack);
>                 if (err)
>                         goto errunbind;
>


> --
> 2.31.1
>

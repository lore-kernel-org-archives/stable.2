Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796066400;
	b=FtTVZNeAvPD5mzGhrYtwG6/ucZsrpvxaw3+RCYPJnTH25i4mgqLQYQ4w9PJZ+KJH0gib
	 1k6Jr5jJXwZLcECLtsZ92WCI/1oumRPuLAmFke4NYKg7EbP7XBTOS0lvIO98qMozq4y6n
	 SR1Tq9B8iyULfLLH1Ck3TPe4Ou+Vngj736jW+h2eUtK8gIgCIzv0GtXW1kAuE0D4b5Kz4
	 g71OvrMD1KyW9ymeU4m7sDYE6fo8fvW/hVbll+0IANlPQsIlBmZIxMoUjLFCkwuathnri
	 lNYJrWLnkgY4LPRu+8gkd7v1be28L1jaPehJ0Y/gfzNDWzTZGlEpU1L0K8sTMhL0cCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rb8EpG1jwxcaFMDpBIzBA25fKSfIJJqthO6/O5NjGNk=;
	b=Av92DYn0ApZd3XJCXJGEAfgRa1YytnEomoug6cb6j7Npfw1jbc3atMYXTvlahoQuOVTq
	 svupTt9Tla5GWBCwc5b81myV3f8Zi22QOVHFNxxFSL6JkOv73xCFpHlFzPgWeupSkiAde
	 0eSANYAnwqjQ3690E08dhYHUGTBRxwDOhiH7YYdpJO553XnX8aC4r2lruoOWJNRFeZ0vQ
	 4wlAJL+SVUVCCNicxQOj11EdR44iroygWPZrYDE7S8M6scjavnFDQCAVd4JkOdM1icKds
	 b7uRSiFiKvR007ZUwOkevFL9aUIUlIdzBucBAN1zsW9etZq34IEdN2S9UF2sEHs3jDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=l+p4dAm4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5545D606A336
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 19:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5545D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=l+p4dAm4
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8a06e79e152so5239167b3a.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 11:20:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796066400; cv=none;
        d=google.com; s=arc-20260327;
        b=oXibTg+ecbDFfnQSSIPOaoPDuNLQa53zzijfSwXpviY39i/Vk1KzH64WNqb/lxTrcN
         nD+53j9M0QLMZMVvZ8gVwvKv4GraKtmATk9M5KWV0h/oUaBDTD29rbyNmCiw44M8jwcy
         cAyXpeZsI5X636oJcHrtRWm996XzbBlYOpocYHM18GnKOmZ7KfPOSWLS/HBclqYkxgce
         6531LPgq88Cwr64eCu29SzAUactkXPxm4IkqxXTEviwnTlcB083iBEgPJR/Qx02Z+YVn
         MdFRHI9UqWc6me+bs8JcFUDVUhue0l3qDKjU8cVhgcDYc/IKuuGbs6W5R5IgZnXnV6i8
         1APQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rb8EpG1jwxcaFMDpBIzBA25fKSfIJJqthO6/O5NjGNk=;
        fh=NorCG8h/vqYK2wQ6W8GX3F++89XZ7K8OpB0uKMC2c9w=;
        b=oCuR6XvF4LgO82zU3RB6PwTPilInZiB+hoqpmy99wf80YJ3SUo9w4GOhJhx88nxVZH
         iRugp5Bo3UNWwFJsGFT+InJ6Oi08d7AEif+X3ugyryfcegW13YuKJYlw/3Ks/WNMETNw
         mtIOiCVgtpcMkbpAKgl8MV2NuOqSJGJrt6i5Kno4DnJedzwi8ajV23RGOsEjzGU8Nxb6
         qVeR8UfPhTB8gBiVCIq5mLXjbnJ7qTZkxvu2VAkCs6z+/AlSeMCDOmteZXvyZnXbbzbc
         GGz6HiPXtUEIkOIEwICPHhhR+QP5/GzzoUwMmMqwhtGj2436HowXRX7rDdnIHUc1FBis
         85Ug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796066400; x=1796671200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rb8EpG1jwxcaFMDpBIzBA25fKSfIJJqthO6/O5NjGNk=;
        b=l+p4dAm4H+QntNk4MPA9kjeSxaI+onYhe/S9eVMf7zTpri/g17JJcZzSWMXJT/BNJD
         gb0QHjRKVempIZKqa3LNIuTbN8RjS+8A/Ux2QA4W1/VsOPWoDdMq4jPprgukHsQ9i3Ku
         aoFocaI/bmqU94VkDAtBMRr6xZzAerveNJML0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066400; x=1796671200;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rb8EpG1jwxcaFMDpBIzBA25fKSfIJJqthO6/O5NjGNk=;
        b=2x+l69LHneTbU0wd7Dk3aMohycpQ2QP21RHgYECyDLVUjowWIV845OD/X5n0xSG2f7
         sz2uu6QPPlQx7wo37By1owiiIkw2xSOlCCJ93H3HX3IKmUUX5wRfeq/gJSxYML0YT3rW
         IcHUuCv72+0JYkHi44ueHgh4C1d7Gm5toE1TNzcQvBlmuvBSEb2hmsecz+w/ryunhNB0
         JHwTwQ+SdatZZV3mTVj8C6DDzIZiIQwsB6s5tyCniBlGVjL2cS5L+4+QVV0V9OjI79xC
         yBermJ4w3ZZpWWNkueulxHTcu+xk249cEhUefGe5uJlxmpW2odXzXsfn1OItWlOcqkHd
         8HzQ==
X-Forwarded-Encrypted: i=1; AL+hErF4scuR7NmTwtnHuU6cUnDyIS7hYONtSe7sO6CCMjh7KIYQkTKi6fTiyKCfpCe358xQaVf4YNE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fa2Xcum4R2hbNl72ITSi9/iKzPlV8rsmrbXng1y+iXATILH4n
	ov/yHjf2HfSh+R8x9F8e0JFiq0f3xn+CYS3woLzmPyvWzxwaWRcfZtEq5QK8pe3WMBLvumbRozb
	d4RxY7l1gSPaPsRfLUMKGv3hodwxP1xZmssWcauOmKqMXNbYSzbytMM0I
X-Gm-Gg: AZFdTZc3x4gHf3AJ4kmEzaV1XOcphCPIlBzMxCZBqBDEufkEDEBoGqnp1dFKg26Pq9F
	x8bpbUMr+GroHfa3iOF1yAvwknOn9G1x7tjYaTWJiKWi5BwWdfKnlMuqokStgBOS0l9F4wbCcR5
	BCrR7EnFnX2YFBhG636lUg7Rek+ZWCy2/PfA4Oa9shVEu1DoHx271TCCA3ZiiqapMcet5A/HXZB
	zGTUyVmhmrMFxvOTAeSpRsbbX9k1sjYQSi68ottwqHVwpHHph+tek0B61dzxKGIMWtqPAgalRQ4
	281R2PTInYmVUPKV+RqoQJujvnYU5nNlKo3XJ5ru9YbjDb5G3JrlMRrzlpMTU3ZA/lNwTLU/3qZ
	PxM3lbd6QM+EtJfFFeLsJEwCmQ7TPQtokVOTOeJk1qQwfZ1DC/tj6JAAGt6TemS5nVoA0KW+BsK
	oE7//FZBXV6FMrWRWmxjwjrIXaamnDxJFSfA1gaV9ayDPl4/bdTkEPgdhZKQ2ihue1hwrve0qjB
	x5hktc7irY=
X-Received: by 2002:a05:6a00:3992:b0:8c4:b3d2:f2b5 with SMTP id
 d2e1a72fcca58-8c87cc42226mr30390571b3a.42.1796066399687; Mon, 30 Nov 2026
 11:19:59 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130123028.516696-1-jedrzej.jagielski@intel.com>
 <20261130123028.516696-4-jedrzej.jagielski@intel.com> <CAM0EoM=yfzeWGjRKwJ9DYd4zxn8j0660dMSwRs73G_EPJo_hmA@mail.gmail.com>
In-Reply-To: <CAM0EoM=yfzeWGjRKwJ9DYd4zxn8j0660dMSwRs73G_EPJo_hmA@mail.gmail.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Mon, 30 Nov 2026 14:19:48 -0500
X-Gm-Features: Aa3M54pZzj5xLzKvLM9qeAnZGQif270WHgRcMEgygDogShrJr-z4sxsh1ZkGs7k
Message-ID: <CAM0EoMnZDuvDm7yi_nwykWsQpfdCiba58=CACqwaMBsfxYg_pw@mail.gmail.com>
Subject: Re: [PATCH net v3 3/5] net/sched: cls_u32: don't remove old HW rule
 on failed knode replace
To: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com, kuba@kernel.org, 
	jiri@resnulli.us, edumazet@google.com, stable@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 2:18=E2=80=AFPM Jamal Hadi Salim <jhs@mojatatu.com>=
 wrote:
>
> On Mon, Nov 30, 2026 at 7:53=E2=80=AFAM Jedrzej Jagielski
> <jedrzej.jagielski@intel.com> wrote:
> >
> > On knode replace, u32_init_knode() copies the handle of the existing
> > knode into the new one. If offloading the new knode fails,
> > u32_replace_hw_knode() rolls back with u32_remove_hw_knode(), which
> > issues TC_CLSU32_DELETE_KNODE for that shared handle and so removes
> > the HW rule of the old knode, which is still installed in software.
> > For a skip_sw filter, u32_classify() skips it, so the filter matches
> > neither in SW nor in HW, while userspace is told the replace failed.
> >
> > Add @new_handle to u32_replace_hw_knode() and roll back only when the
> > handle is not shared with an installed knode, i.e. when adding a new
> > one. On replace, leave the old HW rule in place, in line with
> > tc_setup_cb_add() treating a failed add as non-destructive.
> >
> > This is a trade-off for blocks with multiple offload callbacks.
> > tc_setup_cb_add() stops at the first failing callback, so callbacks
> > which accepted the replace before it keep the new rule, and its
> > link_handle may refer to an hnode no longer referenced in software
> > once the new knode is destroyed. The removed rollback deleted the rule
> > on all callbacks instead, including those which rejected the replace
> > and still held the old rule. Since commit 695176bfe5de ("net_sched:
> > refactor TC action init API") skip_sw is ignored, so the same split
> > HW state is left, but silently and with the new knode installed in
> > software. Let userspace know via extack that hardware may be
> > partially updated, without overriding a reason set by the driver.
> >
> > Rolling back per callback is not possible, as tc_setup_cb_add() does
> > not report which callbacks succeeded and drivers identify u32 rules by
> > handle only. Re-offloading the old knode is not done either, as
> > drivers which reject an existing handle (e.g. ixgbe) or handle
> > REPLACE_KNODE as an add (e.g. cxgb4) would not be restored by it.
> >
> > Drivers which destroy the old rule themselves when REPLACE_KNODE fails
> > (e.g. stmmac, nfp abm) still lose it, which is not changed by this
> > patch.
> >
> > This is a forward fix for currently dead code, which will be uncovered
> > by the upcoming patch "net/sched: cls_u32: feed u32_replace_hw_knode()
> > with correct set of flags".
> >
> > Fixes: 245dc5121a9b ("net: sched: cls_u32: call block callbacks for off=
load")
> > Cc: stable@vger.kernel.org
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260813122=
242.1690024-1-jedrzej.jagielski%40intel.com
> > Signed-off-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
> > ---
> >  net/sched/cls_u32.c | 13 +++++++++----
> >  1 file changed, 9 insertions(+), 4 deletions(-)
> >
> > diff --git a/net/sched/cls_u32.c b/net/sched/cls_u32.c
> > index ae1b6476f921..bf4dc4244b84 100644
> > --- a/net/sched/cls_u32.c
> > +++ b/net/sched/cls_u32.c
> > @@ -548,7 +548,8 @@ static void u32_remove_hw_knode(struct tcf_proto *t=
p, struct tc_u_knode *n,
> >  }
> >
> >  static int u32_replace_hw_knode(struct tcf_proto *tp, struct tc_u_knod=
e *n,
> > -                               u32 flags, struct netlink_ext_ack *exta=
ck)
> > +                               u32 flags, bool new_handle,
> > +                               struct netlink_ext_ack *extack)
> >  {
> >         struct tc_u_hnode *ht =3D rtnl_dereference(n->ht_down);
> >         struct tcf_block *block =3D tp->chain->block;
> > @@ -576,7 +577,11 @@ static int u32_replace_hw_knode(struct tcf_proto *=
tp, struct tc_u_knode *n,
> >         err =3D tc_setup_cb_add(block, tp, TC_SETUP_CLSU32, &cls_u32, s=
kip_sw,
> >                               &n->flags, &n->in_hw_count, true);
> >         if (err) {
> > -               u32_remove_hw_knode(tp, n, NULL);
> > +               if (new_handle)
> > +                       u32_remove_hw_knode(tp, n, NULL);
> > +               else
> > +                       NL_SET_ERR_MSG_WEAK_MOD(extack,
> > +                                               "Replace failed, hardwa=
re may be partially updated");
>
> Nitpick:
> The extack msg is a bit misleading saying hardware may be partially
> updated even when the block has no offload device and no callback ran.
> This can only be true if the block has more than one callback and an
> earlier one accepted before a later one rejected.
> On a block with a non-offload device, tc_setup_cb_add() returns
> -EOPNOTSUPP before invoking anything, and with a single rejecting
> driver nothing changes either the common cases get a false warning.
> The caller can't tell those apart; i dont have a good answer but maybe
> add !block->nooffloaddevcnt and word it as "hardware rollback was
> skipped"

Along:
} else if (!block->nooffloaddevcnt) {
       NL_SET_ERR_MSG_WEAK_MOD(extack,  "Replace failed, hardware
rollback was skipped");
}

cheers,
jamal

>
> cheers,
> jamal
>
> >                 return err;
> >         }
> >
> > @@ -951,7 +956,7 @@ static int u32_change(struct net *net, struct sk_bu=
ff *in_skb,
> >
> >                 u32_bind_filter(tp, new, base, tb);
> >
> > -               err =3D u32_replace_hw_knode(tp, new, flags, extack);
> > +               err =3D u32_replace_hw_knode(tp, new, flags, false, ext=
ack);
> >                 if (err) {
> >                         u32_unbind_filter(tp, new, tb);
> >                         __u32_destroy_key(new);
> > @@ -1189,7 +1194,7 @@ static int u32_change(struct net *net, struct sk_=
buff *in_skb,
> >                 struct tc_u_knode __rcu **ins;
> >                 struct tc_u_knode *pins;
> >
> > -               err =3D u32_replace_hw_knode(tp, n, flags, extack);
> > +               err =3D u32_replace_hw_knode(tp, n, flags, true, extack=
);
> >                 if (err)
> >                         goto errunbind;
> >
>
>
> > --
> > 2.31.1
> >

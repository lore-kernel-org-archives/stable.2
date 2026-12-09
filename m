Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796826839;
	b=l/HT9LLbrl2ij2sGhtYu8JOgnF63TOpUotWvlA/dyy2/Ox70BPf1ztOC+XvOQnRoBxiG
	 BOztqq3kSr28RVrPIuwoUVQFb16ciE6vmFIdYlUnuydNW6X19+5LBAC4Gx/bMYTymy7SX
	 kc3kfg6+P4YZ0UZYxcJNwKvIbbqHeHRN2J7Tppy/HBSbg5L7v6Ot9DbM+BeEgQVTHKbXV
	 rJi2jA3nRX902XNC7oDo/uxxhbhOJuHbLZY7LdpH+D7JzGmEXODnomyAOlbmIMooS4Tkl
	 O055xQPaodeJdGH2nw2iBqpkzCCicZwVsF9JE114OMSTRUf5JdQ9wGLUjQq5BfKJn+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lOtwVcptuLL7Z4zGSX0nuiTQn78TQE5m72PNiZ2I6iU=;
	b=axG5CTVJlXxAKDzmlL8ObrLOj0ciIlvJaxxM6h0yaMpWsRvh/sTKeTra8zvg6A2hyXnE
	 19VTBiBN+y3q4c+HLNzOzurPkilnPW6tocQxt1jKT2CqGpyI5j2v1H5Blne5nh10aE7tZ
	 v+KwjYHrZr9E7FAOgFW2Q9q6vZbnwQ0EIcPhf67wyMwtccmsdoZrkZ0Pnoyh7Hlosp2ke
	 9jfQS/+hz3JPDw/ulBg/C7IQbKAkr/vxFpXh+FBt8/H5ip4fDWHYdj1aYRk70gS5gfHmx
	 tT5qTX3NcPJFnPgXvoed9uLTURwAcAyXWpxuD1jX1mrZLIkw3Jd561nmUfLv6s2jx0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=qRSCjj0S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE6B606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 14:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CE6B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=qRSCjj0S
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso687672b3a.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 06:33:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796826838; cv=none;
        d=google.com; s=arc-20260327;
        b=Lfmy+QETWsXjYRI4z3uYSfSWhiMjv9K7dIt2qzPnNcEBIE+QsOOWAGX40tl1zzVgCI
         SCgSxEeXQ4UjQ66SKBGX8Ik+VgTeAmTpgIkRLi4SD1Ei5YE+iNbJFYbztT9pxjvesBIg
         DCYmelLMkoVPaAp2BN6S+z1sTnaCiy2YqX9dQYUpQSB7aqbm8wt51hRfzdSIpuv4k3sw
         /owqY2a3wO5NBv/yQqPtr+o4WLId1N/bzI851ODeQhiUF4vcG5i1vpOkfx8+ov5PgNL3
         CxDjD6P/NAmjJV13k62QJXp//p1OVdERtFe1FY+HmEvnxoKdeQWMn5xFB06WUVmhvDGO
         d02w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lOtwVcptuLL7Z4zGSX0nuiTQn78TQE5m72PNiZ2I6iU=;
        fh=naps3PZyxyv1pR2/jcbzkQTjmYlr9HAatseMtOxkHww=;
        b=NhsXxpr7NW0+dxoGL6OzKgerNwGYmI57pishLY1icxmugLtLWRpOX2eJXSLX87dqMi
         tEr0q+atZZsFEXfkOCFCWEk0rpULV3Jt7tbWRm6axtCbEbYM2Opgof2om3AQ0GHgwhJv
         RDKdK8gaLI/f83xqI+uOX50RI3YiTUlH1Ewga62K/ROG8HRkJVLhvR0oV5jeZn1+MWm6
         DA9vKwFxHissC++6qfYBIFNBVkxc4f1BkOVPoxhOdjNaxNxY7locacMOiBFJOOz5Im75
         Lq3WGSbOXXqQlNwUfm+lNnkbkwAPtc83b6COtrV6IswCF+ytFZ7iHsc5chppOhR5xl0l
         5w/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796826838; x=1797431638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lOtwVcptuLL7Z4zGSX0nuiTQn78TQE5m72PNiZ2I6iU=;
        b=qRSCjj0SKhui0V45r0LGvAk2SqPqJWwAITZZgwhbyQmNMP/aZyBGGJP36WAPQ0sgQC
         tBqurwR19MPIUM4zCkvbvCPPiWDZOvohGjSAoXAp7ugIMTfGoLQzch19b3jeH+4z2pb0
         Rb/Fh26ZqoxltvONTa74BHA8EetRNY7T0KIWQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826838; x=1797431638;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lOtwVcptuLL7Z4zGSX0nuiTQn78TQE5m72PNiZ2I6iU=;
        b=sEZnoH6SQ2HPLLp6Dc9g7HMtn9nqro2pNGsrHgQQXY2qkQHaRNqZ+t+wkCkx9vGHGx
         Cx6a/j1Bwrc7FffeOiuM8hTEwijv2sIoO0hdBc81W+mrHvyXR18DspG6Y1puOBh8OfMs
         PpZmU+breWPV13asKLjEUAR3y1ba2sh45CGcOY1l2Mi14n/QuegFt7SGAp5yZQ5CflcK
         a0zEAzc5IjF1CNiDOiqGwlFJX0tQ/FvgfCn7cuIwhVL+aw7lCceQaljMpRifBXsrjoIp
         dw4+zXK29dX34v0g1/yoD0Vl9HLAWCVYb0s7KhOsEci7JSkiiVQRr1oTMCDn6jnM9bGT
         FJdA==
X-Forwarded-Encrypted: i=1; AL+hErF2AkWvfcWx4R3GZlshXXRtSZ7ozKi6aM+PpmLpqFCmoy9ofoI8U13kuX/6nJE70DX5knfBuY8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG53b9VwgJKLK5rQOjklKMKLtH0s9yU7QVrscCNw8V1gMIq/zDn
	X4R+n6stzUUMxYKdCUsaZbdumjj0Ea91JL+RS/iHqZopmAjuRNeQCnnjKq9pby+ZlhRLJmYA162
	sbheznGggJ+6fTCywUEuqBskcSCtgs95SeejMwx55
X-Gm-Gg: AZFdTZcTFgocI0nx2iB9Gqf3n2ZKofBeuBc7TSsWd7zALaO4uRdCyoxs/XNyGJuuXlv
	ScLg+VB+RjZOK0qt7wxFRiLtxHFOfvnA09WT+qNraH6O3FtkJvPnKQ5UqEftREqmkksnx3Od8cO
	Muo9WQTpDPXFRigXZtUYdEb9tbYB4xhRKKesoaPRxikQjCk2qOqLdpvsQQtzFqbyzWwHmJUI28M
	YAvISNXBE7aKoYkzutEfR53yEBOp6eiHe4ITyFADr3tzhusWNtZR5rXlAuDKCfQJlS/iC8r8w5X
	5QVXQxVh5KfmHQpLdvw9rAEFP29LULbwAnSUP/a7Ct6NkF8imelZXXMAXZz+UE8C0Pziitr9hCD
	KtLeWj81EQoIpOxXCgib3PaPkREhNKXV+cWbu3Bm1ATMqTuZR29gzDbKTtdLmTVFBt8Indp6/m0
	iagFly/uOXrsAlSyWf9D0jo8lrsersFFpd3QC1Ie+bxVEr4zB/bbWCzZK3PyPQOQ8WDIlEeMAOr
	5lckRg=
X-Received: by 2002:a05:6a00:17a7:b0:89e:ba55:119a with SMTP id
 d2e1a72fcca58-8e5003a0dc4mr3348086b3a.47.1796826838483; Wed, 09 Dec 2026
 06:33:58 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CORE-YCVG.v3.r0.20261207115554-1@mojatatu.com> <axlJ8smRlaihn7Wt@chamomile>
In-Reply-To: <axlJ8smRlaihn7Wt@chamomile>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Wed, 9 Dec 2026 09:33:45 -0500
X-Gm-Features: Aa3M54rHNRfDuhhSHHnsGMfXDQo2kKGayK8JaHAFgE0PhSXjIhw2CTxvcmzeJG0
Message-ID: <CAM0EoMnWynN8pjgOnmOrhJ--D=KepfwcEWT0ct2ZQ=2Tiby-NA@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: cls_api: unwind a failed indirect bind
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Eli Cohen <elic@nvidia.com>, 
	Jiri Pirko <jiri@resnulli.us>, Victor Nogueira <victor@mojatatu.com>, 
	Qihang <q.h.hack.winter@gmail.com>, sashiko-bot@kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Pablo,

On Wed, Dec 9, 2026 at 7:30=E2=80=AFAM Pablo Neira Ayuso <pablo@netfilter.o=
rg> wrote:
>
> Hi Jamal,
>
> On Wed, Dec 09, 2026 at 02:33:36AM -0500, Jamal Hadi Salim wrote:
> > This is a followup of commit 1fac52da5942c ("net: flow_offload:
> > consolidate indirect flow_block infrastructure") as reported by Sashiko=
.
> >
> > The issue:
> > When an indirect bind fails, tcf_block_bind()'s err_unroll frees the
> > callbacks that the indirect provider created. flow_indr_block_cb_alloc(=
)
> > had linked each callback on flow_block_indr_list, but err_unroll leaves
> > that link in place, so the next flow_indr_dev_unregister() walks the li=
st
> > and reads freed memory; the cleanup it then runs touches the same freed
> > node.
>
> It looks like a notifier to drivers is missing, so they can clean up
> what they have internally allocated and registered on this error path.
>
> Would it be possible to follow that path instead?
>

The driver is already asked to clean up on that path: the failed bind
frees each callback, dropping its per-bind state. The only thing left
over is the core's own entry on the indirect list i.e following the
unbind notifier wouldn't reach those callbacks. On a failed bind they
never made it into the block's callback list, so the providers would
just report they can't find them, and the unbind would then ask for
filters that were never added. That's why I kept the unlink in the
core for this fix. I can implement the provider-notified side as a
separate net-next cleanup.

cheers,
jamal

> > The failed bind also leaves the flow_indir_dev_info that
> > flow_indr_dev_setup_offload() recorded on flow_indir_dev_list. A later
> > indirect-provider registration replays it and splices into the freed
> > block's cb_list.
> >
> > We observed the first on a KASAN kernel with an indirect provider:
> > "BUG: KASAN: slab-use-after-free in flow_indr_dev_unregister", allocate=
d
> > from flow_indr_block_cb_alloc() and freed by tcf_block_bind()'s
> > err_unroll.
> >
> > The Fix:
> > Initialise both callback lists when the callback is allocated. On the
> > failed bind, unlink the callback from flow_block_indr_list under
> > flow_indr_block_lock unless a concurrent flow_indr_dev_unregister() has
> > already claimed it; a claimed callback is left to that path, which owns
> > the free, and every claimed callback pins the block with a reference
> > until that path runs. The cleanup reads the handoff state under the
> > block's callback lock. A callback that was never played back, either
> > from a failed bind or from replaying an existing block when a provider
> > registers, is unlinked from the block before it is freed. Remove the
> > flow_indir_dev_info recorded for this bind, matched by the binding
> > device, so no later registration replays it into a freed block. A
> > callback records the bind's unlocked_driver_cb setting so the deferred
> > unbind keeps lockeddevcnt balanced.
> >
> > Conditions to recreate the bug:
> > - a shared block offloaded by a device with ndo_setup_tc(), plus a
> >   classifier without ->reoffload on the same block;
> > - bind a device without ndo_setup_tc() to that block; the bind fails in
> >   tcf_block_bind() playback;
> > - CONFIG_KASAN=3Dy, and a device that registers an indirect provider
> >   (hardware, or a software provider built for testing);
> > - removing the indirect provider then walks flow_block_indr_list and re=
ads
> >   the freed callback; re-registering one replays the stale record.
> > - CAP_NET_ADMIN in the device's network namespace (unshare -Urn).
> >
> > Fixes: 1fac52da5942c ("net: flow_offload: consolidate indirect flow_blo=
ck infrastructure")
> > Fixes: 74fc4f828769c ("net: Fix offloading indirect devices dependency =
on qdisc order creation")
> > Reported-by: Qihang <q.h.hack.winter@gmail.com>
> > Link: https://lore.kernel.org/netdev/20261013162949.25622-1-q.h.hack.wi=
nter@gmail.com/
> > Link: https://lore.kernel.org/netdev/20261018112955.61470-1-q.h.hack.wi=
nter@gmail.com/
> > Reported-by: Sashiko (gemini) <sashiko-bot@kernel.org>
> > Closes: https://sashiko.dev/#/patchset/20261018112955.61470-1-q.h.hack.=
winter%40gmail.com
> > Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
> > Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261018112=
955.61470-1-q.h.hack.winter%40gmail.com
> > Reviewed-by: Victor Nogueira <victor@mojatatu.com>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
> > ---
> > Note: this replaces the two earlier postings of this unwinding (Links a=
bove)
> > with the complete change, and folds in the stale-record cleanup from th=
e
> > companion posting of the same failed-bind path. Both halves are one fai=
led-bind
> > cleanup, so they ship as one patch; the diff is a full replacement, not=
 a delta
> > on either earlier posting.
> >
> >  include/net/flow_offload.h |  6 ++++
> >  net/core/flow_offload.c    | 63 ++++++++++++++++++++++++++++++++------
> >  net/sched/cls_api.c        | 49 +++++++++++++++++++++++------
> >  3 files changed, 98 insertions(+), 20 deletions(-)
> >
> > diff --git a/include/net/flow_offload.h b/include/net/flow_offload.h
> > index 70a02ee14308..f08a31cb8c19 100644
> > --- a/include/net/flow_offload.h
> > +++ b/include/net/flow_offload.h
> > @@ -615,6 +615,9 @@ struct flow_block_indr {
> >       void                            *data;
> >       void                            *cb_priv;
> >       void                            (*cleanup)(struct flow_block_cb *=
block_cb);
> > +     bool                            block_ref;
> > +     bool                            unlocked;
> > +     bool                            claimed;
> >  };
> >
> >  struct flow_block_cb {
> > @@ -626,6 +629,7 @@ struct flow_block_cb {
> >       void                    (*release)(void *cb_priv);
> >       struct flow_block_indr  indr;
> >       unsigned int            refcnt;
> > +     bool                    bound;
> >  };
> >
> >  struct flow_block_cb *flow_block_cb_alloc(flow_setup_cb_t *cb,
> > @@ -640,6 +644,8 @@ struct flow_block_cb *flow_indr_block_cb_alloc(flow=
_setup_cb_t *cb,
> >                                              void *indr_cb_priv,
> >                                              void (*cleanup)(struct flo=
w_block_cb *block_cb));
> >  void flow_block_cb_free(struct flow_block_cb *block_cb);
> > +bool flow_indr_block_cb_unlink(struct flow_block_cb *block_cb);
> > +int flow_indr_dev_remove(void *data, struct net_device *dev, struct Qd=
isc *sch);
> >
> >  struct flow_block_cb *flow_block_cb_lookup(struct flow_block *block,
> >                                          flow_setup_cb_t *cb, void *cb_=
ident);
> > diff --git a/net/core/flow_offload.c b/net/core/flow_offload.c
> > index 5071d7fe6ce2..bc838453e22e 100644
> > --- a/net/core/flow_offload.c
> > +++ b/net/core/flow_offload.c
> > @@ -266,6 +266,9 @@ struct flow_block_cb *flow_block_cb_alloc(flow_setu=
p_cb_t *cb,
> >       if (!block_cb)
> >               return ERR_PTR(-ENOMEM);
> >
> > +     INIT_LIST_HEAD(&block_cb->driver_list);
> > +     INIT_LIST_HEAD(&block_cb->indr.list);
> > +
> >       block_cb->cb =3D cb;
> >       block_cb->cb_ident =3D cb_ident;
> >       block_cb->cb_priv =3D cb_priv;
> > @@ -465,8 +468,10 @@ static void __flow_block_indr_cleanup(void (*relea=
se)(void *cb_priv),
> >
> >       list_for_each_entry_safe(this, next, &flow_block_indr_list, indr.=
list) {
> >               if (this->release =3D=3D release &&
> > -                 this->indr.cb_priv =3D=3D cb_priv)
> > +                 this->indr.cb_priv =3D=3D cb_priv) {
> >                       list_move(&this->indr.list, cleanup_list);
> > +                     this->indr.claimed =3D true;
> > +             }
> >       }
> >  }
> >
> > @@ -523,6 +528,7 @@ static void flow_block_indr_init(struct flow_block_=
cb *flow_block,
> >       flow_block->indr.dev =3D dev;
> >       flow_block->indr.sch =3D sch;
> >       flow_block->indr.cleanup =3D cleanup;
> > +     flow_block->indr.unlocked =3D bo->unlocked_driver_cb;
> >  }
> >
> >  struct flow_block_cb *flow_indr_block_cb_alloc(flow_setup_cb_t *cb,
> > @@ -586,19 +592,56 @@ static int indir_dev_add(void *data, struct net_d=
evice *dev, struct Qdisc *sch,
> >       return 0;
> >  }
> >
> > -static int indir_dev_remove(void *data)
> > +static int indir_dev_remove(void *data, struct net_device *dev,
> > +                         struct Qdisc *sch)
> >  {
> > -     struct flow_indir_dev_info *info;
> > +     struct flow_indir_dev_info *cur;
> >
> > -     info =3D find_indir_dev(data);
> > -     if (!info)
> > -             return -ENOENT;
> > +     /* A record is made once per block, by the first indirect binder;=
 match
> > +      * dev and sch too, or a later binder's failure removes it.
> > +      */
> > +     list_for_each_entry(cur, &flow_indir_dev_list, list) {
> > +             if (cur->data !=3D data || cur->dev !=3D dev || cur->sch =
!=3D sch)
> > +                     continue;
> > +             list_del(&cur->list);
> > +             kfree(cur);
> > +             return 0;
> > +     }
> >
> > -     list_del(&info->list);
> > +     return -ENOENT;
> > +}
> >
> > -     kfree(info);
> > -     return 0;
> > +/* Drop the record of a failed indirect bind so a later provider
> > + * registration cannot replay it.
> > + */
> > +int flow_indr_dev_remove(void *data, struct net_device *dev, struct Qd=
isc *sch)
> > +{
> > +     int err;
> > +
> > +     mutex_lock(&flow_indr_block_lock);
> > +     err =3D indir_dev_remove(data, dev, sch);
> > +     mutex_unlock(&flow_indr_block_lock);
> > +
> > +     return err;
> > +}
> > +EXPORT_SYMBOL(flow_indr_dev_remove);
> > +
> > +/* True when the caller still owns the callback; false once a concurre=
nt
> > + * unregister has claimed it and owns the free.
> > + */
> > +bool flow_indr_block_cb_unlink(struct flow_block_cb *block_cb)
> > +{
> > +     bool ours;
> > +
> > +     mutex_lock(&flow_indr_block_lock);
> > +     ours =3D !block_cb->indr.claimed;
> > +     if (ours)
> > +             list_del_init(&block_cb->indr.list);
> > +     mutex_unlock(&flow_indr_block_lock);
> > +
> > +     return ours;
> >  }
> > +EXPORT_SYMBOL(flow_indr_block_cb_unlink);
> >
> >  int flow_indr_dev_setup_offload(struct net_device *dev,      struct Qd=
isc *sch,
> >                               enum tc_setup_type type, void *data,
> > @@ -614,7 +657,7 @@ int flow_indr_dev_setup_offload(struct net_device *=
dev,   struct Qdisc *sch,
> >               if (bo->command =3D=3D FLOW_BLOCK_BIND)
> >                       indir_dev_add(data, dev, sch, type, cleanup, bo);
> >               else if (bo->command =3D=3D FLOW_BLOCK_UNBIND)
> > -                     indir_dev_remove(data);
> > +                     indir_dev_remove(data, dev, sch);
> >       }
> >
> >       list_for_each_entry(this, &flow_block_indr_dev_list, list) {
> > diff --git a/net/sched/cls_api.c b/net/sched/cls_api.c
> > index bd0d635fe3fe..205fcefa4a65 100644
> > --- a/net/sched/cls_api.c
> > +++ b/net/sched/cls_api.c
> > @@ -808,6 +808,7 @@ static void tcf_block_offload_init(struct flow_bloc=
k_offload *bo,
> >
> >  static void tcf_block_unbind(struct tcf_block *block,
> >                            struct flow_block_offload *bo);
> > +static void tcf_block_refcnt_put(struct tcf_block *block, bool rtnl_he=
ld);
> >
> >  static void tc_block_indr_cleanup(struct flow_block_cb *block_cb)
> >  {
> > @@ -816,17 +817,33 @@ static void tc_block_indr_cleanup(struct flow_blo=
ck_cb *block_cb)
> >       struct Qdisc *sch =3D block_cb->indr.sch;
> >       struct netlink_ext_ack extack =3D {};
> >       struct flow_block_offload bo =3D {};
> > +     bool put;
> >
> >       tcf_block_offload_init(&bo, dev, sch, FLOW_BLOCK_UNBIND,
> >                              block_cb->indr.binder_type,
> >                              &block->flow_block, tcf_block_shared(block=
),
> >                              &extack);
> > +     bo.unlocked_driver_cb =3D block_cb->indr.unlocked;
> > +
> > +     /* bound and block_ref are written under cb_lock; read them there=
. */
> >       rtnl_lock();
> >       down_write(&block->cb_lock);
> > -     list_del(&block_cb->driver_list);
> > -     list_move(&block_cb->list, &bo.cb_list);
> > -     tcf_block_unbind(block, &bo);
> > +     put =3D block_cb->indr.block_ref;
> > +     if (!block_cb->bound) {
> > +             /* Never played back (failed bind, or replayed from an ex=
isting
> > +              * block): no offload to unwind, but unlink it before fre=
eing.
> > +              */
> > +             list_del_init(&block_cb->driver_list);
> > +             list_del_init(&block_cb->list);
> > +             flow_block_cb_free(block_cb);
> > +     } else {
> > +             list_del_init(&block_cb->driver_list);
> > +             list_move(&block_cb->list, &bo.cb_list);
> > +             tcf_block_unbind(block, &bo);
> > +     }
> >       up_write(&block->cb_lock);
> > +     if (put)
> > +             tcf_block_refcnt_put(block, true);
> >       rtnl_unlock();
> >  }
> >
> > @@ -897,8 +914,11 @@ static int tcf_block_offload_bind(struct tcf_block=
 *block, struct Qdisc *q,
> >       return 0;
> >
> >  no_offload_dev_inc:
> > -     if (tcf_block_offload_in_use(block))
> > +     if (tcf_block_offload_in_use(block)) {
> > +             if (!dev->netdev_ops->ndo_setup_tc)
> > +                     flow_indr_dev_remove(block, dev, q);
> >               goto err_unlock;
> > +     }
> >
> >       err =3D 0;
> >       block->nooffloaddevcnt++;
> > @@ -1642,7 +1662,7 @@ static int tcf_block_bind(struct tcf_block *block=
,
> >                         struct flow_block_offload *bo)
> >  {
> >       struct flow_block_cb *block_cb, *next;
> > -     int err, i =3D 0;
> > +     int err;
> >
> >       lockdep_assert_held(&block->cb_lock);
> >
> > @@ -1653,10 +1673,10 @@ static int tcf_block_bind(struct tcf_block *blo=
ck,
> >                                                 bo->extack);
> >               if (err)
> >                       goto err_unroll;
> > +             block_cb->bound =3D true;
> > +             block_cb->indr.unlocked =3D bo->unlocked_driver_cb;
> >               if (!bo->unlocked_driver_cb)
> >                       block->lockeddevcnt++;
> > -
> > -             i++;
> >       }
> >       list_splice(&bo->cb_list, &block->flow_block.cb_list);
> >
> > @@ -1664,9 +1684,18 @@ static int tcf_block_bind(struct tcf_block *bloc=
k,
> >
> >  err_unroll:
> >       list_for_each_entry_safe(block_cb, next, &bo->cb_list, list) {
> > -             list_del(&block_cb->driver_list);
> > -             if (i-- > 0) {
> > -                     list_del(&block_cb->list);
> > +             /* Unlink first: a freed node must not stay a list neighb=
our. */
> > +             list_del_init(&block_cb->list);
> > +             if (!flow_indr_block_cb_unlink(block_cb)) {
> > +                     /* Claimed by a concurrent unregister, which owns=
 the
> > +                      * free; pin the block until its cleanup runs.
> > +                      */
> > +                     refcount_inc(&block->refcnt);
> > +                     block_cb->indr.block_ref =3D true;
> > +                     continue;
> > +             }
> > +             list_del_init(&block_cb->driver_list);
> > +             if (block_cb->bound) {
> >                       tcf_block_playback_offloads(block, block_cb->cb,
> >                                                   block_cb->cb_priv, fa=
lse,
> >                                                   tcf_block_offload_in_=
use(block),
> > --
> > 2.43.0
> >

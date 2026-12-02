Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796243930;
	b=WbDL/bpVORwphpRTk28Sjp1MhD8y7k/6ErfOlLIfXtC7/m0/KatQp2dvphZAorYl0aj4
	 wdp3qtXf1sNAjk/W7wJyywclH4ELELGFju3vD2khFAr2+r4ILynET93gIm03QCC2W/DAJ
	 B2HibqxSakgySxXP1+YjvJKLIeiWs0ft42ui12MZA+KShctNF0ip8JkwjocoJ4gu9pWHt
	 FJWtWi+3VMzBrY7YPw4qlBujjgRFgAEZlud12WekUSYiT8wTpZdSDsvg3s2FVUZdkxUvw
	 D+fqhZ1b02Eo+/UHfIbTawDGZbr5J1LIGR5PoBeC0VARzsnFU/VU6sZ0xN6pTn7nsZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243930;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jtYz3o+TqnrgKW1g7paxfjIA7nM/2rUY0UxUxA7HiuU=;
	b=U1iQ1e6qPdijWq9qEvlKgySh053eoboMSGTKRYehS8rPk7bAsYvexNvmtHplvSMi1n+o
	 FFq1Cwgs59SXDckehpJm9Pl79Lf74dLChCAfbZXWArHeceoiB6FOxJLBm/jE/EBi1foBC
	 A3rZT+p4mf4QD+hxyI+dZA5k2h61cGtQnF+374+f5k0lZGrUaR+48Elef9ioXNx9A05p8
	 B4IFkQjH92bwSnu838mo6GnZwBBpmk0fvHT7CVdCbarU0udcw1fJUsEUdkEofhUib3rzG
	 Rr+55ti111ifAQqxXrcKXGmuc7gqHmpGJ+tpTTocqCTENzv9mc34Ih6sFMbtOdsxlnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Qi/ZzP65";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 414DD606A32C
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 20:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qi/ZzP65
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B990F1F00899
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 20:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796243929;
	bh=jtYz3o+TqnrgKW1g7paxfjIA7nM/2rUY0UxUxA7HiuU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Qi/ZzP65HHM+pdicHZkYbHl86tKKARnmcngJ5sfh1ScKbgPM4CycS+YEA3EWP5Esz
	 zJWdsZo0oSvTp6DiwdGSwGuqjHtCeI7/a82J3NMwgJxZr483ikr52SQeDhUc0AaaNt
	 WdE206hu9cQ3S2hKXbevYaiq/nZvSPKwaQS5pBxaIiWvc+qpBUY321CLTEz9TQ75lp
	 zO/62d9+WnbLGJf8jjxp2ZHV8Q1ZNP4eKsWeIkwMuDbCXuBvbQbQnmq6qvRLKEQL8j
	 RM5LwjOrpFKta1LElKlc/m9d5zjshgv5pHMkRYr1N9DHRDH9yhxpkWVky3/7Pb57Op
	 JouUB9HqnxQ4A==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c378567fefso100260e87.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 12:38:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHjmQ+vzquG4SirdMRU1Hw6AjvBL+Tzd+waWFpxi5CDw3oFU4CfcNg0GBfLSVyX7m9VjFXamBY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XSASd5BegSid3hLhtBPn4aJmArW5rlcHdudNjew6BuZs732J4
	qytp40mI0W+N00aJVZyMTY1+zrdaY35o6u+K1oFePwsOSjDvEZxyWlU1tEXSFQdj/IgThNTKhBp
	8jMj69daknKy6pk9WX+0ALIn7XOdWdWs=
X-Received: by 2002:a05:6512:1048:b0:5c1:4c2e:29aa with SMTP id
 2adb3069b0e04-5c1bc81c37dmr11129250e87.32.1796243928208; Wed, 02 Dec 2026
 12:38:48 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-pm-em-dump-v3-1-c554e4376c98@gentwo.org>
In-Reply-To: <20261127-pm-em-dump-v3-1-c554e4376c98@gentwo.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 2 Dec 2026 21:38:35 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0g8=gdnWewBNtniC+Z4CHq=ToQnTNiu2CjTR3LR5bEy0Q@mail.gmail.com>
X-Gm-Features: Aa3M54oZwQx5U7Iq0_lZYVOiVsG_x76JblXLHyq1d6KYrVsXHN-dMZj3-T1q5us
Message-ID: <CAJZ5v0g8=gdnWewBNtniC+Z4CHq=ToQnTNiu2CjTR3LR5bEy0Q@mail.gmail.com>
Subject: Re: [PATCH v3] PM: EM: Fix netlink performance-domain dump pagination
To: Shubhang Kaushik <sh@gentwo.org>
Cc: Lukasz Luba <lukasz.luba@arm.com>, "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Donald Hunter <donald.hunter@gmail.com>, 
	Changwoo Min <changwoo@igalia.com>, Shubhang Kaushik <shubhangpk@gmail.com>, 
	Christoph Lameter <cl@gentwo.org>, "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 8:06=E2=80=AFPM Shubhang Kaushik <sh@gentwo.org> wr=
ote:
>
> GET_PERF_DOMAINS dumps performance domains through:
>
>   netlink_dump()
>     -> dev_energymodel_nl_get_perf_domains_dumpit()
>       -> for_each_em_perf_domain()
>         -> __em_nl_get_pd_for_dump()
>
> The dump handler rebuilds its local cursor from cb->args[0] on each
> callback. When the response skb fills, it returns -EMSGSIZE and the
> netlink core sends the nonempty skb before retrying the dump. However,
> the updated cursor is not saved in cb->args[0], so the retry restarts at
> domain zero.
>
> For example, if domains 0 and 1 fit in the first skb but domain 2 does
> not, every subsequent callback emits domains 0 and 1 again and never
> progresses beyond domain 2. The handler also advances the cursor before
> encoding the domain and finalizes its partially encoded message on
> failure.
>
> Advance the cursor only after a domain has been encoded successfully,
> cancel incomplete messages, and store the next domain index in
> cb->args[0]. Return the iterator status directly: netlink_dump() already
> continues a dump when -EMSGSIZE is returned with a nonempty skb, while a
> successful final traversal returns zero and completes the dump.
>
> Fixes: 380ff27af25e ("PM: EM: Add dump to get-perf-domains in the EM YNL =
spec")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shubhang Kaushik <sh@gentwo.org>

Applied as 7.5 material, thanks!

> ---
> Testing:
> - Validated dev-energymodel YNL spec and exercised GET_PERF_DOMAINS
>   dumps via tools/net/ynl/pyynl/cli.py on an 80-core Ampere Altra,
>   including registering 4 test performance domains and forcing
>   per-domain -EMSGSIZE splits across multiple netlink_dump() chunks.
>
> Changes in v3:
> - Return the iterator status directly after saving the cursor, avoiding
>   an extra final dump callback after a successful traversal.
>
> Link to v2: https://lore.kernel.org/r/20261125-pm-em-dump-v2-1-a28e132f8b=
0c@gentwo.org
> ---
>  kernel/power/em_netlink.c | 22 ++++++++++++++++------
>  1 file changed, 16 insertions(+), 6 deletions(-)
>
> diff --git a/kernel/power/em_netlink.c b/kernel/power/em_netlink.c
> index 1f68d456a713c08d7a4f690e88c03182f6ee3ef1..077844d3a68220d68d98bd4d2=
7fabf4c5d8aa690 100644
> --- a/kernel/power/em_netlink.c
> +++ b/kernel/power/em_netlink.c
> @@ -80,19 +80,25 @@ static int __em_nl_get_pd_for_dump(struct em_perf_dom=
ain *pd, void *data)
>         void *hdr;
>         int ret;
>
> -       if (ctx->idx++ < ctx->start)
> +       if (ctx->idx < ctx->start) {
> +               ctx->idx++;
>                 return 0;
> +       }
>
>         info =3D genl_info_dump(ctx->cb);
>         hdr =3D genlmsg_iput(ctx->skb, info);
> -       if (!hdr) {
> -               genlmsg_cancel(ctx->skb, hdr);
> +       if (!hdr)
>                 return -EMSGSIZE;
> -       }
>
>         ret =3D __em_nl_get_pd(pd, ctx->skb);
> +       if (ret) {
> +               genlmsg_cancel(ctx->skb, hdr);
> +               return ret;
> +       }
> +
>         genlmsg_end(ctx->skb, hdr);
> -       return ret;
> +       ctx->idx++;
> +       return 0;
>  }
>
>  struct em_nl_doit_ctx {
> @@ -159,6 +165,7 @@ int dev_energymodel_nl_get_perf_domains_doit(struct s=
k_buff *skb,
>  int dev_energymodel_nl_get_perf_domains_dumpit(struct sk_buff *skb,
>                                                 struct netlink_callback *=
cb)
>  {
> +       int ret;
>         struct dump_ctx ctx =3D {
>                 .idx =3D 0,
>                 .start =3D cb->args[0],
> @@ -166,7 +173,10 @@ int dev_energymodel_nl_get_perf_domains_dumpit(struc=
t sk_buff *skb,
>                 .cb =3D cb,
>         };
>
> -       return for_each_em_perf_domain(__em_nl_get_pd_for_dump, &ctx);
> +       ret =3D for_each_em_perf_domain(__em_nl_get_pd_for_dump, &ctx);
> +       cb->args[0] =3D ctx.idx;
> +
> +       return ret;
>  }
>
>  static int __em_nl_get_pd_table_size(const struct em_perf_domain *pd)
>
> ---
> base-commit: 822ba3a89c7896b26e4beb70e2ebffb881924dfe
> change-id: 20261124-pm-em-dump-00f32b88fd6c
>
> Best regards,
> --
> Shubhang Kaushik <sh@gentwo.org>
>
>

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482999;
	b=kGXBxzauwmtmuchsU5pAG8bVBW1OZ4EzYo03HXskI28CVVCKY98E5qTymjvZP86YdlW6
	 91Dbx1wpA2wjSm8La/Ef+gOqvxkeS5pDeEQU3U4aywRTVl6bHvbd8Du+vqy79KI01xW+n
	 rmcCcgjT8ZLxjQHgio/je6l16T34fpEkJ8OoUxyJ88taaAUKqmQFevY/D/u0+BF9Cceql
	 pi5U4wteFg/gG1TmaIRBd19DgXveQs5sJqrZ771ZXie6+elmSJ4sLAJG0Hk38GksBKtr4
	 0g0D0t+8cPpbt1dQ1yQ3wUf+9bXhWkthAjnJdwlVSC9tAqwm0fblXHoiADBuNNhQZWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482999;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=P3h6dxI/JOBKIqtqEO3/lQNMu8XKqlEK1w0IDTgInSU=;
	b=oIuMq8V8zhMm4yfQ3JYTBQRiwwt8PCSTx2h5D3D1NdmccRf6VVkVgJE4bw6F44JPwkkq
	 5SMaHTkVXCzowHV06RNOI9GSKhfHPnBwCS0WnhVUqBkaU4deqRqxpT2bTaxDJT85n9OcN
	 hIRy3wgFfKfxoAQxGO3E44R+kNB8XW2uWzqXnH0Kw7k6q8p085pNl9Skjr4Yiez3PbV+I
	 Z9+4inVKdWtK2rFEnKoEGsGgURPX6qA6RuwzJt/+k2PBoYJh9lAoCvl8JnHOWTCchhzZK
	 iw9kynZpg/WBnyYMy5pOupIhYGpXbxbL9PxiRXumnYsaRbhEi9oy2EaAWWTEjQUWedA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6NKcFX+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEDB3606A31F;
	Mon, 28 Dec 2026 18:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6NKcFX+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7F3E1F000D9;
	Mon, 28 Dec 2026 18:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482999;
	bh=P3h6dxI/JOBKIqtqEO3/lQNMu8XKqlEK1w0IDTgInSU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=n6NKcFX+DtUDrqT4yiL9/gJWVfgw2ydbLwY4ylQdmECJfKkj9O+1RI1FYCWgVVUO/
	 ihz0R4Sr5MMqpFCyk/x/lDs/lfz6r2biA9Rzbn8D9fEKFoJ2wCKvH/BkAKR1tpluWY
	 jIylKmJW8QlYT4rhoRCwSkhyrwM3U6yhyMNnPoUUnIjpym1MG8S9edVwazoDzXUDvd
	 DllSvdg6QYLDlEsp6KaoAImGUst+nVGUkuw0ALEp+aXb+G3WQiSd5PRzG8atA3byZf
	 SvZpBbqUkyV+8KRSjxp0YgyBwCqeprDQcAEF61Bm+chDwTONTg+cLdqoSvwwyiwDZz
	 f4Lr8+eOyiXyg==
Subject: Re: [PATCH net] net/handshake: require CAP_NET_ADMIN to join the
 tlshd multicast group
From: netdev-bot+sashiko@kernel.org
To: security@opensec.in
Cc: netdev@vger.kernel.org, cel@kernel.org,
 kernel-tls-handshake@lists.linux.dev, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, stable@vger.kernel.org
Date: Mon, 28 Dec 2026 18:36:38 +0000
Message-ID: <179848299829.179043.1516480643972209100@kernel.org>
In-Reply-To: <20261224182148.3562938-1-security@opensec.in>
References: <20261224182148.3562938-1-security@opensec.in>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new check on joining the "tlshd" group is weaker than the
  check on the commands an agent must issue.
- [Low] The patch is tagged Cc: stable with a Fixes: commit from the v6.4
  cycle, but it uses GENL_MCAST_CAP_NET_ADMIN, which was only added in…
- [Low] The new code in print_kernel_mcgrp_src()
  (tools/net/ynl/pyynl/ynl_gen_c.py) handles only `uns-admin-perm` and…
- [Low] net/handshake: Fixes trailer cites wrong commit 3b3009ea8abb
- [Low] tools/ynl: print_kernel_mcgrp_src() silently drops unsupported
  flags

--

net/handshake: require CAP_NET_ADMIN to join the tlshd multicast group

This commit requires CAP_NET_ADMIN to join the "tlshd" multicast group, so
that an unprivileged listener is no longer mistaken for a handshake agent and
AUTH_TLS calls do not hold nfsd threads until they time out. The flag is added
to the handshake netlink spec and to the generated genl.c. ynl_gen_c.py is
taught to emit it for multicast groups.

> diff --git a/net/handshake/genl.c b/net/handshake/genl.c
> index 26e3efec64ca7..9b7576b0d515a 100644
> --- a/net/handshake/genl.c
> +++ b/net/handshake/genl.c
> @@ -44,7 +44,7 @@ static const struct genl_split_ops handshake_nl_ops[] = {
>  
>  static const struct genl_multicast_group handshake_nl_mcgrps[] = {
>  	[HANDSHAKE_NLGRP_NONE] = { "none", },
> -	[HANDSHAKE_NLGRP_TLSHD] = { "tlshd", },
> +	[HANDSHAKE_NLGRP_TLSHD] = { "tlshd", .flags = GENL_MCAST_CAP_NET_ADMIN, },

[Severity: Low]
Does the Fixes: tag name the commit that introduced this problem?

Commit 3b3009ea8abb ("net/handshake: Create a NETLINK service for
handling handshake requests") created handshake_nl_mcgrps[] with only
the HANDSHAKE_NLGRP_NONE placeholder. There was no "tlshd" group to
join at that point.

The HANDSHAKE_NLGRP_TLSHD entry, without any capability flag, came with
commit 2fd5532044a8 ("net/handshake: Add a kernel API for requesting a
TLSv1.3 handshake"). The same commit added the tlshd group to
Documentation/netlink/specs/handshake.yaml.

Both commits are from the v6.4 cycle, so the set of affected releases
does not change. The tag still attributes the bug to the wrong commit,
which misleads anyone following it through git history or using it to
track stable backports.

Should the Fixes: tag point at 2fd5532044a8 instead?

[Severity: Medium]
Is this check weaker than the one applied to the commands an agent has to
send?

For the flag added to handshake_nl_mcgrps[], the join is checked against the
user namespace that owns the netns:

net/netlink/genetlink.c:genl_bind() {
    ...
		if ((grp->flags & GENL_MCAST_CAP_NET_ADMIN) &&
		    !ns_capable(net->user_ns, CAP_NET_ADMIN))
			ret = -EPERM;
    ...
}

ACCEPT and DONE in handshake_nl_ops[] use GENL_ADMIN_PERM, which goes through
netlink_capable() and is checked against init_user_ns:

net/netlink/af_netlink.c:netlink_capable() {
	return netlink_ns_capable(skb, &init_user_ns, cap);
}

In a netns owned by a non-initial user namespace, a task with CAP_NET_ADMIN
only in that namespace could then still join "tlshd", while every ACCEPT or
DONE it sends fails with -EPERM.

handshake_genl_notify() in net/handshake/netlink.c only looks for a listener:

	if (!genl_has_listeners(&handshake_nl_family, net,
				proto->hp_handler_class))
		return -ESRCH;

If a host administrator has started nfsd in that netns, would
svc_tcp_handshake() in net/sunrpc/svcsock.c still hold an nfsd thread for the
full SVC_HANDSHAKE_TO on each AUTH_TLS call, instead of failing at once?

The commit message says:

> ACCEPT and DONE already need CAP_NET_ADMIN, so a listener without it can
> never act as an agent. Require CAP_NET_ADMIN to join the group as well.
> l2tp got the same change in commit 41055751bb7b ("l2tp: require
> CAP_NET_ADMIN to join the l2tp multicast group").

This reads as if the two checks were the same privilege. The l2tp commands use
GENL_UNS_ADMIN_PERM, which matches the l2tp group check, so that commit is not
an exact precedent.

Could the two checks be aligned, or the remaining case be described in the
commit message?

[Severity: Low]
Will this build on all of the stable trees that the tags point at?

The Fixes: commit is from the v6.4 cycle, but GENL_MCAST_CAP_NET_ADMIN in
include/net/genetlink.h was only added in v6.8 by commit cd4d7263d58a
("genetlink: Use internal flags for multicast groups").

The 6.6.y series has the "tlshd" entry in handshake_nl_mcgrps[] but not the
macro (checked at v6.6 and v6.6.120), so net/handshake/genl.c would not
compile there with this change. The ynl_gen_c.py hunk would not apply to 6.6
either, since the script was tools/net/ynl/ynl-gen-c.py at that point.

Could the prerequisite be noted on the Cc: stable line? Alternatively, the
message could say that older trees need .flags = GENL_UNS_ADMIN_PERM, which is
what genl_bind() tested before cd4d7263d58a.

>  };
>  
>  struct genl_family handshake_nl_family __ro_after_init = {
> diff --git a/tools/net/ynl/pyynl/ynl_gen_c.py b/tools/net/ynl/pyynl/ynl_gen_c.py
> index 3fdf5efb618a6..cc9579e23a7e4 100755
> --- a/tools/net/ynl/pyynl/ynl_gen_c.py
> +++ b/tools/net/ynl/pyynl/ynl_gen_c.py
> @@ -3140,7 +3140,10 @@ def print_kernel_mcgrp_src(family, cw):
>      for grp in family.mcgrps['list']:
>          name = grp['name']
>          grp_id = c_upper(f"{family.ident_name}-nlgrp-{name}")
> -        cw.p('[' + grp_id + '] = { "' + name + '", },')
> +        flags = ''
> +        if 'uns-admin-perm' in grp.get('flags', []):
> +            flags = ' .flags = GENL_MCAST_CAP_NET_ADMIN,'

[Severity: Low]
Should print_kernel_mcgrp_src() fail on group flags it cannot express,
rather than dropping them silently?

The new test only looks for uns-admin-perm in grp.get('flags', []). Any
other flag that the schema accepts is ignored. For multicast groups,
genetlink.yaml and genetlink-legacy.yaml also allow admin-perm through
flags: *cmd_flags, and in genetlink-c.yaml admin-perm is the only value
allowed.

A spec with flags: [admin-perm] on a group would therefore validate, but
the generated struct genl_multicast_group entry would have no .flags at
all. genl_bind() would then let any local user join a group whose spec
asks for it to be restricted, and nothing at generation time would point
that out.

No in-tree spec sets admin-perm on a multicast group today, so this does
not affect any current family.

There is no GENL_MCAST_* flag for a CAP_NET_ADMIN check against
init_user_ns, so admin-perm has nothing to map to here. Elsewhere
ynl_gen_c.py raises an Exception for constructs it does not support.
Could this loop over the group flags and do the same for anything other
than uns-admin-perm?

[Severity: Low]
What happens in print_kernel_mcgrp_src() when a multicast group is declared
with flags: [admin-perm]?

The schemas reuse the command flags for groups through flags: *cmd_flags.
Documentation/netlink/genetlink.yaml accepts both values on a group:

	enum: [ admin-perm, uns-admin-perm ]

In Documentation/netlink/genetlink-c.yaml, admin-perm is the only accepted
value:

	enum: [ admin-perm ]

A spec with admin-perm on a group would pass schema validation, but the test
above is false for it. The generated entry would then be { "name", } with no
permission flag, and genl_bind() would let any user join the group.

No in-tree spec sets admin-perm on a multicast group today, so this is latent,
and the output for such a group is the same as before this patch.

Could the generator raise an exception for group flags it cannot express, or
could the schemas limit group flags to the supported value?

> +        cw.p('[' + grp_id + '] = { "' + name + '",' + flags + ' },')
>      cw.block_end(';')
>      cw.nl()
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224182148.3562938-1-security%40opensec.in

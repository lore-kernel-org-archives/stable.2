Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303784;
	b=p5sOxHGRp7Xid074kB0i4oAORfh5jdIpBcehbelFB4R5IBmSxV2eSFKIK0zYqC9F25dZ
	 /xjenkHihYSX/J3t4Ckpy/DaeVkHphiBoydFU3M9wi9ikL5J0MCPVKy7FsN2cqR+k1a1I
	 ifRSMSxgUrqt6vm8QyaaN8m2+10j3sJyLk1j3w1Oz9UrHgIqGTyotXBWqGlkZB4LXCmEl
	 A3w8LNboEJ+T0mzo3nEL3d3YYvmodPYmjQShq0VnnBZpgL6u2EB6vQzTs0YCdf6Ct76ra
	 zzJAyG6XCI1QUdL0NHyoPRjuhlnnBJMkcEiL/TA6cr0/KpLMyBO08odxZB20IDX2Tzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303784;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=CFXK07LKRuMhmLbocPpsbik8H82/9R/7zlEF7+2y4i4=;
	b=iKZ08/qt5ENFCXNJ7gnsb5eDK7GxoeO/+ddpwslBEEXtBDHXmblZVCSkRBSVxMWEuguH
	 l1IANjTyAvtNeR/FfQBhqIDIUctgSpF1F0IZSQa1Z8cFQ3qzCQwFX60e2bpA6btZ/WQe9
	 jhthl9+U57oX9VfUGXDjvJxOzAS35I7hqtJU2YgbHWtH6mTMq/BcZH8euuZQ2ms0NT5Mp
	 rVo9MpN7KHybOIyTCOjfVUMC5ooEH2CjGRnWTeSS8bPqG/GUWKneC3Kc0gIA6ExPAgQ3T
	 xgaiZQ1BLn2LLwKmm00HJB7D9o2c69UKi2iyHpZU4UzxoI+pygp1jY+6lbm8cuDzRkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlgyhRw+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E19F606A31F;
	Sat, 26 Dec 2026 16:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlgyhRw+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 992BE1F000DA;
	Sat, 26 Dec 2026 16:49:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798303783;
	bh=CFXK07LKRuMhmLbocPpsbik8H82/9R/7zlEF7+2y4i4=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=dlgyhRw+Vq668P6BwE3ZEKngIF8MztLVs6khP6pGQxG7LajUrqdigOxKyd4ktsacY
	 6BcqB7RYCSZ9CQypV+u8/coeRz+UXU6JQfBdORRlN8xdYJc72rLil7j4EhMk6mWYgL
	 N2DieksqanTl/ljlziPP7CtZd9APxMXmLmeRzl5Ht+xJS1AP7yt1UY+Us47GjkdTTG
	 kWMgc941NWXwUQ0KrKz5BiJiG927eGQlSX1svLiM+w91Ji4QBoP+cNY02+nmgiNRvn
	 G9orDmXjW+eE/3G+PpGUuwtu3wRQSeKzY3f2A+D+mYrA/glxQhfgXrkvw+SqJtW0uc
	 ZtZEu9q4CbQXw==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id BB058F40066;
	Sat, 26 Dec 2026 11:49:42 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Sat, 26 Dec 2026 11:49:42 -0500
X-ME-Sender: <xms:JvAvaxh1mlJzCPdF8Dmi2siaFcr9iX52Qc9P4K_VT7r441KwaUIqkA>
    <xme:JvAvaw0_po6YdHdxk_ogc_Cjo0r-mMHyQr3xNsBB5xt4RWbEYD2IMOtHzMsyHFcp-
    rl2RqxmiRuS6ZAGrWvL_8_xaswYPivUZq4d-OH9wErAl5u_wAceWhE>
X-ME-Proxy-Cause: dmFkZTGVXPEoiQ605b33lLSPIyygMbnmQ9H8xC2LsLrv/lr2cwRK45n77r9R1P4w0ME2n5
    7DSt2cAhNeORRquZwoBJqK/aiACsuKIkcCVIBOjs0bjjDF91+3bR18HvtyhnX3XUnlrvLL
    u+pvwYt/KyTOgQnBbyRXrJ9mMRmEk9dzYF6On02BpgpBDzoic50nKQrBl7BdSEauIZLedu
    NoJLoRPDMXjeFkvys8bJwwAkSQMNk1zoB4NX0atqO06iTqzW45V/vfR1p1qTIPhKad8EvE
    9Ien6fb603+2KBFAnJSpdrhMYmZ3L7Dn4u5J1x3M/uMXtmwJuxUO8hCI//OuqXOvdyJLAT
    +YLRIIcLpF0YpKNy81HnaZZwb47/D31+C7irVzKrxqUOWHWYMhzF5R5WkKnk8Di6TrgU9w
    DGzOOtB2jJ3nVDEk1hoiipoDbAonp1FDFmvvsbLmT3fSE/Hcte9VH5aUXgVARG3vCdXzxb
    DEFJR/OXiLN4MK5EmBeDizxOQTa+FSFlG7fwBQ+eVtweO66zfUCY2GBOiZMp5l7LGHHAkV
    qbP+XaoxJDD3FN4plMJT5RSl9+8loXcR+MLV+7rOYv9M2BP6gNvTxzxjL9paTZ0v2IwU+V
    x/eUeN/RDwnW/jzngxXHbiiMPwe+hD+S0lK5ONXyOWaINuxm6Q+yfOPPK/DQ
X-ME-Proxy: <xmx:JvAva9HGpk4J3d6W_47YL-HzYi60ZMJF3vElhQycXEJGDifEdggzfA>
    <xmx:JvAva6h9wJyu1psUU52kfogSTaUqkNJ-w3wQE6VN9t8R0MlvPbhSeg>
    <xmx:JvAva6syNb9zUxbs4W5k-74xyglwCpxQvfilDGpo9YOZhyKvtCHLuw>
    <xmx:JvAva9u6SJfMyDdhTH1hMeIh47RthW4mfeksqyNNF_rmlVvKF0NKtQ>
    <xmx:JvAva_GUCuX5MeEhSElyjpYVKs1Hj6JodSuH-dnL58T8-Fu7z9tiCfaq>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 93803781042; Sat, 26 Dec 2026 11:49:42 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AKgzjMtZDGmB
Date: Sat, 26 Dec 2026 11:49:22 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Kushal Khemka (OpenSec)" <security@opensec.in>
Cc: netdev@vger.kernel.org, kernel-tls-handshake@lists.linux.dev,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, stable@vger.kernel.org
Message-Id: <8c158049-4c40-4dc2-8ef0-dd03df133dcf@slotpi15m67>
In-Reply-To: <20261224182148.3562938-1-security@opensec.in>
References: <20261224182148.3562938-1-security@opensec.in>
Subject: Re: [PATCH net] net/handshake: require CAP_NET_ADMIN to join the tlshd
 multicast group
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 24, 2026 at 12:21:47PM -0600, Kushal Khemka (OpenSec) wrote:
> ACCEPT and DONE already need CAP_NET_ADMIN, so a listener without it can
> never act as an agent. Require CAP_NET_ADMIN to join the group as well.

Do these two checks cover the same set of processes?

ACCEPT and DONE carry GENL_ADMIN_PERM, so genl_family_rcv_msg() requires
CAP_NET_ADMIN in the initial user namespace:

	if ((op.flags & GENL_ADMIN_PERM) &&
	    !netlink_capable(skb, CAP_NET_ADMIN))
		return -EPERM;

genl_bind() tests the capability in the user namespace that owns the
network namespace:

	if ((grp->flags & GENL_MCAST_CAP_NET_ADMIN) &&
	    !ns_capable(net->user_ns, CAP_NET_ADMIN))

A process that is root in a user namespace that owns its netns can still
join "tlshd" in that netns, and it can never ACCEPT. handshake_genl_notify()
still finds a listener there, so a handshake request from that netns waits
for the timeout as before.

genetlink does not have a multicast flag that checks init_user_ns, so
GENL_MCAST_CAP_NET_ADMIN looks like the right flag to me, but I'm not
yet convinced this closes the whole gap.


> Fixes: 3b3009ea8abb ("net/handshake: Create a NETLINK service for handling handshake requests")

3b3009ea8abb added only the "none" group. The "tlshd" group arrived in
the next commit, 2fd5532044a8 ("net/handshake: Add a kernel API for
requesting a TLSv1.3 handshake").


> diff --git a/tools/net/ynl/pyynl/ynl_gen_c.py b/tools/net/ynl/pyynl/ynl_gen_c.py
> index 3fdf5efb618a..cc9579e23a7e 100755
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
> +        cw.p('[' + grp_id + '] = { "' + name + '",' + flags + ' },')

What does print_kernel_mcgrp_src() emit for a group marked admin-perm?

genetlink.yaml accepts both admin-perm and uns-admin-perm on a multicast
group. With this change, print_kernel_mcgrp_src() emits

	[HANDSHAKE_NLGRP_TLSHD] = { "tlshd", },

for "flags: [admin-perm]" and ynl_gen_c exits without an error. admin-perm
is the spelling the ACCEPT and DONE ops in handshake.yaml already use.

Should print_kernel_mcgrp_src() raise an exception for a group flag it
cannot emit? The ynl maintainers might prefer the ynl_gen_c change as a
separate patch. Jakub?


-- 
Chuck Lever

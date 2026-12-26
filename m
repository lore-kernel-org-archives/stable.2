Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308272;
	b=JHGia4v5wy8zzWlcbonthn7lQcUAqzOQy0W/5z/PIljZTpLYM3DO3qHF29n2QD1Mr3A1
	 6XolphSm2uPaK+C6MtYsz/ACIE4thGqP1GZRUZtPwDmYAHXEEe8X6XmCvMqMdtZA4tGpO
	 gvE7//qScziFYtLBgSe2tuVe65u+2DdjbN2N0iHyMQAW2XkTbq8Yv5iNlh2wD0FvPBBPc
	 xxFSIZN6r2LFtKqp0CNh7iKKSZScVsZo0lRxhRaQ9WJnrI3pWcQY8i+URiuqMtMrmfMiI
	 FZ1fz4NB00rnSZbQxPtlpVtoj7UOhDGVPQA0lF/TkD74z25bVzqrihPa8u3gLg0G/xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308272;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XKu8q1ptHPXdWRxG0ReeHSxgSE65JAWZs8cPAUSRlmw=;
	b=Uc+2z12USLdcZLhzwdu4DNFlFpAkorKfI3moZ2C/pPlqeaxB/gdrdaWjGkDsLv5E4LnS
	 HXrOM4Ng4UBF09GttQ07kYQ8AL7GFUu1HIz6FI4EfjjgGorEHcy8dSdr8zXwizlvss9Sx
	 oXN2vxXqrr3t2uAWhdAjiDgP03sr2OX7Ihu7mIGOIqlBeJZsY0NZ4iDLDYFo2n4uJR8EL
	 D9MxM0BnsbJsA+h4yfbEU+73Q5KLTRjBevq6jHhAVairbTuWdkpgDTHMog0GVQrM7FNHX
	 B3CPcOnL7fIaRDxkAykMMD2Wy2Mhi6IbeaHNk3apu2Ps8SfDeaSBMC4pGtRrWlkVF6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAPp75zv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5144E606A31A;
	Sat, 26 Dec 2026 18:04:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAPp75zv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A339B1F000D9;
	Sat, 26 Dec 2026 18:04:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798308272;
	bh=XKu8q1ptHPXdWRxG0ReeHSxgSE65JAWZs8cPAUSRlmw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=kAPp75zvy4owCd1LswgYbz51kGN0bfizMJHdxCFnE9bqRSwI3D53RsUgvhu7YlRjB
	 tU1MkAAQ/waCE3jpjqamvzaa8GPhVDpjDKEpa9OM425YXMO1shnq+ZOSo4E0KPK8E8
	 Mp/kCPH6T9Jditg8Lp7EXXIfwlPthyVHY9qjN/UhlsFCu12jegKeTLpH9qvqRHXiYm
	 x+6UjFOL/Kibq8EJP5BePJo3awnaO7XDiz9IfvEprIkwP4i8Enh4LJJRfMbSWW0+Ki
	 +qnj4MJVahy2LKElvbPLzR3rhD3D+fBb79Ys8AWLRS9ccbJhnEn6oFPttPqqoW0krH
	 pmrN5pRKNGZdA==
Date: Sat, 26 Dec 2026 10:04:31 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: "Kushal Khemka (OpenSec)" <security@opensec.in>
Cc: netdev@vger.kernel.org, cel@kernel.org,
 kernel-tls-handshake@lists.linux.dev, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net/handshake: require CAP_NET_ADMIN to join the
 tlshd multicast group
Message-ID: <20261226100431.6fb72dfd@kernel.org>
In-Reply-To: <20261224182148.3562938-1-security@opensec.in>
References: <20261224182148.3562938-1-security@opensec.in>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 24 Dec 2026 12:21:47 -0600 Kushal Khemka (OpenSec) wrote:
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

I don't think that the C generator is expected to understand
the flag semantics or translate their names.

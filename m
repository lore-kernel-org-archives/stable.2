Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670704;
	b=yNOFakvE6x3irUlMUSpog2HAeZyFqJYHdp06vSOYMzkcHKUeEntAnESs2mT8qQeP2ski
	 Que09AG1lsvTtIlVyagWaaGXP7p4mr7ACY69Yz6j6l2FYHb4pVFuYY2wDp/kUFkFgiqg3
	 GIP0+dyHywfp9FEa7hbht4kCSYxAdZDQzbM308VSm+ihPvG3qDjwV6XtNjhK3obR3QCKB
	 61LwGQeVPjQhFXycc/LdZ5tRx5lVAvydZF5uyw5uScnBLIjl/oxuRxdTRSrzh+y9xLQjm
	 OIbNwRRgwQzjLrxpHxpbv8+XlwCmpROUhRvsAPw5oIJ3Q5ST43WuH48Y9gRInSQCV9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6YXOvEmIeEskMosk00Hji91eP5YbjzUoBDjyjtHKpsc=;
	b=k3dfvrciZ6loldl7sHQMIAIz2uTR1dRTbVXGmkbO2HXRzilhM5KSLvvqxjl2zVOOC84V
	 qi4jfNJ9i5gRONAhk+p96UGYvQbpF5ViAalBSfEZYUrCKJKhS/ygGBBYiEzvcB4/fAo8B
	 U2ZHWcRn9WXuwI8bUJBRLTI4qNVFO5VHUFSlajpz4KhOINCY/bFjc6g0gGcnccfF4meno
	 fPeYkkEwO1qVFQnHOk/hyjKYTmIs6g4fMJXiiIgxD5YMYnZLo6Wsu9twEqkCLIpTfEckv
	 Y3ZoEPXdRcj1yeP4hv0RbnETNyZkEWpkgiCehZHyLZ81BwQGhTnqPc8Gq1v1HSW4BVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NvfjcKZU;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D47B4606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 19:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D47B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NvfjcKZU
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0458cc9easo37429175ad.3
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 11:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796670703; x=1797275503; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6YXOvEmIeEskMosk00Hji91eP5YbjzUoBDjyjtHKpsc=;
        b=NvfjcKZUa6HB5TQgQW5Wn+H5YPtbVkvqY6ap9ZJKP6PvIivwSasNGa55svGBDWVjEB
         LZH3rBrTZRWWtbJmtf9iY6YOSFMVPBA6tQQFT4it/szm/dKFKf5EVeCdT8Zod20ZMuCx
         UqkOl4dQwFhbZLb3nmtWjy3l7EBrxk1l8NCwcKgSsMNDJsY2bbghaobRCKI5toA9JuZC
         DMV3aVBGBXg6889Us66wEcdnvMYF7jhSdrMdkEdnc5XkTZIyGYv+s2oogGkI/bu1MkWk
         3ekdYSiOjAkOgMRE4DCqtiV8vXjgewfSCMvwM7sp0s6ND2maeDBrWiZIipPfWFdV6vcs
         BkiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670703; x=1797275503;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6YXOvEmIeEskMosk00Hji91eP5YbjzUoBDjyjtHKpsc=;
        b=ZUUuaGL3kFlTyugMwt3fOOIfmhxwAP5vo/gF3sWv1e0iN7KfO3Jqnziz3F0vLYefQN
         62oxipJUhGAw6JHxVxgXhXM+4vxwREOr4k5/8JvTpIBmJ0APMHc2bfwiECvhsjN01g/j
         m5Sv6/TdFN4cqZlV1VKlac4LfXb4ChI2TF26iPzv0IHB3nr415QOPDAYeK+gdsgx8cr5
         QUGQ6UTNUtDfJ6nKO2Nu0LoPTIPj5Y08S3bwbx7UR4andgXJ1gML3cNhjhFf83/HBaaC
         ESTGAStHAut5dyScdem2ibr9rMlpQx/2/1Ai43TX9nqus5F6tBhlzMJIyZZh3OdH/S6U
         cdBQ==
X-Forwarded-Encrypted: i=1; AL+hErGDiQUVet1LNki2aASewtL8jWYLbJNLILAdQcyrTU89vlzALfWGF9ThtnhxM/eJ2Yqrj0FFK1g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyNIj50yrnCEq5KXOxt6Q37is36pqg58ZrBz3oOg4RBJsIFj+p
	P9Fb11c49u+qbblh/UIH+jRXM3byHx/6kOYbLniqmOsIqrZroFAl/9Bh81rHN5FXJlE=
X-Gm-Gg: AZFdTZfvJKRqg0++W38fZc+R4iE+9URK57ovp+igGhLKZFz40EYxvk8ZWGFMlkr4yhT
	fkKUMxfHaPf7PFrYrrEV7/OlrxNpvTi5bblEMa+zDiGySHTBoDy0OxTdeINc2EGv+fxFu7QJJvv
	VMQ8Q/OaM2ImLi0SDaq6C6nPGHvF5y1S5gILLL3A4CmDvsIP3ilZGRTIj1tVMfwmPp3xH0bp7z4
	Rkcl8+khhRD+wrMc5US6vqNQ0LjB6irFv+KE9e25brQvuAixiFT7ybWYM0NSZVkCVK92E1XXfpS
	JonZjrdYV0u7MLkopnvyQebCfjokNvNvuB0+73mUrwNJQLi40pp0VfsXKru7ePr2qOTKUaT8hQ8
	U7HmRkaum0go+fqDAQopPHSa9uR1ow71xoA8nc196g2O/SGvtZSShBJyDDMSzrBJ+onvH2RkuQl
	7rsNaFaRV7rHquKQE0G1AvTdpEnVw0ped75AHj3oLDT8d46/Yh19TlfBqVx2Z4ZBrZETrSGLO21
	fARkcY3zKZSy/M2io6g4M71lBz7nricgzCGUbiTJ5W3nfAYeWDZYW99brYK+EpoX8tK7XGwkSTH
	2YQxkdd6dFwwWimrgpobzLexte8dNMnsdT1bHfAB
X-Received: by 2002:a17:902:e541:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f1ba1abab3mr118777665ad.38.1796670703235;
        Mon, 07 Dec 2026 11:11:43 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:9::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm55983125ad.48.2026.12.07.11.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:11:42 -0800 (PST)
Date: Mon, 7 Dec 2026 11:11:41 -0800
From: Joe Damato <joe@dama.to>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: Tahsin Erdogan <tahsin@meta.com>, netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Ray Zhang <sgzhang@google.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH net v2] tcp: fix scheduler starvation in
 tcp_sendmsg_locked()
Message-ID: <axcE7UxW/ZPPvqQ4@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Tahsin Erdogan <tahsin@meta.com>, netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Ray Zhang <sgzhang@google.com>,
	stable@vger.kernel.org
References: <20261206112432.2391601-1-tahsin@meta.com>
 <dce8c962-396c-4ac8-aece-c27926dd6a54@linux.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <dce8c962-396c-4ac8-aece-c27926dd6a54@linux.dev>

On Mon, Dec 07, 2026 at 06:48:33PM +0800, Jiayuan Chen wrote:
> 
> 
> On 12/6/26 7:24 PM, Tahsin Erdogan wrote:

[...]

> >  	__acquires(&sk->sk_lock.slock)
> >  {
> >  	struct sk_buff *skb, *next;
> > +	int last_resched_nb = 0;
> >  	int nb = 0;
> >  
> > +	/* Call cond_resched() at least once per non-empty backlog drain.
> > +	 * Space subsequent calls 16 SKBs apart.
> > +	 */
> 
> 
> 
> It also adds back a cond_resched() for small backlogs, which is what
> 16c610162d1f tried to avoid.
> 
> 
> 
> Since 7dadeaa6e851 ("sched: Further restrict the preemption modes"),
> PREEMPT_NONE is only left for ARCH_NO_PREEMPT archs (alpha, hexagon,
> m68k), and the plan is to get rid of cond_resched() eventually.
> 
> 16c610162d1f landed in 6.18, so in practice only 6.18.y needs this.
> 
> I'd rather look forward and not touch the cond_resched() policy in
> __release_sock() upstream. How about a 6.18.y only patch?

FWIW if you check the conversation [1] about commit c4e4056b2135
("net: count last skb of each sk_backlog pass in __release_sock()") a fix was
proposed that only impacts pre-7.x kernels and was accepted.

So, IDK. Assuming the code is correct (which I can't say for sure since I am
not an expert on the TCP code) it would seem the same reasoning would apply
for this code as the commit I mentioned above.

[1]: https://lore.kernel.org/all/20261101075145.698399-1-sgzhang@google.com/


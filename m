Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239274;
	b=uRVf82z9wR1BmfikV55oeQmmLtSxlXt0qR3kUByC4puwoten72aePmng57Mo+1yja+RV
	 3P+F8vRUzI885cR3r+okbQ30oTKOD6ipplXTDlSc9fIj+gbAMldRhH3byXdIREluUxY1b
	 H20j36xvxi+R6mJUvQEvYUmZUZpwazvdYF65Ddakhi1PFNdh9fz1BpUDJlHfWV55XuktT
	 APOA0oPV9rdjgMM+9kNb5QIN5tzpKdI/KTBsQG/IUPFUAmQNu9VpuZzyvknyt15nFlzDF
	 fN353OR/9jlhtGHoKleSF14HRNeu/QsOSPkB4qn0ubu6IgPpruRJLtHX92Q+6UfB/0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239274;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BYOXp+bboXnXdtM+EEV9ugTaRSMnczK05OaCEkZg88w=;
	b=rA//qd9JCV4uVdbB31LGjodw0vAggFjkCcTvfAF1Ot/fy3tfiNrCvLvvw6ChEAetPGt5
	 HuHVrIl3gXbf0R861HQD78VDihsWVJ8f50AVp7ufl7bUvhN+E7ijwg2YigbkPtb82tB0m
	 xUKUd1rMlONxRyHFRh++9p73ISdDgx3tcQ4j4hod8vnF5Agda21c+38reXUlUiG1uBEio
	 ROJCxo9sZEPu/EWk9h06EgxpnPAOfg1AWv8JkWBO4/EPbyFtrhfGb0yMIKDpJBKDGylfM
	 FV0tEC3lhN/aZIVe+xGTm986hXl7tPY468idXJ/s/NGg+GhHGRU6MySLffk9IniHxiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c1r6oiRI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B5860A5BC1;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c1r6oiRI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32E991F01806;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239273;
	bh=BYOXp+bboXnXdtM+EEV9ugTaRSMnczK05OaCEkZg88w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c1r6oiRIswHBDhWZCIDEc67vwTsDW9RWewpUl4pwf3epszcEm8BwnC75vGe9S7OuV
	 4TJApW0cSaTgNY2oPGHsEn9oDWH3NpYDWsWu94YuzH/MB2Dku8kWxvF6N0lM30SR5T
	 9LojLefmjeBAPxwXwzDFnNrkRjzwLaIpzlNS/zvtHzbifrrd/kl2fjFR+z3sBUdaFn
	 gfdvGWAVM/KTSfEO5bQx5hx8sm2wc5dmPBxV/+hu7rNYaz4Ucfe3EFsRspiqvnCGXr
	 +GZ4rE8YvqRK5wHj01XyofnMykEjhk0MDHGfsj3PpwhavDrGQRABwkZZUhI8HZ/fTZ
	 dzX3tHH4lFyXA==
Date: Mon, 14 Dec 2026 10:07:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Eric Dumazet <edumazet@kernel.org>, 
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>, 
	Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, stable@vger.kernel.org, netdev@vger.kernel.org, 
	Sergey Shtylyov <s.shtylyov@omp.ru>, Jakub Kicinski <kuba@kernel.org>, linux-kernel@vger.kernel.org, 
	Paul Barker <paul@pbarker.dev>, Paolo Abeni <pabeni@redhat.com>, 
	linux-renesas-soc@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>
Subject: Re: [PATCH net v2] net: ravb: request the IRQ after driver state is
 ready
Message-ID: <20261214-striped-octopus-of-order-82cce4@quoll>
References: <20261213-b160-v2-v2-1-fc74efef1115@stu.pku.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-b160-v2-v2-1-fc74efef1115@stu.pku.edu.cn>


On Sun, 13 Dec 2026 16:21:21 +0800, Yuanfu Xie wrote:
> ravb_setup_irqs() starts the shared interrupt before priv->addr,
> priv->lock and priv->ts_skb_list are initialized, so a spurious
> interrupt can dereference NULL.  Request the IRQs after that state is
> ready.
> 
> Fixes: 32f012b8c01c ("net: ravb: Move getting/requesting IRQs in the probe() method")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Request the shared IRQs only after the driver state and NAPI are ready.
> ---
>  drivers/net/ethernet/renesas/ravb_main.c | 12 +++++-------
>  1 file changed, 5 insertions(+), 7 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof





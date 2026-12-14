Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239273;
	b=xusc4YJj5o2YhQcbiuulhPMisjq1ObshETalh6LoS8axmRH3L8lcircumo9N0XI9WZMM
	 ayurdoTAr9gAK3CZHPbWKv//Wm+F2TQJUAZBZhs9FWCD4rUaBhNLOEi1PGw7jr/+uzD0K
	 yxK57QuT+9oyxYxaEA2kX5DAYaPg9LM6wsZ8Ph4HDOagybtMmF0isEyc1l8HI9n07SPRy
	 Js/igVrLV6K5el5116QKCbl870FXu40wYhkNTXNgLVdMg8mQcmMYXBGjzuaxR5xGrew6F
	 p2I60vaet4OBEYw5+vX7Efg7SSpk76htvMhv4wgkJAhl9+uldm/Fps25vA5DvYRyiWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239273;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XlwecOTUxWhTRkmlGEZMQHzEwHE4maCnGDTBh1HYMMY=;
	b=ARPj0rhucZ+2tR3U6uAokMFKX5F9XpUZWXLhOg2PBe8uLE7NXli53w1KKNWaaQ68/83k
	 D9XcQqzxiQCOCCquLg3iMFvGzT/0673KLyb0kzVdT3kDyvfFOEkywQQVj+HcCZYSRxv7M
	 J8uBMtlx9+blJVmDJiqpCwct5XQJW6dd/mti92WiCnLZPR8SlT31YrUlliAa5ktpzw1A+
	 UHzEpnVjlFz3Ds1LxwWWb6CQWKzh0MpFJHv0bYezAnJugPiXigKHx1sPJ/N8azoVATO0U
	 Q56m1Vf8CjuGoptuMFzy3lt+pfb2EYXzkTTb4o3XHPntealNkxCKTJAg6PiJLg+Rhtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEZWbkAv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77CF960A3817;
	Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEZWbkAv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A71AB1F01579;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239273;
	bh=XlwecOTUxWhTRkmlGEZMQHzEwHE4maCnGDTBh1HYMMY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AEZWbkAvNQQ9LSqj7+2/8nVR0FEdLzzp6LicnPAw95Hw4ypX9em6SJCyfPgaaJZvC
	 wBfv2ogavDD2/q7Yov9cbpU0fJpXtjLG7uF0QrOfCSBPv+yfXobwAX3odfDfDSAR9I
	 TZp3YfEtubZgNcx8a8OAga0HioZO/5itN+BBT0Dyb1cxO2hDf+X7CoYoZgFg65GUSy
	 jHYJbR7ZbdXQz8FMy2gzWZ5P/GOzZcdARy8sd/NX44bMiojeotm8z1d+AIo6Do9Dki
	 zL7mnXATqQBTtCzgdUwyGKNwAoLaRE0CxlodXvnpCpdJxB+KmyHj5v34VY/7Gnqefz
	 LGMyxGDHy3UqA==
Date: Mon, 14 Dec 2026 10:07:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Paul Barker <paul@pbarker.dev>, linux-renesas-soc@vger.kernel.org, 
	Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Jacob Keller <jacob.e.keller@intel.com>, stable@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, 
	Sergey Shtylyov <s.shtylyov@omp.ru>, Eric Dumazet <edumazet@kernel.org>, linux-kernel@vger.kernel.org, 
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: Re: [PATCH net v3] net: ravb: request the IRQ after driver state is
 ready
Message-ID: <20261214-magnetic-yellow-piculet-e5da94@quoll>
References: <20261214-b160-v2-v3-1-4a2ff2f29804@stu.pku.edu.cn>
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
In-Reply-To: <20261214-b160-v2-v3-1-4a2ff2f29804@stu.pku.edu.cn>


On Mon, 14 Dec 2026 15:33:57 +0800, Yuanfu Xie wrote:
> ravb_setup_irqs() registers ravb_interrupt() with IRQF_SHARED before
> priv->addr, priv->lock and priv->ts_skb_list are initialized.  An
> interrupt on the shared line can therefore run the handler with NULL or
> uninitialized state:
> 
>   BUG: KASAN: null-ptr-deref in ravb_timestamp_interrupt+0x239/0x3a0 [ravb]
>   Read of size 8 at addr 0000000000000000 by task repro/82
>   Call Trace:
>    <IRQ>
>    ravb_timestamp_interrupt+0x239/0x3a0 [ravb]
>    ravb_interrupt+0x13b/0x1e0 [ravb]
>    __handle_irq_event_percpu+0x115/0x430
>    handle_irq_event+0x59/0xc0
>    handle_simple_irq+0xdf/0x100
>    </IRQ>
>   BUG: kernel NULL pointer dereference, address: 0000000000000000
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>   RIP: 0010:ravb_timestamp_interrupt+0x239/0x3a0 [ravb]
> 
> Found by static analysis of the probe() ordering and reproduced with an
> unmodified driver on a KASAN-enabled kernel.
> 
> Move ravb_setup_irqs() after netif_napi_add() and before
> register_netdev(), so the driver state and NAPI instances are ready
> before the handler can run.  Use out_napi_del for the new error path.
> 
> Fixes: 32f012b8c01c ("net: ravb: Move getting/requesting IRQs in the probe() method")
> Cc: stable@vger.kernel.org
> Reviewed-by: Jacob Keller <jacob.e.keller@intel.com>
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Changes in v3:
> - Dropped the INIT_LIST_HEAD() move as requested; it can be sent separately
>   against net-next.
> - Restored the BUG signature and the IRQ call trace.
> - Removed the sentence after the tearline.
> - Kept Jacob's Reviewed-by from v1 as the core IRQ ordering fix is unchanged
>   (only dropped the unrelated INIT_LIST_HEAD() move); CC'd for confirmation.
> 
> Link: https://lore.kernel.org/r/20261213-b160-v2-v2-1-fc74efef1115@stu.pku.edu.cn
> ---
>  drivers/net/ethernet/renesas/ravb_main.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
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





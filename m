Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722525;
	b=xlKQucFzdwcQ70pspesf1EfKcJg2EiWDkyKsSlTJ+kZfbHmQgAbSSLEKyxh9f17OrXn9
	 1yA4Y/VUdIZIrvvuFXBrPE325YAxElGTZsQUieI35n0pWLG8118HqYG2Nw33VTAVAiwHb
	 MLfBS+IzP1prfRahZwtbrkzOaDE/JlqjSCeG3n8ts+rVMTWNQSc7VBlcEvgbA2IjK7sY+
	 FnHYZWubi17963LDfN5lAYhBW+k44wUXQzGXejs+PTBekrne6xF1ScRzJ9FFiLczb2lau
	 DEIw/YNoevi/ZGMKECN9wbANyi4sH7jPmTv3FWWAp/yE4Q3XgvpapT8YX/v0fzqL8xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722525;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HFT7lIux+PgYLhrNOvwhfevKQD5yrLeD3WXRL2HQVco=;
	b=0Yd7DHX4ww2oKbAVVoBNHsWB7j2QTncgvVWBhthjaropC5HYbOGyxfRfjsPNdu3PVkMb
	 vl67Q2VE1PzrKLiacu0WF5hBZUYY0KM1LwGAwiyJJ3hinVMG8sggk188endXtdiV4CeOQ
	 NCv6jXtOHuaYbPGDg8vQsNbyL0PZ7U29fOhYKFseQyfKim4jxHY6JKpuNfdpVKgr/78Yy
	 QtEg6riR7uXc+jlekywhCW2lkzZFqD36EM6ghk+/4BWRX94duqYUIobxbxNh29zcfPGYW
	 8zAnRrMu7TgUsxLf7dPnyggwBfiWdPzaUbj+Iy2Up6zD3OdQntdWJxIHu6+cYmfK5Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbQGSHE8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A80606A686;
	Sat, 19 Dec 2026 23:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbQGSHE8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BD791F000D9;
	Sat, 19 Dec 2026 23:22:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797722524;
	bh=HFT7lIux+PgYLhrNOvwhfevKQD5yrLeD3WXRL2HQVco=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=YbQGSHE8I/9O7X6MNry6s/g0dJ4quHhnTLxFGffVXeUqZm21xMokWK36Z5S2Rcu1b
	 kLD+ekWFxU1+LTJTovehwjghXjy02WlWkfcuXX4kN4Ic+oZC2U/ulMCHA9uxyCdnL3
	 P5wgJ8WpfEFJqCwglOwlVG3FAqbiefgN6YyUmLqpH0OR8+LRazb6sBoJmeHU0IkILE
	 VPIXjFOE15waj3tZ1dnHWmqhiS4CFYSS1abH6jgKT1mkuXGzuGKefzJiVXv29IZ7DC
	 ctGDF57138J+0HwqNezqlTzu0wKRfuzdv98THE5jMWCFfbP7Wc4is2Pu21XvQpFhYb
	 xKl/xMb7EqJEw==
Date: Sat, 19 Dec 2026 15:22:03 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: Elad Nachman <eladv6@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>, XinCheng Wang
 <26031212453@stu.xidian.edu.cn>
Subject: Re: [PATCH] net: marvell: prestera: Destroy the hardware FIB table
 only once
Message-ID: <20261219152203.00701c54@kernel.org>
In-Reply-To: <20261216062550.2959-2-23159100078@stu.xidian.edu.cn>
References: <20261216062550.2959-2-23159100078@stu.xidian.edu.cn>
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

On Wed, 16 Dec 2026 14:25:50 +0800 Shuo Qin wrote:
> Code review of prestera_router_hw_fini() showed that it calls
> rhashtable_free_and_destroy() on fib_ht and then rhashtable_destroy()
> on the same table. The latter calls the former again and accesses
> bucket storage that has already been freed.

oh that's the other half.

Please squash these two fixes into one, you can probably keep Elad's
review tag since he reviewed both.
-- 
pw-bot: cr

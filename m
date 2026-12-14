Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239272;
	b=X4gFxg81YLEW7KTjMXsFwxBGgrFzzvpq92n/jcMuACP5nR2TWJJAUosFLlB4NvIH0lxO
	 eEVF4C5n4Z4dEoILIYs1LvYtr+6t5+m8Rp+mmk2ezhb8bZLdDLJ5r/Z1fBcq7LNvR4eYu
	 smJGK8Bz8dBd8nxCLvVkBv11SyaptdXZa17B7oUz5ZyUAz91gOprQqpw5ekoB5+Wc9BQ1
	 Ley8zHJ2o6kvyZ8vGJGKKZtG8Av0ZOavjDVl8LHnnSEMxba81+G0ndgNkYiNcWhvxgo/y
	 OQtBl/GTvMGqoAkMHXBGGU+FFsLRVNUF6aFSTFn9fFfNrPfJgnJwaeelw7dQs3JoWIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239272;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ToY42OkzAw+AqyFqzXI0a2+ICyEft5P06mSrKF4EIKQ=;
	b=knF9R1wUwFuOarTFGkCA5g55OtPCksX8cFb3behYLGxfrrNssyd/BuEVoCVfwJezGTPF
	 9NBbwpXc11DRDVjVS9lwr6ChNb/PSr7yApWzEJ/FDKjWBE9//DzZJHSmkYcyQOxv1HsSa
	 UGTMfY6IieuHic9JFzQ74vSmDNdYAosRrTD8RRXCmlXfdvuiPM1sdgVd0deqBDcYeCTzp
	 0wZnWJE0uf1lvNTap0WO1y789zrQCqjIWyalTI7IxqknFuV5pv4zZ1yTdgrOge+CbPCJQ
	 3WoheTTRprOwzVwfcon/pyqWk4HlnQgmsiHtmlbKgru5CX2zmsAqM3anasP87uLx4Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NyB92fuU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B08B606A6B2;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NyB92fuU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C5CC1F01565;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239272;
	bh=ToY42OkzAw+AqyFqzXI0a2+ICyEft5P06mSrKF4EIKQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NyB92fuU3RqRkL3OtiU3Jo9FrXk/KmwtkiMjBo3bitUS8E7gtsOmCyOtGE7M0116E
	 fa+mirH6IzVh/T7d6Qt/S91Gn64046fB0iTcAziDGN9vNmqSfvNK1Tw2UEIHLNqOn/
	 aAt5gKL4mYnh2zqery2FOftWgjoA+1CJp32poEAxNd9hFr1yV8HFW/xMrCFBfmI37c
	 oQUpTyoZJvwZ94Gh9FwCQxsLCiaR/bXwSGGlctxk0TlxZiYTMA09NfSujGZV2U/ojm
	 bwEXaHQYHRltXcv4xdYzJ1t1JMtoiQM3YQgb7aQG/zGFixColcFy4A9P8ixceCyfKv
	 1UuLfprpBhfmg==
Date: Mon, 14 Dec 2026 10:07:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Paolo Abeni <pabeni@redhat.com>, Jijie Shao <shaojijie@huawei.com>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, linux-kernel@vger.kernel.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Jian Shen <shenjian15@huawei.com>, stable@vger.kernel.org, 
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: hix5hd2: add NAPI before requesting the IRQ
Message-ID: <20261214-translucent-seahorse-of-chemistry-9fbc1a@quoll>
References: <20261214082915.2497239-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261214082915.2497239-1-yuanfuxie@stu.pku.edu.cn>


On Mon, 14 Dec 2026 16:29:15 +0800, Yuanfu Xie wrote:
> hix5hd2_dev_probe() installs hix5hd2_interrupt() with
> devm_request_irq() before netif_napi_add() initializes priv->napi, and
> the driver masks no GMAC interrupt source during probe, so an
> interrupt left pending by the bootloader reaches the handler with a
> zeroed napi_struct.  napi_schedule() queues the NAPI instance and the
> RX softirq later calls napi->poll, which is still NULL.
> 
> Request the IRQ after netif_napi_add().  The failure path now goes
> through out_destroy_queue, which frees the hardware descriptor queue
> and the NAPI instance and skips the SG queue that does not exist yet.
> 
> Found by static analysis; compile-tested only (no runtime test on
> hardware).
> 
> Fixes: 57c5bc9ad7d7 ("net: hisilicon: add hix5hd2 mac driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Compile-tested on x86_64 (v7.3 tree, CONFIG_HIX5HD2_GMAC=m, gcc 11.4)
> in default and W=1 configurations; the patched object builds without
> warnings, and the patch applies cleanly to v7.4-rc6 (292ac9b693fa).
> Runtime testing on Hisilicon hardware was not possible.  checkpatch
> --strict is clean.
> 
>  drivers/net/ethernet/hisilicon/hix5hd2_gmac.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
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





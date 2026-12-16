Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429892;
	b=lM2KrdczJe/IUMDjyLNO1U40+/Y4n1o6OH4tECmqSWsKnJ+BGuocNsG1TcOPXkRVC98I
	 tbmHD/Bys+q8rPAOVVoII5JnuZv6mFE2B45IKshxAw7060LPqgYBkF8aZWGiMVYt39BBw
	 HynUH81d+jBqEabXhI1FLz0cLi/AGcUVUGBQzvViu2BHrL7MlX6rUikLOcZns4ZgivBBl
	 Jnj5Wwdhhpy4FBJtYiIUoJc7z9Bm+9zkHwqYmQGW82kChfQW6Bc5u1KRdu0oGxan3npV7
	 I71TVRpfw9h+3cMdI9wbuv6obdt5b2FfQm16ZxoTO77zi7YJpyL9Akz2CneTnZB62aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429892;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=zbVJMfKYBnjcnvWdK5MOA1LuNaaxelmpBTanoLZhmhQ=;
	b=pPZwNKG21llkojFDpObSOkS7NOElwfrwYmX7dWlmdayKD5UamZpyX1kwVVIALvFwxzzd
	 +Y5kXxGD+GGKYttfHLPaa0T7/pUOpjWUMx2TxUYO/n/pAovRKT1IyDbJ9xmj/BkyvFjrw
	 suH2g+pN9Oz4C3Z3/6QSzir68vZFFykoSxEwjhjdAeZHrtmXeh6JmSGPwJ5Z8PM0ySKSC
	 grOFnL59Vbm1tDns4CxH7svfNNVydLuzetbWaonkGMYApnUtEAGfai8plTNFf2eZgMnlm
	 SZSrnu3Mt4KNdiYH7CwzVSduqsxsHfXLGE0LX2sk4HIwol4zD2zpAaOipsFAlkhRN6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMbdbUFh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931FE606A334;
	Wed, 16 Dec 2026 14:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMbdbUFh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70F401F0156F;
	Wed, 16 Dec 2026 14:04:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429892;
	bh=zbVJMfKYBnjcnvWdK5MOA1LuNaaxelmpBTanoLZhmhQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fMbdbUFhFBT0Vi/0xJBLAuF9jOWf2mh1q1y25jK1Y0AE+Eq9yJZNKKyvhUTZju4XL
	 auOWS8F9PpVLemBcvO/VfnRjRSC/5wKnU0FYT86Fuv1ispLyfQNE2jBCon2QNugPUD
	 GwOsM64dSi2WksWD+alemZdLoDOzodHyjUQKbNFnIx9WMkGRrRozhxfN330Cb/kSmw
	 +rt9Ohq61+emMGScp1USkRh5FwRMM7DSmubOWxzAOm6eY6HTcV/+tk2B/GvNLFDki/
	 uWz4vVbSLrwliBwfI5o5g5yC6u+id4vUetLddM5iEPJQE0FV9PB0EbBhTsOiqrZdUd
	 7uM1h8qhFgGTA==
Date: Wed, 16 Dec 2026 14:04:48 +0000
From: Simon Horman <horms@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: yuanfuxie@stu.pku.edu.cn, netdev@vger.kernel.org, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	andrew+netdev@lunn.ch, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net: ethernet: sunplus: set mac->comm before
 register_netdev
Message-ID: <20261216140448.GE192805@horms.kernel.org>
References: <B4F737B7-AFFE-40F4-BA72-A5A85D40C8D7@stu.pku.edu.cn>
 <179709245477.3148.6764702257175766674@kernel.org>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <179709245477.3148.6764702257175766674@kernel.org>

On Sat, Dec 12, 2026 at 04:20:54PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The fix is incomplete.
> - [Medium] net: sunplus: register_netdev() precedes comm->ndev[], MAC,
>   and RX mode setup
> - [Low] The commit message credits the patch with removing an error-path
>   bug that never existed.

These look like legitimate problems that should be addressed in a v2.

pw-bot: cr

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654379;
	b=2k5Kytxc6UYb/XG1a0psnu1iy5HdWcdIaZ7+qmrNE10Tg8Pssk+m626ynasRc8FFsjE6
	 6jqi+WyBQwF7cCeh+Qc9zdskFsEVrhWCAm08amEBpj2S2+JU3PPUjGDiViIoPsCmth4Z6
	 g47wlErNHm4nW1krqDbezYK9M01X2z7wxbSYjXJZQM4zIA2AQfuQzOR+MF7ljDQ///JEL
	 WArxeaVqgSRa9/XAyrKjFOsB4GTIgT9m81J3witKW6kqj/PVLm67OxxmYBvWhgczb2gVW
	 Q1af8Xqr+xfwAkZqK8IJX844Fb9224Wtiu4858gXiMZ6dNrWMmqq4ke54W6Zct9EC5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654379;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bAR1QYwCIiyWTXIgWInk4TQ1NKhWpeuaKhD2estixzw=;
	b=c1GC5EUVhPunDptu4XedhxHtseDswOBux3MTZ+Xi5rmg76W2ci1itcWl5vOPLC2Bvo7c
	 OjHgdxpJ4qU6uIo4OP79OyY9h4Ha13+UIpJ4gHczBAp2AKbh77yf5u5B2SLLfU0SXJ2k4
	 xeIYQFtd9h8j4jhlaqi+IReO3LnwYNezt4vkOoywpctMoUVBa5OJiwA8Kkrjy4NvBLIjD
	 InKvaNGa8EefdaQf3Aan+x0t2xgt9y9RuUpOnE4LtLoW9CogUOA9mzI9SSmOV2bbKUStg
	 U3RFzR+lUX10sXR/h8KRhEl9AGf9pHQ37bGHcXPRFSsEhah8TZkDgSTbE6lzocQvWFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inqRxBVg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B914606A684;
	Wed, 30 Dec 2026 18:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inqRxBVg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F29FE1F000C2;
	Wed, 30 Dec 2026 18:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798654379;
	bh=bAR1QYwCIiyWTXIgWInk4TQ1NKhWpeuaKhD2estixzw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=inqRxBVgA/EYtWRf4AOgHhkxFXe2KuVa5Oo7vI/dBh8u82IIAc8LKRhe2rxD+7o5I
	 mCpp6oOVZI4jzUWKXQwJB0woKuuotSBLlOUFaYXYGDxKVUSidEegVYlJSDVN2vNbz7
	 gzc8j8BdugGRohsJrvACIEUNjUbJ/6ThB+A8F843U8i8QuunLBIOyUVQa+56XuO6qr
	 FCHdi9oWS6L0ZfxHhDMYM/vspzDVHIZodacf56IBoiFGfdyKyWZ9xSSL8aGuGkC9W/
	 Q8x8TgXpcqk/TfXN1m1b4O3S59fVyG5eUOonxDuzuC4hddVJaJETbtgEWw0xt0b+07
	 8qDwixtOn7frg==
Date: Wed, 30 Dec 2026 10:12:58 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Guo Zihao <guozh23@xiaopeng.com>
Cc: Lino Sanfilippo <LinoSanfilippo@gmx.de>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH net v3] net: slicoss: reject transmit completions that
 name an invalid buffer
Message-ID: <20261230101258.7bb355c7@kernel.org>
In-Reply-To: <20261224083823.2951452-1-guozh23@xiaopeng.com>
References: <20261224083823.2951452-1-guozh23@xiaopeng.com>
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

On Thu, 24 Dec 2026 16:38:23 +0800 Guo Zihao wrote:
> slic_next_compl_idx() derives the transmit buffer index from the status
> descriptor the device writes:
> 
>         idx = (le32_to_cpu(stat->hnd) & 0xffff) - 1;

AFAIU this is a PCI device and for PCI devices we can assume they are
not malicious. Unless this is seen in real life with real devices
the patch has no place in the tree.
-- 
pw-bot: reject

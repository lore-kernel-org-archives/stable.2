Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289465;
	b=fCqNZMmaDuqKK9Pa/0aaWF4cZhJ1KB9jNaDMVx4+4Wa47XfZb5cuZA/zTuh6708E1ef/
	 LuZUMxg1Ul2n1t+IF5kvlw68TdJ6HZVfHZqzz4ZnDuIjmE8XBpWMcfQINdywea01bzq3i
	 vvWySY6ndTxqyrE5Mxte+ozZFPWes35PcNtwOilmz0mnqmogk3P9tA91SrmoKUWCbFej5
	 HVjAEhLSMOkJ1tXbLQGbBXI1YJ5eH+j1h6YXH5eV49PwXTvXw+etqMAMfTIJ0QXHmr0gS
	 uOBgc6U/cCjEXbqzz2Z/Km4AMsYkcDQnmCj/ZwX+/ljkIsFxcASuxY0wyy6C3N9uIbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289465;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=HiRhfmnxpSVlLyXadv9KHs8A064x6TXxhAEWiKfMg5U=;
	b=WlvhXz36ReuUlgPD4ouLrDfjLcMLzPjxFAZpAEvLkoFEbdk7yXoq/XL+QeDla57bHImK
	 j2MeSJiZg23C44Uw4JsaWrCSUdDHRS2ljYuD8opwrA1D0btmLPCEvoHOj5GBtJTrdrv1b
	 Ryq+ezie7bwrxizvyRuLJtW2tIU1/cgrQvkuQnXZJTWRuRfMFfapgfZpDetqwLt5NDU7H
	 Yq7G3uOgbRITCfhF2c5+2LWFl3qLXbl67Bg3n24iWv4SX50u3TZuVjJhJBAfzgsXBp+58
	 ZRSw2eO8AHlFzGMULGu1BctODeFY0J9ceofjoIlSBl8Eqs5bobDXVz1KWZrUsdFsGTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=bDPWocCx;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA59606A326;
	Mon, 14 Dec 2026 23:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFA59606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=bDPWocCx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797289461;
	bh=KvTgrQzkV6lVNuuaPect+qHtpIr8kdouqz5mOW+TEz4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bDPWocCxMwn5unQWLSikSSxJvNkYGQv2HbEYSJYlcy6nxIxDNXhOh+/hk4xJGvK4h
	 MCbFLyacRq12x+jdeIraiHqAusc48k3qdDfSCl2iVikjkGrLw9Sk+vlKusZXZlJVf4
	 fksDbwn4QqMDYvAVNOHs4VMH6I/bC3UJ1dER22pM=
Date: Tue, 15 Dec 2026 00:04:20 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: pavee.zheng@gmail.com
Cc: Joe Perches <joe@perches.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Sasha Levin <sashal@kernel.org>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] get_maintainer: avoid double-encoding UTF-8 in --json
 output
Message-ID: <144ef590-5ab5-42c2-ab4d-b74454e58416@message-id.t-8ch.de>
References: <20261208-patch-get-maintainer-json-utf8-v1-1-5911b1310956@gmail.com>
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
In-Reply-To: <20261208-patch-get-maintainer-json-utf8-v1-1-5911b1310956@gmail.com>

On 2026-12-08 16:42:06+0800, Pavee Zheng via B4 Relay wrote:
> From: Pavee Zheng <pavee.zheng@gmail.com>
> 
> scripts/get_maintainer.pl enables the :encoding(UTF-8) PerlIO layer on
> STDOUT via "use open qw(:std :encoding(UTF-8));". When --json is used,
> JSON::PP->new->canonical->utf8 encodes Perl character strings into raw
> UTF-8 byte sequences, and print() then encodes those bytes as UTF-8 a
> second time.
> 
> As a result, non-ASCII names from MAINTAINERS and git history are
> corrupted into mojibake in --json output; for example, the U+00DF ("ß")
> in "Thomas Weißschuh" is encoded as U+00C3 U+009F (0xc3 0x83 0xc2 0x9f).
> 
> Drop ->utf8 from the JSON::PP encoder so encode() returns a Perl
> character string and STDOUT performs UTF-8 encoding once.
> 
> Fixes: 09d8b39563e8 ("get_maintainer: add --json output mode")
> Cc: stable@vger.kernel.org
> Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>

Tested-by: Thomas Weißschuh <linux@weissschuh.net>

No idea if it is the ideomatic perl way.

(..)

> ---
>  scripts/get_maintainer.pl | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/scripts/get_maintainer.pl b/scripts/get_maintainer.pl
> index 265245e568c6..7ac70698aa05 100755
> --- a/scripts/get_maintainer.pl
> +++ b/scripts/get_maintainer.pl
> @@ -685,7 +685,7 @@ if ($json) {
>      $result{web} = \@web if ($web);
>      $result{bug} = \@bug if ($bug);
>  
> -    my $json_encoder = JSON::PP->new->canonical->utf8;
> +    my $json_encoder = JSON::PP->new->canonical;
>      print($json_encoder->encode(\%result) . "\n");
>  } else {
>      output(@maintainers) if (@maintainers);
> 
> ---
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> change-id: 20261208-patch-get-maintainer-json-utf8-44b5c826b7de
> 
> Best regards,
> --  
> Pavee Zheng <pavee.zheng@gmail.com>
> 
> 

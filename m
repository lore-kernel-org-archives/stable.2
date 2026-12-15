Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329612;
	b=t3pUGgiUf1yJtlwRUEFV6KjHOpwV70HfjCpbxpncSmWrDcAlU47IOd30zXYnJlFMsGuo
	 UWss6dIWwDvTfRA5JsdTzidJLKN8qYrY2dlD6esBDCnHuRdGmEn4EG5Aqx/L54wiPVp/d
	 yaL6dVCHc81ZljBfnAg/GXT5QPAVwW+786o9FMaIjgyMe3opq4ZnSpXSXicKc794tITRt
	 e7jjfm/MnU1bONuc5V3YIeJjVwlYA2j2MVojfZ6KgbmjAqOjol98FFZrHmmfN5Ur0k2Mx
	 m7a4mlxutiEk31kVeF6HsWJMclimWemRS86qFqg9s4lBYIu6NR5q99OMlFi8Fj7dDvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329612;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QNig0959tyjcSzZyoPKMxDuIpEoIDVxoSurhwerhL98=;
	b=iu4a3MHqBozwO2jPsJ7uINezxO9ZDbnZNtyJaAC6i9M/zUpbcakKXcC0z7kqDkdNjkM0
	 qZwZO3W6x5IL0ZTDHpkEayC16QKNxwuqcnJb/yXfXyJQQewCFKGyE7Yncz0JR955EBU4Y
	 eaXR8i9rRtYNPq98KYymJibklEu6WX8zHe9TpFp9wjng7p9cYc4rDfvxa//0XTif+oREJ
	 5KvXY+Ym3s5SDNCFSigUDMulY59MDDjaqSodb71J7bmtyAexfxC+r2tuFFHxNdHt/r98p
	 3AS/VOUAFGKA8lr8d9hBkIlEZumNnkKuxlqDNBVTA57povPzy1jTwHfkYIwfACmCt4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IvxmWCAe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 45D80606A32E;
	Tue, 15 Dec 2026 10:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IvxmWCAe
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1C2D81F01565;
	Tue, 15 Dec 2026 10:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797329612;
	bh=QNig0959tyjcSzZyoPKMxDuIpEoIDVxoSurhwerhL98=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IvxmWCAeK2HJ9fWsbEkHcDGS622FtAqQW6WVRuJXPgiTlot3JIfQvHhAjI/xFJvDU
	 2jkf+6iZDDtXrVRP6BjHgvRM+5/PPCBecwkbMC110FyAJWr6jHZsxvlzhLLekWjwdu
	 AapgG4vMmvGSS1AeZukbC6R9ehqDqnOoSFGHLywyOZgxB0oU4rF3RqwHa8BxG+EOla
	 +vqDp7ZW3ERrwnvGu9lpV+M5sZFeEbw5mMbyhrKFconrw44y3agRgr/VLHM51v+r7a
	 OkHs3NFI5MUItpLkmPjCPjA3UsYH4giGMf8ZveDLI4LnTZRaCzf4QojnYvgbC5FdTL
	 SfhaUQ88iYnWQ==
Date: Tue, 15 Dec 2026 11:13:28 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Guo Zihao <guozh23@xiaopeng.com>
Cc: Linus Walleij <linusw@kernel.org>, 
	Andreas Larsson <andreas@gaisler.com>, linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] gpio: grgpio: compare the irqmap size with the
 number of entries used
Message-ID: <nqtzworendgjdri7hya4pgb2kn73fz6prhtdcgclwqrtx74gsy@swxuxm2ry2d6>
References: <20261214082312.3537528-1-guozh23@xiaopeng.com>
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
In-Reply-To: <20261214082312.3537528-1-guozh23@xiaopeng.com>

On Mon, Dec 14, 2026 at 04:23:11PM +0800, Guo Zihao wrote:
> grgpio_probe() reads the irqmap property and checks its length against the
> lines of the chip:
> 
> 	irqmap = (s32 *)of_get_property(np, "irqmap", &size);
> 	if (irqmap) {
> 		if (size < gc->ngpio) {
> 
> size is the length of the property in bytes, while ngpio counts entries,
> and each entry is 32 bit wide.  A property that holds at least one byte
> per line but fewer than four passes the check, and the loop that follows
> reads irqmap[i] for every line, past the end of the property.  The values
> read this way are used as interrupt indices.
> 
> Compare the property length against the size the entries occupy.
> 
> A userspace copy of the probe, given an eight-byte irqmap property for a
> chip with eight lines, is reported by AddressSanitizer:
> 
>   ERROR: AddressSanitizer: heap-buffer-overflow
>   READ of size 4
>   0 bytes to the right of 8-byte region
> 
> Fixes: 08ffb2229faf ("gpio: grgpio: Add irq support")
> Cc: stable@vger.kernel.org
> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
> Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
> ---
>  drivers/gpio/gpio-grgpio.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpio/gpio-grgpio.c b/drivers/gpio/gpio-grgpio.c
> index e4fa84e22726..82d9c70fd563 100644
> --- a/drivers/gpio/gpio-grgpio.c
> +++ b/drivers/gpio/gpio-grgpio.c
> @@ -387,10 +387,10 @@ static int grgpio_probe(struct platform_device *ofdev)
>  	 */
>  	irqmap = (s32 *)of_get_property(np, "irqmap", &size);
>  	if (irqmap) {
> -		if (size < gc->ngpio) {
> +		if (size < gc->ngpio * (int)sizeof(*irqmap)) {
>  			dev_err(dev,
>  				"irqmap shorter than ngpio (%d < %d)\n",
> -				size, gc->ngpio);
> +				size, gc->ngpio * (int)sizeof(*irqmap));

As you're touching it, may as well use return dev_err_probe() here.

Bart

>  			return -EINVAL;
>  		}
>  
> -- 
> 2.50.1
> 

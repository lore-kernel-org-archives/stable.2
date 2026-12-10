Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927143;
	b=KV9xNoUupTkXjGkE/3py8sC3nexr0brIyYo11YqLOxQGFo7yTCFaeyRPJOWzEheA3tEh
	 whhBV4aGQ3IAnvZQm7qnFeJM0a8FI1VEeUcyvMj7uNnF0EtejUNeQ+bKPfSFzRUZZLR+u
	 3iH33F+I9h668EumtweodErS0G5/hhry9W8UlpSz3LHpMHEOyc0Sy3kG78c4MWxcuOnPb
	 KsmPxT5APJc6ACSxFmpm+ZmqIN307z+71Kky3SsdmdW/BfU5effcNItx7aHK/ITeokddB
	 8pgo4A2c6hwu8L6PIzG/kVEnW41/69IJidDi84z2gStcdbUtK43p37sUCoctBGRHqeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927143;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Ie80mRMlO9p/R10g5g1Wp28ylLshQkFFBwfEgZQX6Jo=;
	b=dsmMFHPujvV+0Dab4XUiVLpnofBKMmCW4d050s967e/+/N9Q8pVceavSbxt+yo+RA9+R
	 ZL6JTnYXrowwYYppGe5xcnxROCeI7cQaNhvk8DurGM0wsSiHZ0J9esuu9Knzk2UJI7oj1
	 wdl5mAwwpxh5XaqPT8ut5NFyAHO3U02eLKlzhEqKpyC8Jg2YhLMWDqXXq1cYHV5MwnVec
	 vwFHN3WtETbwxj1iSOyiAWc2sOpaN2KWUmp3vgqdEtgg1CwTMvfsU1zARoJFKKwV1sYHU
	 1r2Hr4n/Kr90+qoAVCBLv8OYfskUrTbAkwHzAqkSektKEN9Y7fV5IQmSgrmGShIAM2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbzQFtQx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2CB0606A33F;
	Thu, 10 Dec 2026 18:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbzQFtQx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11EDE1F00A10;
	Thu, 10 Dec 2026 18:25:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927143;
	bh=Ie80mRMlO9p/R10g5g1Wp28ylLshQkFFBwfEgZQX6Jo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=lbzQFtQxuey7s/4MWf7iWIx7lIzjgMwcLweaSZW/L3Smiwy304SSnrpbLC3q8NLj0
	 1Eo9UwMhyysk0TluHGKWX8pmpGI9YWUfG3eQb3HurDPJBQhtr1a0sOHvHf66B+dBLE
	 TacQXrEeOw8QCRX1cRqF2eV8b/2kWwBIYTl7ZASQLTxQMPpCyuPp7gVelNZPUftbz0
	 OJza32v3VCSvrkoVpqNj00ptXFih2JxKuiUBn6SbVEo/olz9MxAt8mn4vwj0dQq8Q1
	 b4TmFrmrY5roQF2M/2+ckjWQFeMG7c0FN2+6KcwL1MSTc6ATHFamYIFgfFVpAlq3Ih
	 i4A2tK7Spx3FQ==
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 8/9] regulator: of: Guard against NULL device_node
 in of_regulator_bulk_get_all()
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Alexey Charkov <alchark@flipper.net>, Rajendra Nayak <rnayak@ti.com>, 
 Corentin Labbe <clabbe@baylibre.com>, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261210145513.2606807-9-lee@kernel.org>
References: <20261210145513.2606807-1-lee@kernel.org>
 <20261210145513.2606807-9-lee@kernel.org>
Date: Thu, 10 Dec 2026 18:25:25 +0000
Message-Id: <179692712518.176092.10770941563448119902.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1238; i=broonie@kernel.org;
 h=from:subject:message-id; bh=B05k62LqJtln44xthZ2v17mvSEbuOBzBQvNsD/b7JaM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKl3k1boSX+Jk3IfqvGzmBZrhi2E22B387WzH5X7/xnt
 tp6WWvljlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEykrZ7hrxyX/tFjkZcV5R90
 T0o53y5YUi28PZ73xdGmeyvWibpxWTMyLCtyVLFU/Gyl0TmfJ+aiivcs34sn2/7cv/+BjeM3Y8p
 BJgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> of_regulator_bulk_get_all() passes np straight into
> for_each_property_of_node(), which dereferences np->properties without
> checking for NULL.  Callers passing dev_of_node(dev) on non-DT devices
> therefore crash with a NULL pointer dereference.
> 
> Return 0 immediately when np is NULL, matching the !CONFIG_OF stub and
> the empty-supply case.
> 
> Fixes: 27b9ecc7a9ba ("regulator: Add of_regulator_bulk_get_all")
> Closes: https://sashiko.dev/#/bug/linux-626e95b1-6ae0-438b-95b4-b7a96b2fd27e
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/regulator/of_regulator.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/drivers/regulator/of_regulator.c b/drivers/regulator/of_regulator.c
> index 81d4f8b6458b..0a316ccefaa9 100644
> --- a/drivers/regulator/of_regulator.c
> +++ b/drivers/regulator/of_regulator.c
> @@ -947,6 +947,9 @@ int of_regulator_bulk_get_all(struct device *dev, struct device_node *np,
>  	char *names;
>  	int i, n = 0, ret;
>  
> +	if (!np)
> +		return 0;

We need to initialise np, on success the consumer owns it and should
free it but with this change it's just an uninitialised value.

-- 
Mark Brown <broonie@kernel.org>

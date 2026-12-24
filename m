Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119107;
	b=cSrEvn/lZcNhTg6u+PRIC3U0JR4os08YQ/2bhGiY6tQWo7ZumdZnU4DAMcyEDwUgDp/H
	 5Bcyt567X1eJcraX4ngnj3AEOOxAnC7z1ZZIsvQ3AA3eJ8I1nHxSiDtUKGdJvahheLNPN
	 fcvhIu3kL9DIqs/F1sKiqaSeHVI7cBo2X9YVRwlgSf64PlZvAnS/PWnD+GmFV4K8g/9HP
	 IFo7uLDspRHCacdDWgSofhqQm7Splh37tFcIDNYpq4LonPHG9BRcfRVjxx/O2uMaXczTE
	 W8Lu4W4pLdoat3yp998fCQNCkJfgduDYsW25AK60Wwlbm6EDYBaIUpEUcCVwYqhz/Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119107;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=C6sYbE/tcXcEENn+3JcGdXEWck3VYs9XbvyoXdL1mNc=;
	b=kCZKb8BoIgoKYWu5clHfb7mfluT7wpYzQVCwXvOYXrJDixExu4TCUPMkfAypBVaoPUeD
	 kOMK0gaVDFeBavNIlMazqXr2PU/gBZdbRP4tumi3fAMpZyRKPje1QDwEO6J7ZG3Xv3DfI
	 bDB1VIMdgjZ4sBHZHY45M4pJXpjBiLsE9vC0b9DxXyI4jJBSqrP80slb370vNI7uK0ao7
	 Tv2m9+T3s0yaQPutOdxvJfRjXiA1rBHQEQhNGKVa9wkqv/htc2OkgMbf78qAG/hhgQLVj
	 WjRzNBMzi2seUYTiVQ44Yeev8xaZ5yvmNFs7cDjAPLF7Tzy1YtGzZIliNlgIdyAN+YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoH0kJzx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35068606A31A;
	Thu, 24 Dec 2026 13:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoH0kJzx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C556E1F000DA;
	Thu, 24 Dec 2026 13:31:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798119107;
	bh=C6sYbE/tcXcEENn+3JcGdXEWck3VYs9XbvyoXdL1mNc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=CoH0kJzxJJLOnSp0bWO+sSqvXJFu1CKPTqjECAr0+rmF/3+g0+O3Ld3C5RKFRNWbz
	 7ZcFUvPVu0QNlDfYhMplvW5YTWIguh8BWa7aoKqUDZiDkDmonBjh/DCcHLGrkE5aE1
	 7kHnK8uiI0Xvp0CDuNRSaZZ1OHPHFGu6Rr0qKRJky82TG6pJ0lvZz6Ye6pSBebHxKm
	 mPO9eAKJxluHS7ijcLh0MLCt4S8SOhEFk+T6OFmNj1e3g5U+4uo2PMDYfi9e+zTEgI
	 kPx9a3ihGlcmXa6k4EQvmtdYB3k4yfzzSaOSbAhai2JBUvx0nqcTzZC5+JY3ErMzPf
	 cffV8c2xXD6CQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id D71EB3CD041C;
	Thu, 24 Dec 2026 13:31:43 +0000 (GMT)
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
Subject: Re: [PATCH v3 2/2] regulator: core: Defer supply cleanup on
 set_machine_constraints() error
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Douglas Anderson <dianders@chromium.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261213173303.3561761-3-lee@kernel.org>
References: <20261213173303.3561761-1-lee@kernel.org>
 <20261213173303.3561761-3-lee@kernel.org>
Date: Thu, 24 Dec 2026 13:31:42 +0000
Message-Id: <179811910252.962067.11319595173097326684.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=906; i=broonie@kernel.org;
 h=from:subject:message-id; bh=0LBMkSC0eUzl+88Ad83Ter0FwBVHID4T8zUIOapsqVU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ15fZv8Hth2szKcGS9RseqwufzpRbdar7jUS7xiH+X+
 PTZ7xwjO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCR7wkM/4zL7wRN5Lh76Nqy
 W1dSWH2qHs1ZP6VyzqT1O+r5KrtXvupmZGjJ5BJU8q1yVnjtpvOsqkfqirGLRsCsGRdmMX68kp/
 rzgoA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Leave rdev->supply intact on failure so the callers tear down event
> forwarding and release the supply under the proper locking, and remove
> the now-unused forward declaration of _regulator_put().

> @@ -1667,11 +1666,8 @@ static int set_machine_constraints(struct regulator_dev *rdev,
>  			ret = (is_locked
>  			       ? _regulator_enable(rdev->supply, NULL)
>  			       : regulator_enable(rdev->supply));
> -			if (ret < 0) {
> -				_regulator_put(rdev->supply);
> -				rdev->supply = NULL;
> +			if (ret < 0)
>  				return ret;
> -			}
>  			supply_enabled = true;

I think this needs more attention in the error handling paths, if a
consumer is probing in the window after something failed our local idea
of what constraints_pending was might not be accurate.  We probably need
to lock and recheck everything before we do any cleanup.

-- 
Mark Brown <broonie@kernel.org>

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798331628;
	b=tUbORCz5dsWChXfJNT4SzZhe0c6R7HUVKl/gjKGCjJawOxJu6/UztI34gXGOyXXZ+NR0
	 ga2F/qav+jJsjei5kkH5idxceeZ18ftdO8Y3CG+P/uBhynXNjQJKV5x2XWQizvtoXW0UU
	 j+iDwdBFAtrof/eZn8hzewglSdi0JEQI7NdXh5injjPgPZ2CMptL1oGE02D3WT5Xhc3mR
	 wMG4/2TeRfpdZ/G6hV703rpFspUminau0ZU3arHxDUNq3p1K+sKxxhqQKCYPr/0GZib9Q
	 65Yqnxsfmts8CuYxOjdzjeTTcggvMcjSkESvkDqlsufu9EtnrPa14OtTe+UwP9RZ7bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798331628;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=AP2D2OXd+1EOa3X5mhpxrgiLmY7LPwBnPlHeeyH9QLk=;
	b=ibIavQ1tk1PABkxF1XZVQIwXVWha/qiiWgu+H8OdzoQ2LBi+5pIFkeQkwbWR71P6WVaW
	 gC57BsFQZUulf/upSaagbobW1MUqKyA8JUQHY9nq2Gr2ovu/ecr8IyJhf+Yapus7zc21M
	 DdRS5wnKp0FyZulCH5dX68nAi6lLtbHt/u/MfQvjfl7mTJxlzVdF3Nc7IHB9avFYaDmax
	 xH8UvzxPHb+BmnLEZtvpFBt7EPh8o4XYs5yLz/Opqqu81w9CedmJuCmJzStg9xqz+p9Ek
	 6MIZmtQA/4PgXp5NWCEa3CqiZfmt6fYfi3FaDX1Vqb3FpGOQAMUzFPg72ayWGbLzIXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSe8AeI5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6848B606A31A;
	Sun, 27 Dec 2026 00:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSe8AeI5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC74B1F000D9;
	Sun, 27 Dec 2026 00:33:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798331628;
	bh=AP2D2OXd+1EOa3X5mhpxrgiLmY7LPwBnPlHeeyH9QLk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=RSe8AeI5cPK4n2fTujrmzTqTACvw9y5F1zS+HZUm5GCovSoY9bMjlPCWVKwtYl6Io
	 OOu+h3oXZqvh+vmS57gMZ6ewPH5QxzJduqv0VZhGqaqkVHRT9loknEhOe9nH6sHlOB
	 LXs+VNG5If0myjgwH4Q6qjE6NU6DpUdiucYyQYwrirOixk0IVn7SCbO2A2SnsSqSo5
	 sFO5uLdA1jWnJmrD3mBL7lWzj+JI2uIasEib/8pSSZpPAQTvogPuCDxBQmq0IC5XIF
	 6gV8nFndrm5k6S3AibhD0is2YbDe7PjdBsAfuS0tAOKYWYu6cEQG21D6xEXVPcHBdy
	 524SfJh1gabPg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id EF0C83F6C61A;
	Sun, 27 Dec 2026 00:33:45 +0000 (GMT)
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
Subject: Re: [PATCH] regulator: of: Use node parameter in
 of_get_regulator() fallback
From: Mark Brown <broonie@kernel.org>
To: Ruiqi Liu <Pnut@vip.qq.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Chen-Yu Tsai <wenst@chromium.org>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Heiko Stuebner <heiko@sntech.de>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 stable@vger.kernel.org
In-Reply-To: <20261225-b4-regulator-of-get-node-v1-1-60bbd92f572d@vip.qq.com>
References: <20261225-b4-regulator-of-get-node-v1-1-60bbd92f572d@vip.qq.com>
Date: Sun, 27 Dec 2026 00:33:44 +0000
Message-Id: <179833162495.962067.7538941819890139930.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1016; i=broonie@kernel.org;
 h=from:subject:message-id; bh=sEt8SalsGvZFVjrg5bSKbJxv6FczG5pYQPdF+U6XTZE=;
 b=kA0DAAoWL+9zsLPQOIkByyZiAGswXOmh+ewjImdg47pI1hWTnuanw4KJ/kebEJliy8I6Ar6BQ
 Yh1BAAWCgAdFiEEXmoL6X9066wOwaGGL+9zsLPQOIkFAmswXOkACgkQL+9zsLPQOIkRGgD/YTII
 hEjWXf/inTAVze1izzkjcx9jz9jGimcvT2cFvTIBAMwLWuvQ3nWhP66A+h8nUVf8Azg2gfJONSe
 b/PoEwGID
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Commit 5441b6975adc ("regulator: Add of_regulator_get_optional() for
> pure DT regulator lookup") added a separate device_node parameter to
> of_get_regulator() and updated the initial dev_dbg() and
> of_parse_phandle() calls to use @node instead of dev->of_node, but
> missed the fallback of_get_child_regulator() call and the failure
> dev_dbg() message.

...

> Use @node in both of_get_child_regulator() and the failure dev_dbg()
> message.

> @@ -625,11 +625,11 @@ static struct device_node *of_get_regulator(struct device *dev, struct device_no
>  	if (regnode)
>  		return regnode;
>  
> -	regnode = of_get_child_regulator(dev->of_node, prop_name);
> +	regnode = of_get_child_regulator(node, prop_name);

Sashiko reports I think accurately that there are some MediaTek boards
relying on this bug so we need some fixes there to go along with this:

   https://sashiko.dev/#/message/20261225-b4-regulator-of-get-node-v1-1-60bbd92f572d@vip.qq.com

-- 
Mark Brown <broonie@kernel.org>

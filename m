Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927135;
	b=ndEyEO+6s5SpDsTWCHBPOICHNoh4zctlEmDvBbO+RvFp+qhxkjcE1gz51QzabQ8JWX4E
	 4VeeYcDgHshp+VvOmxm/sAvVtiTSY2uOqnCFp9TPQjTDmatWh9/sFIbMoV+RnzBLErP8g
	 DyV0x9pyNUBg7eoMJc6WSNiRrK0VcE+s0CBhYb68HK7eW+s1fne1Q7sWqTE9Ey/qyhNaU
	 VZpIbxeBJRpx+b2k+1jTvvu1IrBgEQAg+l9wIidTeYl2EoZefhSWU40pJMfTnRrf4zJcb
	 NseDmLAY0HVv8FTvc09Lpx1bQaBYispGnGZD84aGq+wYEJ+t/duQKoSgLibu/stR31A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927135;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=c8EvyNrZFCUZyiCf+29SyG79b1NoCZ1Glsi0qu8lN5g=;
	b=hYeHx48NFmOOQE8DVEVcdCSagvBt5z8fn2DUStQOXabFf4+zUUsz16bvLFLPV3LYVcEz
	 NFThKrmq62YaJcQQbH+inSy4ghMQ1qVsYToD2D0LoBipdVNgDOnl8L1wT2s951iHs8cY8
	 AkaY+Ts+vPYb6KoNyB4RFI1MOuqKenwRzcg92ufMYE1v6UuKVj8vA+zfiXh6rw0Pzvead
	 8AxFlTqyefdnJGERoQU+K2uHEt+KMI3PgOIlLeiRCxzqIelYMAznp36i9r0QDbwNdTAqX
	 bbIMJ8rCFvYoSHhyKFWUJkQeBe6Farj+8l3q5YpQBoDNUywpwcfre1l2O5uEbSHbQ9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3tbk34x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE4A606A32E;
	Thu, 10 Dec 2026 18:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3tbk34x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2AFF1F00936;
	Thu, 10 Dec 2026 18:25:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927134;
	bh=c8EvyNrZFCUZyiCf+29SyG79b1NoCZ1Glsi0qu8lN5g=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=L3tbk34x/hl7Tmxac5mQg0B523+IZ5cKCNsge9XPnNws882JdScge7h9J1KJCUo6E
	 oXYS5SMjoeIv2iYk5b3wjbpqsZAjsFksV5ZSziFGX2r+Da7iLMQjoTQWNomgaiC+OU
	 1BsjxtP5BNmE35SfADR/NB1yDH9odM2L8dRe4rPUN2QbpReDsZiwnWD0bvfGsvRIpQ
	 iT6OgcfbvFTwL/7tylokyFTxdildQH3NyMQKG1tPeLT7tW33P8R57wfr1cxzXIZOvK
	 n66J13wyOYfYaNOMqscNQ0hU2tGbCsMAJ5dNt4aw8oVXri7e+HctBKWVkIbOBzCUOd
	 gkg/d6xRcFZog==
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
Subject: Re: [PATCH v2 1/9] regulator: core: Unregister event forwarding on
 regulator_register() error
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261210145513.2606807-2-lee@kernel.org>
References: <20261210145513.2606807-1-lee@kernel.org>
 <20261210145513.2606807-2-lee@kernel.org>
Date: Thu, 10 Dec 2026 18:25:25 +0000
Message-Id: <179692712517.176092.6558175497241542021.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=667; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Jy59OHuI6M9dst58vscgn8nvCekreA4r9BqbM/mBLfk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKl3k1j+sQQUsc5T7ltM5/274XW4u7Bs1/ZefyIv7fGO
 FPI579KRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACaySYeRYcp8rf/X3FgL/Xfs
 6m+cyrjvhMru0//Nv2jfW3O8zcGVfS4jwzT5iQvS2SaFnawMnmeaczREcwb3bkZmt8165/pEvVj
 /8QEA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> In regulator_register(), the wash error path releases rdev->supply and
> drops the device reference without calling
> unregister_regulator_event_forwarding().  If event forwarding was
> registered when the supply was resolved, a dangling notifier remains
> attached to the supply chain after rdev is freed.

>  	mutex_unlock(&regulator_list_mutex);
>  wash:
> -	regulator_put(rdev->supply);
> +	if (rdev->supply) {
> +		unregister_regulator_event_forwarding(rdev);

You need to drain anything that was already queued here, the events
reference rdev->desc->name which will go away when we finish
unregistering.

-- 
Mark Brown <broonie@kernel.org>

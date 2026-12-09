Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834218;
	b=trT18Q2hF02VY6zV9yOEcnpHeupaLMv3/lzJU/bqp/5YXItsD8nnaK0q97FMrVB2L18M
	 55OyZJmJzMie2XId/IXnN/8xAtR5TvzBeH97+SNm0lq+hIqHy7hK0NLb0i3RprY48PVHM
	 cwEEZOUxEty49y3AYLtY+KlygetwqGO82lf/mr8oFq0IPSuyyRRXVOA3cdE5tnl4HbPUF
	 IIVkkup8Bfkm8iXUQY3xDncWMGC23klhdfI0rQNjd3ay5o33RayQ0p6ty7PKzce4dp1Cs
	 4ddGud6LBgEbf32J/0BFLkJdIXvpsW5KvV+8/yvO7IV8Jv91RftMC8qb/YnNREQnyPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834218;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cDWiVP8KMtQlun5pEsbPwjHylQk+NmUqW9CSJAT2uVM=;
	b=lVKriDW5CyhgLJlpqJaOGdKa9efXKS+F2re2ySQRavIlP6pGGbXI8/cTqGWJ6egQEre+
	 qqlC4gC56dO9Jl+j0zO9zLvDuar6XXWXzlVdgJiMbbTPo5mEqIDquhgikc9zYyVWKG++T
	 +SSnGuFXxavFGHFYdFuRbAq4FlUga0y9CpZfezgqSsYwqjhd5wUYLxmMwl+XBcaG2kXhH
	 1y39lu5q1An6A/GzNEa+g9892bXct+hhmG+RQcg30e6EZAxl917TORTgJjAw47qOOiEqk
	 vZeMzq2ZQnnY7QJTl4N7J9l+GCF4ENeWvTjfzGd+ubyDaSmGC71eXuSjhnzis0GVSJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NsTPkvcS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E834B606A33C;
	Wed,  9 Dec 2026 16:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NsTPkvcS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0A711F00A10;
	Wed,  9 Dec 2026 16:36:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834217;
	bh=cDWiVP8KMtQlun5pEsbPwjHylQk+NmUqW9CSJAT2uVM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NsTPkvcS6qyWfV7+X/v2K5GQgQXAHs0lpxFnNx5VSNiFOqWxWIgMT5g4//YCX57mQ
	 uLSL0eY0pz1lbnsIVzfdr1fgWTavtwWMZbsiZzO8wpUrEcwrEb1VrCo7n5nF4vFguq
	 d7+ch37sP0GNUjCPotWyT6NGIroO5OKL3B011s7oU0KeX6G85gqGM4idWcwozmqJ/i
	 dqNTiLUhIbraxThBBo5cBbFCA07Gaw5/hgwoxtYai6CF9Mp6+F9ME9spCT4dqa/TfX
	 HJFnicUk8DEJ/Qc+Orbm+XeBc9hengpmvdpIUEi3yNFeOwR3ve9DFmmfDfFmknG9tg
	 1SUyCPvhwctLg==
Date: Wed, 9 Dec 2026 16:36:52 +0000
From: Lee Jones <lee@kernel.org>
To: Fabio Estevam <festevam@gmail.com>
Cc: jic23@kernel.org, andy@kernel.org, mfd@lists.linux.dev,
	imx@lists.linux.dev, Frank.Li@nxp.com, stable@vger.kernel.org,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH v6 1/2] mfd: mxs-lradc: Pass parent IRQs to child drivers
Message-ID: <20261209163652.GS12361@kernel.org>
References: <20261127180709.315826-1-festevam@gmail.com>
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
In-Reply-To: <20261127180709.315826-1-festevam@gmail.com>

On Fri, 27 Nov 2026, Fabio Estevam wrote:

> The MFD driver stores raw DT interrupt indices in IRQ resources but
> registers its child devices without an IRQ domain or IRQ base. The child
> drivers consequently receive the indices as if they were mapped Linux
> IRQ numbers. IRQ index 0 triggers the platform_get_irq_byname() warning:

Still doesn't apply.

Can you rebase it onto v7.4-rc2?  Either that or wait for v7.5-r1.

-- 
Lee Jones

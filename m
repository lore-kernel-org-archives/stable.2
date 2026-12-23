Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011788;
	b=ZbXRwYXn3BC4U6bcH92LmfZyc2MoEWJ4bLsC+cnMnVJaBESu044AY6m+rY6rPhtBb2+i
	 LyF0SqWVvAF/EO6SsuFB3lVr4k0SS52yd53b+W0qGDT4x9/iZiIMxSthU7N+gvwYbM17X
	 zp29CElrt/+3D+tdjO5ULzx9lWbCzlV06lkRJlbiDku7XHtJxR9tXj42HIXpovDl+CYCp
	 Dc+qoZAuK1oXVDpt9yCh2XD6lc28+OBBQwNAn/XA7MtyBtsFtLcxdInZt1+tBcge7mwyF
	 XOrjJm66/qz+gDs+ynXZyPkv0rtQX9HtdAl5W/5s2axnkjKEOcUBDfd2bE2E8OFIrGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011788;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EtDvk7PkS18MQf5cajSSuGFwGcGy0CTJ7cYEVoZdYtg=;
	b=H6TwZ96Wc0R6ws5+n62aJk/whxPqJBc7nQZnodp3e9gDOeHQjcI1t9zlL+fn3CeF7ETA
	 4B3r9sDNz0ec53pjoiDjeRY5YAobIOPRbuP5rvUKTsoqatFoqracKLljkPxoPDyqxuStQ
	 InA6qh8kQyIgE8sR7aJn4Oh/hUdzsJ+nad5DQbZia3ZdJ07YQT9aH5ZMHK4GTqhrfQM8M
	 rkyStL5W1Xprrmwr20vAG6Sr90l++XWC3acyXHe5lGWN04z2ZHrL0J1bJERH03uNQgIcq
	 hfQgYCpufxUNfB/TpasnIw1nS+L/WkBIqTYbPptwYIcG5UuYUWwGM4P5YYcFIelIMiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqEZkfJC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A4C606A31A;
	Wed, 23 Dec 2026 07:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqEZkfJC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CEB01F000D9;
	Wed, 23 Dec 2026 07:43:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798011788;
	bh=EtDvk7PkS18MQf5cajSSuGFwGcGy0CTJ7cYEVoZdYtg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bqEZkfJCbe0AFeqcTpHYhVBNLMAIsYp6J4A+AOMZUZLleyi/zLZI3+NcfIzH2ngeE
	 EriCBAbFBCJ90lds48JxWUp4uvav0Apkh3/zdJnr9ei8ZmStiecKtfg/cP/pPR53lg
	 M0UaLU/4AFwpFFzOLtCuI6bqCZanD2fgFhkkcscfS3cPQRX3l+yPw1hSIxm8+ffJGZ
	 MeOGzFPLII0cljv6zWBaygcTRpjLWaNP1F2d/crDjVgi7d7myPgz5mVQO1l2U0oQgp
	 sfTF/uoVxy1wqhKLTNOoHZIKTB42Mr0p45qZIAZ4RQGGUDMZQ2AQAovogynklLw5GF
	 ZricXXcA31R9g==
Date: Wed, 23 Dec 2026 08:43:03 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Ziheng Wei <zihengw03@163.com>
Cc: Khalil Blaiech <kblaiech@nvidia.com>, Asmaa Mnebhi <asmaa@nvidia.com>, 
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] i2c: mlxbf: return error code from mlxbf_i2c_reg_slave()
Message-ID: <ayt7dG1MxsMj6nJ9@zenone.zhora.eu>
References: <20261202110348.1641432-1-zihengw03@163.com>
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
In-Reply-To: <20261202110348.1641432-1-zihengw03@163.com>

Hi Ziheng,

On Wed, Dec 02, 2026 at 07:03:48PM +0800, Ziheng Wei wrote:
> In mlxbf_i2c_reg_slave(), if mlxbf_i2c_slave_enable() fails (for example,
> returning -EBUSY when all hardware slave address slots are in use), the
> driver logs an error message but still returns 0. As a result,
> i2c_slave_register() believes registration succeeded and leaves
> client->slave_cb installed for a slave that was never enabled in hardware.
> 
> Return ret from mlxbf_i2c_reg_slave(), matching mlxbf_i2c_unreg_slave().
> 
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
> 
> Fixes: bdc4af281b70 ("i2c: mlxbf: add multi slave functionality")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

pushed to i2c/i2c.

Thanks,
Andi

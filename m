Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733150;
	b=ZHfkFE8eYzrnWnshvg9DYxs2gcjCX8zOmnoopEd9G9C4xwAKlm4U+KasQr1FEF9eca6f
	 fTj62fX5+xUMvVu/bSjjiZNxFPZKh28MU3vPWt6FBSa2lFKSoSrVSv86guOuti9sKxkqk
	 dBv6V5FAUCxjrwCaXOVz4lUtb3zZPjP4zBC0EQjhY7JDxUrdDd8gURY8xGBwoW6M9T3XQ
	 XYsjqTczez0wP+7AJT2SO4wnh1B2yW5QmxqQlaMkBYAeotR3m/419uXjJYIxO/E5h13hT
	 klRwPcTaqlNtrYsXhAgIUzbu5Pprh+6ppWdPvRHYCWl17/HdKr5q4YdaoW2L9+yw6Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733150;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bPuxlz9Azu9JsKT0OJEIlaCsHHi4Rcot5DUgBS7CMTs=;
	b=1hJsG582oB9hpefZg9EuSnfWd4lEwhSPJrZIqyPI317Ylbj+PwooX79ja/upzvUpQd7O
	 S2qwXbJiN9a6vFp9aZ9h9TFBIpyMhfjq2WKZv4EzBUD+vqH0UO7DoRd6d3FMWiXVQGkQh
	 EyYQPH7hxPUqbk6MDDmGZxxMHFW9fC2uk5rpoE6mne59Nbe/pPrRg9inAxoDpv9BngrIB
	 O5FzdX1STJR2w+BoZjkvZ/1gwWV7nEGFxuUXLRgkk4/P1v6jzQMXxcD4vRVhmEsCxeZWT
	 Lay84qyq+LjGydk/IQRK0lNM90oWDYhkTzOglZ2IGl7wrkzWolSeKvN6fnVN8i1XI8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRFlrjjC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3739606A33B;
	Sun, 20 Dec 2026 02:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRFlrjjC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AACC81F000D9;
	Sun, 20 Dec 2026 02:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733149;
	bh=bPuxlz9Azu9JsKT0OJEIlaCsHHi4Rcot5DUgBS7CMTs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FRFlrjjCD+i3hgQm8AowlD7DCp8AtN7Gn09PppR9A3hLLLJAWXHVUFMRhG5hPXfRo
	 dSN11P2rBCJJCGtzmzg+5PGjxp/6A6KXk7v+tQfmuG/Chg2spwkvvrODrohol+hWYS
	 hwdaNngRMFahqfydXbF5VmS0AjNP4G79OAwTdilrGMwWuxYSrihg164u+ojfJFUNph
	 y5c9YHOcfWbbOuEG4fOmco0/YMifgdRnt7wfQ/813X/nxQACeu+jzNOvJJPbrLraM3
	 /3IhH8s9XUDsThtj31mESAueiO4IASMQFy7EnnrGweJ2WCZK0ApGeMXyRXyEbL6DiD
	 vCM9SH2OnluMw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	linux-wireless@vger.kernel.org,
	brcm80211-dev-list.pdl@broadcom.com,
	SHA-cyfmac-dev-list@infineon.com,
	aspriel@gmail.com,
	franky.lin@broadcom.com,
	hante.meuleman@broadcom.com,
	duoming@zju.edu.cn,
	rob_garcia@163.com,
	Ruidong Han <rdhan@smu.edu.sg>
Subject: Re: [PATCH 6.1.y] wifi: brcmfmac: shut down the coexistence timer on detach
Date: Sat, 19 Dec 2026 21:18:36 -0500
Message-ID: <2026-12-19-1-daily-reply-0023@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-brcmfmac-6-1-v1-1-f56ad0e483f0@smu.edu.sg>
References: <20261206-brcmfmac-6-1-v1-1-f56ad0e483f0@smu.edu.sg>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, Dec 06, 2026 at 11:18:13PM +0800, Ruidong Han wrote:
> Use timer_shutdown_sync() before cancel_work_sync(), matching the
> upstream teardown.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha

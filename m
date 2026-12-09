Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851282;
	b=awFkiyYWHVEUPgryV0KEiQOcwGXIg9hpx4MFqeMbUrrQd86VkPbcfdgIQmO+rJu/BpAq
	 3imBnUbjAxSHY8p8NSkAdFA5Gg6yUZ1nenJ9B3gwpuYZKaX1wvAEBQ3hVLm9RtfaR92zs
	 czHW53werPucuF1Gvgl2xfk5Uac6m1VbXEZyw4f5Zfgic+OIgQxn5FuCSjirgzgPOI+uG
	 3rQ40ngx3HIRHF6bxyF75zv1P5xF6EzHilWt73dthOYNJ+nB3BrRklPPeIZfw/ileSzD0
	 Oq7HA4AKYyxM54hfQWmZFjKoKhHkx70EM5J0WwXb2LbKwWTGOUfepISNkXvqVmU+JBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=N6J/eDi7pe5ooYKzboh0PH7IHBLhIusfnzzjLzn7LMs=;
	b=mxnmyGnA+2tG9ACJ2fcZDkFeyidkscsDu74zbzASbBAdu1nwEgzvvDP+DK/ho+PMSG8a
	 y12pZTNXNARKAJKxRKqyHtlFsfcXXuYO4r9C/9Gq86N4fu6Lh4PsWgXIUdzVKo9mqR9wi
	 u1aPOUsgDAzSxT3I8Oq1flO+E4+KYCHy5zL7reC02UpTnQEyZiR/msASyquEkFAC9WZvG
	 MaQHR8QIZIzvLqkGmI1fgNqYiejmlWMkto33WecoK6t+2guOi8y5uwZyGvZHGdrxA4GvH
	 ZjIzoh7GdYmhBU6+8i/2JYN3fqPenptQPvjMlBKJKYTLxZdunmpAeHdFJoUKtk5Q6BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUAUpHON;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 047B6606A31A
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 21:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUAUpHON
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97C781F00A11;
	Wed,  9 Dec 2026 21:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851281;
	bh=N6J/eDi7pe5ooYKzboh0PH7IHBLhIusfnzzjLzn7LMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HUAUpHONxWiWulyZr6HG5g/B5/haxyJ2Jw6+8CA2r2Zn7J9s8CUnHapYGXv90M3C/
	 +Y9AcjyPIsjyIeB1OM4Q6Us75lzCz6uTQkuv9JQlNgyEIw1UolRbxvf3xZwHU4b6HH
	 Vo/hYNTev9yrS9itzjFJO5B1c2k6lOYjl7vZpk/0v3IeptmEzL0z9mkcqA6KdRRzz8
	 NZehvfduFuK5WVMHnoHVBJoajDIUlaxpCEFoRHSO/zM3NPGEFcjd0/BZ8RfW4Jz+DM
	 vORqAvJXuXbbxgS1cqpwkbiRLZ+xCrtWkoJzsOFwq5zaBDaSBBmNW0DYVgKtUW74Y2
	 4eE47Rgmr73cg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	Rong Xu <xur@google.com>,
	Snehasish Kumar <snehasishk@google.com>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Han Wang <nesthanwang@google.com>,
	Yabin Cui <yabinc@google.com>,
	Nathan Chancellor <nathan@kernel.org>
Subject: Re: [PATCH 6.18.y] kbuild: AutoFDO: Disable Profi (-fno-sample-profile-use-profi)
Date: Wed,  9 Dec 2026 16:21:03 -0500
Message-ID: <2026-12-09-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208185755.4151162-1-dianders@chromium.org>
References: <20261208185755.4151162-1-dianders@chromium.org>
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

> [dianders: Drop the RUSTFLAGS_AUTOFDO_CLANG change; not in 6.18]

Queued for 6.18, thanks.

-- 
Thanks,
Sasha

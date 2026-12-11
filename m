Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015419;
	b=IVp6ajikIJyhGPUtCNGA70VJxBGIfOKJTSLDpe6S+RmHUyMj8MhA/x40UFFXQ5itplZo
	 +EAb6cNZHrZlp8yLuJ0OYSt5CcCsZOW5d9gk3anQkKxgmGWZi0GrZ71OfymRA24tixNVh
	 fCHgObDgEeyooM0m1O6k6l2lAYPmh8IMVu9Yq8Ryn28u4Z7YdgjGuvc1pEw6S4X4wMvFM
	 zS7cmVtcBiNHl/5bHgy17Luf1YFbtvPb//tGZLCLQZTwha6H7pV8n8+6/zzZElI4Sz2ND
	 QRoLe49qHvjo6KGCSGdB0YSps6Eytnx+4mhJGUq0a9cVrYEDpQ/qofjVSxpkPs4Vcbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015419;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+VnDswkREPklBXrtYEmb6Ek2Z4ucJ/ApdoqWvwdTJQw=;
	b=s4Mq450moGwlOWwPwRLdbk3phZ1RqQm+D4eOkw4phciJnOC9vaCTgkojznhaQUO28IC3
	 sYb12WkdPcEQMi8eTWxRlfgTJqVIpD3E6zjKZx+lTXAznhDQIZAZde3KpeEeaoV653oDK
	 mzUIlmelxHFtVEZ9yVNymTFWo0MZTUDNY1IKniDI9o2G4fav43If137zzvckdYTfgZWww
	 hRTX+gRm1XbItyEWX6kk9NZiYVlWxJHuZCmawikMTVX2K3ZbDC9qh0/obvvKMowaLoXkO
	 xH8LUWaUGo08lifMTGzNYHJswisx01hE8VAiR2YGCNY/Lkc/HIhQLBkI/HsTQkI39lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0vE95Ec;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8700B606A31A;
	Fri, 11 Dec 2026 18:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0vE95Ec
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3428C1F01563;
	Fri, 11 Dec 2026 18:56:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015419;
	bh=+VnDswkREPklBXrtYEmb6Ek2Z4ucJ/ApdoqWvwdTJQw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a0vE95EcnrNk6rVRDLLtT0fmusE++5GID3FKOKp6QNSRnb0CTyx+CPT+1ur4q9c8c
	 H3fIJAv3fIgGjHVsdf0rqxBEO8PgrcporhY6QUQP3lsX8NyhhMpPEPamrQGsfDcWEm
	 NKhIJVXOObwxn9XNUk5jJRLus5PDTGjwH5LofVkF5Tad4v2SML520F3k6Jla3Z5slD
	 BYR1BjsRAJCJVnDV/MsEKviw3Bpee/de/LKc7QCHop1uGkFXtRFjkY9RG4pIEQkVei
	 FWD8Mo/GeQ5SLAXF0gyHmJ2p2RZA0pefowNY6CYv4d1siNu9YsZ29OU3BjrByudOF6
	 W3w2cl2fvbicg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Allison Henderson <achender@kernel.org>,
	netdev@vger.kernel.org,
	rds-devel@oss.oracle.com,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.6.y] net: skbuff: do not leave stale header offsets after pskb_carve()
Date: Fri, 11 Dec 2026 13:56:29 -0500
Message-ID: <2026-12-11-1-daily-reply-0015@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211-skb-carve-66-v1-1-9e5ee44e84b6@certik.com>
References: <20261211-skb-carve-66-v1-1-9e5ee44e84b6@certik.com>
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

> [PATCH 6.6.y] net: skbuff: do not leave stale header offsets after pskb_carve()
>
> commit a5117e1eccac6ee3bd4aed7cacf8ebcb6b3eb309 upstream.

Queued for 6.6, thanks.

-- 
Thanks,
Sasha

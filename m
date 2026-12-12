Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105747;
	b=XHxgU+SuLO0e0rMo8/e2YkaHC2shTZpMRYOH4Mal2iqYa9/I3eyVnGCNR2fT7TP2+Toz
	 8CrRRNRyHPO0EbVQWXmqttcZM8FGf9BWxIOHUAuvCnZv2IsQM6EwEc1B0cHdCWBxBttpB
	 WN4MqLFRyRPXTq1fm4Owg9JAkaZ58p5xwezTe2cp84QKI0Icny/Kz+Xm3L85fwnLE/cSg
	 yz6yy57WXyrf06cL+vyicRNCLzI1vUCfCCnaWqFK7B5Wx18GbaKphAtqXqI9anEKXmRfJ
	 9cRSHDc1L5vcWSMnf/HBbsLbl+75/wMhfWcvhvLwUqHTTC66OBCIiJ9NyRvdeHfCLrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105747;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sRp+8XGnD2s1JQ9CbcCITm9GFGakNZIOBzOC1+Pz6hY=;
	b=SZWxexxwg+ktHRiR/K7BZ5onmQSjda9MRkpG4i6rAwvnkA/lq1o89AL9I9mJLTXrbiFH
	 H/CIa+lZZf4gYV/IOYp7zkoNT331utpsXNCqZN6zDLXSHMt9GSeI0st4d8Po3v1HfeK8Z
	 ELvxAPl+l4ZH8SkIYKk2rPoBx6/HSPixnViPzX348gBSBfT6dUjsUMsKiMaa90AQNZrh6
	 8cWFBnfUMsnPta4VQEha92nWjMw7aR+DPfB4YahDGhOGx6TzmdovB1awFa4rSrfAdmTC1
	 YpZ6BTMAgJ5w64ID0kgR1O6npcaVUJ5PJCjR2f2mt5WxYBF0z23Tyree3QQsZnaBNEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSX3bkH9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C5D7606A32C;
	Sat, 12 Dec 2026 20:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSX3bkH9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D7141F01562;
	Sat, 12 Dec 2026 20:02:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105747;
	bh=sRp+8XGnD2s1JQ9CbcCITm9GFGakNZIOBzOC1+Pz6hY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bSX3bkH9vn/IN8IgGcKQ1MppuzhXjNH4kNuVAbImNQktsoR7UP/CAhQbomEvrE1WJ
	 5/f4a7SQyxrM3ISCICn4uXITMDFvPRGqRKm7z5HQskQRpJVc46EhDJc7ll+ypiAbqK
	 AAkNCmOEvD/aVeuR/AYUyIp4zE9cdRTI/kTZvlqDeppXJO1LPk7xNouDrUxy67lYFK
	 sYWgyP1r3Gg6S4M1PIXk1HEHhYTqS1JqeW1IALMd3zIWvv8cbSTqpFC5/Xomv9Daaa
	 hxEdFgvWyCBOHzQs+BE2nyJOYuZA4r2pNsdOgHBz5wcIt0qhTAt2Mu3gcuaBfe+QnC
	 Ql0gZVshs86tQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	netdev@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.12.y] af_unix: Unify scc_index when finalising SCC in __unix_walk_scc().
Date: Sat, 12 Dec 2026 15:01:59 -0500
Message-ID: <2026-12-12-1-daily-reply-0015@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212-afunix-scc-612-v1-1-cca91c1386d9@certik.com>
References: <20261212-afunix-scc-612-v1-1-cca91c1386d9@certik.com>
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

> [PATCH 6.12.y] af_unix: Unify scc_index when finalising SCC in __unix_walk_scc().
>
> commit 4a4263dfeabad72f95e8ab6e15146861fa4144dd upstream.

Queued for 6.12, thanks.

-- 
Thanks,
Sasha

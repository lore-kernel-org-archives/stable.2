Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663524;
	b=ousNBiybPXB/UgkLTQHR+8rYWTGfIEereSElTmfJzyAGpH9cG7NZgej1jPW8BNzjK1XX
	 ObifU4FIEgMIE3JqK1ntowlZCYHFxbBs/UIE7xFj1kqk7VVFn28yaE/5ggmc+z4cpZd+w
	 DcsbO+PKlYpF+G5Ce3J2NDtEIIZ3KH1dS+mvBNHEWv09yvEKS+N9/3lJR9TXM0TETup3m
	 mPC07rqtK/579v82507H676T6EGIdZMm9jAqbdpiHHBsIoloXxBJWT94wsLS5yF3xAyFR
	 pwLIrxgNWFcuNUr66HfVjn+eCWtPdVGqXIFTSHrqw5sPDJzJUJYxzXxhpZozaTNHYZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663524;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kFmmGmRFEdMdMnzNjBAobKXMPsEmb5/XM3/AbtCi644=;
	b=wgyjlYIRlzVyfG5sKLDuQ2hil7UW9yd30RkUOOfeWNLUJ4518cRyhli2SHYjPpEbjvWV
	 p5GwPmp7SUD36zYsTaffs+vibHCha5rMohFTvZ9/N08oHM0R+nXSZwg7ssCGeS7uVm2wO
	 aDUTct3u+Zwnd9lvSxLOu6gywNlnLSAazidFdzS2PhCkI8LfN/tmqKntjM0vA9GHgP4JM
	 aMBbhNPGP5/OMW0wLcD1MPXBGhzGxbxyve52qUamltZ1R3l/6HTZHM5DhHrteqg0lHPLF
	 ujY2yA2lP1QRCoHSMWTto7gNa3tUgPK0/skXVTBUa8dRwthYoeoOeXIsNxCvoXNOd0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Mg2/GXS+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CCB606A68C
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 20:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mg2/GXS+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 970271F000DB;
	Wed, 30 Dec 2026 20:45:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663524;
	bh=kFmmGmRFEdMdMnzNjBAobKXMPsEmb5/XM3/AbtCi644=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mg2/GXS+ONN2kMcjwIatYuOvpoTbKgbAJUjY6Rb1MrWEL9qfUx8+I9ondBUtcAyuW
	 0ENLR32kRZn/NHyI3OFix05Z3cw2BU51zAvJW2tIHP7pIVYBaI8qu1MJDJ+awAdAYE
	 OLtHqowuSrSW+zeB28yRf627B+lVwdkB9ks9yk8jcJhmtKMbgpt1KCC24vy76ym0nL
	 qIjrpEaEd75tpzolcvOw6NOPdH8Ok8IA4OYRdFKHZmlqklAafcXLoWqXcxoq68oct4
	 l9oQL38Z+eMI4hUQrrz8Y6brOK32sjh/zQq7tbLtIZYfUM9GLj1tI1DMehPvjeT3oV
	 U/qiNeeFu6cJQ==
From: Sasha Levin <sashal@kernel.org>
To: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	stable@vger.kernel.org,
	gregkh@linuxfoundation.org
Cc: Sasha Levin <sashal@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH 6.6.y] tcp: Use icsk_bind_hash->l3mdev in __inet_bhash2_update_saddr() and __inet_inherit_port().
Date: Wed, 30 Dec 2026 15:44:51 -0500
Message-ID: <2026-12-30-1-daily-reply-0019@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229120302.805316-2-matttbe@kernel.org>
References: <20261229120302.805316-2-matttbe@kernel.org>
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

On Tue, Dec 29, 2026 at 01:03:03PM +0100, Matthieu Baerts wrote:
> commit c104c8e6afc39691823f37d5f4ab3fd6fa5a7b9b upstream.

Queued for 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha

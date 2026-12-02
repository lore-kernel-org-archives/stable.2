Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219338;
	b=hhiMJOD4C3FFwBj8E/fb6FqxdnH7vsx+d3go2qYvgvy3+5w5oZajGQXUpoZjVINwL+lO
	 dx/3fQCSmTv+rwbn5ddtTMCOikl4dscmIyKBO34KUl1LRLZ9X3Ow0HVvJ6SZVX2QxmfIu
	 Qer7SQ5fizHapU/QioO+b3oBYbyX8u1Nnhm5unFIKlXftie0ZaHgpCZKYm5ftvS1N65XE
	 gY2gvUNwy7Elfp7/So22qPqchZFSNUbuXqpL08B7HEnawXffvnH7Ic9aZ2hUBkzA9JucP
	 3gDBK+YKY6RLVcym9nmQT5GK3mu7/pvRv9fsLV3WMVPGgutuEEo544HWiCiq87UP+5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219338;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aJvM9e280o1ukCkMF630zYUAl0pH3gG7asuRn8kYwzk=;
	b=Qx7FcRkvsLQSUZPV/g9uSpYeskTb1SaXhe8JVFbORswn5UaggqwlKhVvJrHN2LBGSN6m
	 ie9P/sWsYvig+DepoTaN6U/juwjetUgna41XRIwsBMvgJxmmaDEGnKOOqkxFZdqltXzqf
	 Z3vppA6Wk1cEfoKkBBbAqFpFLXKkIotj8zvQv00VxF3f+rCVKpjFtM+8+JgwGhSBEzZo7
	 Iz4I/J3jDbwOlSZuXIBsEqj5mvwQBpY0eLgr1/JrqLkxSg1kv7vvXBVQjevm7EdbbgH7i
	 x4rII3dli7LJFoobazjEiXgUHs6c0TJULo+JrszVs41akV+8XOHKH+x+PlF+CdxdFTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Cfpn/TEx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C98606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 13:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cfpn/TEx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C4DF1F000C1;
	Wed,  2 Dec 2026 13:48:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219337;
	bh=aJvM9e280o1ukCkMF630zYUAl0pH3gG7asuRn8kYwzk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cfpn/TExE06lxcSx/iosJuMe57yU0EWi8y7ShUVscBZceikVU+n4bB6Cm9BYLoSPX
	 gdE/HSJI+PzoUfeGdOe/Xgv3LfoknwdMnfvadcOe1MWO3hmA+o0sWI/Vm2n5vq2QNz
	 Lbn6p5kkFZ3moHg5Eefx08PzF+oQNPlMrE/mFb4KKzleMva421KjSaJJ4lRkr3yL2P
	 TtIRrB8nVN6dsxSJ6m+lYoYIaBmKbey9Ixg/Tv5LofXk3he5BGLVoqjc+ZVQhyrOhe
	 DNXDE7mFkuTUd2dqHVTtLkK1HYjmohEck0EWuHl6u/AqUKE/NAuj/tAck3SNu5TUbL
	 S4042Aoz+xhPw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	dhowells@redhat.com,
	jiayuan.chen@linux.dev,
	imv4bel@gmail.com,
	torvalds@linux-foundation.org,
	linux-afs@lists.infradead.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y] rxrpc: Also unshare DATA/RESPONSE packets when paged frags are present
Date: Wed,  2 Dec 2026 08:48:19 -0500
Message-ID: <2026-12-01-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129-rxrpc-frag-61-v1-1-49b8e1820511@certik.com>
References: <20261129-rxrpc-frag-61-v1-1-49b8e1820511@certik.com>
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

> [ adapted to 6.1.y: copy DATA at input; RESPONSE already private ]

Queued for 6.1, thanks.

-- 
Thanks,
Sasha

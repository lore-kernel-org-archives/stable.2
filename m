Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978834;
	b=cB1etqcRODY6VxUzar8B/Ru1KZSzrQRRY/3KzvdRtOH4sQ7IYpBctVlaAo3/la+2qHb+
	 QsOA3uk5z4cxaRrF0Hs6PGoyDoAu4s6aLIlJKssrxP1oDrz/6q6SH2lQnPrpVVF5AqyHy
	 Fljzm5x6CXzK0QFqv9dnZNMFJhKsilDiABvsxuLWhyZnLhuIloBoYIulvWKBeuaRIcAMg
	 4VQUJBHDcESVi4RYxkKAXr2aj+Ds+32l6Y0IlG7+oOJJSJH2AKXPGhI46e478/jc0jZ4B
	 1QXWUQeAEwGDlrsdqvklhHjjdk1/Iy3JqF+iXPeNAyDoT4A+br5p0JSlsHQJxu0Otdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978834;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HtB+tFiNtE7q7YcO+qMtsr/rWWR8lpMumxcAJbVxkuA=;
	b=dVp0Kc2p8rrs0KTAsV+OG4xLnVVNd0VzD5fy4hvToDi8SGPeK9gGaBol/fmirCJ18L1U
	 HBkrOMtB/KN1tZ/EoaL4UyvwsBbEdZimI3wAuGNPoMSWbnr8WJhIJJY5sVxcqBInXApjb
	 Z6O19ha3ruB7Nk/0Qg9Beny4EKVLHgnMiLdUa7NHYyl7JZy7e2n6lAbI0BjQpLKGH55z7
	 onQYvHkT8MD/VXl1a6KPmRA5kmNqijv+IqCbLic1UwHxbOtI9+xMbchrZOzSQDaP6f54s
	 gtTAxMMsmG5aJVtpy65zqrGtMunmVZD7dp8VAj9GZ35Mvmxbnec+IIvpBqCrA+mWv7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Elt2kXGc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C868606A32F
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 19:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Elt2kXGc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B118C1F00899;
	Sun, 29 Nov 2026 19:00:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978833;
	bh=HtB+tFiNtE7q7YcO+qMtsr/rWWR8lpMumxcAJbVxkuA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Elt2kXGcqCGBm3ZXuHZu/TzadnSEoRczClgQ6YQ8mSfICd/RlLyZHuiGhto4Igcfx
	 fO0cobmgHbiep3jdOh0UqjdzoybrHA5kHcort4NGMG0/R+pyF6dohVHiMrsZyquxfk
	 XyZa9Ref2hmYwV1DBbvrE3PBcVB70b/rPefXcfrmJSOgEwp7X1Ku26bg94TSJmvz3F
	 S4Y/v+7hD8BvMemlYUm/+WXQn11Eorvzf01nXBzksfGR0u5l2uI0pQd4I9VPc3NIrR
	 WfM4VQ8elIYpSiwAhorevSBXQs8+kLKkCXxyizyJuA+9zbE1vExXQtrngDKcaOp1pj
	 O5NwY8/ng3cjw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@fb.com>,
	linux-nvme@lists.infradead.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y] nvme-tcp: sanitize request list handling
Date: Sun, 29 Nov 2026 13:59:50 -0500
Message-ID: <2026-11-28-1-daily-reply-0023@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128-nvme-r2t-61-v1-1-2c1875964e5c@certik.com>
References: <20261128-nvme-r2t-61-v1-1-2c1875964e5c@certik.com>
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

> [ adapted to 6.1.y: open-code absent llist node helpers ]

Could you send the 6.6-style backport instead: d6b3358a2813 ("llist: add
interface to check if a node is on a list.") as a prerequisite, then
0bf04c874fcb ("nvme-tcp: sanitize request list handling") unmodified,
so that 6.1 matches 6.6? This one open-codes init_llist_node() and
llist_on_list().

-- 
Thanks,
Sasha

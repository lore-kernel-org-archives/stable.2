Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015405;
	b=iX9uiU3dmXYMUSfffbdPZsWgmxFXo5ZLtPBwX5AVVjMw8P5/ymnpejMcCcv/rPsSFH2W
	 QYoRUvGM+6HIkPm8WMcO6YJhvQPY+jrGcZNk3Eb7nmxstO3Ks58l3o3GJ8VlGtAMzLsZB
	 SoWrB38Fza7vMUsnXN5n6GHpL/MJBIPQUq7QzL8hICd/dmjx5/C3Zd5SRcl+TAHZs7hum
	 tc5UyIN2k+fCGUdDc1Yb1ZTuVE1QtztFnnQ/4WqfPFSFjXy+81nQJFlF/Eb/Epi1jqz1T
	 NfC52VdxP7QTRehEwQkWtChNUQnh7JhyqJwSJbtPR5eSFozVlc6iUo5HcN8opBlSZLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015405;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=W6b3rjbo90IydgOBz+zybHZGgD58hOeFDK53P32/JgU=;
	b=cH5WKFsnze9b7Z7SuMEBImzvxTmvrTCa4vULSEfRmafRG7jv/SWSkYXYLTdNQUsLvBy2
	 CefIXsEZtUVxVn5nCRF/ma2tsTbgJ+g+Fc50DTnE+CimGxWjqj4NQ8IYgFFq1Du7Yk1uX
	 uBQZIQMfGrJbbqR/xuIMXBL8dwHXOXvM437T5nhmizcQl7XK/Sp8+d7xcUG+c3u0vXkmf
	 glXquC/eapzhDuwY4cW+tikJbDCEm6aKno1bq0JOML5d0sxNRbsrD4nERRQrU8sGE1WIi
	 4cXfVoHXsk80N70ZnR/2nc+H3GU4HdCG/1PGxyX8090ezWNQ0t6Bwau/FhrQVbu5dOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oj2QrIek;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C6ED606A325;
	Fri, 11 Dec 2026 18:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oj2QrIek
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFC101F01564;
	Fri, 11 Dec 2026 18:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015405;
	bh=W6b3rjbo90IydgOBz+zybHZGgD58hOeFDK53P32/JgU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oj2QrIek265E5T+wmCRG8+kt8TFq4HF0yIv6B1jaMdLYUSOSjkN3G9fAhl5/mDSIt
	 FkzN2ncjZQWT36wx9NHCQmK/xg98X9RxkrmVr982gFSyZV9pUXpFp+kfis7pXla7fJ
	 5pLpprhU7BS7G9J2npRbuFiPuLJ1NqhzHVFZ+lC7l9UFRQZAXekNK6SZiTWrdyhBbg
	 ToIdyz8e4F+bUwJozCErEjBKiiWpaAijdQJZOkuCzB3WjYINpRfAIG4BjWf9PCrWUf
	 HRWXaS66+L5hhnMuGW6Fu4Gqhsvej72My32A4/MPY4zkI63b23Qr+lE0ZMND9muNol
	 3JlYOh74ZXxHQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Dong Chenchen <dongchenchen2@huawei.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Harald Welte <laforge@gnumonks.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	osmocom-net-gprs@lists.osmocom.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dust Li <dust.li@linux.alibaba.com>
Subject: Re: [PATCH 6.6.y] net: iptunnel: fix stale transport header during tunnel decapsulation
Date: Fri, 11 Dec 2026 13:56:18 -0500
Message-ID: <2026-12-11-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211033807.4171224-1-dust.li@linux.alibaba.com>
References: <20261211033807.4171224-1-dust.li@linux.alibaba.com>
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

> [PATCH 6.6.y] net: iptunnel: fix stale transport header during tunnel decapsulation
>
> commit 28a57fb2c5df4deb42a06e52fd36c14b37aa0034 upstream.

Queued for 6.6, thanks.

-- 
Thanks,
Sasha

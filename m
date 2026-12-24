Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117693;
	b=udGtTUQCrPFhaVgiOcjs79kCcnMR3UE+r9SUswV6G6OKzbWtKh2e+esBd9rtojW6Jpds
	 bbXJbzIu2uWKQMHLuxbvO0R1eHmvABdRzkOtD43pRozicCBdgqf92tKDzF0Hp4UYZ6z61
	 w3p2hu4rjuT40yp0BH20EWqO+IMFnaGsF9f4nZXaYYaXNZsjMfOqpNEscu9P1WHpTb8iM
	 W6/6PJvOHia6Ui9TgIExwU/jKhae3EycSgDK86YvrvtJN/9MVUwvQm80eu3JnytOEkSSg
	 1evTItyZ83s6tBwitNJNDmLrDTGysrLcpt+Ukbn8NIPaEXdgj8Sj9KJrJQcJWPlA4+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117693;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=T8r8KFjV/Z+PEt2oFyZi5xkOlcYQLr4uv8JfoGYiSoQ=;
	b=plcMAoW3z5aYH8lpbP/2t4G9ZyTUVEpgj2PbXUhNia5Z1/7Dt/hmYSpHkI8g9O1wXWtv
	 498hBEg+GZFdAjpKAAGFRoVtyogjNYWPLSkPNnloVYI9I2VAjWHPSlucykKrjVydDIsay
	 MdOf3VaoUd71LYX75zASjupsCQmDm/7atrk/NU+WPW0pRyDhKferG5ZL+0J673LQWMoLa
	 l+Cd9bIxditKxUXweEQqOagNet9QjVMXq9sXAxcQZT6tT+iLe7lOSK0+VhOXFbH1OSAy1
	 dk35SEUH/bz75dOi+sO9XhgQKJzV2Y9LLO8S/WDa20YYVYzBkl6XESRpsAJQK/pVEWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cDx/q4cK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC4B606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cDx/q4cK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3313F1F000DA;
	Thu, 24 Dec 2026 13:08:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798117692;
	bh=T8r8KFjV/Z+PEt2oFyZi5xkOlcYQLr4uv8JfoGYiSoQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cDx/q4cKCYRElIlsnXt3P23X71LSZbBos5kszhd22zZIO5z3XI7WY1IW3I/niC/+D
	 uAOr9GI89lycYiGPLbJlVY05Nj3H5AIhn0The/dy+6UwHfdm1mTDrkPFxuOxE4gmxN
	 FpfcASDU5tdBVXmzhbTzAzLT6HsY28whDOaelTfgZ0ThNx7qSs3HYLGpif10qvU3QS
	 UphXDP8ZI1Cr03Muiy5Fkwzry4XpZ7fPyaoszobuTGbWkk8s0OAOq0Vo+Hh+rv+x4t
	 HOhOHmf/rxupFZ0ininV0Xab+Wn/dqYMvXtRx9D7U1WFrjxXd1V9h88n7xdn5pJiR2
	 dqb0X+Y7GohIQ==
From: Sasha Levin <sashal@kernel.org>
To: MatiuX <matiux@gmail.com>
Cc: stable@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: Re: [PATCH 6.12.y] wifi: mt76: mt7921: add MBSSID support
Date: Thu, 24 Dec 2026 08:08:11 -0500
Message-ID: <20261224130811.3967151-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAM3NU6rz8Vrj+1wb-WovnkeX+oYrb-eqHAEeb3Gwfg+XZdbCeA@mail.gmail.com>
References: <20261221193400.10913-1-matiux@gmail.com> <2026-12-22-1-daily-reply-0009@kernel.org> <CAM3NU6rz8Vrj+1wb-WovnkeX+oYrb-eqHAEeb3Gwfg+XZdbCeA@mail.gmail.com>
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

On Tue, Dec 22, 2026 at 07:32:18PM +0100, MatiuX wrote:
> Would this qualify as fixing an existing connectivity issue rather
> than simply adding a new feature?

Yes, fair point. Queued for 6.12, thanks.

-- 
Thanks,
Sasha

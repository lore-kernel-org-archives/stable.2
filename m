Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182776;
	b=LnedzazjvBIseBlO5JUQk4XfWuX2sbwhUjeH+XXVjaq7fsdOaIj2QaQK15r15zT4CWbY
	 B/DtexXNM08CYifF7PW568+/LoKxXlQrbhivng7thLnfZ8u/75B/A2EjIipk3CCek27tf
	 Ldoh2GfsHVLJE5JHB+b8e3Ko/9ZOsWhN+OPTqBA+srgiScIxo653FcKjty5nTVCcaizp0
	 pD5xBjutB8bKN+gEos8llMea/3zISTy45xY1bNKtkjS/DYYI3tFvryKeae1DFKCNg5LwD
	 /sjWVJpLaZs+gVbT4IiSkPgojCQDGQtvoIz6c+UjbDKfG8/v67c56S7mnQ/mqzK9s2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182776;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=21EvQ2FStKiudP5Yg1/hGrZgsbYm3NtO4dyLEQb+0QE=;
	b=qU1Ae6Fz0HA0iIK79ai4txnD/MIuDQuJRrLNw56dPp6ZKM4ID5aD4NvK7pIWffM8BkKt
	 R2CfoYAuhGIrIMyBEiV6lkrwTqco+nS8EqIWj/PcjBwFcMR1egAOB+3mIToVj03Y2OfJI
	 AoZkafmbyfilbwNIl2nJykckT58yw3W+GuUyqZKoz9wYWST5exNYzGzYo/27Ic3916gA9
	 VLQ/fsZEM7Ow29nsJ41SmpjStZFGB2j+3uSwFvu6Hw/+nk41mVcZyjm5473gZb5Xa8rYy
	 nGtRuC32N+Zr5XGSjxxC4R1TE5ysYCpgXZtG9QiLStumj1Zy6yIVOl37zQmKF5G8N9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPCjD7bl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD37C606A680;
	Sun, 13 Dec 2026 17:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPCjD7bl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8B1B1F01563;
	Sun, 13 Dec 2026 17:26:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182776;
	bh=21EvQ2FStKiudP5Yg1/hGrZgsbYm3NtO4dyLEQb+0QE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cPCjD7blc8ls+gUEjV2lkedEZ7fx5PwaECmsvWiBpmTBYWfW+KpZJRP8FhDP5Kwmx
	 +3UY2x6lSQZXAkL2iV0rsebID6pXURbM40xt6cj8CCR8QOPKKzoBGw6KR3GbW6QCwK
	 ZqlaKCOehH3vPNwhimBkuWDVWT6+Vf9JVx3kPdVai+j23IBmK1ghMhDFvT8bs1zXcz
	 JXCEUoiJRfqbjh0RuJZN/GU5mL6SPZbLn0CrVTazZYpTJcNsVxTruItQQvtn2HBR77
	 Rn3xlA4R17vT6/p1ep0MPl+17PIsUiFd4z4KEblM5HcVgBvWPY/v4w0/N3qtELuofu
	 xCFcZkQs97T+A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	johannes@sipsolutions.net,
	linux-wireless@vger.kernel.org,
	Yuchao Zhang <ndaugoing@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: Re: [PATCH 6.6.y] wifi: mac80211: drop oversized fragments to avoid extra_len overflow
Date: Sun, 13 Dec 2026 12:25:53 -0500
Message-ID: <2026-12-13-1-daily-reply-0011@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212181831.59352-1-ihopenre@gmail.com>
References: <20261212181831.59352-1-ihopenre@gmail.com>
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

> commit 5e4f3509793b4db2c0835340224743db680e861f upstream.

Queued for 6.6, thanks.

-- 
Thanks,
Sasha

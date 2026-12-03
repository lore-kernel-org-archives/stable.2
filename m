Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305682;
	b=zW4WIA3UPrtN80VwjAZL43ULe/D95S+2RuTUHzNEpy9ZKST5qm/4WkUlxdsUKlDMGXbG
	 at2oZMI30beRlNjfTXKsooAoC1h9JdeLogQojj0FU6V2RkfE69SF6g2EkdZHyB3HwVgdv
	 ugTMCC/ez/RZPxauQOmC/BPil7ob4HqMdTKwSfTwK4AX/BsWaATBn3d07nrLWtIw9iDBW
	 kmycucRzYzH251JR9Dbwzw+6zEDJ+afCkBHttBf4quK1hNr3vFtaO9XgzFGhIpiCDw8fU
	 Ab/DhIYz1cokx8Tz2GDvDIC5EYl8fjPE+dajmCccS8znXugf/71/P8FdbDUbVawm1Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305682;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0uWBD4bbyn7EV5zeSShduSVqoFeBg25uElO7TNKuUWM=;
	b=tPejgsfTFYOrhZdQ8AzEvUsCFOuG/QhGJkXmuyD1pRuTJCcKfm+kWey6Ti82Gs5xPZAp
	 vy42a8e2ilDC0YHAetOdKxT4h3jUsp7b5tVu9jLbQ91PIXNG11BAeAY6svI1wQKrnUGgb
	 SYI63KzW4inL8OE7SVdhByDc5wwKdbNrNkd7i9TeRm2j/M5e0xxLeO2NdYiJVWl29UfrA
	 WmVCa7RBeCbuy6GRvQsANyafzgPs+S3E6od+T+bsg7eSnJDKs5nIl+XhYAub4B8ySjtCv
	 t6qDuSAIN/b33DYbaIvI6REvnuhe8fo0FkMREuPOsJuO/cFLY5v7ZgLtRrEPRufrNeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ur2+eWX9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA817606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:48:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ur2+eWX9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C6371F000C1;
	Thu,  3 Dec 2026 13:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305682;
	bh=0uWBD4bbyn7EV5zeSShduSVqoFeBg25uElO7TNKuUWM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ur2+eWX9NiS7x+qEjSyu/yQwxhrbnJ8rVbyqmWw/M5cVLwOL1jhPwHyLLMnNmjQt6
	 xt3gv5uPp0fBniJGdS/E2cuNZRMGN9RESR0h48g6Qr8/z4FY8JmU2tXuACF433s1KC
	 OvTHC5PpLUvZIp8MXcNQLzMLJ6DHA00le4g1G4dGgKq76qMgx1/c3gQOmsqHGW5GBZ
	 6sV3q4KbsE0d6kW/rVs8m0UfczrXiC80qKp7BdqTnI4/DBIbbikKIIxebG5j6cGCM0
	 Im2r8QmWjTb27FZ1FdS83WCW4n3HVYuVgSFZsQz7Z2T7y0FqDbb+K7FwtU2On+5uPJ
	 UbIM6R/rHvgIw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Chris J Arges <carges@cloudflare.com>,
	idosch@nvidia.com,
	pabeni@redhat.com,
	gregkh@linuxfoundation.org,
	edumazet@kernel.org,
	stable@kernel.org
Subject: Re: [PATCH 6.12.y] net: prevent receive header offset overflow during decapsulation
Date: Thu,  3 Dec 2026 08:47:35 -0500
Message-ID: <2026-12-03-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202-backport-b10c986f1769287270de248548476f6dc2275d59-v1-1-0cc052ae3eee@cloudflare.com>
References: <20261202-backport-b10c986f1769287270de248548476f6dc2275d59-v1-1-0cc052ae3eee@cloudflare.com>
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

> Limit receive headroom to 32 KiB. This is well beyond the headroom of
> normal packets while allowing the networking stack to pull enough
> headers in a single pass without overflowing 16-bit header offsets.

Queued for 6.12, 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219336;
	b=XP2lIGQWPOqeZliGlNXs0hMbW4pKtMUWMFwNNW6ilKG3kDGx8VOILGTivzlRMMAj4H5f
	 rqvWZmgIA6qjhZAlLv/lUJY4akDdCVtMdQ/vjs2SKPWqQYP5nCQshZLIRmihWcbffGybV
	 MnAGdOlaO3Hf/TtldzP8PV8rTS9EZWRrjWp1TOi3z0HDC2t2y3lU19e2Ex/tr4mH9uZU1
	 KIP6/b8elUn9hMmV/MtSUnbG5TGnpUAngCSw5N6EGsZgIYjheBhH2wmXU3K38hFGGmHgH
	 p6r3lBRh1sUb14PG7IJBhyJGp0AW6hwQRfGZxbTHasoC9AxBSCMfzaL4lXkRUaPo6Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219336;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=G/6WTJFzXLe+V3eRk5nRxHQ+bYwIWDJvVkf/5/9W+RQ=;
	b=43eDjTzrbIoT3UxUKqb6If+5LWqH0hQijOdQJqlGehKQQ6UPpdm0Xo1WCAWIzO2may5s
	 0Ud2yqFf38Q2txr/JnTS2Qtoe2FIJROOIxLPqUag7OCKQ85JtrlEcy7ihIealhDxy1JJe
	 uImEgR70q1At2ePL43W2cjeMUNLTSwaqrHV/MJ7MMyIuZElxDg6XrBr+FuFo2JijLPeF/
	 2hZF7pfNYpUcvr0EwSWRNzvjN9Ijna+M8myyeCVJPCg3qnPuPndSf2r40CqS5/NkdDB+g
	 W5il5QMrVAG1jNykX67N1yW2gzBONAx87XmiwSFlDpCrq5qm8CMTvBmku+ceDPFl5mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2212JoK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02124606A330;
	Wed,  2 Dec 2026 13:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2212JoK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94C791F00923;
	Wed,  2 Dec 2026 13:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219335;
	bh=G/6WTJFzXLe+V3eRk5nRxHQ+bYwIWDJvVkf/5/9W+RQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V2212JoKwF9zDStyVjWwFQSKzHqXJVdg4RlEe1HbjjJWnO4XppJJGtK1cxaG9T5Jt
	 5uB9ZWS1Tnal+rPmm6rNNxBR+irv4XGyl8eS2tb9UFGXvn6I9BwszXMknf1R5AWOuL
	 FZ5wQZ7oqFLN1HbM7PeEO/BbEF3TV+ZDr8eTltnRHIyjcHwPbQ1b+q3l9sZZrEMO+X
	 Xlw4fnZVCh7rUAHPfdd/d8CNYuTxMgTDnAEKxvWZAJeg2PO5Drr1US47le4uefbP5G
	 OSzEgWvY0dm4Elz9E/E6+LJUgxbchy5TbS7/7Qk0J3Ccn9tfpxUkraOj682lxC4O0o
	 LxUjccL7iwb4w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	hdanton@sina.com,
	birenpandya@gmail.com,
	hverkuil+cisco@kernel.org,
	linux-media@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.6.y] media: cec: disable delayed work before freeing an interrupted transmit
Date: Wed,  2 Dec 2026 08:48:18 -0500
Message-ID: <2026-12-01-1-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129-cec-xmit-66-v1-1-16e56acc44be@certik.com>
References: <20261129-cec-xmit-66-v1-1-16e56acc44be@certik.com>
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

> [ adapted to 6.6.y: detach blocked transmit before draining timeout ]

Queued for 6.6, thanks.

-- 
Thanks,
Sasha

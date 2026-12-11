Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015421;
	b=Ng6wnMFx5wZV7lnc+hrgfxFxXmZho/kjoO8NtFTPWKBjBs6Q5UlVqaC4Z+/GKFDZcYiv
	 Oo7GcJylY4I8wCeRvMz7s1OXEtD7x2b3wKMvWI5fHtfr9bSIRkYi/EcU0Z5clzUXBjlak
	 3LiEC6D8CtvL+8JaQgUotx8R6HVC8+htC7RntlFhZZOLu5oEOzMFrCwJ7Gcbbz3uX8XSc
	 /AQ3Qn0QLnqAtMwTz1LBqNM5LtcEKvpGOijYjzoUeF3WD6GRQkmdL/78dxn7V8bO7lkFv
	 YFTqIvbbSuu5xdHAXKYzUwYsPLpPe4H6yUjPES1k9J5Z5iN2ETzs3Fi8uwj0xF+wdoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015421;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wWOcpqeE9DhyrGzC0/sMzc3N6iQHT4mhUCRAfaPv+YE=;
	b=xyt8S91xMk6ds2Rq/0xUJn5bGNwqAN/bZawGhXhD7hiYKcDqBzVWmapiBGWr8JrYkAoR
	 FofdLuDIfuRnE5EyRzixs8veWTBv66Y1Bkv10aAcURFZuhlYb6hvAxpN/XtBHdnWyf+V3
	 IQDLMYCoHQleMOpHgIILEcuq8rE06EuDi6kP0kDs+coggc4UsSrVgeU9ceMFUoYiAEU73
	 L4owgma7Y5U3QNKS7LiSD1krfibuWcecm/X6DKmHW/U4hzPZDGpxKeRN+7DXKurd2vBTf
	 Bw2g/DbOj6Y2iBtcA3f/6zZXpO7UEOOPHPsZ1AMWG4+02/QQtj6JtEGZevcUcl/NpGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmIEMdZr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D93606A339;
	Fri, 11 Dec 2026 18:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmIEMdZr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DB671F01565;
	Fri, 11 Dec 2026 18:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015421;
	bh=wWOcpqeE9DhyrGzC0/sMzc3N6iQHT4mhUCRAfaPv+YE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZmIEMdZryJZhfXvFFhdWQdBES4A6cQXJN1wetl3ekZysJj7JwHhgr7zIjtPX2Rd48
	 K/JitYu9aim2a3ByXYBYPyqE2gh3DgwppiQlGgtAVmIkcVrdZm91bY9M9hbp6Rq/RM
	 zqVhGc6DztLaC5ZFVnyWSQTF+RoAmZ/lcmjNvL0id1Nm1Fzh3ckiasg9jJGBYqpJIl
	 EOckoNsqum5p8U5iPvpSIQmB265RUyrWK9INxqNjwT+MvdgbXmMqPUYN2EMy6jAmxI
	 2IBSABA258TPq6t2pziK4bhBtZz7MI+X41ruGIYu25hOpMtkXEExRnYYDzo+k8kPHD
	 nJ69dlAovjTiQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	netdev@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.6.y] af_unix: Return immediately when manage_oob() returns NULL for 0-length buffer.
Date: Fri, 11 Dec 2026 13:56:31 -0500
Message-ID: <2026-12-11-1-daily-reply-0017@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211-unix-oob-66-v1-1-3cb8db9ca030@certik.com>
References: <20261211-unix-oob-66-v1-1-3cb8db9ca030@certik.com>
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

> [PATCH 6.6.y] af_unix: Return immediately when manage_oob() returns NULL for 0-length buffer.
>
> commit 6e5ee08eb5858d175da6768d75d163817b6a9d4a upstream.

Queued for 6.6, thanks.

-- 
Thanks,
Sasha

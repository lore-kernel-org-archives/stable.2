Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413802;
	b=D95l0XJOLJ5Pxh2vl7bse/jB3LOsJB3Gbo9fFHzjyKhrj6Z8jck6ECY5YMPT9YF0e7Al
	 krSC5zEacpvk0BNgZaup0zN57GOW+NK8/JZmdHyQYT477mzzLMXaMriJ057M15l7lcI0W
	 YtvGhvdgQkRbWNgQvoM1uEfN4UVM8StFnCT/9ELGer/Ruk5CzQRoor0oL5qo8kassNOuM
	 2OmiwG13getU04JHPhtxHgPt3uzkHqCiQS+QZUqPU8PdCGp+HPLBzGWdne7JvOQSf3vWe
	 eeDwGTJ3aUJB90dY563bY891TwvuNQ44mLF02Fiba19zmM3xTDlo482Xw9GOh92uhJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413802;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/6Bk+7AhhM99m0If92RPDlvrth4xPcXchWsygZlo2sk=;
	b=TbtYGstvwudPzwYxGNNKwUjFgsQaAEyUHuEPjf2M4uQvOgHgBB7WUcza9y7NbKTkb8K7
	 qq7kAi1553UzinqhW69WkW4rsdd/4UGxgyn6RPcRs1jmmpiuCuqcw57nuxN6W/ys5QAgA
	 p5wN+KuVdJE5Bvi36PyPNbQO6DlJcl72fe50peWsFP5GbcyjJhvrY/3pZ979EnxankaDD
	 mXbNjcJbJHQPtSnGA4Lc0f5O1fgfJhoZY7zy1NtvcNPFzP5yIW0aCe/1ShVLjgmUQGc5r
	 GqBUr8ukW9M4tddBosPmlyquHFfpURjKCSoPAgRA4dfgEb109p7GUXqJgfeX56KtuvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6hZF7R7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169F6606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 19:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6hZF7R7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE6C91F00A12;
	Fri,  4 Dec 2026 19:50:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413801;
	bh=/6Bk+7AhhM99m0If92RPDlvrth4xPcXchWsygZlo2sk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M6hZF7R7WFRn1PfFQ/hhMmshuONaX7v5BvuoUOpAoPDdDESHCkjPptlqRMhJ5Y/b6
	 ZZjhPNaJf0thje+Kb3QPrhY9OB4ncCAkePlYy0999nQ/bFNKyRjzcQG2Z7m70TA5XN
	 C4CPKEZRqDWOsQ52nwyDY6oBmwsuomiQURzkgOmjiCOtbLa18UVH/zqMhVuBGUQ+d/
	 Gg+Fjyszg1ElE2uoD484SBOa6Pvg0tHvqiuG4a5kCKv6rNfbAitOaRMJei+SQLGwXk
	 imzpmKpaofwO5rVrNjblgG7/l3Zmh6TPYepVsGeDm3owyEggLjIN0UnqbruHlhv8Gm
	 NM1vlHA37lpIw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	hch@lst.de,
	kbusch@kernel.org,
	shao.mingyin@zte.com.cn
Subject: Re: [PATCH 7.3.y] nvmet-auth: store the DH-CHAP key offset instead of hardcoding it
Date: Fri,  4 Dec 2026 14:49:43 -0500
Message-ID: <2026-12-04-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203211634957vQCH9AzUnzzZLZ67QXrle@zte.com.cn>
References: <20261203211634957vQCH9AzUnzzZLZ67QXrle@zte.com.cn>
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

> commit 62dae895f986f7459fea1deebd89a0bce76a886f upstream.
>
> nvmet_auth_set_key() accepts variable-width hash identifiers, but
> nvmet_setup_auth() always skips ten bytes before extracting the key.

Queued for 7.3, and your 6.18, 6.12, 6.6 and 6.1 backports for those
trees, thanks.

On top of it I also took "nvmet: synchronize DH-CHAP secret removal"
for 7.3, 6.18 and 6.12, and "nvmet: lock config semaphore when
accessing DH-HMAC-CHAP key" for 6.6 and 6.1, so the key handling is
under nvmet_config_sem on every tree.

-- 
Thanks,
Sasha

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366949;
	b=ipGMWrBw362dwC4LrJLVsp9SAbUF4J9fuLZ+pKs7KClQwWlkT2D03Yjbq5G/V0H+PP5X
	 LbFRHV+xB7EoGx9b/gVFS43sWlBxlqOie7tZrVXIUICjXKUa9skB6f0FKhvrUnF/qExMe
	 8Sn90a0VkCWIUEvkQN/hyBzhmJ+FWQ3k6bfg404eLORtgMxtrSoKKcCt+t1C6h2bxtpaC
	 kxi8hI/RJR4PJXN17cJSEgg3Fs7oXfOsshMbl1ETL/cNqLURpEafqsDK65SZ3DUSxOl56
	 0qXEpI1Mm33sx36Sn6AQHb1enUk3Ff5nH4m//8UyOQB3pCfyGExGVRw8Q4nXsyLCeXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366949;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Oi3Xd5Anr/ON12XKHK1OdmWjgNAHKfIYMdIOnTXCy00=;
	b=jzlto9SyOwl9LSDqgaRyYo3GqPYsAJCWeKHbi/WBlSdl+XqKC7HxHCVy2GSWnnEZWejr
	 qLqcuDEnbG3WqhsieGYLlkcezlfcVwq29+t1ZXhGDCzF8b1V92IrDMPLWPjFjTSsIZ+Ce
	 N2IqRtyBCxe5dW2gxlpT1mHsLreeIoXIBD8jLcsxeE2MtrGtD2kwBEnIDAJJcoGFGJ5de
	 cUPfV591D42xr0ZmQBdf0IlMyKx5HnVWFq6i+iCvEPUAoPFGM8dDB0A/Ok7UGmRDy4TAv
	 guQqmwLzOI29k7sb95Q8Or9aYDGYo9PBHp3dGuZfbVMlwYDeBrS6XZEFk2m/YB6t5Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oqff+SBh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54667606A338
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oqff+SBh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82B261F01569;
	Tue, 15 Dec 2026 20:35:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366949;
	bh=Oi3Xd5Anr/ON12XKHK1OdmWjgNAHKfIYMdIOnTXCy00=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Oqff+SBh1HYhauo9rLacrIomdAmFJUf3Flhzwfcke4hDPAP2qVRQ13vpG4w45/ia5
	 sAzrS2669LDa2EbU86LQdta7e7IJj1mTVCmSikORSj1UAcXGaKB8D/1CiwS5DyNdFK
	 VTSSgMbOdXVrup9HGjgk1MK2xLS51aRyGcGDGMm6aNNoVbNZdBDlj6rgiB1T+/Ptur
	 6prMzRpXOR4cZ1YDHfLq9yq0J+AkJUDdfi9KPg+RnkaNKX96dzRH7Cpgx3pR6XN7l0
	 wdOTgvzIZjuIVPcp02mXdvOJMhzKqyHYEQNoNEPAkHPlh4+nMXI5TL+Ii6yqFpom8Q
	 BDe1GLGKJyKrg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	gregkh@linuxfoundation.org
Subject: Re: [PATCH 6.18.y] rust_binder: use u64 for node and handle reference counts
Date: Tue, 15 Dec 2026 15:35:26 -0500
Message-ID: <2026-12-15-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215142529.3132797-1-aliceryhl@google.com>
References: <20261215142529.3132797-1-aliceryhl@google.com>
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

> [PATCH 6.18.y] rust_binder: use u64 for node and handle reference counts

Queued for 6.18, thanks.

-- 
Thanks,
Sasha

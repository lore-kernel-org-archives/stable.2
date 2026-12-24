Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798073305;
	b=1IDBSjBkCcfJRVA2ghm6duTR8mf9E2K+2Dg5ctCdTyx3Znn3KlbK24ZoOVXNYOMP0hZi
	 PHxV4samjqtoaI/oLjxqdX3aFQr72IP5VlAIMIZhBdINKes+MPTwkrhOD1YfQDNhsHgxF
	 4C8JG5gF9FoFSFR2I7WnrZuD7YV5DYdbrdtGp61INCvk5g7nIN1bogBD+hC5bKfcsEKST
	 p6Wj+hE1T14XOZy9TPSjvgOhEg1Ua9ZzVBMbL8D2zwrUU4yh15u6/mdAfUlEo0rsfYLfV
	 NoqHEq+7H1a/ZyD5Vgx61Z3tHmTkA66pzjYGOI44iGb/VhjKgjFNehH0+vCmPBDWfAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798073305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=28ul7FV+kVsM7/OY7HI5GLC3mKrv62cBU4VUitY2LHY=;
	b=wWLr57sWwiHFLz/vifv4vNHmNTpuyfV7utkP25y84zBVr7ObTEsQipBpGxLIN4XqryeE
	 BY+zkWLpz6KDxMF/9HZLIYkbHSDiisdmxkQ3dypNvc4JINV5TDUIcCATmG0jlggrn6QF2
	 mXBbvBHBtWUUdnEawGnJdmFT9cbE3tcZqjLNQEZn9s674iGmkDmYOj7A5UfJBFdccQxtx
	 RTfi48Jh3upbXshLCcU6HCc4p8nvWWsCw6LUuPJMmN25tdyGh8NbtO62ZLwBXmGidEHrI
	 CErDPB2sH35tB+5aUtR4ZvUKqAVCrrNWkF2Ag0LpCPzxRveDy6JtrN8NGHnIIUhjsHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xFGJ8LrC;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A67606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 00:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48A67606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xFGJ8LrC
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so22089285e9.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 16:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798073304; x=1798678104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=28ul7FV+kVsM7/OY7HI5GLC3mKrv62cBU4VUitY2LHY=;
        b=xFGJ8LrC4myEkWEorp/R+bW8gNuMdNm5+3CJt/TyI1ROk1BPHZbId+zaI8fveKSa2m
         7oQorfwL6XtgyOWyYK5POwIf7IP39n3p9KxdW3/Eyi/UA6X+kdNm6dbkeNQhqmgkU5aL
         RiHyMfZYKWRjAAhkziBZZo/Zo5esFMIJ02GRbsmt3IILA8VvMQtiu6JaRI4cxZZ+7wJ9
         XDIpTe4VbGf+xExco9L77bD0fM2xn9D1ajlJXxW8FhgYuixz63kAfNHI6DuScBpc3XHm
         Gz7DwJde7vr/JDoXuepB6gXOX3cCgIiyvYBtbjsQ5cbNhb0CePbqx+BlzmDMSow0KR7P
         RCww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798073304; x=1798678104;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=28ul7FV+kVsM7/OY7HI5GLC3mKrv62cBU4VUitY2LHY=;
        b=tXjZwvGVQdXsh3vOsrRdqvNOLuc8VBE/7S4bjEKEuRsjQlPgndWrR54Qf/1bZSNrFX
         LH4e0lQypHl+Mi6GrtmnLJTY1Xr4yhUGGq7MtqMpb5oECbIPeoUOwW/6ochf6IIASvXm
         K0Oxvb3ztE+l57EWDcHSv65Kop85ds8bpQ5w5LJYtFTyhwiro3VUzcTEnm8VizjPBNuI
         3kiLik+iGsby0VZvAf/2u72HGxoK9QfNUIGmnkMsnL02vmJgPk9WSH3Lfi+6J93Zk35U
         v3LHARU5e/Mm28Mc5OdSjV/VcR5v0/jY66QbIaKa9rPx37t8e2oyQktjBjUkuc74zQqw
         7j7g==
X-Forwarded-Encrypted: i=1; AL+hErEG36LKIQ32l4wVeoETEJ6L8FcOPRZ7lyTRhXa7FTfLKNur0pjv6B6ZWHtFWEzUvQFyvSOOiQQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHaxBb9c9YxKEKNYE0C7K7M8/Rv1yFDoqjib0vhXy8tXUON9Cs
	jdDK2WSH5EJUAw1pc14JwL2u9f4gnY0fsmHkvjpVJUmbGBQOuSixzm4=
X-Gm-Gg: AZFdTZe0Q9imdnn8ukGnIKaECtdyx2DXSdKx9XNmn6++5K4StfI38j8NQDoTWUTep/G
	8M3rHtLoO7MpelJ+sZsS8pWnJ4rKGSNWgq61WB+N5Ui0SkI0hf7bglBq5YexRab4k2+SDCnFDx8
	PR/+nIbGQ1dq+/6W9EM3hIPWR+iQrez9vYD5xRwLP4KoUsNx/EYFqP3f/s6rDXIvVFHP7+VhOo7
	rboyzUN2X1bUhFH/wpL5wF0ooYgJeqWDiMG9uVbqJJOFYVWreqx7QUwa4sDM6Qbt7X2J9R9sz5K
	Pm8jr2/prj6zDWV5rRboO2heGWgSt3V6cdwTvGh5ncIgbB3/ChK3p6AbXSAMBgePZCBC2blxvyE
	iEhJ1fgRFNnz2SgIOuHMaZqdRxYSVlvr5F1I6wX9x9wrd0BnZovgZc/QVszSz4cDTP0UqgsHBFl
	wK6fA5zdKzlqCLNgKg9eA9YcAgifzllarKX4FIJA78V13xbKGDa6pMZ+kFx7MxLe9GDMfvxhT/K
	TcB2dU9k/sgJRfNzdd4bqlsT4+RmHRiBA7njlydV8OFgGLifPYci6HC7f9OLbEHXCosGM6fBhc6
	NImTnXar1aaJ2NKDCPXd9rhNc5IpcuPlwSJIDk48TX4gjYYgOKITiT+tsQ==
X-Received: by 2002:a05:600c:8b71:b0:4bd:c099:7cba with SMTP id 5b1f17b1804b1-4bdcf8dca05mr123406485e9.31.1798073303450;
        Wed, 23 Dec 2026 16:48:23 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm284665765e9.3.2026.12.23.16.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 16:48:23 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Kalle Valo <kvalo@kernel.org>,
	Amitkumar Karwar <amit.karwar@redpinesignals.com>,
	Prameela Rani Garnepudi <prameela.j04cs@gmail.com>,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v2 wireless] wifi: rsi: cancel roc_timer in rsi_91x_deinit()
Date: Thu, 24 Dec 2026 00:48:14 +0000
Message-ID: <20261224004814.2094242-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

rsi_91x_deinit() frees the common struct without cancelling the
roc_timer that was set up during initialization.  If a
remain-on-channel operation is active at disconnect time, the pending
timer fires after the struct has been freed.

Add timer_shutdown_sync() before the kfree() to ensure the timer
callback has completed and cannot be rearmed.

Fixes: df771911914a ("rsi: add support for p2p listen")
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v2:
  - Use timer_shutdown_sync() instead of del_timer_sync() to prevent rearming
  - Correct Fixes: tag (df771911914a, not b78e91bcfb33)
 drivers/net/wireless/rsi/rsi_91x_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/rsi/rsi_91x_main.c b/drivers/net/wireless/rsi/rsi_91x_main.c
index 2ce5147666208..47faccf4f5aba 100644
--- a/drivers/net/wireless/rsi/rsi_91x_main.c
+++ b/drivers/net/wireless/rsi/rsi_91x_main.c
@@ -419,6 +419,7 @@ void rsi_91x_deinit(struct rsi_hw *adapter)
 #endif
 
 	common->init_done = false;
+	timer_shutdown_sync(&common->roc_timer);
 
 	kfree(common);
 	kfree(adapter->rsi_dev);
-- 
2.47.3


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682917;
	b=ZTVwoIajGFsHp6rffCg4d0lDQC4H0WN5jYRKxYnG5Fv52wbOFD8dodfr/SMvtIx6BDAl
	 +vsG0vJQYsAILUR281HShgXjkpbnEPfLStANJVzcoHuWuhl3vNgf6AULRuSaw9cPiwVcq
	 pr6CIq+N/qwvql0x6sz7bwFbolRmAXoJ7S81rWk1coLdqjvXqlfbGJClwJB16Zx7Y9zn1
	 EMxMkvVmpOQlbJR5w1RsjBSZTs757vlSxpMug5JRzT7IylFRCP42SbYQfJo1tFLiMvhKX
	 qVoEaMVBhJsMjEFttLTBL/x4bih6Pg1XDIbRFZTdsP258ACEW6wjo9bVVdMQ/yN6hQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tW+AOe8pRJASc5XhiP4t2nblTrxHepd63Dx55LM+yls=;
	b=B5Dw2P7+S7ONhTyjLYwBP6MicQfpjDBVaaSjTPtywMEGpeBYSr0KbGFBEpGStCZQyUOc
	 6uN35gSWcCtRWjljo/QdaegIyKTE6BQlsacpcilojjhEh0XDKQLru7fK+vI2H2iMEhUJ3
	 dTtoTrCkWV3egqSUD450F3myAf5UO4NBJUW8v0Qu0kMdHjJ3rCfnzfld9Cp9q8dLyuBQv
	 oep2eYUU0qbv2w/2unGWNi+M4vYYiTz76OvOfsUxXJUSSa3XQ/XutnhM5ftF59zhWzZT5
	 0gG8ei2VDI2tq3QOH6hfNxxkOICN7rLKY/dZyfMBPs/3oBOlDsQC4J20fYPpGEpuU2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CmC59L8u;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC34606A33B
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 12:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AC34606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CmC59L8u
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so28363675e9.3
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 04:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682915; x=1798287715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tW+AOe8pRJASc5XhiP4t2nblTrxHepd63Dx55LM+yls=;
        b=CmC59L8uGpRx4tDvptWx2rjizESZEjbUng/VwTFGGSABlA7UvwjngNi2DEq4+CNQvZ
         2B94tiRpVXndIhGK3ZPigGh8z77Yhnalvsh+rvgxrN5eO3cTTF8VbpB21bbPHMLI/bhl
         2Sw6BCt+yaSJdIaXJSGk/iitm7cQMmgbmFBniFrCH4lOrXb2isknuITpOq+NXLZmyj8e
         +u8sRo7EnR+iReQnT+a6OXq7w+fFfix/b96e0LKG+GYyfXZSU4a96gUpsvu/Mw8NIpg+
         kVij4i3fkW77Gglsb8EQQsY4cNRrPd5z8BmNzLlWVudGZc1BhmCxIk0FChJsFlG4HJt8
         JzxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682915; x=1798287715;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tW+AOe8pRJASc5XhiP4t2nblTrxHepd63Dx55LM+yls=;
        b=xxlRXaeezINZaKxBNQ3H+xpb073C/voLeNGFj0UIbwJP6/OykpqhgDJHPYP4aTuVa9
         GOC/5EnQxSrzQp7/eGSUSQSeFHInm6ZHDytCdWAm6QdmYTJuNWOF/RZ3H+na4iP6b7Ju
         b2BzYyArMYK7W+eLm1A7uEA2eGAcvgcIGx0MTuRGSN/eivS8aMgxaiMT2yzOqhl23WYq
         Oc+xJbYw6nV2wiAocqFgU4PGqEwq6R0GOaKlgHmZaRPE9lewTZHfTXHez/gu6P7ns9nX
         f9UqspDOhD8t1jvZdcCxxT+itKOB0RhjQgkN08YIxFPD9WOjyPtUJkWdVb4F8mgI9q4g
         iIew==
X-Forwarded-Encrypted: i=1; AL+hErEm9u/J/aBPMhc/RLsjzoMmAAjLYfB+rlRr3h0euvBcAxF31NNIt4wiOou8QL00FFu6cMjfaoc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFa2cFsCpVNNzeXMtxvtQ9wogQswe0VZ+QWBXr+JRnfkhf2s+Ld
	JypB8lSCc3VwkmRgytuMBEzzTwjrs2ZkQs/2KsGt6l6GHL6E0ncH9tg=
X-Gm-Gg: AZFdTZcddvnAxPa3HGZhPt2XEhxQCB2KmqoXDNg5PXf7Iq4EzLUT8JHBD/u9XvBedWP
	kcdSJIlsEBzdFE7/xbL6SCLVHhZQgIZ0TVBQwBNlOGnaEtRlKSzE8qfFuTTEZ8d4e+JOOMvrp35
	RARIDLH3d0Gpvpx9Dos9lSbpjPQErgofVBbtQ6CWIBoyGBBcc4ifiID72sV7jAwyiAsB0JexXzr
	WKK1E/AUwYifILOYREwB34AqRrWHJ84yGue/n4JrVoxbibVVQ27FVwp0gi+QxPs2CoVN3PjOcuT
	ht1wU0/7qJe2yGMkNxqU/tRYbmsLdPxPzJEIiyrTgSod7xw9ZeoudQd3vyUY0ZGBwyBxyq0Ur/H
	dYDYmq356wQBcXufy99cPIp4FCc691TM5Nj1lNEpDFJneu3JAJQKC9Mk41HjjyBYFmiwO9RM7Eu
	ponYzrNcTO1+3c21H2s8gaDn0nScEHn3le9sjjoe+zoopOvFb1Jikw81DR3m4TltzQdiWDc7kI7
	4pI/FqXx5siHCXWDjWsbPr01ebiR8zS0ysO+GarBJnIfNT1fiqgLDVbmFcjujG3O1DWtbGbvNuw
	k6EadMXD6m1mjfjMSzkOVUOY57L4Cy+IVoxzHZzzTBjlpYs45sOKOXGEF0/Qt4C7B4ixxGqg5PC
	EOUrhrQDv3RiSr0CQSIgj4TsdGjB/+XolPNiRlnjtq0fPk8rfziK77TixQ5wnlAa1MQ==
X-Received: by 2002:a05:600c:83c8:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdb28a92d4mr21615635e9.11.1797682915368;
        Sat, 19 Dec 2026 04:21:55 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.21.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:21:55 -0800 (PST)
Sender: N B <gen.benner@gmail.com>
From: =?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Simon Wunderlich <sw@simonwunderlich.de>,
	Oleksij Rempel <linux@rempel-privat.de>,
	Kalle Valo <kvalo@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Miko=C5=82aj=20Pisula?= <mikolaj@pisu.la>,
	stable@vger.kernel.org
Subject: [PATCH ath-next 1/7] wifi: ath9k_htc: shut the tx cleanup timer down before the device is freed
Date: Sat, 19 Dec 2026 14:21:39 +0200
Message-ID: <20261219122145.2089392-2-nerijus.bendziunas@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
References: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ath9k_htc_stop() deletes the tx cleanup timer under priv->mutex and
cancels the fatal work only after it drops the mutex. A fatal work that
is already waiting for the mutex in ath9k_htc_reset() then runs to its
end and arms the timer again. The timer re-arms itself, so it is still
pending on the stopped interface when the device is unplugged and
ath9k_htc_disconnect_device() frees the wmi and the ieee80211_hw.
Forcing that order on a kernel with debug objects gives:

[    6.465364] ODEBUG: free active (active state 0) object: 00000000ddc0b99b object type: timer_list hint: ath9k_htc_tx_cleanup_timer+0x0/0x1a0 [ath9k_htc]

Shut the timer down in ath9k_tx_cleanup(), which runs after the hw is
unregistered and before either is freed.

Fixes: 859c3ca1e460 ("ath9k_htc: Add a timer to cleanup WMI events")
Cc: stable@vger.kernel.org # 6.2+
Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
---
 drivers/net/wireless/ath/ath9k/htc_drv_txrx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c b/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
index 31ddbc1c7c03..f22a6c1bc417 100644
--- a/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
+++ b/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
@@ -828,7 +828,7 @@ int ath9k_tx_init(struct ath9k_htc_priv *priv)
 
 void ath9k_tx_cleanup(struct ath9k_htc_priv *priv)
 {
-
+	timer_shutdown_sync(&priv->tx.cleanup_timer);
 }
 
 bool ath9k_htc_txq_setup(struct ath9k_htc_priv *priv, int subtype)
-- 
2.56.1


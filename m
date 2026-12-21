Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865093;
	b=A7SMz6R4+kqrkJvkidmDMWjmYT4XvRiTaxQT4IKLZrG3RkIuDczk7fvx7e6+GaIlUH9r
	 EAZXgh7AIdBThMsx6QZfzoWC8nAyHMscFqrKI1Nq3YPJC7oCwyO7ds3UvOWX08U6RFuab
	 oPXhwqFclWollI1bkbkCuG9xmUntDU2rZhcKoP309uc4QhH6X3hCHjUEr6fUu4ji5vqdE
	 HJ68KeTYixizFowbfJ5W/aSrWePSokXFWl7CbQbQ6P87vrGWE0qRetSEwPn27dPVQ4xrV
	 op7r1UMyibzvxUCPzG8VCQ4cdY3UwhAT9roU2S1Ljr5pBj44IE81Mo52wCUOL2nUZrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aFsma3KWkuw2VJNx7Zh1hteUKLnoYTYt5Y/6MY4XUxo=;
	b=YH3+gVRPMtIzqvgICvNjrqIMt/8uMVXYPPlb21Q/cDow4ngdd+gI9hT7NhU3kEqqrJTC
	 3C6H5fa0QNqviL9XiACb6RSePKNeAD5y6owMLQeS4Kbrq6kgge4jirb/68no79v70sRpv
	 y3Mm/8p+IIoRli15oq/0JaTiXHpQ1IrdP4S5pfx7jJMr8PpdjQGD0lXVC4bgy+l6Y0OYp
	 mRPX2x7OAF7NtsiGmux3QiXfrj9OzpcGA4Eiuq83lLj/WEWIWIVwYqtCPJaLxPIzgGRfF
	 uUDZfjaXU6yiAdWwRM2eNxi9QpwoVo6dM0xrUZ6EZzoPpJAmxYa1n1x5dtKthCCt6CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h3UPMLxv;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33699606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 14:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33699606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h3UPMLxv
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso136557b3a.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 06:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865092; x=1798469892; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aFsma3KWkuw2VJNx7Zh1hteUKLnoYTYt5Y/6MY4XUxo=;
        b=h3UPMLxvLFu3bxyEMKG1zNTUQWpLUA6aGSrhwQYoqjd8vJeZjX5EkxaOE7kXdFTDdM
         5+9aFmNeqPMA3IBrCBEDs9QoLIblfotmZlE/EVmGagb+tg8a8V++JbxhIMhtJQWynidP
         F/M4PpBirgIOfw/X6rfLv1F02AeOfFAS8vb2OhzAb4LH4xJ2rPZ6LQM/FCLtF1XbMuVL
         szQMDHHk74WtLBPfFQk79EqqEy7WFhL78njr2Tn52UM/uOeXGXLjplLi93wCTjeUVlMn
         vAHectigyEe3VZYNBRe7yHXfbvHesyrxN/Bk8QG+1dJOjnYD8MPCugOv2xBP/S42Qdtk
         R3wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865092; x=1798469892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aFsma3KWkuw2VJNx7Zh1hteUKLnoYTYt5Y/6MY4XUxo=;
        b=2CCglRB/ep6LzR7ve6/JPgiAQTwgvYgFTe8LQLbtkKoChTGZ8Dj38NdsbWLP4wb+Mf
         5KLWquvt7GS3iAPfTAqk6aVP4ECiZDfU0rcGJBAvbFDfo+K9nrliOqOq9Zh77iMKVLcR
         lLci2gxwzqn97EP511h0EKELaqlemhxwVeZqI90dAkYE8r67IuG65lYGP+6mYByQF9Me
         RMwE0JDq+ItwBU668f1PossAdVp/4PNYR67Qb8x6CZTJJ2nFtGJEOPSbyVrn67Jii4aw
         wRfxiM2sc7ER7f5Y6qfwK1i3kAGt1n3GzueYoMw4ZvMtNFkPUYilACCXqK19JgHfRWtf
         hH4g==
X-Forwarded-Encrypted: i=1; AL+hErE0ker7PODn8S1mDopUMqPNexYZsXz3X49+fHrpRvDPBmG2er3zfooeXkpQZK6sYrPG8t8EFkI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrvEP1AVE2ZSYtnx+vbVWbtbZFHq4UWly6V5cu89rZXVRHnUGP
	hFhycJJcQd0GhyEyPBYzH/gKg2/h15vhsdPH/slNZogASL9IIJ84y9RM
X-Gm-Gg: AZFdTZfPYhsLsCJXDIAF+RrCMyjc/N5Q5he2Yc1NZ/BuMjRraxX+MqdX1Hdd02kBwMV
	3aRfakJzaFHG/yTLdAElhka3bJnezz48Wdvm1wetHGDfu58CXpTD0qHxHOVtZ8DO2Q6y1jJfY4p
	kxOQRaVf7NZq6VUvKXPuqx9ul4y/sRAtTvIuygiScgd6sxKprzZOFEmKJImxnLsTn80lWgv8cZb
	VtoaJmSnzClZ0+t3WpR50MZErab6Dxe3ZZ7nicobFxOQZeEhy3RQNHGEdn9iQG+2XYkiT924ISO
	hQRCZeYlCATjnN33qu2YeQpzgabIuJklI8QIzEUar97rz/fmoE4pQHZsgjYYZXZjgFZLZEC+FHM
	D9fqH8OZhOot7K8dQj/GFUzT9aEaQFM4s5v4d81NXxtw2Qi2iGEzGHUyTjbg46xx785GaYhSR4T
	ntB/5hgxmQr2m18c+OH2mMd7f4aAAv/Ny9VxhvA8aA5f4rjJc2/PRxINg1Teg5VQKLECtuddyNh
	OPOQyTOjjzA4E8JmO/iVHs6kz5uNw9YXbSgXuxB349QEZoUQmIQzzA7PhQsExRiNbTxrTG2p7+X
	15lNBLnCYNNzJTC3/iAGPxerKYz0vENIYaX06Vx7t2PyVzApHlHCFCAa3Pq9OXPnHF8FN5cmVi5
	7aap+arD9VLD6hsAIStY9jl3uG3KmTSmLY2M1wkGITVIIMDdA7vums1CFGLzYeg80ud8u5+cXHy
	Km
X-Received: by 2002:a17:90b:4d83:b0:3ac:9669:8461 with SMTP id 98e67ed59e1d1-3bbada251cemr173301a91.15.1797865092445;
        Mon, 21 Dec 2026 06:58:12 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0115sm48628905ad.9.2026.12.21.06.58.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:58:12 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: ms@dev.tdt.de
Cc: linux-x25@vger.kernel.org,
	netdev@vger.kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/1] lapb: orphan skbs in lapb_data_request to prevent UAF
Date: Mon, 21 Dec 2026 23:57:51 +0900
Message-ID: <20261221145751.504-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221145751.504-1-sid753855@gmail.com>
References: <20261221143411.1737-1-sid753855@gmail.com>
 <20261221145751.504-1-sid753855@gmail.com>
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

When X.25 sends data through LAPB, lapb_kick() places the original
skb (with sock_wfree destructor) in the ack_queue while transmitting
a copy.  If the sending socket is closed before the LAPB acknowledgment
arrives, lapb_frames_acked() frees the queued skb, triggering
sock_wfree() -> sock_def_write_space() on an already-freed socket,
causing a slab-use-after-free in sock_inode_cache.

Orphan the skb before queueing it in LAPB so that the protocol-agnostic
LAPB layer does not hold socket references through skb destructors.

This was found with AI assistance and reproduced on v7.4.0-rc6+ with
KASAN enabled.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 net/lapb/lapb_iface.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/lapb/lapb_iface.c b/net/lapb/lapb_iface.c
index 98dc392da44..30ae1b365f0 100644
--- a/net/lapb/lapb_iface.c
+++ b/net/lapb/lapb_iface.c
@@ -419,6 +419,13 @@ int lapb_data_request(struct net_device *dev, struct sk_buff *skb)
 	if (lapb->state != LAPB_STATE_3 && lapb->state != LAPB_STATE_4)
 		goto out_put;
 
+	/*
+	 * Orphan the skb so that its destructor (e.g., sock_wfree) is not
+	 * called when LAPB frees acknowledged frames in lapb_frames_acked().
+	 * Without this, the socket may be freed before the LAPB ack arrives,
+	 * leading to a use-after-free in sock_def_write_space().
+	 */
+	skb_orphan(skb);
 	skb_queue_tail(&lapb->write_queue, skb);
 	lapb_kick(lapb);
 	rc = LAPB_OK;
-- 
2.53.0


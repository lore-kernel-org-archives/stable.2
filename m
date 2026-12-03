Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796282120;
	b=2CzKmVq1uVxjEYa2d36MRfvUYh5ZLv/h+A7kwnfc4BjwS/BXAQwiiX2G9+j8yAI8h++Q
	 5UNoHiJJ0/KjK5TlEfDGbwd5raeeeSxBT/J95OvI+lL3HJxp8eSnUku/usqHf5RmcPaRh
	 /Z9CFq7DwkTxS/LTLi7T0ehCSUK+ltI10QdNdHXC317Vd/hqsG2FezTPQmbgb6IjxetRq
	 9Q6hCwJnFgCDBA8hiWqFRdEZs297XmbPWF1V+ayjapIZUs2kXYywFP+ZN026wu85N1fhe
	 bRZrey27Ti4oqhu7QetNxRpLHTgtWIPPDe/5uB61kSVEDtK8nHHmbvi0V5iua2TQStw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=4c7Mr/cx8vB8LFC0nU8jPl4Rta6IB3wnTp825IBHo+E=;
	b=CqFWDPRsF/Y+2ZR3PKgu6tc3GRsxyJbjLoOR4LeNxZ4kGodWY4vkjyw0vTJjDlYVEb4H
	 GzuBrZmF43sd7+5QAsCiAMp4VmVcTXyzMrvwTQVT54yjuc7qV24UfsGELe3Bv977iJkUv
	 jdJLHe6n7o4R3Seaiu/SVvJxPd644s7HWQKeiYLamVzhkqwcECXFNI3AU0dL7q60MVvZj
	 sctUMsAGElyR4y4H8QPgdZH63/k1GKHpF7UFmwyAC9Gvlh09ARSZsCOIK8D8haXc4bp27
	 qFxT/Hv6d7c2AbSNzVM8Uh5/AI20AckEoBKpeUu/7U17VWg8dbX11mGU9DzhZokAeSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+9YznAa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 656B0606A33A
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 07:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 656B0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+9YznAa
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae85add4dcso96003311fa.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 23:15:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796282119; cv=none;
        d=google.com; s=arc-20260327;
        b=EjnAEj3NpAwwxhk6iEkK3qEcK35ofH3D7iEJmXzshTzRbD2zmzVlT8RjkIQvHoD900
         iltWFQat/gbZo1x18zhS3kok6/ipreQqZT/5xAPXez2nGzouDFF8jFkAThUYe8LAw2m+
         TA3BRSsYlVUZtC5vvxUibQeMD7yR1bWX9CCOvzV09xnrJae+bDVlXcLpUgjSKzT+wEiz
         3KqA3vlEDPGbNo1t4nkLJvGsC+cxxSAD5aTYeijy286og6dJxE2Zu2R6YWsF2d622OB4
         Udzpdg4bkreQiVWxIky0KwnsCCrO23vJaVX1Wsp8YTlHcm4fldX9E94JmEErT+RqHSVx
         d0ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=4c7Mr/cx8vB8LFC0nU8jPl4Rta6IB3wnTp825IBHo+E=;
        fh=P7V66Clmmlei7JYnJNeyIT9TpyjaXj3mUGV1kV0hGK0=;
        b=alahwwj+YeHq0UPwSIqrOuoTD+Fcs6EwDc70gDsSPVUT+wj3FgEjF6QJSQq58tOd7P
         jX3jahFV7LfoN4YmF2iulXKN1YYCV7j0ImlFhEQwYXm1hcdP+ZaSrnX9zT5lnRg52oJR
         SWEEfQx3UQ0VTi/fGZUs0nE95vk0pyUn6BVS59t2NYTy8Uvl+8knTzMxFDMk9It0ElA1
         KLSlVx/FBqcCiIBY3j9KfG8zo4P5FN+vGBpxuS1YZO7yLHEcdDbR+x6j32s2dtZHe5tm
         jZaJBLjge/HjdVz8mKe07MQW+LPR1LfB0b9dctJBfLPODSQ7ifG3jNoBMo59LsQPmCNZ
         FO/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796282119; x=1796886919; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4c7Mr/cx8vB8LFC0nU8jPl4Rta6IB3wnTp825IBHo+E=;
        b=L+9YznAa4EIVk+1Di2VuBuybwwM+gGFWuOYSkngV9WG8R9v1GB9AupiCy+l5bKi3ZP
         dnjSyOlfkVj+Y98zYYJ6Q5rfZa4FLSB/Zr8lmGEZ9l6IoUwQd/eFWOt3tNQrFHL5hecn
         tO+RhmLpCyvKqOCVKEMkSi34m1dY43IJVIwklnXPcRv0UhJu9ksQDYYxBPJWVfNarkVA
         hJU63a89Cqy7C4eUbFQUcrQuqr83d/C/SLkIwa2TwuJb71aLYkmjpm97MGgbmqhj76j6
         VsFwWEZa0KWr+fL2/yYcr9v8X80W8is7ioRAz4Co2Is+i8eKGNHIa/iOQXfpBHJ5cZvB
         HEqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282119; x=1796886919;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4c7Mr/cx8vB8LFC0nU8jPl4Rta6IB3wnTp825IBHo+E=;
        b=QoSH4pUZ4garUjX4Ug4bLqSbRUZYd7wr8Ek7sKp+S/iM0Whz/DcwhTQZ6rXytbmfE4
         fbzsPuC0gakfawMrFdI3AJ07jRFqTtbg/pPLfSVvHJLEC2K1pOhikONkABgQBe+rv6VY
         UGMe4F4QDtbUUxwr1ty86wcUlrtxgXluz5O3xphXDIbdWnkD8ojCxXX14f8cu874byH+
         sSpfdg1M3bfMd0M+9NjQqgYycDEzLcKska74KjNKRB9fikx4DHvLkHQvf0gleH7y62Qb
         J0i00haUyWrdeQkEEcHOMJiKm3gek33PZs/b3sQiALCanjb0jOUFY09lmMRrPycFYk9B
         Z7qA==
X-Forwarded-Encrypted: i=1; AL+hErFtlQXkAdDAr/ZeHqZoeUpt8lUHvRP4eq+ko1/2z1il+utv99+HT7AXDUvXYO3AU9RZHx//htQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NiqCZBshrPCxlDT5T1CBggRbz7aQN3mAsvOuIo9R5Nk5Wwqqt
	Zn6Lol95OUOUAtbG+2fDsMr916XHbYd3hz/gvaXmymsnYnLLGe5W8oYdPBXDr2VxZl+gBUbpEsX
	2Gaj3Bbl1Lfzvx68EgzFtU3+vFFZe2PE=
X-Gm-Gg: AZFdTZeWDGn9vFw68Z9uU4Lr97jI9ZwxzUZl7xsqdhrgkO+mJji2krapSAlqSFbwhHZ
	vEFwW8kyNuBSSTlvmrUiVKySYxI5RkwzcnsRofIn+dZPznLEju18YHUriAUQxOG0gwoMZkd1E9r
	qSEREffi/MTG84M1SaKD5EbeS13OJ2900x2meSK+MdkOqeyjeycHMm4kq0MLIJGUZlwxrnohzYn
	uxEAA0x3EgkeSmJOkYn1fbMUgiSv1l/R+Rnoj8EM4yYRFO4E+F+SO8LvGxqfCqWtQcgkBYXX9jF
	wYD0zVm3pziEujYEdRNonSCSJUNVhNrhRWHJ0Nll4Jl/1E6C8pCK+FytyOLxnOSB5/EGhplNxM1
	MZ4Zp7eXjxeMRsFm+WaF7S85zp2SyYxp6G2cn0BsH7ZgPnRkmJxlixUjjyEDZHHR9JMWkfmeFfq
	QuoK9a8Mw5wZS88QIp67a95WbHjkNT/kzg0Ks37Ysl7o2nMNOdz2qhqsreC+1M6z9FFxRBllozP
	IIioHG7/8lgGHMYhVZBtAE=
X-Received: by 2002:a05:651c:2214:b0:3ab:2d6a:1a1c with SMTP id
 38308e7fff4ca-3ae7f9d9643mr127004051fa.12.1796282118377; Wed, 02 Dec 2026
 23:15:18 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 23:15:18 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 2 Dec 2026 23:15:18 -0800
X-Gm-Features: Aa3M54oCFQiuja05f5t4iSWA9aG1aVoL8hGp_W2qmazhp2TQS5i8lw5sX5D9EZc
Message-ID: <CALa7h7GjO7+8TZsf+RjPy=7joRUWZZw-ybnLxKRcWq09LnMpeA@mail.gmail.com>
Subject: [PATCH net] nfc: llcp: fix work and timer teardown order in local_cleanup()
To: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Bin Luo (University of Electronic Science and Technology of
China) <luob87709@gmail.com>

In net/nfc/llcp_core.c, the LLCP worker and timer dependency chains are:

  1. rx_work -> schedules tx_work -> arms link_timer ->
     schedules timeout_work
  2. sdreq_timer <-> sdreq_timeout_work (mutually re-arming when
     pending_sdreqs is non-empty)

However, local_cleanup() currently deletes link_timer before cancelling
tx_work, purges tx_queue before cancelling tx_work (which can put an
skb back via skb_queue_head() when !llcp_sock->remote_ready), and
cancels tx_work before cancelling rx_work.  Likewise, it calls
timer_delete_sync(&local->sdreq_timer) before cancelling
sdreq_timeout_work, which can re-arm sdreq_timer via mod_timer().

As a result, an in-flight rx_work can re-queue tx_work after
cancel_work_sync(&local->tx_work), tx_work can re-arm link_timer after
timer_delete_sync(&local->link_timer) or leave a re-queued skb in
tx_queue, and sdreq_timeout_work can re-arm sdreq_timer after
timer_delete_sync(&local->sdreq_timer), leaving active works, timers,
or leaked skbs on struct nfc_llcp_local when local_release_work() frees
it.

Tear down the work items and timers in producer-to-consumer order using
disable_work_sync() and timer_shutdown_sync(), which permanently
prevent re-queuing and re-arming once local_cleanup() begins, and purge
tx_queue after tx_work is disabled.

Discovered by static analysis and AI-assisted code review; not triggered
standalone without delay injection, and regression-tested in QEMU KVM
(KASAN, LOCKDEP, DEBUG_OBJECTS_TIMERS, DEBUG_OBJECTS_WORK) across 200
nfcsim module load/unload cycles with active LLCP links and against
tools/testing/selftests/nci/nci_dev (8/8 passed).

Fixes: c7aa12252f51 ("NFC: Take a reference on the LLCP local pointer
when creating a socket")
Fixes: 40213fa8513c ("NFC: llcp: Add cleanup support for unreplied SNL
requests")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo (University of Electronic Science and
Technology of China) <luob87709@gmail.com>
---
 net/nfc/llcp_core.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/net/nfc/llcp_core.c b/net/nfc/llcp_core.c
index 74bf817..32530a2 100644
--- a/net/nfc/llcp_core.c
+++ b/net/nfc/llcp_core.c
@@ -173,15 +173,15 @@ static struct nfc_llcp_local
*nfc_llcp_local_get(struct nfc_llcp_local *local)
 static void local_cleanup(struct nfc_llcp_local *local)
 {
 	nfc_llcp_socket_release(local, false, ENXIO);
-	timer_delete_sync(&local->link_timer);
+	disable_work_sync(&local->rx_work);
+	disable_work_sync(&local->tx_work);
 	skb_queue_purge(&local->tx_queue);
-	cancel_work_sync(&local->tx_work);
-	cancel_work_sync(&local->rx_work);
-	cancel_work_sync(&local->timeout_work);
+	timer_shutdown_sync(&local->link_timer);
+	disable_work_sync(&local->timeout_work);
 	kfree_skb(local->rx_pending);
 	local->rx_pending = NULL;
-	timer_delete_sync(&local->sdreq_timer);
-	cancel_work_sync(&local->sdreq_timeout_work);
+	timer_shutdown_sync(&local->sdreq_timer);
+	disable_work_sync(&local->sdreq_timeout_work);
 	nfc_llcp_free_sdp_tlv_list(&local->pending_sdreqs);
 }

-- 
2.43.0

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762659;
	b=lLYYj9L/JdgMjCNNiTda2dzfYq14JRmLHgGpEXoQJQeYoANHUWseV3fTBG7iEkTkGWIG
	 iGonevCKyPnHG5pV3nBxSaKGgoocZRa5A730/XzQQfhAtcA0PqGIMyWBjJXtOXMKP/XGw
	 PS9D2tlqWi3o8LLcaCaeW+jK03v4sPWx5uSyDbIHZ96K1l0zqawEVPDtcpvfnbIl0hvAC
	 WmNGdmCOlko/DwrACPX/RgsdpS+3EfoHhUiLXVhK47P1CcnT/Nkei8c6x/BTOgmnImWLJ
	 t2KgsiGAlBdy0Dvo5GNfmqE5scWumOMndPMDGbG8b9GECem4/haosN7hUwQ4vuGedvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wrP2E3z0hTAU7vswF7rFe1t0eTB3PNos8mTyb5Haiig=;
	b=2/QI0g6oP4Kx/yKej89YHwSJR4PskF3chix51R9ygW8YAa3Iq0vV8dVvr8n6XzTXwkto
	 mi1z5wi11Id6tHrOVZb75GAtiKiabuXFhAKvf2wHKztQIK1uokJUydHt9XsclP825v27q
	 gDb8Abc4K8Gy5cDs4FyyA0f7U7+NbwoSLsKypv/RUf9GtZ/VmXkNxwBXjpcSJbeH1MG4n
	 5qacN8MdtX7PkziYOa7wl8m9gXq/IFYVReficFBMFnCtBCvUTA/JB0G8j9z9JiCpsXzZL
	 PTyvLH1pIhMZyG18iK+tmvnHt3n/5exARW2NbkAOqjtj9NFaFtVBCWg3XHxBbn7liIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j7dlv9i7;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2631F606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2631F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j7dlv9i7
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bf48982fa0so6654645e9.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762657; x=1799367457; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wrP2E3z0hTAU7vswF7rFe1t0eTB3PNos8mTyb5Haiig=;
        b=j7dlv9i7JdVXZUhZTk37UfZUWRTtp1uheeEa8OwQaHlDbMWviqpLX2cBJ7ayzVV7mj
         iq9EqrjTqOFWzUT4HN2roO1sluqjQeqJpNcwQ/vI0eo9Nz7/DOmh10j0Dyh2XdnBU3Cj
         VjhNoHzbbklJ3aYgh/S8W3EvcInWnfHTIiDqPk+tbKsEAP5vy0QEEGC/Fph2/StJBcHF
         FLVdF37EBVVGO58wZLuMoTPSKdxInLzDE8YXbS83s+MicfmHOtwoM1sGuomLzN0FdsCZ
         2GaL2y+JWboyS4Y7nwF0cgjdVlPQx9AlH9uqZ0MF6/K/HSnzu4gqVdJ35dUUQgquxu7I
         Kupw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762657; x=1799367457;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wrP2E3z0hTAU7vswF7rFe1t0eTB3PNos8mTyb5Haiig=;
        b=Dp8+faeM9yMccRIVnyGsdGv27M3yA6+m0biQUZT7dc99zU/aKWs+Tm2pYbPBuL1CvL
         pqliMIXSQ1s/CzP4BgaNGfL0UEBIxy5Ohu2PcR6v6jJDbiYQ4kPvwIvFWQQ6SI8xCbFF
         RPZmZ7t9WDkSMMiEmuIOVkic0mjrlCPfxf5DmTQQbvTxbfQkXtVjNVmCwmZ4DoPI1mh7
         NHX4XGSI9GPi8TpA1naeHyqC+DlxiCnkXm7ZYTR38bnx3lqPJqfO3IHASyIoTkbuh+wk
         PX7jYiaB11iQKTvJwpqGh3S4xt/llyba9uP7OKnxVcJSnUMdFzgrZ6BDP7ehbMuMbHXa
         MPCg==
X-Forwarded-Encrypted: i=1; AL+hErExJs1hiPfYHbb9Uazc7nn42MzCTvQIUn+8t8yVPQpXPKt+5NMXT5lB+KcwMmTgWhaKEyV07qQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFY3Dl7arpnL7NayzOeTI7gGKebBf+pb50+zN/OLBVloW1FT5z9
	81p0JX0fl3qI2NHQ9cWsSgIMbkOZ0arL/uR5uxwqWWx5Js3VVfx1i3YO
X-Gm-Gg: AZFdTZdsDzC6o1+vCDNBJnwCjUqibcFZ6NCr1bNBhGN2GlWgSKPiuHYkUlQZ02rmPeZ
	1dP+OZY0EvFVMNnjgIvDW/TE3yjpzbx/ke1MDGGqNzcXD6mIzbrstvZGTm1pVzkIWRdBLxPIy6y
	wGjUQFKOWEXR3H0lsNkwojjTZeKYyXl4ZM6jI4SsIY6W2OnYyere5Txw2k3vVV1QsZggKu5Yn6g
	gr0sKTWAXdGwbN1ixCYel/hdbJN78XVvo9JGbhmmF0Kzp7kCRMcZN7CTp3Wt6C1ZYNM4yRhWTqQ
	y27BxyRffNWJq8L6fXyw5VY4LppCV+s2I3Shbek/rzZKIpSrtReT0CJK0rntDfqiVZYjzdFWOii
	gfLLAQx5oEjxaGoAhuSq6Z6nTkCrkEqZ76l7S0yhS5jV5q2vwK93SddpqhIbTABKUn7i3iQApFF
	hoyImCJLFSLLhovmOu0qKBYqSQ16qbu3XOaoa3p4Qdfjhsvd+lPBWMt47/myPpJxldYc8Tt4AVZ
	yOwXqCrhTibQ2ReXFkeTStj0yMKhYC8rZYbImpRSd7T1Dj1qB2Kgmj5RTtAA0/f5vyEwjbR8xhu
	hiVf1EeajMNCv+ZkP4jEygnqSK6c8//OCLJuDpw1ehNcrfJaeb3tzGVOoQ==
X-Received: by 2002:a05:600d:f:b0:4bd:d5cd:bebc with SMTP id 5b1f17b1804b1-4bdd5cdbed0mr344256825e9.14.1798762657484;
        Thu, 31 Dec 2026 16:17:37 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm615434995e9.0.2026.12.31.16.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:37 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:17:31 +0300
Subject: [PATCH] misc: vmw_vmci: check the queue index used for the copy
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-vmci-qp-reread-index-v1-1-96500ff40545@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwrCQBBF0a2EGluQrkCIbkUc9OdFS7CN1RoCI
 XtPq8MzuHelAlMUOjUrGWYt+swV7tBQvPl8BWuqJmmld9K1PD+i8mtig8En1pywsKQ+DF0Qd/Q
 D1XQyjLr8tufL3+UT7ojv74u2bQdkQt0oeAAAAA==
X-Change-ID: 20261230-vmci-qp-reread-index-2d6b83b219a8
To: Bryan Tan <bryan-bt.tan@broadcom.com>, 
 Vishnu Dasa <vishnu.dasa@broadcom.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Arnd Bergmann <arnd@arndb.de>, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762656; l=2594;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=cwvUQ2ORV7M5RwaMN9REysEYjAZpZJUX/v7i4El7QdQ=;
 b=5C9m7CubnmmGN8upc1OH0YwG4OBt1cASXGgO2PbkmY/KuNE4uRu8XuQX4bV7CdOSTQ3Newuca
 rEOoj6TWGA3COw2mGWGZtNWHjNdLczTF45XLrptUIWqblCjHM/5EkY0
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

qp_enqueue_locked() and qp_dequeue_locked() check the producer tail and
consumer head through vmci_q_header_free_space(), which only returns a
byte count, and then read the same fields from the queue header again
to locate the copy. The header pages are shared with the other end of
the queue pair; on a host they are guest memory mapped by
qp_host_map_queues(). A guest that changes the index between the two
reads makes qp_memcpy_to_queue_iter() or qp_memcpy_from_queue_iter()
compute a page index past the end of the queue's page array and kmap
whatever pointer is found there.

Check the index that is actually used.

Fixes: 06164d2b72aa ("VMCI: queue pairs implementation.")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Only the host side is exposed, where the queue headers live in guest
memory; on the guest side the hypervisor owns them. Based on current
mainline (f69035c81d). No reproducer was run. Build-tested with
LLVM=1 W=1 and VMWARE_VMCI=m.
---
 drivers/misc/vmw_vmci/vmci_queue_pair.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/misc/vmw_vmci/vmci_queue_pair.c b/drivers/misc/vmw_vmci/vmci_queue_pair.c
index f90d99b141..91296c1319 100644
--- a/drivers/misc/vmw_vmci/vmci_queue_pair.c
+++ b/drivers/misc/vmw_vmci/vmci_queue_pair.c
@@ -2575,7 +2575,10 @@ static ssize_t qp_enqueue_locked(struct vmci_queue *produce_q,
 		return (ssize_t) free_space;
 
 	written = (size_t) (free_space > buf_size ? buf_size : free_space);
+	/* The header is shared with the peer, so check what we use. */
 	tail = vmci_q_header_producer_tail(produce_q->q_header);
+	if (unlikely(tail >= produce_q_size))
+		return VMCI_ERROR_INVALID_SIZE;
 	if (likely(tail + written < produce_q_size)) {
 		result = qp_memcpy_to_queue_iter(produce_q, tail, from, written);
 	} else {
@@ -2648,7 +2651,10 @@ static ssize_t qp_dequeue_locked(struct vmci_queue *produce_q,
 	virt_rmb();
 
 	read = (size_t) (buf_ready > buf_size ? buf_size : buf_ready);
+	/* The header is shared with the peer, so check what we use. */
 	head = vmci_q_header_consumer_head(produce_q->q_header);
+	if (unlikely(head >= consume_q_size))
+		return VMCI_ERROR_INVALID_SIZE;
 	if (likely(head + read < consume_q_size)) {
 		result = qp_memcpy_from_queue_iter(to, consume_q, head, read);
 	} else {

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-vmci-qp-reread-index-2d6b83b219a8

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>


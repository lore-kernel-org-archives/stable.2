Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983092;
	b=SvwJCvqekFJKlOkqoSAjXHlJWYePE6+2ErDIW553PKZTOetDvRz2A9JLIYw3r0mmli7G
	 KtS5iNvX0hD4ZSaYDAav+bXd20q2qYLYh2zRDc5+Egwm3R0irv8hXRYTjSIQyiduhNw8O
	 PrYGPTE7mg8hUuKmfgMn0FPpRSqgXWKzcgSbOXiaNtsLxxRdrk+SBzKn2IYfpnc+gxN69
	 dt9BK1fDBbZnyQfFTUiJMvsJfGFkT2SmpZubRHH/HIYysK4fWPO0Sir2Y4CK3dFQx8SpV
	 pwgNnPNdwjDYUPPY814j/l0EUaYJ9lzNtr8qV7btwyYsnuIxGY5C1GHmAMeMuQ75e7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983092;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nHdPIMF/xPdAKTvR50J8V0EytfGz3+MK3xAWPS80zY4=;
	b=LClPGUesQhGMuKFvwohrgHxF/w4V4p5hVXqulTLGYxpwq06qQ7pAVK1am+5L6uPBqe53
	 iaeGBazg+N8HlcQUzKNZA6PQloQtlco1ZIHRHARm7mQ3iAHULkbW6TBZK8nloMVsCJUob
	 BTrQakoXyQSS41Tb2Erl6IqPmUppdNuosS8lic/g0dyQQrCuP12HZ8gL6QvZoO2RJLrkh
	 SB/C+lefhCxRH9GbjjenZGOpnYV+O/q4ymFLX0kgIV7Fz426mIJ/a9dC4auZeKmdobXaZ
	 xALRcSI1PjOi91LhJcmbYen3epCc28OcnJR2l/t6jNADwcCQh68XYKvnbD5FK8/31vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4XjX+A0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC63606A682;
	Fri, 11 Dec 2026 09:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4XjX+A0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 630251F0093B;
	Fri, 11 Dec 2026 09:58:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983091;
	bh=nHdPIMF/xPdAKTvR50J8V0EytfGz3+MK3xAWPS80zY4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G4XjX+A0ytgUHTzfNpP8bNysAAgOgfmiqpMdM0YhCrjGRGVy63WpGwKB8+9xe9YDm
	 /olCRr3rDGq7Z8Xe3s0P6y+DXm9aBeDo/B1Y+5F9GuSPHZVL2uCc/uSAQcjYkvaoWm
	 0OUwJQR23fFclF7vAI0DmYhzOz4aI0Osce1xxauOVWAVYHV2hnzNWuqQifYeClOzii
	 uA/wa14u05ata8WkPfHFz1k+lOTl4Zw5GVcm00AjSfRvTYl2vbcnzP81JaJ0bm/ww9
	 SZNYerLDcpmFDZ0p5a5qjUmDcCw9PiBy4KdCBKss5daqzxL+/DB5UkCW+yb85iMF3b
	 Lg2dhE6kR8fVg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kristian Hoegsberg <krh@bitplanet.net>,
	Stefan Richter <stefanr@s5r6.in-berlin.de>,
	linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 09/10] firewire: core-transaction: Cancel phy_config_packet on timeout
Date: Fri, 11 Dec 2026 09:55:42 +0000
Message-ID: <20261211095650.3293141-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211095650.3293141-1-lee@kernel.org>
References: <20261211095650.3293141-1-lee@kernel.org>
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

fw_send_phy_config() reuses the static global phy_config_packet under
phy_config_mutex.  If wait_for_completion_timeout() expires while the
packet is still queued in the controller driver, fw_send_phy_config()
returns and releases phy_config_mutex, allowing a subsequent call to
mutate and re-enqueue the active packet and corrupt driver lists.

Reset phy_config_packet.ack to 0 before each transmission so
cancel_packet() recognises the in-flight packet, capture card->driver
once so card removal cannot swap it to dummy ops mid-flight, and on
timeout cancel phy_config_packet via that same driver and wait for its
completion callback before releasing phy_config_mutex.

Fixes: c0220d686b92 ("firewire: avoid memleak after phy config transmit failure")
Closes: https://sashiko.dev/#/bug/linux-013eb8eb-b7e8-418b-8f55-9a50cdb94db3
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/firewire/core-transaction.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/firewire/core-transaction.c b/drivers/firewire/core-transaction.c
index 8d7e0f03aa6a..33e24549774c 100644
--- a/drivers/firewire/core-transaction.c
+++ b/drivers/firewire/core-transaction.c
@@ -580,14 +580,21 @@ void fw_send_phy_config(struct fw_card *card,
 	phy_config_packet.header[1] = data;
 	phy_config_packet.header[2] = ~data;
 	phy_config_packet.generation = generation;
+	phy_config_packet.ack = 0;
 	reinit_completion(&phy_config_done);
 
 	trace_async_phy_outbound_initiate((uintptr_t)&phy_config_packet, card->index,
 					  phy_config_packet.generation, phy_config_packet.header[1],
 					  phy_config_packet.header[2]);
 
-	smp_load_acquire(&card->driver)->send_request(card, &phy_config_packet);
-	wait_for_completion_timeout(&phy_config_done, timeout);
+	/* Pairs with smp_store_release() in fw_core_remove_card(). */
+	const struct fw_card_driver *driver = smp_load_acquire(&card->driver);
+
+	driver->send_request(card, &phy_config_packet);
+	if (!wait_for_completion_timeout(&phy_config_done, timeout)) {
+		driver->cancel_packet(card, &phy_config_packet);
+		wait_for_completion(&phy_config_done);
+	}
 }
 
 static DEFINE_SPINLOCK(address_handler_list_lock);
-- 
2.56.1.987.g2ec0ab4260-goog


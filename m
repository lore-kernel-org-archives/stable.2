Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536398;
	b=Wsekh4Gz5Sdexn2lqeS91K0UwA2b3BxtAI5AW7GFsTigG3zIY1b8p7yxqNdiQxMqOQ4H
	 IdQXLfoXcc9kGhRaidTabtWMkigB4ofsfW4S7/Cc9VGcLb8nF0v/WJX1IwmaP2vcXwYCa
	 gD8JLzbtba5shFZWPAgdTFrBfZEMCgX1O02VwcGnZ1M898NuT27x/6Xyo6b2752wOTl8z
	 NR1thIfQTqdTfebdpgJPGN1bX6mQJwt+rfEc6TYU/65L/EdihbqFSo94F4ATR0ghZXYnF
	 LO6yR6FJwagVJu0nnUT8XSHuqWicqfl+p7QM7eV0i1qw28spkvL4ng0CDFOgmbcAykg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536398;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WfFWE22dFAQMQI08jlMuHgoil9Jqtmjhefx/DmUSuW0=;
	b=unfI93uR0GdvTRChTL4EDYFHtnlE4Qo5CcBupSjhudeo5fKbE6aOTsUQdYZ43uL0FMxQ
	 k1thu0BfNhyyLYXTgN4uPXX6YPDs10OdPlOo8LG4o27+E0HmbCT359HPNUi4yltLp+LJB
	 wtJTDSsW5wzahAmYVIrgC3kdakGBK8SN35txLNkHLpzgZr+uz+UE6M0c+WQXn+AG1+lb0
	 LEBRLYLfqleH8oKTC7Z+sPDC5cMvJT0iSe7SMAZOi5sXB0900iq9t4qregf+dW54HuIg0
	 pfG+UMVCX3CuLhy08O4pUwZfgndfOyVmDRayKlTLc1I5BkSPxFFEQ9SJnyLbG7zVSAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INgfeSs+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1340C606A323;
	Thu, 17 Dec 2026 19:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INgfeSs+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 643CB1F000D9;
	Thu, 17 Dec 2026 19:39:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536397;
	bh=WfFWE22dFAQMQI08jlMuHgoil9Jqtmjhefx/DmUSuW0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=INgfeSs+Frpz/rdvfDPjR8YsYuR1TZYJQ2S8l1+bQJU+EGbHa50bAJ5B1sy9NwbJG
	 ZTPFb7xK6i9juJ+FRfuCoJSRC9QvZfDkv+EXOGLcbIo0rYkmDa0Ne9pRdtoF6EoEyV
	 Po1v6z9z8+IMf/et5Feh2UBWAFH1sskpdAsBJbwpe5xM/j+wLVr4mRog31w86ibIj2
	 rfS3R8DcUs3rJ7//trXT1cUTuMy8hjO8nkmOdU1yU93DYftijewXmV/f+s4CUInQWg
	 eNCyQ2r0+wmicwbU2gFFHYFAoOdekaw1RGUkPooZ0kdSm78m3ObCVBGS1zw7KtH717
	 6rjnoOOZkNR5A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Josef Bacik <josef@bacik.io>,
	Markus Franke <franke.m@sebakmt.com>,
	franm@hrz.tu-chemnitz.de,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [RESEND 5/6] w1: ds28e04: Always allocate family data to avoid NULL dereference
Date: Thu, 17 Dec 2026 19:37:46 +0000
Message-ID: <20261217193849.3686613-6-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <20261217193849.3686613-1-lee@kernel.org>
References: <20261217193849.3686613-1-lee@kernel.org>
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

w1_f1C_add_slave() only allocates sl->family_data when
w1_enable_crccheck is enabled at attach time.  Because
w1_enable_crccheck can be toggled at runtime through the crccheck sysfs
attribute, enabling it after a slave has attached causes subsequent
EEPROM reads and writes to dereference a NULL sl->family_data pointer.
Conversely, writing while crccheck is disabled skips invalidating
f1C->validcrc, leaving stale cached pages if crccheck is later
re-enabled.

Unconditionally allocate sl->family_data in w1_f1C_add_slave() and
always invalidate the page CRC cache entry in w1_f1C_write().

Fixes: fbf7f7b4e2ae ("w1: Add 1-wire slave device driver for DS28E04-100")
Closes: https://sashiko.dev/#/bug/linux-2eaa9a0e-9abb-4060-9da4-7d85a0bb8f0a
Cc: stable@vger.kernel.org
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

Resent rebased onto latest linux-next with Krzysztof Kozlowski's
Reviewed-by tag folded (no functional change).

 drivers/w1/slaves/w1_ds28e04.c | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/drivers/w1/slaves/w1_ds28e04.c b/drivers/w1/slaves/w1_ds28e04.c
index 30fb8415b659..dca64d608ea8 100644
--- a/drivers/w1/slaves/w1_ds28e04.c
+++ b/drivers/w1/slaves/w1_ds28e04.c
@@ -211,10 +211,8 @@ static int w1_f1C_write(struct w1_slave *sl, int addr, int len, const u8 *data)
 	if (!w1_strong_pullup)
 		msleep(tm);
 
-	if (w1_enable_crccheck) {
-		/* invalidate cached data */
-		f1C->validcrc &= ~(1 << (addr >> W1_PAGE_BITS));
-	}
+	/* invalidate cached data */
+	f1C->validcrc &= ~(1 << (addr >> W1_PAGE_BITS));
 
 	/* Reset the bus to wake up the EEPROM (this may not be needed) */
 	w1_reset_bus(sl->master);
@@ -381,14 +379,12 @@ static const struct attribute_group *w1_f1C_groups[] = {
 
 static int w1_f1C_add_slave(struct w1_slave *sl)
 {
-	struct w1_f1C_data *data = NULL;
+	struct w1_f1C_data *data;
 
-	if (w1_enable_crccheck) {
-		data = kzalloc_obj(struct w1_f1C_data);
-		if (!data)
-			return -ENOMEM;
-		sl->family_data = data;
-	}
+	data = kzalloc_obj(struct w1_f1C_data);
+	if (!data)
+		return -ENOMEM;
+	sl->family_data = data;
 
 	return 0;
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


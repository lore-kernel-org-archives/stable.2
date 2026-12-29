Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557452;
	b=4rc3xEQ/I0XdW5sY0a/W/zUGQBUXs5UW5mIhwa+2sw+UpCHSNGLQ2NZUwLc9it8IsipL
	 NURiyWGS4h8lro/etz0IQuEs5anHK04E1qEWSzdLtoAYkHterWOftTyosoBjY5JtFnQiK
	 R81AIzNvBUeJ8rY3d1f8R4aESRNzJxuw6vqtbXiJATHU8Nm4FCH9bE9CERxKv0fVGA41V
	 cU/RrO2BIKdUtsGmdTbk24tylSTTB4uj6J/sEax+cPatsseJ6D3sYonJ7TGxEqdj5Baz5
	 D29uCHmfU+gmIGjDTHVq7Bgb5GZWFxQM1741R3ivLFnP8jSdW9zcA2/wPVyUk8KGr5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557452;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Developer-Signature:
	 X-Developer-Key;
	bh=n11h26tIKBzCsOT0U7XJCicVEupqCmuFjud+ZGGVmZE=;
	b=clnruyJO6fFZlHYgxQufstyoyipLRqMwEGvyqLuq0cUKbcF9pJoBgJFR4hXVUYsvDzQY
	 nkvfxh2Zf+gultV933+VY49heijJiFKke/RcEv6DW6hyEL+WYVjRrqb6+asWkqyhvtKFv
	 zsJKhByn+3TpRUrLLKJguT0YVK3JYWUe2o2J+kj+jD7LhO89VFCK3gWbjOCcC8hhN21Q6
	 HiplYliSgLT6Ac07qCpWHpm4J7zEFxGMvEUWpspYZ7b6FuDrcR8Rm5XAI7y0FGL5JsKRO
	 O5KdC5QtycPMwrVT5HaeZxTG4txHa00VbjUxwBKWPTlqOQ8dL1yKbtybNgdL9GYxuuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Nw0aLhwk;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6vEfBmh9;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81385606A31F;
	Tue, 29 Dec 2026 15:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81385606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Nw0aLhwk;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6vEfBmh9
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1798557449;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=n11h26tIKBzCsOT0U7XJCicVEupqCmuFjud+ZGGVmZE=;
	b=Nw0aLhwklaNOWYP7BqQzezygAeJn+4lyjWB/j9KdoQcSEVgdML4w/YeFJ7x2eVGyyj/rEm
	8JoLFZasqvlYA8eygv1O11FI0xe8LcvEaRYiyvYveJTJQNkQVwQB0hinlZxBsZFwD1Ha1n
	6sBlIwoh2jtEDfKvWFoK5Yz+xhsznOW9SayYjima173v+n333WlFfsJXUJpOi5VWXDcrCx
	JyTP6BP0pygyBhpSikYu2LIU77hWRmxEwTCVBhXjl/OL1FSLIZ5nLgyfKop88NQiCNQpEd
	GRmVNa3LqujDxq/DAi5rBUG26N9sK+uLAmaVQah07fO2nz6dgwwg8LpI0/G2bg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1798557449;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=n11h26tIKBzCsOT0U7XJCicVEupqCmuFjud+ZGGVmZE=;
	b=6vEfBmh9+5R3RRJjdiHaUIaXGvFzYGoTa9Qfon9+398Ixm/5yMANGiguzERh7F8Z3yJhMh
	fZTwQVmTYYFHJVCA==
Date: Tue, 29 Dec 2026 16:17:19 +0100
Subject: [PATCH] um: contain .lrodata within __end_rodata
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
Message-Id: <20261229-uml-lrodata-v1-1-01af7cd4f63d@linutronix.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NywqDMBBFf0VmbcCMD9r+iriIOuoUq3WSiCD+u
 7F1eeDcc3ewJEwWXtEOQitbnqcAOo6gGczUk+I2MGCChUZ8Kv8Z1Shza5xRjzzTOWk0aZZCWHy
 FOt5+tbL6s/X1mxp3JW5DaPHhxt3acZxlA2olhAAAAA==
X-Change-ID: 20261229-uml-lrodata-85415e12a343
To: Richard Weinberger <richard@nod.at>, 
 Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
 Johannes Berg <johannes@sipsolutions.net>
Cc: linux-um@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798557447; l=1396;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=j9rcFYeIRAvjLL3EgQvhImjt/MI+A8frQGZSgxv87XE=;
 b=7eCWS+E2NtFr5ku0gs57A6y4bV/HTa4WLE5e6GszW4wXnuqRp7Uje6mymfEKfEyaGbY2TBYWS
 2nO4g8TfQ3VDoBYy/7XS1Dt9ExJt4moGqpjfTMmFu/DPAX1KGkze4ri
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

Since the new explicit placement of .lrodata means that it is not
contained within __start_rodata/__end_rodata anymore. Previously it
might have worked by accident due to the implicit orphan section
handling of the linker.

This breaks is_kernel_rodata() for such symbols and therefore
kfree_const() for string literals.

Manually override the __end_rodata label to also contain .lrodata.
PowerPC does the same.

Closes: https://lore.kernel.org/lkml/20261228145931-eba2f149-a7c3-4e07-8062-11a0e70d6619@linutronix.de/
Fixes: 779c65ede680 ("um: link .lbss/.ldata/.lrodata correctly")
Cc: stable@vger.kernel.org
Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 arch/um/include/asm/common.lds.S | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/um/include/asm/common.lds.S b/arch/um/include/asm/common.lds.S
index 7b0c6f8a9d4f..9083a0d420b1 100644
--- a/arch/um/include/asm/common.lds.S
+++ b/arch/um/include/asm/common.lds.S
@@ -13,6 +13,9 @@
 
   .lrodata : { *(.lrodata .lrodata.[0-9a-zA-Z_]* .lrodata..L*) }
 
+  . = ALIGN(4096);
+  __end_rodata = .;
+
   .unprotected : { *(.unprotected) }
   . = ALIGN(4096);
   PROVIDE (_unprotected_end = .);

---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261229-uml-lrodata-85415e12a343

Best regards,
--  
Thomas Weißschuh <thomas.weissschuh@linutronix.de>


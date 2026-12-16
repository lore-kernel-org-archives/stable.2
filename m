Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433056;
	b=QrXGnicW4JVlVEU+6iVvxM9xmKYTAaj1iAwrOUY4Nra1foHQf0Y5QBe4x0mZA3qF11TR
	 obvNoUtOGu/NmDjIUsZWnV7DS6Q1vfdDsqpijroHNY/ZV2fgsCL7YtAlhKC5FSsg9RfmX
	 UzuvNecF/Gzlbj9sQtp3T2RhOMv5Ev5b6R5rWsOMZ/PVuVMaXRJpdg13Y1x4UNVeeU/Do
	 A36Z7i1DcvPwe82NEXJKAe2HPAFqyB0qbtFCkY9+bB6S2mdfixFji+6Q4HOIeV4wvHOk0
	 wVYGykxY3X/4JTF/tJ6FYQYMOiysdCnQNE8OZgTG5XguaOyr/GsFDStodLwTOSTChKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433056;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MSfaHKopm5Gz8mUB97CM34EDNGYTM3kVlFTPh8KYB+E=;
	b=28sWGLmbJLzC7DyZ6780USgdzLYsvaExw2U5Gt4Mjdlh2gO3OSFl3FcUZ7J9cOgK/gU5
	 0Z8amOMOMrKS9PJzqqTg9G9nwnuoSbGMl988pmx+k+RPYiCs+OOcfPXR4Z/DNVLeZ8gCI
	 ijwbb5uX4PPk0ZIsixAT4XTzbN1o1zFjqpbDGBkA4cJmLZ20gXjGFaDoazvVS3imVcbZa
	 ens+e5ZTkXuAKLd1Nl/rNz0MX+UEI9LNo2Obx7FFmjuCS28Vey55/IkQ9m+26KQ98ydll
	 nktfzHwMH7M563uo7g7h02zeI+umTQu+GpOmA1zYdrgN9kTmaqWV/rxWvf/V2N27GTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mumNdFKq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF03E606A31D;
	Wed, 16 Dec 2026 14:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mumNdFKq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 262491F01562;
	Wed, 16 Dec 2026 14:57:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433056;
	bh=MSfaHKopm5Gz8mUB97CM34EDNGYTM3kVlFTPh8KYB+E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mumNdFKqRqUl+wNr1JKqEddynFiMorqlvj+JQVTkmcOA6Z2kb06i7kJnNMy02fQf4
	 x5+DbNwHmlu7u/9+wh1O3wK2xe1nyMWffgbZjtiJgRQeAbZIUYevwG+NhxQZHkqPA4
	 f0FHkWtOlsZLgoTVM/g7fOgY2JYh5KJfqexgdxpuAB0q/6PypSjOWPxM4gRx5Q3JY/
	 H/U85xzoNKPuhX9Y9dqY0vFlJfv+WFRs4TQWpom/f06q79YR1zjHp6otUmxF703/xk
	 6oVBkOS47WUPGBCorAvkZBBwmhW+0rU75bfzP49vDfmbvJDwWpI5P+AmY+riaKhjUi
	 6Zuqn0H2wzD2g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jorge Lopez <jorge.lopez2@hp.com>,
	Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 04/10] platform/x86: hp-bioscfg: Avoid integer overflow in audit_log_entries_show()
Date: Wed, 16 Dec 2026 14:55:46 +0000
Message-ID: <20261216145656.2305738-5-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216145656.2305738-1-lee@kernel.org>
References: <20261216145656.2305738-1-lee@kernel.org>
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

audit_log_entries_show() checks (count * LOG_ENTRY_SIZE > PAGE_SIZE)
where count is a firmware-supplied u32.  Large count values overflow
32-bit multiplication and bypass the sysfs buffer size check, and values
above LOG_MAX_ENTRIES (254) exceed the documented 1..254 WMI entry
range (wrapping u8 audit_log_buffer[0] at 256 on 4 KiB systems).

Bound count against both LOG_MAX_ENTRIES and PAGE_SIZE / LOG_ENTRY_SIZE
before iterating.

Fixes: 63e8f906e94e ("platform/x86: hp-bioscfg: surestart-attributes")
Closes: https://sashiko.dev/#/bug/linux-c48f85a6-47d1-4a91-a21e-4b3b833339f9
Cc: stable@vger.kernel.org
Suggested-by: Muhammad Bilal <meatuni001@gmail.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Also bound firmware count by LOG_MAX_ENTRIES (254) per Muhammad Bilal
 - Point Fixes tag to commit 63e8f906e94e ("platform/x86: hp-bioscfg: surestart-attributes")
 - Drop prior v1/v2 Reviewed-by tags (Mario Limonciello, Rong Zhang, Muhammad Bilal) following rework and add Suggested-by from Muhammad Bilal

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c
index d689ee844be2..ad80d62ca9e3 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c
@@ -67,7 +67,7 @@ static ssize_t audit_log_entries_show(struct kobject *kobj,
 	 * The show() api will not work if the audit logs ever go
 	 * beyond 4KB
 	 */
-	if (count * LOG_ENTRY_SIZE > PAGE_SIZE)
+	if (count > LOG_MAX_ENTRIES || count > PAGE_SIZE / LOG_ENTRY_SIZE)
 		return -EIO;
 
 	/*
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


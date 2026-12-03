Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262090;
	b=MdwBza1qzR5ToGJ1dhvefTxj0Ohz4qTI/WrXXCy1sKKfJ9usMWAva4iDiKUziwJWVqVx
	 MWd7u1XyAbtbyW9ByvXOnHDc0M6URH1YsaUw2ja4XgNenDKTxNERou8DgJsWsiiqJ10aC
	 QtSsmG2oW4GwmUJprZmGMAy4gheolBjYUoruTf/jf96RuOSVocn2U4e3/Jx8hyd76alFZ
	 fWy9UaShkCF/WNteSbPR50JeBC0ju03GUmpvsKcI2Jwc/qORAd2mNfBzk4+UtPWqYYHjc
	 XqJVDgKmk4yTOg5kiSku66zvtKOR2hCeeEUUWevLJFqpTzaS+W+0uUckceWXJjtIfQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V0tHf3zico7xpQ0mLfy2n8l2oSYK1SjDXNwDjEz8O6E=;
	b=NvGHVqrvYDbbTDR+NO3SM/lfgz1YEev1QoZDISbHReSfjEGXEqIDM6BDexCwAKBbGnbd
	 kICwGRJQzgbxxIXOoUaNIYa8jnMQ4DW7ACatPYaM25X1o2pbAe+0zHeTJ2T+WgbdkKP6E
	 pJzbDEL+ar9av7kU7EwzTT1yPWjQkO8mc97U76KrpmSDexopdYHqk47IMFaQ8cqHHlxYm
	 WtxzgTRh0OGXZmddYE3xybaOvmtBh+Whd/9rH9G0CqO19K0SfVvSV35FTptYFuJa8A+Jo
	 mV84pA3qCML1B10lHJuGxbWScHUvKrD7b2svIYLazWEOpLvLVEzDNKF1GZ0w/4BpTMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZMuBgIqO;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE72606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 01:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE72606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZMuBgIqO
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so6947239b3a.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 17:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796262089; x=1796866889; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V0tHf3zico7xpQ0mLfy2n8l2oSYK1SjDXNwDjEz8O6E=;
        b=ZMuBgIqOKE07SUJWDRN/nsyQ6LV1Tf3dh6Yz1+IrhHfeVvMXr7OkWGg5NZjqwPNOcl
         WiVHdSnyHXs1cbwY6cfo+0WRpX/1Q/53GZAgnipE4leXaAzlc2eA6ENbc4nuEmHzaZYM
         tO0mshSSDNJdklQaU/3qR8S8BTjN+Shjiarr1F+3vHSDjn3IqAx7YZKfi8ETyU5FVbYz
         vN/XJ0iAvhKMWQgTyGu2KAzes2FO/BfZiLUEL4mczfjLLbnh/ygFwjggTZnSTdMpC1Z7
         s4I0R0uD1F11kj1ygMM3+1Mli3pBXWRrT3s8BCaV5PuFp0QFn6NEGwHFzi+F3rmp80kv
         gXEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262089; x=1796866889;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V0tHf3zico7xpQ0mLfy2n8l2oSYK1SjDXNwDjEz8O6E=;
        b=bJQRy1SOTwhNnsZabEojLcIk4Lo7Z4F6CrtwG4JQ8LRSAIUZwTyRkaf5COcPUNwbcB
         4OaxBmJDYTru8pfBJa+yCBD9mGhvbrmwHKOERgzgqvGhoubXM4YLNcpqtUjDJll7xN/0
         SPIgPlvjKH3Lfm39AwpnFX0/U3tr8g51tn1vUhGoES0BOSPFJHLGT9i0mEOg3PtyF6H9
         E5Igwp08ltGBWOIkxc7hoIn0iHwGHbVCVGgIxcMyTtgOJe7nDe1MstJvFjCNXPWC7Q2P
         nUY8ytyBFH4GzE73t4ZBL7vCoZMa8LZsHXWKjhXGZWfbOJE8gFWe/UTfa2XcRm3GLgeF
         DdKA==
X-Forwarded-Encrypted: i=1; AL+hErEZXntQreo14Pk6RbABxRwpOsMmz26pe6Cf7Qd9v0JmLWc3fxhA2QKqfVybX8DAC5cVJqloTPk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bzTdMNSxkbf1kyjOEmInVMEzBJF5smGnEM5wvdIGmy7Og4Qrq
	mcbKLYfMjtwA7mdFpmrDQksjeiZOup6FUMeXbJCH8eAeI9VZidjnFOQLwliLRz1v
X-Gm-Gg: AZFdTZesnoS0VvmEEPMOtWYZTxhaNMalvzKkG7bzQjkeNOv6yNO7ym8VsIYXeKxaJKP
	jP2UtuyDWfPNLXIflliD6pfm7V7yLhDhex2jM+EWkf3S6k48jEwCzNkM+CLDddJcYzmYdbGgYup
	AmBqElKqjAWg88aTSsNeR/hAbNnyhgvKsPnR6M5yml9izrl6eAIXS21/wM8oXy7Bc8Z2Yv5gLen
	M5SDcV8wKpEjuEIid8LegoRCHwaL+QXd3CTS/aNineiNjRo+38J0ojTMiqjVxWDXWGULv9K+NHw
	18h4cRgDO1KYY/AYTdqUzqOFzeQQ+VA4pGCunKk04ybERlAcdWAIItBQNhyD3kGOH13QjIJjKlU
	An67SPV3SLRXs2XOOv6fHhqooQ66C7C7y76JUtgbkGmEYG9IV9IOan9TRbv0DcG31lyGoPS9zdu
	BBTZeBoDP2DnabPQbmrCHZppoNGXH0eA2khn1NAgf1sktFb8dYz4UBFk06W6i8x5JkdgSqMEgES
	KhltXgI/xlj6q8fvb+zVQn1W9T0YVjupWOzfMEGGLs4kVCCoqWOiPHBIi9XymWDXAEUXlVE+gkS
	MOjW62CnEKX8VoQqT+Os6YI11gLsQk59TwT0bz9H8IMz30EnyojBLn9MFuu4IGtu4H1lfb3UHIf
	EAy6nFObLuhtZjtg=
X-Received: by 2002:a05:6a00:c346:20b0:8dc:aeb3:6802 with SMTP id d2e1a72fcca58-8dcaeb36965mr532067b3a.3.1796262088492;
        Wed, 02 Dec 2026 17:41:28 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c05fsm22963089b3a.17.2026.12.02.17.41.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:41:28 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] mtd: spi-nor: sfdp: check the length of the Sector Map Parameter Table
Date: Thu,  3 Dec 2026 09:40:46 +0800
Message-ID: <20261203014046.3154332-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The spi_nor_parse_smpt() sizes its buffer from the table length the
flash reports in the SFDP parameter header, and
spi_nor_get_map_in_use() then walks the table with indices that come
from the table itself. Two of those reads are not bounded by the length.

A configuration detection command descriptor is two DWORDs, the
command and its address. If the last DWORD of the table is a command
descriptor, the address is read from one DWORD past the end of the
buffer.

The matching configuration map is returned without checking that the
region DWORDs following its header are inside the table. The
spi_nor_init_non_uniform_erase_map() then reads SMPT_MAP_REGION_COUNT()
of them, up to 256 DWORDs after the header, and builds the erase map
from whatever it finds there.

Reject a table that is too short for what it describes. The other
optional table parsers already check their length. The table is
optional, so this isn't fatal. The spi_nor_parse_sfdp() warns and
carries on.

Fixes: b038e8e3be72 ("mtd: spi-nor: parse SFDP Sector Map Parameter Table")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
Notes (not for the changelog):

- Testing: I have no flash with a Sector Map table (the part on my
  board, an mx66l1g45g, has none), so this is not runtime tested on
  hardware. spi_nor_get_map_in_use() was extracted unmodified, before
  and after this change, into a userspace harness built with
  AddressSanitizer, followed by the reads that
  spi_nor_init_non_uniform_erase_map() makes:
  - a table whose last DWORD is a command descriptor, and a map whose
    region count runs past the end: heap-buffer-overflow (READ of size
    4) before, -EINVAL after;
  - three well-formed tables (a detection command and two maps,
    selecting the first or the second map, and a map that exactly
    fills the table): the same map and region values before and after.
  Built for ARM (aspeed_g5_defconfig) with W=1, no warnings.
- Tool use: found, and this change and its test drafted, with the help
  of an AI coding assistant (Claude).

 drivers/mtd/spi-nor/sfdp.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/spi-nor/sfdp.c b/drivers/mtd/spi-nor/sfdp.c
index a9668c83ac5e..5c3774ffad69 100644
--- a/drivers/mtd/spi-nor/sfdp.c
+++ b/drivers/mtd/spi-nor/sfdp.c
@@ -774,6 +774,12 @@ static const u32 *spi_nor_get_map_in_use(struct spi_nor *nor, const u32 *smpt,
 		if (smpt[i] & SMPT_DESC_TYPE_MAP)
 			break;
 
+		/* A command descriptor is two DWORDs. */
+		if (i + 1 >= smpt_len) {
+			ret = ERR_PTR(-EINVAL);
+			goto out;
+		}
+
 		read_data_mask = SMPT_CMD_READ_DATA(smpt[i]);
 		nor->addr_nbytes = spi_nor_smpt_addr_nbytes(nor, smpt[i]);
 		nor->read_dummy = spi_nor_smpt_read_dummy(nor, smpt[i]);
@@ -805,7 +811,9 @@ static const u32 *spi_nor_get_map_in_use(struct spi_nor *nor, const u32 *smpt,
 	ret = ERR_PTR(-EINVAL);
 	while (i < smpt_len) {
 		if (SMPT_MAP_ID(smpt[i]) == map_id) {
-			ret = smpt + i;
+			/* The map header is followed by one DWORD per region. */
+			if (i + SMPT_MAP_REGION_COUNT(smpt[i]) < smpt_len)
+				ret = smpt + i;
 			break;
 		}
 
-- 
2.53.0


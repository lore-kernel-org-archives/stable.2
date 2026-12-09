Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800093;
	b=KEIomAmL/4Lzp38ywVaU0FSkA+Hb6OL2dBNS8Gk/2/vAHRk10SKAd65dvUZZ7pX23J07
	 rqitQb6m9v1nLlCwoBtpuckHPm1nuqrA6t40SLdoVmP66lHjhY7hzjdwxA+0KCXIksKDT
	 EkQ4uKG9r4eYW4icUoJH6hmns8nnnqvx0hYyyIWpCBOTL1JXkQAXnKbWrbicukYhGilvn
	 TIan++PrvsbOcRxQmhLgRMJRZ8k8XM0vLLpjjop0AD1CM2ne11U5CHiqUD3dZUfJZQ4/8
	 6Wbf59XgzjUy2K1tP/WV1nI62dXxhRReTnD1qQhd2HLnKrjjKNym7HeGeeJGg7ZdHoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=NrLshbYmbcw/BWWO6oivdZ4A1+2E9zRW5Cry0xTmduA=;
	b=wWVBoqQVPJvD+EOIIYO5K0Kqwd2Jx3leAobh+2VCrgglwHQpgoBBJYfbYkntP908yy4j
	 wazJcZG0Db6X1PyBJlSfRHLRF4GpXCmGJDlFgbUAw6LoyNKqe5d1+0TAP+kFwG9iwkMOD
	 yQm+sdMrP/5aOzFujaSbWiflj/w4YT6W61qGIf/01FADg+v0CHjGlsYZqugySNQtoRyKL
	 A3NYKYGb32gHqcbizVJ7OabGCoO7mOjmQ80CmrqRn762L/bI1TzY3EsL0hu/0fHdGiSRj
	 rvhC9w0QyHWiijP7Uy+SCKs8Y3WA5gLcwYiYT+v5RK418ydBlsav1GAveo/pDdtjeBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMSQkEmv;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 308AE606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 07:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 308AE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMSQkEmv
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71ac9e15640so542339eaf.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 23:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800092; x=1797404892; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NrLshbYmbcw/BWWO6oivdZ4A1+2E9zRW5Cry0xTmduA=;
        b=mMSQkEmvaTjL8fl1SQl+Dwtrn8f+RJR2Jl9EbsM5yYWyqiF49Zu3h0JHxCS8OFIaBB
         cc/9yT4oKABBWSeuSL+wk8EEmYRhZMRbO24B4wbN/eQfGG6b4IF6Ou78i+Vp8Pc0BtBp
         keTrWK7ETl57MTHSjz9DOfkcn/JWbuAFWKfx6ozzVZ2e0MvXB9gMoLwj4unXSicUpcEv
         bVwcVDqvO1RNRnTGkgtucZaq0F0ElIVGSfwp8vWyqVfHPQRZFPOEdRsHNTSwQnkV8jq6
         sr2xgjlkaw22e+nfyAnUC5YpeeaPxypxDPYMdEi3YvIiRfex5q6Wdsl8Z/CYYWfbXstK
         S7ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800092; x=1797404892;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NrLshbYmbcw/BWWO6oivdZ4A1+2E9zRW5Cry0xTmduA=;
        b=JkK9RXSjGld2lgydBw/kNkVSPbROQdt0S0BKGzitiMAXm8Unj6BQOzBx6W0gmbkv0o
         3NqwNdzOcv0jsV28eLzHRwyx0R1nX8Dtlst0uw7Q4LPGXUIjIPqEruvZ1pTtgIutgt6o
         FooIWzvURNvAJd1oRdWNVct8ZAYlP74AVqykDEYOKQz8kvE2iYi7UtbjC8/5gE/y1NiZ
         KJq3DUGfnDaqhhMJyoeUyEuHaidbZxohdz7P0VDu8MdlCRIA3h9gRwDmUVWGTXBGhN1k
         N3rIgtlsxUWv4nq3R6YujR7hhHSOY9zGVfb5js6yqm6TK9zr9aO4pC4Z+gW4AQ8XdFph
         yE5A==
X-Forwarded-Encrypted: i=1; AL+hErFOopHrpQginzNxmlbQ/200hjG0VWh7eGfCvqEzDCsG2aEf2Ze8BRvBpf93iETXJ7y6eKaIFg4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nDGsLEcVhElbAP6MkPaLu7SK1oIUhAgDp5jLoYOhB6rSvuOoC
	+4zaRQcSaQgshWmE+jcbXKBJan1CnIcHpCErfl9Jm3KYJMDS9Joeztmw
X-Gm-Gg: AZFdTZfBMSCbp/Wnqt7FwkSmCx0pUruZ8pw/hMh1liIhuGja4sNgZjQqFwHz1wSC5/t
	onG9lAGNxsq0fs5dDmFWgxvDyVOXBNJsCnNUWN6Yhrj2TgIZWaksHjdvpDDE5NShHbbivFqopHf
	3Hvf4vB0RmN/eMizc1gOKu+fqoSnq9t6agn9r84nwTe6G68mC42L0tz47qLzsnpZ+iQo8dK+Bw6
	BHm2BpaiyB+/7W6Ap5zE063UILe9UA6aeAPS7dkhMboae7+yCYlgYaJbuR8fP4iDh1/Km1Gh0cO
	R58l+7XJ+JIg+pXj6Z3zsnS35RwSF4SnVB1A0LH/hDdDqLTFB1fQ6/4sBUxdOWQ8qbHs9G9CWmz
	+rytyu8hPxmguQ3wwHOCxzuIWJKeMt/YYT0dLjEshnyonf60ZDzWEh1+9aVoztDG/ZxHqTsnrB4
	MqYBwCBiqZVvT5LMOugu+4ECixzZ/0NWHawr/Lekc/bW1JojXq3AEJ/UJfwPj3Rat4cWdoqzTHz
	lnroPXyNrcr28J6ib9uUpCzoP2Z6iYTwduMrZoW/BiyUHEYNqcnLyrf3laZUmhH7NXvomBtLOhv
	WEPQtl8VWmDLLGYmDk+LT6zrd0gtfOgKsmhuVeVdimnd+mcjpWBBm6cLTWP/7oUpiycsdCHNVZy
	ULa24w9Yv56Bmn1/IaqnuJEF32YsZMobYhMShwWhVsemG5oLrfrsbA4QhFvWZ52m3POHK4d91kd
	BSLzCZC5PorkhaHFd7PQnFY84kYHKQ144dQKwKvmzefw6sb0rZ5Pivv64=
X-Received: by 2002:a05:6820:2910:b0:716:bbb5:fec with SMTP id 006d021491bc7-71c29c03f22mr1308815eaf.83.1796800092051;
        Tue, 08 Dec 2026 23:08:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9987f6sm1565149a34.25.2026.12.08.23.08.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:08:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v5 0/2] mtdchar: keep data and OOB aligned across ioctl
 chunks
Date: Wed, 09 Dec 2026 00:08:02 -0700
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43PwW7DIAwG4FepOI8NMCFkp73HtAMQJ2FbSAU06
 lTl3QfdYVEvrQQHY+vzz4UkjB4TeT1cSMTVJ7+EUjRPB+ImE0akvi81EUwozpmi6WRnn+mc+9K
 P9GjKiJtO4cuHka6cKqUVKMssup4U5Rhx8OfrhvePv7oQn+hyZeuENQmpjSa4qT4V+aXegOdc2
 5NPeYk/14Qrr8zjYcphVHQtGAYNcOvextn472e3zKSGWcXe0/c9UTwN2g26A2mNuvXg3xNM3ve
 g5htAdY02CnV/68m998B/ZfEaK8C1Urc96L23bdsv+fH8Ye8BAAA=
X-Change-ID: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

MEMREAD and MEMWRITE split a request into chunks of at most erasesize
bytes of data and of OOB, and advance the flash offset by the data bytes
each chunk transfers. Two cases leave the spare bytes out of step with
the pages they belong to.

On SPI-NAND, an intermediate MEMREAD chunk whose spare bytes cover more
pages than its data also reads spare areas past its last data page, and
the next chunk reads them again. Patch 1 stops the spare bytes of each
intermediate read chunk at its last data page, as adjust_oob_length()
already does for MEMWRITE.

An OOB-only request transfers no data, so every chunk of a request
larger than erasesize bytes starts at the same page. Patch 2 advances
such requests by the pages whose spare areas each chunk transferred.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v5:
- Limit the series to the two failures reachable with in-tree drivers.
  Patch 1 is the v1 change that stops the spare bytes of intermediate
  MEMREAD chunks at their last data page. Patch 2 advances OOB-only
  requests by the pages they transferred.
- Drop all other patches and the DiskOnChip G3 and OneNAND
  prerequisites.
- Link to v4: https://patch.msgid.link/20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com

Changes in v4:
- Check the whole data and OOB range, including each concat member,
  before splitting a request. Use the backing page column for unaligned
  partitions.
- Use the DiskOnChip G3 write validator before programming any prefix;
  keep the native DiskOnChip and OneNAND OOB fixes in separate series.
- Keep the OOB buffer on later data chunks of a combined MEMWRITE so
  DiskOnChip G3 cannot use a spare area staged by an earlier request.
- Check each member's writability, NAND subpage alignment and known raw
  write restrictions on OneNAND, raw NAND and SPI-NAND. Limit OOB-only
  writes to one page on devices that require it.
- Use each backing member's geometry even on data-only continuations.
- Keep MEMREAD's returned start tied to main data. After a short read,
  resume the remaining stream at its own offset. If both streams remain,
  require a common restart address.
- Return a concat member's short write to the caller before advancing.
  Stop a mixed write if a retry would program the same page again.
- Preserve ECC errors across clean MEMREAD chunks.
- Link to v3: https://patch.msgid.link/20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com

Changes in v3:
- Rebase on mtd/next and preserve the per-chunk MEMREAD statistics
  initialization in patch 4.
- Link to v2: https://patch.msgid.link/20261108-submit-mtdchar-page-chunking-v1-v2-0-838cf8934ba6@gmail.com

Changes in v2:
- Add a fourth patch to finish requests whose OOB extends past the data,
  following Sashiko's review of patch 3.
- Switch to OOB-only operations once the data runs out, including when
  the original non-NULL data buffer has zero remaining length.
- Advance beyond the final data page when OOB was consumed there, and
  keep raw-NAND OOB-only writes to one page per backend operation.
- Link to v1: https://patch.msgid.link/20261106-submit-mtdchar-page-chunking-v1-v1-0-2973a03531bc@gmail.com

---
James Hilliard (2):
      mtdchar: bound OOB reads to the data in intermediate chunks
      mtdchar: advance OOB-only requests past the pages they transfer

 drivers/mtd/mtdchar.c | 40 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 36 insertions(+), 4 deletions(-)
---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


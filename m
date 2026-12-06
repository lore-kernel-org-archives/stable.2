Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551154;
	b=x+LISkjQmw1Wnkb+aayYV6+8qxtR1rSGkYEBQn2mJ053kHYectzJQGbck3T7B45feO3s
	 omEz22/5fAU+iLcSTEWKopmGKCBkF4D+X0zxUp8Tct5OhGuInho4rSQ6j8VqhmNHpvnFq
	 6juXlcox2Op7bhVJxtIh98ua8kFM06AUr+Vj9oOxA6g58EFRewjTkdzuQ44qQvwtskm1o
	 SUu5L6X553RyFLVheEHEqWwgqWYjUSkDRISfuqchU+ATbJSlkdGW1NjN3DE1NM/pJZH04
	 hyd97ifhCd6M/KKB3NpXa7n2yEvR5XpqpsHPskpWZ4X/rJOzmD+tCT3kUYgEhIDQFFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=2N8H0AGwBtuNk3u13Sui2uUgrPDQKxBtqHF5twktjAg=;
	b=GGmxshz0yk8CnxgmA6NbWEMilm7AgJWwomg0f3xlpQbPQs5kV0eCsgzDq/eJwVUZCc9l
	 F838bDtXwAEFf3lyCvhWhnoK1f4jBDXp1Zgat/hBXo4306DkFF4nrBiMFAfA678uZGyX2
	 v3drUHt12DdDdmQV6SmF2BYdDzJE+KWiSuRFMytALlp2tr546d60PMGLd+tphSGgOMjRm
	 4wkr0xrSX/eSG8FlV/2ohr9om2jLtAfkx7BA64IuqRq7AE0wQVCgjrlk1QOUzZJ2cQFug
	 OFT1XgvShi86RKV5ecAS7sPrbE4Lde5LxsNctZxfGt1fjALJe+qmDDrYpEL9SKFexQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQUoGGZW;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4EBF606A322
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 09:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4EBF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQUoGGZW
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-862b090e3c3so1173140a34.2
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 01:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551151; x=1797155951; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2N8H0AGwBtuNk3u13Sui2uUgrPDQKxBtqHF5twktjAg=;
        b=hQUoGGZWtYWDIZWsjd7S8LRxp4ZwoY1fgAii0u0Yd6qvew/Ea0KnqmmB/BxnJUD/ad
         ALcepwydtA9IJlBGGBp1iovZkDtpXUqFWBML0FUOqUGf96OeLFuv158UkdWUKfrxnzGt
         dsjlZ96wiC2gI0YtH0Xmg8qbYxLRg+DFFeS9wIEDNbFdpqPlBs62obmdSddKvMtx7z0X
         bM8wObNVsaNpGw1jgsEgX+sHcxKAM+ompI1YpSCL6ckWos3m7KizqE+MQAU6s8kDyBx+
         r9ZTG89007dMby7Dk6Xcced3sbQAenGt0RDsp3G5WJjegwLnsDkG+2wlgYHRorJGn1ya
         /0HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551151; x=1797155951;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2N8H0AGwBtuNk3u13Sui2uUgrPDQKxBtqHF5twktjAg=;
        b=Jsl7kTUWADXHEZ1lN906Nt2QykyClAOUVRS7uCNhYyxAgLoARt0E8I7fHosb/LgtM7
         7DePQIImy8TOCSw74kjD49F5T1FtVM4CIWRFLXivEX+wzZaqcgihvy3ujxjv4IqtAZc0
         p4TfCFdK2UZFVf6ikbTPyY66nTfMwuNq7hUfz5Q0dlYLj/d5bd3JUz2grVFNZeYQLDMG
         IawS/6vVz2y6B4SwgoE7PH+JBBnC2DH6CaqjwQhFi+6iOp0RVZTjsjYNfTzyTDh6q6CJ
         9+C4BBr9SZ3LGaxOF70uakPHnisAi2os5EOezLlOTDuKMWToLW8NA8YCXWG0uFJ4RRv2
         g0dA==
X-Forwarded-Encrypted: i=1; AL+hErFLt1fUbPz2K1Yr8CeP8WoV8//dya3PR3EvcJU44xbT1t769ug/xqEopiCr9T6kNuHCDiENEUY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cjv5mJfROixfnUwTBCyo3DtC8ortpV867TTDYbFugZ7pWhxsI
	zYLs4i01xlvTgIRcKa94113rNeoPH6+4W+c3j6fjVzpCYQ2FF0RFf5N0
X-Gm-Gg: AZFdTZfE8pNhK+hjixbKSPdXzLTjifVe0lsh5WKuF2jlDsrdCzgSUT/helFNrdTvfyv
	ok0bqoX8ssFS59ufy3yv/7VLfkpYXpbIZi+H57dy6S6TRsaPdzs33eJ77c1QbODAwXfMMLbLfFp
	KJi8qVXL37RFlDCq+eBdMA3GquXhM8VgHAFwVhg2m+c+bIEi9LaCSWz+C3i9sW4/8r7S71orjfJ
	Nt63aqBYkOIbO2K6Jq5IJitl4+JUN0Ctc8AQt4lQjpfMNs+O8KntJ1+IuFQoBcRekGiWYlBduIk
	bLL2Fz/QCGayz4vFVvGNkd1XWBO5mc7DPWsApFShpbcEFQyVJo0bOgtNRT59thr7rBT06PoAB9J
	MSsYNVCq7DG3/A3z/KCI/e9nZIacgxgwfpacwxfhDRHYHPvHMhKHjDpZmCAC6sCbuxg9P5Co/xH
	Inm32I9ccO4qNXOpPT9C/USHXLPcUTleR1xxjXx+ZCjp1A/ihGVsjracVQzsVwqvulLw/DA5CvY
	Mqy57wI8J1urWIstxair8LmUGHWFHFLKv2kA9fd3QeGZg0krqAf+4P+Xe4Ol4+Gdlbhq5p7+hqh
	9BS6mLaXiVZ4KewyS0RSbKhBmV7trjDI+F2WIuWsel4QIJjfqhDsMH3uAi8JNYpxfU7/Erp4NnS
	XhRAaqocUzOv/ZYxJEpwf8rwd4rtiy7u/X+bgE9Y5c2FQkfnYze+OlL6uditZj7RB9rk50cWpOs
	sRycPkKqhavgLr2vEMrS5UHo5bvf4bgceJjJqmpNGJ/oxR9VQZxroN30Y=
X-Received: by 2002:a05:6830:2705:b0:862:5c87:308d with SMTP id 46e09a7af769-863f89caee7mr7594492a34.25.1796551151529;
        Sun, 06 Dec 2026 01:59:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 0/9] mtdchar: keep data and OOB aligned across ioctl
 chunks
Date: Sun, 06 Dec 2026 02:58:45 -0700
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42S226cMBCGXwVxHS8+YQxXfY8qFz4M4GYxG9ugj
 aJ999iL2m4jtanEze8Zvjn8815HCA5iPVTvdYDdRbf6LPhTVZtZ+QmQs1nXFFNBCBYobnpxCS3
 J5nhAF5VTzLz5F+cntBMkhBRMaKzB2DpTLgFGd71X+P586Iz4ASYVbMnQKgLSQXkzl6ecEOC1+
 UsBjtZVIxvcDiGWv2cX0xre7gPspFT5/17zhxHtO6YwaxnR5tu0KHc+mXWpS687feTJr3k08yS
 TZpQ941qJzzz2m0cx/5rHSn8jE30rlQBpH3m3p5+72rJr6djwscwcz9zsIrS87UajDeGWEugMx
 tww0vbQydEIlnvFtIdfLqQAMFRzSpc4NM3k0ukFgofzaQ1Tc9l0E83SnJ3frs0RKDnFquPxlFV
 VlIdrqh9PaKg+D21XM7G7mffzKOMyZQiQno6yo0Pe/b8BqwevvP0TQbDVjHdm5NoM+Ryeb7cPW
 pu7POMCAAA=
X-Change-ID: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

MEMREAD and MEMWRITE split requests into bounded data and OOB buffers.
Their chunk lengths and flash-address updates must keep both streams
associated with the same pages.

An intermediate read can consume OOB from pages beyond its data chunk.
OOB-only requests do not advance the flash address between chunks, while
a buffer ending within a page's OOB can leave the next operation starting
at the wrong page. When the OOB buffer is the limiting factor, the data
chunk must stop at the same page boundary.

The OOB-limited case was found while testing a proposed BootROM-format
MTD view with 1024 data bytes and 1152 OOB bytes per page. A 64-page
request has 65536 data bytes and 73728 OOB bytes, but the original
65536-byte buffer limit lets the first operation consume all the data
while transferring only part of the OOB.

Reject requests that extend beyond the device before either stream is
transferred. Bound each intermediate chunk to the same data and OOB
pages, and finish any OOB left after the data runs out. MEMREAD still
advances the address returned to userspace only by the main data read.

On raw NAND and OneNAND, check data writes against the subpage size
before programming, and split OOB-only writes at page boundaries.
Check writability and known NAND write-mode restrictions on every
member before programming the first one. Use the backing page column
even after a combined write has transferred its last spare byte.
DiskOnChip G3 can stage one complete spare area for a later data write.
Use the driver's page rules to reject an invalid tail before programming
the first page. On concatenated devices, finish each member's OOB even
when its last main-data byte has already been read.

This series applies after the DiskOnChip G3 v2 [1] and OneNAND v1 [2]
OOB fixes. It uses the DiskOnChip write validator and relies on the
OneNAND fixes for reads with a partial spare area or a nonzero OOB
column.

[1] https://lore.kernel.org/r/20261206-submit-docg3-oob-fixes-v1-v2-0-3b0c523d750c@gmail.com/
[2] https://lore.kernel.org/r/20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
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
James Hilliard (9):
      mtdchar: calculate OOB capacity from the backing page column
      mtdchar: validate the full OOB range before splitting requests
      mtd: concat: keep both streams of an OOB read within each member
      mtdchar: check each member before splitting MEMWRITE
      mtdchar: keep MEMREAD data and OOB on their backing pages
      mtdchar: keep MEMWRITE data and OOB on their backing pages
      mtd: nand: check MEMWRITE alignment and raw mode before programming
      mtd: concat: return a short OOB write before advancing to another member
      mtdchar: retain ECC errors across MEMREAD chunks

 drivers/mtd/devices/docg3.c             |  11 ++
 drivers/mtd/mtdchar.c                   | 216 ++++++++++++++++++++++++--------
 drivers/mtd/mtdconcat.c                 | 119 ++++++++++++------
 drivers/mtd/mtdcore.c                   |  60 ++++++---
 drivers/mtd/mtdcore.h                   |  68 +++++++++-
 drivers/mtd/nand/onenand/onenand_base.c |  25 ++--
 drivers/mtd/nand/raw/nand_base.c        |  17 +++
 drivers/mtd/nand/spi/core.c             |  19 ++-
 include/linux/mtd/mtd.h                 |  19 +++
 9 files changed, 424 insertions(+), 130 deletions(-)
---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd
prerequisite-change-id: 20261204-submit-docg3-oob-fixes-v1-3ac1e192f872:v2
prerequisite-patch-id: f9a0098b4b9ed5ed775a47942b6ee3bd047b4365
prerequisite-patch-id: c57eb30e2678a75aa7dd5683b557a4e22b94c1f5
prerequisite-patch-id: 07fe496f9c338749547a17449ae49d9bb842596d
prerequisite-patch-id: a355a2c8b80a3e5274337309b0053319ba31c927
prerequisite-patch-id: 1c04bb6a01bf3995d7da59b8c8117549d1adebb4
prerequisite-change-id: 20261204-submit-onenand-oob-fixes-v1-10db347cf4bc:v1
prerequisite-patch-id: 5e8c344b71554f2d37c3e3c199a2b9d6f6208118
prerequisite-patch-id: c16f2d9da60d0ea1b17fb4c0147fd35b0635bcc8

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


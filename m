Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862553;
	b=HgxQSKscHGQKFI9oY8lnMuuWoc+TELay27y6JI7NeTzVZpV+G+2Hq0QYn3014E9Eu/ph
	 D/WgAeic4vCrtWJNYlZ87mvsapowy790TbafWi4PAwzZwcfqXJOketRv903QqY2lwq/a/
	 bd9E8AblP422qbl2Ea/btJh0bKrWiQfscRnMnZ8fyt6Ht7fuigYZxv92CSOo86xTAFCle
	 vr5pbiWku8koms6CHK5XhduVHohjBQVh5eoWqUIDx7D1kA7UeVY7eWgGhPJxrZwz6qJ+G
	 TmGHSCi/6M6Ex7zMTlXZRHb+4EmxpH7pnFs4DCF4ZrxAlxoyCg1Gg5jgt0ZSvhZsleQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=KKt8qhfW18zpKp9oNw6UeO6LrvNFpdoW6eUMSSvabg0=;
	b=c/KnnuUv50snX2+xI+srItz31AfXn6JGlYQYgpj4x2FbSct/8VsHUhhXFxh6XCk5wftK
	 tL8ECRPa9ojBCN5Q2Dg2sE0H/1BZvgDiu4Gu4h32+BmwLSPx1CETxq6HTt4y81wOYD0Q1
	 twzEaxbol04EhklQ6DCeFvoxI6iC9sa1wIYTSZLvfu+FQUItl5/WJQ+ZqRQhfG9CqWbmp
	 CPUWVIpEVGB5R8XB4sJwec38uSG+c1dBUsIizbjZttRA5FkAiv7tNK0vlqYRXFCVcJpoH
	 Lp3PuE6VRG8D4ZO6f4772V3fu4Y4HUFSxSTg9nKlKMR9Z9rIflnwXxzU811wFJRoSYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fG/oOMkq";
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7DC606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 00:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D7DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fG/oOMkq
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso933747eaf.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 16:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862551; x=1797467351; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KKt8qhfW18zpKp9oNw6UeO6LrvNFpdoW6eUMSSvabg0=;
        b=fG/oOMkqTZ4i3XuZsoixoKYvPF1Oiu3QqmNJZGZgXnDdq1QPghLUkkeRVy4qJOTSAR
         0kMLvgbVSQK5VsNdQL0WH1+e6aQ+5nCWt1VLH1GnnwKXvrP9HpmJ/eIyYeLFcgnR4RQ3
         iG0TmjKmsuahT3kDKryltWrmFVVrjihVspxLBKuvw6n/4J74gEkSe3cgcN+sJVjjVU3A
         ipEQT3UDoHPI/XAYxHyPfbcHbQ/HwVU1UGq6P/zTlRm24UlSrjv2Xz6/aGfm/5M2jW/7
         2q4zl3o/xROikhx3zbxI16E6ZUBUusAa/CeHQg612D7heSQMklkW3uQREU9QaLHxhd40
         2JtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862551; x=1797467351;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KKt8qhfW18zpKp9oNw6UeO6LrvNFpdoW6eUMSSvabg0=;
        b=z6gnTb18NpjUtNebjV8OST6LAdU4+kOysayKomyJR2kyCRTkhOXW3i2ZY4DVmEEnBd
         WvHOKeNkQmk6pgDpIZdcQjK9d5Xv4LWQSPIZc4t1W0gkCzfjpaVz7Km+njqu9uRfCY6N
         3zy6+ah+KHzqQXRunxsTT/tfH4klS8HLahH93UugkVCDdaN5wQ3D+N5UIg0DsgS4nxNP
         i/QMQl4CMnL9YrD2zLP069GsRSsgerQIRaFQWr8vFYVsFhEeoiKqHnwEpqYisz5GmsXV
         PrGwCQSJwNMLlb2hWQoCOXPJPbO5FuHqKDKGeOp+UwzEoNpOG+iqfHQBcPanO6P7mt92
         bu2g==
X-Forwarded-Encrypted: i=1; AL+hErF+Uf9p1jDIoxAAZfMwgxhh3beeUUN56UJKZ4rdVIoN3HSfsYraZxZe0eUF6O+ret5yv9V+FRo=@vger.kernel.org
X-Gm-Message-State: AB4q+uENEB+E9w2by0yccDP+67sC8H8J47RnmU3NEMI/0+k0j0tz5JF6
	G7zmD0m2w6vXbnkxQoUGyv7Hlii/gV29d4o6OnXg7QGEW/nhonMapSAw
X-Gm-Gg: AZFdTZeb6kr7+DW9Rb7i9Yw+kIzW0ZYwXBzTRy46EaVGm0oiCWYadNdiql3IY14QfBM
	QGLtWx7lk2Isn1RDO5Qmkdxk2YkqtExh1nLwPkgeo0/g2NnQ46GsLgsgFpjcgRiiq5WIitrXNIm
	i0NVFFGoX8F/ytQbURC7jqGYgIzF4E520dTgYfubjQheyDJMa14rKEIfundNhKSRRHpHaY/oFzc
	HTvp1E9OfoLLIcjTVubn2gudcyWJoiaoMd2RI0C6QoRTeB3i/WKyVgTAvVNn5vK6bWPQGCif/EC
	B8Gi+PeAmxrppRgAUmbLnBQUO5AZbwvlpGX7l27d/sf2XIZSztUHwglweFezs0MSTkDoZHwhLc/
	uyJKbBVNYNHMdHSgG621u+3XAdKf1X7bHHZmCViS91kSyJEOwc7sgSvhsyBP5NDv+3aNSvLVix5
	aYqoTN/MaN/Pfr5emllRJron7mUpGreQkq0W9yLZ2oxGVMfjgBGIcEt0+cOtoY1MWJ92be5dszE
	DePBMPwIQChNcAF9tfwG5OhX3L6KvgqPQRk1B7+Oj4wcchqTYe0n3OpB+Yp/wtq/tqiNIDQcYsX
	HIqbmmm5S2+yImQ9lgV4Vy+KI59boXzpeazt8Ls07cf1uUdMT5mV7681XCAoEgzrIImIP4/Hec5
	6ujQNRGdk5gacDSNDHN9LAu3fEYTvqpk/ee9IDIS720NJnW2E4T6nCAlDuAIvtEscVA4hJS0ORL
	XuHQjXWnM+GdHGUcafy5xvHInTiaOHSFIolNPOMYYfHMf+ysRJGILpYfA=
X-Received: by 2002:a05:6808:4fe9:b0:57e:581f:f2df with SMTP id 5614622812f47-57f93b48fb7mr4479894b6e.3.1796862551199;
        Wed, 09 Dec 2026 16:29:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f7fb6959a5sm572096fac.1.2026.12.09.16.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:29:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v7 0/5] mtd: keep data and OOB aligned across ioctl chunks
Date: Wed, 09 Dec 2026 17:29:03 -0700
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XPwW7DIAwG4FepOI8NMCHOTnuPaQcgJGFrSAVp1
 KnKuw+6w6Jc2klwMLY+/1xJctG7RF4PVxLd4pOfQi7qpwOxgw69o77NNRFMKM6ZoulsRj/TcW5
 zP9KTziN2OIcvH3q6cKoUKlCGGWdbkpVTdJ2/3Da8f/zWmfh0di5smTA6OWqiDnYoT1l+KTe4y
 1zag0/zFL9vCRdemMfD5MOoaGrQDCrgxr71o/bHZzuNpIRZxNbD+57IHgLaDhuQRqu9B3+eYPK
 +ByVfB6qpUCuH7d6TW++B/8rsVUaArSXWLeDeq7Zec9+rsmcs6yqJQrCa7z31T09ljyM2nQJjN
 JNbb13XH8GLXdqPAgAA
X-Change-ID: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

MEMREAD and MEMWRITE transfer the data and spare bytes of a request in
chunks. This series fixes the places where the spare bytes can end up
on the wrong pages, be returned twice or be rejected, in mtdchar and in
concatenated devices.

Patches 1-2 make a concatenated device pass each member only the spare
bytes of its own pages when a request continues on the next member, and
keep the ECC statistics of every member it reads.

Patch 3 rejects a request whose spare bytes run past the end of the
device before transferring anything. Patch 4 stops the spare bytes of
each intermediate MEMREAD chunk at its last data page, and patch 5
advances OOB-only requests by the pages whose spare areas they
transferred.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v7:
- Limit a concat member's spare bytes only when the request continues
  on the next member. The member where the data ends, and one with no
  spare area left, again receive all remaining spare bytes and reject
  those they cannot hold, as before. Compute the member's spare
  capacity in 64 bits, and limit the data and spare bytes passed to a
  member in one helper. Following Sashiko's review of v6 patch 1.
- Link to v6: https://patch.msgid.link/20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com

Changes in v6:
- Add two concat fixes: pass each member only the spare bytes of its
  own pages, and keep the ECC statistics of every member read.
- Add patch 3 to check the spare bytes of the whole request before
  transferring anything, following Sashiko's review of v5.
- Drop the zero-spare-byte guard from patch 5; patch 3 rejects such
  requests before the loop.
- Change the cover subject prefix from "mtdchar:" to "mtd:".
- Link to v5: https://patch.msgid.link/20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com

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
James Hilliard (5):
      mtd: concat: pass each member only the spare bytes of its own pages
      mtd: concat: keep the ECC statistics of every member read
      mtdchar: reject OOB requests that run past the end of the device
      mtdchar: bound OOB reads to the data in intermediate chunks
      mtdchar: advance OOB-only requests past the pages they transfer

 drivers/mtd/mtdchar.c   | 57 +++++++++++++++++++++++++++++++++++++++++++------
 drivers/mtd/mtdconcat.c | 47 ++++++++++++++++++++++++++++++++++------
 2 files changed, 91 insertions(+), 13 deletions(-)
---
base-commit: 921ae7b784ed3ffc2960c6d84c6f06e88f068780
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


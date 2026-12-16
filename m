Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417113;
	b=Hy0anip03fXAW4A5glBYKMJJTnoSXZ4J9T7yhSFAi4SzmyIU7lYMgcDKwCIzcbAbmrID
	 sC3MCmCbo5JZiK3PhVWnzOi9jXbf3cOQOsYaAqdYI4P7uJMtZS/up9RlDrJZHKxyjTjnT
	 2l8YyhpBuegBMLN1fg0a+CY39tcyPgX9Xbb7KY1HH6RlB17pi4XXJ+smgTc0TKaf+3CDr
	 wNlRvzEUDc/W3UNKCsOx047+ZtzhJmcXLOCljDLvwpYWhvu9WTeFcSFqLEgotkYpRjtc2
	 6B+hvQMGovsbMjGEMk2QmrOoig5fPhkvYIA+j09cpQrUAti9aRnl30EsMhca06FEYkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417113;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=PTxkb86VAb6Y4aVpiJUAaOgkxnvrGAK3HZ6EziSbswg=;
	b=Ap8FjSQ+C+GNKSF/tdt9LDiTOTKAknv1SuMWedH+sDem0iD/gh5xO41dnSlzHBdAVSC2
	 hipWsl+IKG95R//QbWFBc2jhspeOvrfO1LB/aTogqsxiZWRi5b0MuVKQXVfS5nIAmZMRA
	 jY5bADhWJAUU5HcZ5jTlls6jdpcH/zlqurZVk8MA+kt/aGl6mZjR5pX2MdZJ543vDNf+H
	 CNh2JE0/7fj7iP7S+guaSho5beYm6xJGtj6x4YRGevNky+PCTIeKcEbZL5EKMIf2X4Xnn
	 azlXtyfGg/DfZlHdPWFM5rGujW9XOM+hG04RKDMZsUOdk4hb5z5fVTXOyJaar3soT1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=58WTMW5Q;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D37D606A32E;
	Wed, 16 Dec 2026 10:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D37D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=58WTMW5Q
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jq9FY10LKz4x5TB;
	Wed, 16 Dec 2026 18:31:45 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797417105;
	bh=CS4bLJ2YRPyHZqM0pKOuIe7a0T99N7hwrRLmsmvMZv8=;
	h=Date:From:To:Cc:Subject;
	b=58WTMW5QliqHdjs2j6Db8R4riqLPXtMX74rEE/glgglrBa0q4tD/y6yIk25eSGv9p
	 J7gGaiIsNstuzkJUYlaByqaGLkn1l9j+72mdeHUz6sbIEFbEMwHOplYK9V17ZXgkbt
	 29EKfkVA/xTg05LU5/FdMQ9Z808LYRCgLX5ROzeN8oUuTGSCg0dXy9X+iK3YQ9gMKT
	 0zkyPmOXX6eUJstxNlsPr2d0hAgoRvXk8v3fZaio8EO2FVzhJtyhMxpCw6IIV5WeVc
	 txncr6vmkPFYqi0jO1AGHYnQttukvIlltwe92wXpjxKM8DXoMk1e4Yl5jdvAfIAkT6
	 k1xhHx8oobP4w==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl1.zte.com.cn with SMTP id 6BGAVdXc066317;
	Wed, 16 Dec 2026 18:31:39 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 16 Dec 2026 18:31:42 +0800 (CST)
X-Zmail-TransId: 2afa6b22688e8e1-f1c37
X-Mailer: Zmail v1.0
Message-ID: <20261216183142377rviBoO8N43bMK7K0jQ0Cw@zte.com.cn>
Date: Wed, 16 Dec 2026 18:31:42 +0800 (CST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <miquel.raynal@bootlin.com>, <richard@nod.at>, <vigneshr@ti.com>,
        <linux-mtd@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIDAvM10gbXRkOiBmaXggZGF0YSBjb3JydXB0aW9uIGluIHBzdG9yZSwgbXRkc3dhcCwgYW5kIHJhd25hbmQ=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BGAVdXc066317
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Wed, 16 Dec 2026 18:31:45 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B226891.000/4jq9FY10LKz4x5TB

This series fixes three independent data-integrity issues in different
MTD paths: pstore writeback on device removal, mtdswap discard handling,
and the raw NAND software ECC read path.  The patches are self-contained
and can be applied in any order; there are no dependencies between them.

Patch 1 fixes mtdpstore_flush_removed_do(), which writes each retained
zone from the start of the cached eraseblock instead of its own offset,
overwriting the records after the first zone and writing past the
eraseblock for a partial tail zone.  It was tested on next-20261130
(253f86660c1f); drivers/mtd/mtdpstore.c is unchanged in next-20261204.

Patch 2 applies the emulated swap header page shift to mtdswap_discard(),
so discarding a page releases the intended page mapping instead of the
following page's mapping.  Discarding a range starting at page 0 drops
the header page from the range.

Patch 3 propagates errors from chip->ecc.read_page_raw() in
nand_read_page_swecc().  Without this check a failed raw read can leave
the bounce buffer and OOB holding the previous page, whose ECC is still
valid, and return that stale data as a successful read.

Testing: each patch was exercised on an x86_64 QEMU guest against
unpatched and patched kernels; the individual patches give the test
setup and observed results.  The series applies to next-20261204
(29beb21c21ad).

Shao Mingyin (3):
  mtd: mtdpstore: preserve retained records when flushing removals
  mtd: mtdswap: account for the swap header page when discarding
  mtd: rawnand: propagate raw page read failures in nand_read_page_swecc()

 drivers/mtd/mtdpstore.c          | 7 ++++---
 drivers/mtd/mtdswap.c            | 8 ++++++++
 drivers/mtd/nand/raw/nand_base.c | 4 +++-
 3 files changed, 15 insertions(+), 4 deletions(-)

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874978;
	b=xlvPaB/2GetL6UqM3dx3ZAxc6TLCfANXZVGhvyNfPZWhews96YDD961KC4IkGg9cUcAG
	 SlA9Afky89d3856RewIlHOZlhM7jKrbnp46vtCZosQYPaS0dED1qYn9GpXYJysVtaNRUY
	 5Q9ekaGvykCSrXJYhaRBnZCYO7xKkBQF34Vkc1nx0kTEM7602nFpvINL/nSnQCEr/DUk/
	 G7OTiQMQCAmKy809qt1R3Qbft+KLT78N7ZXeJy/5Vkv3inr+N96zhc9MTUGdrnIB+hyfy
	 uKpr8vBfwDCrIfnKkvtm4MZ5AfKlhR/6PBgKsXcRrtQ56j4FHchv7dP3EuzVMG9GheQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874978;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=wRkOflrKq8kCBwWG3MH5UilteWn2QJStllnhRrPA1yM=;
	b=K9P2Jdbt0nIar9FgXnihGTfwnzqeis73llLXONcVQ2HMchf8VifP//mBz3THaDVxADH2
	 H8tA/wocP0b55mI69bp+87Dr9HDf3uS135h7qUxc++/yfN5xV2APO5YzscSKl4mUAYwmi
	 BY9RHO7Td7X/5HiuxTPCRKV5BT+FvhJ+hMnSqzawii0MDWZSvbMf026WhofI0bBxkYuUz
	 wGtP5RUcd1oPzoh28oFcie09vTGmxRkILFq/KumETd4HUeQ/t51jI+ZUiTsEnUB+sYroi
	 bVHHTE0ZCzg4RpIg8sUl86FzZ1bYlItuUf4QikL43gqztq6JvD/uLz1145g3HgIHIHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hctZco8i;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA71606A31F;
	Sat,  2 Jan 2027 07:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA71606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hctZco8i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=wR
	kOflrKq8kCBwWG3MH5UilteWn2QJStllnhRrPA1yM=; b=hctZco8iNRO3Lo4DYz
	z83iolb0JBQgGMkpx6tlEZQ7RcvMLpYpWIyyzZ/rxaRysibnpj4RHBnChItn7Dr5
	tjM9msuLgFGlrYNeIAp/SFKo7xOOj1n08AtdfsF8jJAAEvXWFntU0t0j8cOUtlHn
	HC6ls4mKGOB1xTUHHiMA54LAY=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD33zE0pzhroeawSg--.27409S2;
	Sat, 02 Jan 2027 15:28:53 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: richard@nod.at,
	chengzhihao1@huawei.com
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ubifs: avoid empty sleb->nodes dereference in GC
Date: Sat,  2 Jan 2027 15:28:49 +0800
Message-ID: <20270102072849.3209870-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD33zE0pzhroeawSg--.27409S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WF1rWw4kCFyrWr48CF18uFg_yoW8CF1fpa
	1rCa4Ygr4rGr4I9a42qFs7trWaqr4kJFZ8Kr15Aa4Syay3Cr4agw18Kw1Fgr45Aa18CF4U
	uF4jgr98Kw4UZw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jkjjgUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC3BXfc2s4pzWs5wAA3v

In ubifs_garbage_collect_leb(), the free-LEB fast path is skipped when
LPT reports lp->free + lp->dirty != c->leb_size. On a corrupted or
crafted image where that LEB actually contains only empty space or
padding nodes, ubifs_scan() succeeds with an empty sleb->nodes list.
ubifs_assert() does not abort execution by default, so list_entry()
casts &sleb->nodes to struct ubifs_scan_node and reads snod->type out of
bounds past struct ubifs_scan_leb, triggering a slab-out-of-bounds read
and type confusion.

Replace the assertion-only check with an explicit list_empty() check
that logs the inconsistency and returns -EUCLEAN via out so the caller
handles the corruption safely (switching to read-only or failing
recovery mount).

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: 1e51764a3c2a ("UBIFS: add new flash file system")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 fs/ubifs/gc.c |    9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/ubifs/gc.c b/fs/ubifs/gc.c
index 933c79b5cd6b..a2c81d728203 100644
--- a/fs/ubifs/gc.c
+++ b/fs/ubifs/gc.c
@@ -537,8 +537,13 @@ int ubifs_garbage_collect_leb(struct ubifs_info *c, struct ubifs_lprops *lp)
 	if (IS_ERR(sleb))
 		return PTR_ERR(sleb);
 
-	ubifs_assert(c, !list_empty(&sleb->nodes));
-	snod = list_entry(sleb->nodes.next, struct ubifs_scan_node, list);
+	if (list_empty(&sleb->nodes)) {
+		ubifs_err(c, "empty LEB %d (free %d, dirty %d)",
+			  lnum, lp->free, lp->dirty);
+		err = -EUCLEAN;
+		goto out;
+	}
+	snod = list_first_entry(&sleb->nodes, struct ubifs_scan_node, list);
 
 	if (snod->type == UBIFS_IDX_NODE) {
 		struct ubifs_gced_idx_leb *idx_gc;
-- 
2.43.0

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113994;
	b=yZGJHlV40HwgjU1R/3Tz+KFKdjEmPTGUAlfL26Sy+dKUcRsicEhWpTAW7KK2sROx7HFp
	 n1bE4FQuNgoJp4AjkQuN+HviIn3oSjIy4Fin7o3mWOX8gRoiFfTITHo9JeCCHFRaXmPG5
	 vNTPwPlFqxelDgYF8JT4rxwlJrirEKv19/2/436P5fHw6Gi2jSrZjNmyIABE6xeJ1vzh8
	 8KZHHu90o2wHeEBHht51zqqDiTCckGx8DVLJt+KTgCnkMZmPWe+zKzE4AHO0lTTxqzLdy
	 oOVhCgOUD4Q4qs4hkXuDLpNBYW1znipLNivOxqUOxK9XDhyJoeNlbIGbJiF1+isfhiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+S8zVbYRRoChnRKuxxLc7MimbxZgxc3ITEIhG+zx1vk=;
	b=yPpwhtlM5DVjC+X14NKzsrS/fYN4J0V0WV/5Pbm+TYW+hfum70UE7DvC50BFTqle6BiP
	 Ap+xurEOVW8Aq9lMTav1ake4iEs0PXy3sA0DevsJJt2BLWPEQQ8POeioZ82Cwn+lGsBZY
	 PYIaZol+ZkHyNWMv+LAtwUBzEvV0oR7pkm32ZxJf4xiD/6iX2LvEMXInASA1r+ngSvm4p
	 wv/S4O5nM6jDlWE15rAphHov5zI8tNBem5/xeMBBerqj0AHx68/xBPYsOv7GfnuinHPMj
	 nrO6AvBsBM2+t0v2zWJrSOvz4FjgDwz8Xik859h+UXEX98lhCbLkpk0LYTknBDhKDJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MiZg96NQ;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80005606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 08:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80005606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MiZg96NQ
Received: by mail-pj2-f1.google.com with SMTP id d9443c01a7336-2ed408b0d0bso64577195ad.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 00:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796113993; x=1796718793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+S8zVbYRRoChnRKuxxLc7MimbxZgxc3ITEIhG+zx1vk=;
        b=MiZg96NQoClBkzTw7Xlg/Oh4UK+TtOQnkesFNNkVlsHzIvk1gAqS2srRq+Ki9NlYzq
         AJAkCVpGxbsEeUuZayXzdrh8jWE6Hom/yATqHdEmJFFojD8pnuxK2j1frHV83FdPFN8r
         GguRaKy1dJAr4vx1js03m8eUlI3SvZRzmgJlIvJUVObzP4wcftGAkjJbuZBLgiKRxN2z
         rkP+PhOzZ12bAfdsQPQenmrausj1rwkjrmrdFeuI471KRtUO+yDJTTANKnklp3WY/nr1
         cvSacj6/U7cNwzK7LXPwC/eqRHH+9PeTI7Va2yGCnisqReRAg5BT13ru6IwT871A7hoc
         RfpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113993; x=1796718793;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+S8zVbYRRoChnRKuxxLc7MimbxZgxc3ITEIhG+zx1vk=;
        b=IPwf09lzWVtVDsPI931m3zGsEoxQJAJ+4yyQr5xgYwItwypJ77rs7lbBd9iNdBFJPa
         HccghxVeJjCkn2T+psZY8JJn190Pz/EUZSLpqGsZb9GZmT9kA3RO3Ff2IQr1UER7cXZZ
         hcbpKZ2Ld9cnROV4GU9I7qIwhhOJ+/pcnhP5rBzFfIYefG2TZwLs/LBshzWLegt6yH4f
         dYuv3Tud1fSf+lsA6Ic7jjaZ3FEtQgepPC07WSx4v1bemzUIgrubDc24lRCC+vm2vBAV
         cG1pBlLDlKrg2RcnMoCOykHa4PMYKDirrRdPNowDpi0kr/fCYXpgq3X/v70AQlorJCBd
         3tmw==
X-Forwarded-Encrypted: i=1; AL+hErEHA+8TDtSfKyc1f49RoIDzV07fUUTJ2nQTt6l11EZwRlcBmagKB6eEhMaHwGY4u/BAUJ+YoOY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UZ5DybgaQrNXs3kcR+sInBAPKl1JuIhji3FEFiXlDBMZouKiE
	PzSuzyp3t1QOh1VvIe4xn3YjEKgE4mQ8FdhLiEDFY4UUimwep43PIvYq
X-Gm-Gg: AZFdTZcquvIsZbzxwJlRT4AATWG3vphozQUpW2VqeoZGLDI7sR9F2gK16GLYtGREajI
	ZTsIF6vRxKPDUHrTWbYPemtywZXkA8irhcDv3Hw2ExZ2KKtmiVfcTY+3XIcbykT/oohHStNbtCW
	4jdgfMMNqwYSHyaQ3yAmxP//+PDw35TU/z/6JUccxHMLLRX6Jg5Wyp4epMJoaeYDC2i7ow0viTg
	3hquvuV7ymqH86IKY/y3F63+gdQzaxFCcJ2UgX+xsVymZHJxrs6LqYlhkpYk1A+9gum/utrZaiv
	JqRmWBoX+v7D5VqC1En6YcbSZ9OKiXhYt6E5qsiRr8uFhXymh8I4sI8a6Cn1kkepCGeUPSepAXs
	2yWr2iIZ/+pqrRKuVR9S3DKMZ6Mo+fppWxzsK/Sokex2YFmU3UA12aHvWeHE90znffkbQSpPTpa
	Hg+LTwzFDVmxNPxtEzI4WSmu5ZxhsZyQvlzI9l0YPrf18TOINnaZhV3J3Pfrs4TER/a2L0wkwwH
	XoJzO2/Ib7IR6+M9aHL6cmxIczv9VnbwHpw9Xqf8fMhE7COEcZKp7uxRRKFTHnzlHy3Tfu8IKiK
	2EALm505botd9Is/eN6h6UoAll090FnwgXGKj4cb5KXEdw==
X-Received: by 2002:a17:903:240e:b0:2ef:f656:2dc2 with SMTP id d9443c01a7336-2f03f14102emr375343345ad.31.1796113992786;
        Tue, 01 Dec 2026 00:33:12 -0800 (PST)
Received: from ThanhNguyxn ([2001:ee0:4101:4a8f:294a:adcf:603c:1c4d])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0742996aesm148404315ad.11.2026.12.01.00.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:33:12 -0800 (PST)
From: Thanh Nguyen <thanhnguyxntester@gmail.com>
To: David Woodhouse <dwmw2@infradead.org>,
	Richard Weinberger <richard@nod.at>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Thanh Nguyen <thanhnguyxntester@gmail.com>,
	syzbot+f9e8c522812e12a70ee5@syzkaller.appspotmail.com
Subject: [PATCH] jffs2: reset unchecked_size on summary fallback to full scan
Date: Tue,  1 Dec 2026 03:33:03 -0500
Message-ID: <20261201083303.521-1-thanhnguyxntester@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

In jffs2_sum_process_sum_data(), summary entries for INODE, DIRENT,
XATTR, and XREF nodes are linked via sum_link_node_ref() with
REF_UNCHECKED, which increments both c->unchecked_size and
jeb->unchecked_size while decrementing free_size.

When an unsupported compatible node type is later encountered in the
same summary, the default branch falls back to a full eraseblock scan
and restores c->free_size by (c->sector_size - jeb->free_size), while
subtracting wasted_size, used_size, and dirty_size from the superblock
counters. However, it fails to subtract jeb->unchecked_size from
c->unchecked_size or reset jeb->unchecked_size to 0.

This leaves both c->unchecked_size and jeb->unchecked_size inflated by
the previously scanned unchecked nodes, violating the space-accounting
invariant and triggering BUG() in __jffs2_dbg_acct_sanity_check_nolock().

Subtract jeb->unchecked_size from c->unchecked_size and reset
jeb->unchecked_size to 0 before calling jffs2_free_jeb_node_refs().

Fixes: 7807ef7ba2a4 ("[JFFS2] Fix summary handling of unknown but compatible nodes.")
Reported-by: syzbot+f9e8c522812e12a70ee5@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f9e8c522812e12a70ee5
Cc: stable@vger.kernel.org
Signed-off-by: Thanh Nguyen <thanhnguyxntester@gmail.com>
---
 fs/jffs2/summary.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/jffs2/summary.c b/fs/jffs2/summary.c
index 4521a7723..94d0ce7bb 100644
--- a/fs/jffs2/summary.c
+++ b/fs/jffs2/summary.c
@@ -557,7 +557,9 @@ static int jffs2_sum_process_sum_data(struct jffs2_sb_info *c, struct jffs2_eras
 				c->free_size += c->sector_size - jeb->free_size;
 				c->used_size -= jeb->used_size;
 				c->dirty_size -= jeb->dirty_size;
+				c->unchecked_size -= jeb->unchecked_size;
 				jeb->wasted_size = jeb->used_size = jeb->dirty_size = 0;
+				jeb->unchecked_size = 0;
 				jeb->free_size = c->sector_size;
 
 				jffs2_free_jeb_node_refs(c, jeb);
-- 
2.56.1


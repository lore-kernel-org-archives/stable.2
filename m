Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118202;
	b=kYOkEVGCf1p4puhYXJALvAREcPhqg5K1FxL1yhly2ubGbYc9PwPV4s+Tp9Q3K5RSmGB/
	 FR5L5RHixjY5mnLZaXDDZCl01dt2I2yxlznelf3EOEKQQSAc6mtGHin7G98gg/IPURndt
	 BZuqhijfC0yv+5n85i/02usb0Sh0zayTTVODchpcQdIHFhDlxODOZWBIuxWG/ssAivjAh
	 AW6zNB8xWMrVgH0fLPiu1vsdUkrTKaFfk6QJT/AhCQ8sikVR/W5Umvkikd8gSfOYJVif5
	 oTZcOLWpO1T3nTAn2q3y088cnmXTiV+ethxhC2qxZuOYTcDJGO/2mDhAm2LM3VIEAzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2OL8qo4FaP9nfItncclpYKKZ8IaoBx6sQtOxKFw77oQ=;
	b=W6d7zzaVgF45rwlL04eLBAC26TJZM/nvw5pkcM+MSGbh3uhDAUOn8ElFXLokz5Rq5q8B
	 rg3YZOvTx/cXoG1dDjgmJ+f//dP4fkrrRZepx7AteLXLrCKNNB23ErfwFgx8vhElHJppn
	 PZDEY5Q/X0tW6PbQJUuRkJmdXbKUkqgN/6vIHWFf/BPpQimJD/H6e0A852PdKPvmuAaJU
	 PUsrKkI6M1GgxK3SqAiu9QfhRu9EMNIdttmUzkScGlWd6LHZ+z3be1hAFiDqL+ZUhhYnz
	 EwB2Bz12Z01G8vriieIHcSCr/1CPIUeB8KAqF8etHcnYPE1Lwrx3LYHvH39TUO0ccbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FRjoT/mo";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D51606A32A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 09:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3D51606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRjoT/mo
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso11341082eec.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 01:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118201; x=1796723001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2OL8qo4FaP9nfItncclpYKKZ8IaoBx6sQtOxKFw77oQ=;
        b=FRjoT/molRDBGcGwVuGavScpgIQtHJbe7B3Hx+I4B4QEQArASg7a3sd/SC9fQPw1mJ
         ApoJfHBIejUbisq+IINlwB4C/fO14NPw7HSdFl+p7d7rQpYXC2IwfVxE+uhLMQUVgzT2
         9argd5fi4n3Z12O6A14/OguFEuJJaNNL5ymxXQrlyUuw4mom/R0DQliFp+SDkcleKiUJ
         aGqKKTGFyMldfnJPN+UCXSW4QxZ1DpkuemRrUrTw1zMuMKAam8I9jb/+wLPAtyg7/Q91
         FPaBllvkoseR/bXTrwyqf7a7YqDAg8tm/EJBRfL+3K0vL22C62hWCs3VNgaiFj0hZNUk
         DmNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118201; x=1796723001;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2OL8qo4FaP9nfItncclpYKKZ8IaoBx6sQtOxKFw77oQ=;
        b=f6/b28IwIWVXCg5S6zpcprIAOL4xDI0RMPTkZjSnRlTBbqZSxhAxDYTfuyp6U9ZDOj
         9rOQVV+IbTqSBHAh2Yfrd7M2fBsxPQI4rl3b3SiaP/daxIMK9wv9tiX7TCQE62C7qcmd
         3F45COftOTtq4g67kzq2DolQZRAYmGC1ZLUlisVMepYT3M2vbKVZiytkIbeqEtlylNq7
         ZA/818IEHbzISdStfGMZGDOgjUwT2rhbybyP8HfiyqzxolQjzIUErr8fzxC4k3jP3W9N
         lrDxSo9pNDhwPatpxa0G4UC8L5p7L32Wpd0E8jhDFeC6BP5ew9kx70y0sLrMN6xsze4x
         etmA==
X-Forwarded-Encrypted: i=1; AL+hErHeEwAauw3rM828cXF97BdZFjESFQQU73RSBMeZUIH8nyq20aLYuwZwGYxFhb2uzYLkX/uFotA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BtlxxjvcoG6XB8e9/mmVRurAM7H1CapJuL/rSMayMRWjKtZbu
	A1swQHdxPLIpDe6p+zsMK0VomjTKmBi/ns9q+5eS/s7iYtEatMlrz28F
X-Gm-Gg: AZFdTZciPOB3xDH5dOmwGH+c0rzz83CjE1btN/6CkhIqDTB25HJ+ZS5P6ysmxqsxwnV
	6ZvzmD9lNF0/gRr2ndVQ2cpKrGB2vpITqLYhH8u4uHHZ6nv7UHqMFLNhwh2Kj6MI5i8fkq1phz1
	UIzRxWwP8kccANtIXXmkpCZXChSwbsWCzdCItsR9OLrEItMJF3DsNdWedX5cgAxrMjEzMV3IWzw
	xMoa1qw5SgZdNjKq5/2fJgAP3o0mtwMQ/ESJId7yaFxupnZK5X2FCyXbcXhdo4Mtmtgba7Z+/T2
	48NbheG0SAAuyF0+tn0oKOC4AfHZIIQOP55ntO/4EgMGQ+0pZmq0fPugJ1cNU2Hs/JobCmfwnkY
	7zGxHLiGIUR7UWw8kenChMI1CHnsUXmKslennYIGRieqZdHoquDMMnhwjqUL8J5DGHdh1bT/1mw
	4Y1920e1i3VcxdmQtfy6n4RgBI9wW70IZ6NDouHiFQrdjUB8s91j12caDJ929c/PeM7mi23VKNP
	z13AlHMA3rgPU3C66uP8UkvUhtYgn5at5XZHe9LFXmdfNoNQ9FehYzjuvpel2qBfVLj+TU3oyBc
	XGdq1xyFi7Os7gJlx4imW5BGjBJJNZwv8W/D5GXFWKjkOrHJAdiT9XHaiy5U59+N/XUgMqVC+qY
	UZmr36UNeS6cXwa26GrheHhZKo5uN
X-Received: by 2002:a05:693c:41d0:10b0:386:b950:6ed with SMTP id 5a478bee46e88-386b9500827mr25107368eec.38.1796118200881;
        Tue, 01 Dec 2026 01:43:20 -0800 (PST)
Received: from localhost.localdomain ([2601:646:4300:d042:f49c:45c4:c676:a80f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm49142650eec.2.2026.12.01.01.43.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 01:43:20 -0800 (PST)
From: Ozgun Kultekin <ozgunkultekin@gmail.com>
To: Coly Li <colyli@fygo.io>,
	Kent Overstreet <kent.overstreet@linux.dev>
Cc: linux-bcache@vger.kernel.org,
	Ozgun Kultekin <ozgunkultekin@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] bcache: check the btree node size before reading it
Date: Tue,  1 Dec 2026 01:43:15 -0800
Message-ID: <f18691b28b1b51b8add180e6f80cd79ec710eb89.1796081695.git.ozgunkultekin@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796081695.git.ozgunkultekin@gmail.com>
References: <20261128033609.42213-1-ozgunkultekin@gmail.com> <cover.1796081695.git.ozgunkultekin@gmail.com>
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

bch_btree_node_read() sets the bio size to KEY_SIZE(&b->key) << 9 and
maps it onto the node buffer, which holds PAGE_SECTORS <<
b->keys.page_order sectors.  The bio itself has meta_bucket_pages()
bvecs.  Nothing checks that the key fits in either of them.

page_order comes from btree_order(), which is ilog2() of the key size in
pages and so rounds down.  A key whose size is not a power of two pages
is up to twice the size of the buffer.  __bch_btree_ptr_invalid() only
limits KEY_SIZE() to the bucket size for pointers with a device index
below MAX_CACHES_PER_SET, while the read always goes to c->cache.  So a
bad size in the btree root key in the journal, or in a pointer in a
parent node, makes the read run past the node buffer, and
bch_bio_map() can run past the bvecs of the bbio.  This happens before
the node checksum is checked.

Fail the read with a cache set error if the key is larger than the node
buffer or the bio.  Nodes that bcache writes are c->btree_pages pages,
which always fits both, so they are not affected.

Fixes: cafe56359144 ("bcache: A block layer cache")
Cc: stable@vger.kernel.org
Signed-off-by: Ozgun Kultekin <ozgunkultekin@gmail.com>
---
 drivers/md/bcache/btree.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/md/bcache/btree.c b/drivers/md/bcache/btree.c
index 27a129d47d0a..86bf08b3e6de 100644
--- a/drivers/md/bcache/btree.c
+++ b/drivers/md/bcache/btree.c
@@ -248,6 +248,19 @@ static void bch_btree_node_read(struct btree *b)
 
 	trace_bcache_btree_read(b);
 
+	/*
+	 * KEY_SIZE() comes from disk.  Don't read more than the node buffer
+	 * or the bio can hold.
+	 */
+	if (KEY_SIZE(&b->key) > PAGE_SECTORS << b->keys.page_order ||
+	    KEY_SIZE(&b->key) > meta_bucket_pages(&b->c->cache->sb) * PAGE_SECTORS) {
+		set_btree_node_io_error(b);
+		bch_cache_set_error(b->c, "btree node too big at bucket %zu: %llu sectors",
+				    PTR_BUCKET_NR(b->c, &b->key, 0),
+				    KEY_SIZE(&b->key));
+		return;
+	}
+
 	closure_init_stack(&cl);
 
 	bio = bch_bbio_alloc(b->c);
-- 
2.39.5


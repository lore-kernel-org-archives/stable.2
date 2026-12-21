Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839556;
	b=AUY1suXU8xpIIvGeUw7quMd53VctYErwyOPbeZpgxz8g5utwSYolli4ez6mwuuxDAk1j
	 hLsoC9RoMAzEhjS0zFLHplYqG1VbsZ4myw5AZLk9FWAb7X9eU2j5v9ZCiCnKnC3YUBxSI
	 dAKmRa6/txqgEfBAoffJ1e/liGm5HqM8JZD9uJ9acTL4T4yKchNx9ffa9kN9OsTfBNb4H
	 seZmmDGuCnekmvGNrHCAsdMRgu9QtXamxKpT+cJK5L+t4Pv3sIFin+mIaEmm2dKRA2lG6
	 0lrTXtOl6PZJIURh3JOpJZMc41sUA8++niiAylzhAHdTZik2Ehmh3yrxMZ+Djbe/Q/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
	b=qKMCBdL7L+Ig7y0lo4bINI3HNHouD2KGBp+O943SDaXMCkz10BRl0SZ1xtER/JymN/s3
	 15GrG5wmr4PozLgO5je/6G7B63s+GscRqBF5jtwuhWe/AV5aBaj+8yA+qQe8CCmsTV59d
	 ugnzZqXDLpQu9+JpzARRjRRP+5dKyWx/4W3ADGHRvnAcRxbvvZQtLiB8D+ve4KenCjYU3
	 ITwyc6SIjXiZ5j49UJBMvbT2k6i4tC+UamzdS+6fq54/LFTFhEtb5D5YOoJ+WCNU/SDV5
	 MuYAV3QQk5ljj3Xpg6gg4q7zV5TkRlsm+o7es1ZtHX9QB14WmoHx1/yFV5ciW9cWPOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=IFpaEfeL;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D722760A383D
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D722760A383D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=IFpaEfeL
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso471025f8f.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839554; x=1798444354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
        b=IFpaEfeLpBZVxJyD7Ai6w90yD4ZUZP7uje428Dq7LeK5dO0biDRYswaFdvB/VGC4tg
         AjVU9iQBSw6Qd5DlP5H0Vu3CGbNPzHtCBkOEAv3g8y3TrxTRVqTMnjS/Af9In2lXaT4n
         rTutrkbYSUvMLqqgo0Ve8Vta4LtOLbFhaa9TF5HPQXNkrWNl8EsCjRR6UsGCRbyviWgX
         4VrngEU4+ocZwVCgvLaec32ZIVgUaXDPer3CpE8lEJbcn+h+sGfsHuqAjoD4iuaM1FFl
         zMhEOW1oraANETVTlsn6qH+S7DURMbPGyk1sT0rd96eLonuqSsC/MMZCfejpAWhkM9oU
         ITMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839554; x=1798444354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
        b=SjuqCEtiffgMuW0CbcxWjia2oRszRSTVbaeGfiUc7SsslJf7YtV24SPJreKRkLmPwg
         VZZIKTkSzgZphjdvsgjVQxlQAUkIbcRlmPpB2GWFj8jZaJ88EDJliS3L+57xxBonXg4w
         RSLYf6qNzVsgfXwS50ByV7wSZAL0wIfrCA9tonbiGrMIIpaQzjHqHWZZK5zBvtOJ38aP
         V02SvjhH2leU0wNQ+GFkdLVBOX4xL9PbbKxAAEYsiyUgmc7jgGwoBHLhkoN52ijX1pkr
         CO7XVvsU+BkazMCKUEH5aBpFiAVAWcj4JPnr+lWoz6Vy4bRgg7WdJZWWIJESJhoa0PKg
         tPJw==
X-Forwarded-Encrypted: i=1; AL+hErE2kXjalWCPFQvVL5vbDcT8SMDc+tSjJtXBDHRYx1ZgtX7Df4DfO2psWJ0ughSB58PPHIi6S+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNOGbTWDNvVF5zrThmPcqLe8F4r8YI38x0lBUMURByhiO27kv5
	O3VUuPwMZWHgV2eWR/kY25Kmgpu+8fmC9ZFpQ7OqDkT+UN5eOkcA+lLh4sVLdG1RV4qg4O1O4SX
	6zx5tMSw=
X-Gm-Gg: AZFdTZcZgJPAIbbkK4eXHt3ca10/ZZPmCIUQX10NiypLZfBqa521zVfLudQ036lqKAR
	RqrR9UaZC+L/+L74nhkTX+ufAvZ31hZIzHC0STcEwXIkZClwkNasU9rbqtAX+cLYD/zX9v2pVgj
	AK0Cp3IMaw4zH7GDlxqIayK19EAhSZ5hkp//yV7Fg6shEJGwKP0T19cdFvNYWAItdS8WLtoMPqC
	cGisAd5ryYipXagCD4mXDe+Mo+BetXTxDeQpC6md3eg1R3JZ3/RZWpbqNsyuQTZldfd6rKs9QAw
	gHJU3hUATr+KlqtJYXGPm8YoGIldhNH4fbm4mfwIoEirRiSasMU9416bLDc/UKXwhu2sCmssXE3
	hPR5NtMv+iGtHgL7bJDBKf80DvD7zsPDSEegHwS3SA5y24OmUDj5Xm0Ouis0rDzoov17I6Ib/3V
	xsCcXj9dYBgQ3PNgvmhLKUKgNBCzgu/C0H0L6kTFNJ6CSmdEk1QeSFHpZHIPfvThLDcm8Lfd1ot
	oay5qLfPbefZEEDH6PeKKfOL3E1FT7jqSrg39bt+Y+mKuVlLdNFeG144MnTlx124jBafabibzHo
	gFTlbiJysZCHqZS3QlyUz79P4jH0+++slOyHFJqmVFI0nb481c0g35h2JvjDyUyambFZri4vgqO
	UjYmonsBbKP6sim4vEsLT/2NEgYnRPK5NVp9pXIvYbRHcC4u5ug==
X-Received: by 2002:adf:ed87:0:b0:4ef:21d8:f24c with SMTP id ffacd0b85a97d-4ef21d8f42bmr8253840f8f.32.1797839554421;
        Sun, 20 Dec 2026 23:52:34 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:34 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 12/64] ceph: add ceph_find_inode_nowait()
Date: Mon, 21 Dec 2026 08:51:17 +0100
Message-ID: <20261221075220.308494-13-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

Add a lookup of a cached inode that never waits.  It skips an inode
that is still I_NEW, and unlike ilookup5_nowait(), it neither returns
an inode whose instantiation failed meanwhile nor waits for an inode
that is being freed.

The next patches use it where waiting for I_NEW can deadlock.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 33 +++++++++++++++++++++++++++++++++
 fs/ceph/super.h |  2 ++
 2 files changed, 35 insertions(+)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 6b3df6645155..b5ada477f1e8 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -180,6 +180,39 @@ void ceph_as_ctx_to_req(struct ceph_mds_request *req,
 	ceph_fscrypt_as_ctx_to_req(req, as_ctx);
 }
 
+/*
+ * Matches only an instantiated inode, and takes a reference on it
+ */
+static int ceph_inode_match_nowait(struct inode *inode, u64 ino,
+				   void *data)
+{
+	if (!ceph_ino_compare(inode, data))
+		return 0;
+	spin_lock(&inode->i_lock);
+	if (inode_state_read(inode) &
+	    (I_NEW | I_CREATING | I_FREEING | I_WILL_FREE)) {
+		spin_unlock(&inode->i_lock);
+		return -1;
+	}
+	__iget(inode);
+	spin_unlock(&inode->i_lock);
+	return 1;
+}
+
+/*
+ * Like ceph_find_inode(), but never waits: returns NULL if the inode is
+ * not instantiated yet or is being freed.
+ */
+struct inode *ceph_find_inode_nowait(struct super_block *sb,
+				     struct ceph_vino vino)
+{
+	if (ceph_vino_is_reserved(vino))
+		return NULL;
+
+	return find_inode_nowait(sb, (unsigned long)vino.ino,
+				 ceph_inode_match_nowait, &vino);
+}
+
 /**
  * ceph_get_inode - find or create/hash a new inode
  * @sb: superblock to search and allocate in
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index ea6f0af6c86b..ae38cb22f29f 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -1202,6 +1202,8 @@ void ceph_as_ctx_to_req(struct ceph_mds_request *req,
 extern struct inode *ceph_get_inode(struct super_block *sb,
 				    struct ceph_vino vino,
 				    struct inode *newino);
+extern struct inode *ceph_find_inode_nowait(struct super_block *sb,
+					    struct ceph_vino vino);
 extern struct inode *ceph_get_snapdir(struct inode *parent);
 extern int ceph_fill_file_size(struct inode *inode, int issued,
 			       u32 truncate_seq, u64 truncate_size, u64 size);
-- 
2.53.0


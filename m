Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596743;
	b=BtULs9T9OTuZs7dP4mRqB6mWGepmoJm2cPZtKwT7EhKbtNSIm49gHjawLvzOWSdX4D7i
	 gMgIb4KOTRbbcYkyR8igt4LqAoT7VnWXRD2iR47yeY+Ij/ck86YcWq0u+Xvh6e1kft09K
	 EhHsmcq/9eecBlSLgCQKmfrpYrLMZ8hMLyafBpAbQDzfNfX1GrDyrDDtNXeDKF6N9ExoP
	 uy+CpRSqZKE+wih1XLVDTsXZNVoq5iN5MMHECpYY8ZGDGDEhJGu0nKHv6xQ0q3WE7Cv1e
	 kTgZT9/cS90XmnjZtULRDeqWVzRqmlb85uxiT+w63GxDQI8Inn+pTG0G5Jh3MTvQiOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
	b=x7/Au9HOirOU3QKwkPZoYwvhBIzuwiEjz/hLK4/lwFKGZKckPabUZJgG9LVyCyV1BPgs
	 ByY8deCIXcQSsCJXFMEvuua6LoCEfHhrkwdA/RQAsETfd1rMLATKIxC6kfNriRM59h/s1
	 4sEJ8L2+MKsx4QvaAb0JUvTVGQ1eKiYgUPktxPLgtCbvfDQg45EOh6AqC44FVLs3UbdxF
	 UYYJxZ+O6ghxUSuk8sqHdmZZLo91mwAy1+hKislMTG27MrWSkQXgePSCAxndm0KJ5gRR3
	 uU16pgu3dcmy0YijAkXGmvrhUXgvkDf1Em/t1+29PlixYRlDKyTOR3l8KyR1lV5lrUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ik0gnr36;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F7ED60A3836
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F7ED60A3836
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ik0gnr36
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so11316175e9.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596741; x=1798201541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
        b=ik0gnr36liu8dtunaI1w+gFR9Zgf+kpuyMoD/mAfTKUJu4aL2xBQerowLM4XP6RwOF
         6zrfbSV98FTD9cwtAZxYdxEWv//iCPfJbBtjo4tcSus+EVvs/sTJxEmlioS1rgXhvoPf
         7eKPLI9TlnKfUvhOjEsxQ238sJywQTlH+XAs3+phGRM1A0yPNZRnT6y2ncIuZ00Z9dwj
         l+OwVFeJZRdKDrQ9/C2D2GeUyB+wLvDTz+onHU78xAbSrimcsftsdSFkfTgJi2Db/uKm
         A3n8WvOOWUeC3Xr2Pu+x8wix2Tl0yqXYlpKIUb0ZSakpsOw4F4C48QUfx3FGIr7CC2GM
         KefA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596741; x=1798201541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
        b=GUzlHcvRQa25XqDvdlQJu0uVYOrEXQP8ldzBWuTC9lheiDxQWiCkqz0Ticpvm6zzOB
         TibK6c9E2Q2LGRf503rWiE7r0rWQ5EMP6TyED7/4NHj42lwItzj3YFvYapxHa+jUedEi
         2eHnct+2VgRFyydo5DysBAgUEMHZYmHaoQ4GcmAJZcz5ku4qfr+KBI/QiuLyYZjf+YiG
         J/x3IBf/jh5G72/f4yBGH71iVDUPviYakFrrlhvbjuBwrjSuCkmHn/b+1J6i2TjsdC0D
         jKkbVELwPO5O2SYm6nA1FmZLGZbG+KXa0+bcGbXD2Smhg9IsqNnOss8SCAvRBIP6wAhE
         OjMg==
X-Forwarded-Encrypted: i=1; AL+hErEP86x2ukKk9g+I8N1YkegvjxHqYTuh7yGNfi8Bzm9RoLj4xCqK/Ky4C57YYEKk8o+OwHaiC1g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoRGhg8TMW/VlmOM4JVUgSinbgrIV5ys1NCYwL+Qo7EeVOfq0r
	TTeWbOYnCy5IbORHwYu7OrK+5kCzl0oPfgJ6tur19bNX9OJv5DoGm+w1CTKOgMlhw1I=
X-Gm-Gg: AZFdTZeG+TMShi2fwlmmGmmxlnN71hFAeHkltDkjaL42hJbsUQLPty6r7fd357xRG8n
	5dhgrhjdLQ3X9IbesaZF8bSQS2jcqOvD6IDDdl9CcjHfXZVeO3xDYzp2nmEGD/aZELfSiqxxP+J
	imCueNKBt4KK/T9NHZuD0XG0lj5Ceu+EIPRekOq3F4VkN6ZJdoDrx8C7HaCdFO2U/bt2j2h6zoN
	0Zfp9MhPdXYJBNEm4H3tD0LgTPwz8mP+VPtXtS7Ke5C9AlOldPwlUjgizC4oMc4foMLdGR6TAZR
	oATGpNzFJQ/O0jfebnL9SJJRIo1ZDF1SJ4cnd8kDVcPSBXitXOsCFYwMP3kVTrl9VdhGiwS13IU
	2+BzHrkBUD7LA4yEjBtiPn9biBcIoj+wyUy52oDBkbT+P/gpxVBsakgf4tvu/2LhhXt4Xe6UoeS
	nGNfed1dHUuH/hc6dSGmtWvQSFmiz/WyngFM3oPO7LlSIEz3wy2n9APK2zoki3I0QUvVniqFvNJ
	2xqiFnLNn96c3PSNmF66IRpdzQGomdqjrh2mZgDWTS4tf9cjrm9E4aY5fQcs8JqUllqqTOboCOf
	kXKFeFZMFUahPzKF9zLok0/tomu7uK/Z8OjbWnIn04SEzjVF9Bz/D5TGOKamahAQDczux94c6Fv
	lJSxdoLbGHVfmHWt5xVjqMlU3DAnE6UO2ub1fRiOdCfTXYVKD+KM=
X-Received: by 2002:a05:600d:3:b0:4bd:8d8c:26c4 with SMTP id 5b1f17b1804b1-4bd9e0efda8mr70425845e9.6.1797596741407;
        Fri, 18 Dec 2026 04:25:41 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:41 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 11/51] ceph: add ceph_find_inode_nowait()
Date: Fri, 18 Dec 2026 13:24:45 +0100
Message-ID: <20261218122526.3429257-12-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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


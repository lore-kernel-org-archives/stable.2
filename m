Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526814;
	b=dzgDmKjSFGDeQoGx8+yZ1NxjApUM5k1Eul4BvyxJ7r6SS5kXlF928rGlawl8LsglSXSa
	 s5jVBtPBfsm3/XPrG/91+xYlrybQr4WQz2YJdfO57EXuJt7JvqdbXKCx4/ehfDk52Ad0V
	 N9q+O9PY2Wo2kxSAHcQEKIlCg0eceOYCNUl/dp8Yi9VoKAu6g2kf8ifKcQMUW+QIDKTXJ
	 608eKRTUsdazKOUqYrDOPW46wJOFl12qMm9r1v9LFLbDjOhfA9SOzwqCzWh2vf3wteiiL
	 yAujs5HKRKo+dUYDopb88lS4OTOAXxcVUliUVaT87Cua8dilDK/0Oe+eOqhx9vRy3UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
	b=aPV13nlJd71vxDyOmLCWSUGnsV2Fccjy2Hie/GTJB9sciaBMmKEFMSdWQpfwaHxo0gab
	 n/KraDg0Y8EXcbFDF4etHNeESxyVEoVv+dYr8XNEhLBxfiVvEOMxjyJYOP1LFMkjWZ7tC
	 Zl5daUc5JtX64Our5SbYk0F4j3h7/H6ImdPAwfot2616LRIzNq1MVG9C3fUOoAfI5CJ9Q
	 F7xsWaPA/lLfH0QNrYc1MELN9j9wdAvf4UkIPVwlQq+AJX0QwgB4Fbmhee3zR2vyGIgmk
	 Mj+/jH9c6KD1SODsQplVkbR2hGQNspv7+/tpNA6EXuShs4nEe5QpA9RajRMSKGyvKlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="WOmI/KPP";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3521160A381A
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3521160A381A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=WOmI/KPP
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso495666f8f.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526811; x=1798131611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
        b=WOmI/KPPe+29SKX9Hie0eIuQ59E4+vsv07EJbjzQCsIzQFK/K+4gJXA/yNNvOmWfFT
         +BSb+FpkJqa97DQtTCwbx3w7A/hVt3sfaO+7zky9wHxGBtIstyvyehB+zkklnAW0zGB7
         up/NrldqUXW/nZ4OieeAu85002ZmnHk2RCucCPxcX9Lt+XB0NInml50+Lug0nV1zpmoQ
         78CzvuKe8Dr3GidBRFrO6XukOn+2OB9Qc+iSr0/heONZ47mhJQIxNDXLyt2R/fmkx1S0
         W2B78KXZlI3b7e8whtatLbljKriyUOn/2z/RPnuEy3QYUlGOTV3lQoh3XgioGByVa0s7
         H+mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526811; x=1798131611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
        b=agGqc5+wHOPpLpJ+3ZzY1g7dg5D8MlysYIoMqNQoQtpFq39VYNPWtDNdwiAjm2RMsZ
         ShfuxudcIM5mmJQTrgvmxGJU2HX2+GZm2jD0EPX3DuxbhGp4g+A98ky7KPXbgUO+Ja5D
         xuJyzqQ9V3WCIBCnT2XpHXaLwHuu/d4XkTigY8SegWy/bPZfN2didyRFqklWysFBHzSt
         1FLugR7dPS4LzQy/BGWOJNjcFO47L4e8+z3blS9nVzW3Yq9HYw3godcG5jwMnxpdRYci
         R17E8YQGjMcbrGvwiM/XlIPlh2UpN1Yt2TOtPf4rXZ5OFXEo5oH5KvFdRIO0B0Y78r3T
         IKVQ==
X-Forwarded-Encrypted: i=1; AL+hErGBF2oak+CjWFGUe1eFrqfQoGFis8zlVR9r3nv7ywEBWA8Yb7cfYFQe5F4k9m+cN6pm5151lHo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOsV152pVUgJJ0swUoeiYIHIIc3ppV4T0R/O8i4nLlH7F8esFh
	7hK7iZVIF6DxCrHStYmTbyL160doW9T+uTjLPKrbrOUFXkd/D73aa2hOPVnC62L4QpQ=
X-Gm-Gg: AZFdTZeU6tKC/F2cm+h7NT5VMB9fdo1eOrzcmmNVxr5g2g9veB+oqF1Uj5LRdg3Xhul
	C5k3My2I5kqTz9oJkxHHzgjlIVjCjWuWocFhKpBBraWGApgfoxnsDLwucJOHh2WING5FzICj7gj
	cVRfWbwhlSHiggXweiEBfXswaa3twX13p5VAsvpFCyVgST6HnLCZj1mtlvINpJyFxE8NRE05rL5
	PCOkvTxLjnkxeDAg38AFZq8KFzCiE68BdyW3oJtjSwwaAcJ4JmLwYUGn70qrH7yygho+Vm0jL3x
	cGyN/lNG1OqTIkHMql5/8rcAsTWRTqGmJuM2hdr6ayuFk+fOwcEe9d/Z49dvuLqzckAhedzqH7f
	qarxE79nBw1lg1CTRYJwFQXNYS6hUlmO9mmj2AiC5h/gFGbA3MOkF8oo0PTkmbpgVXLIvVn3/l4
	7pOX22H2hbLvC7lB6WlJMVgGMGxx4KIekZJsZMp7NC9oREDsTqyLx5HwckIL+r0UeVLpUEzwG9Y
	d1N/mUI5aakqKi8UDJjwliDrP/ufD9DW+rf5uQwBeZOGXwIdEDojVjbmMUymxEQR0vFGG3Fm/39
	PwASzjxhHgpfvweuWhep2va6CvHD8hNMQ+RwPFxyfv7u1okIaNUsM4pkWYSXxzX1kxQrd8npRI8
	+DlDesDe2GNOFJcArtmCQCT++nXXflep/FtoqPiD6DAcv4fgwYdFKpEjbV0yyfV6Jyj7Cprn2
X-Received: by 2002:a05:6000:268a:b0:48e:bf0:30f with SMTP id ffacd0b85a97d-4ec1e42265emr4496272f8f.34.1797526810965;
        Thu, 17 Dec 2026 09:00:10 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:10 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 09/43] ceph: add ceph_find_inode_nowait()
Date: Thu, 17 Dec 2026 17:59:21 +0100
Message-ID: <20261217165956.2732454-10-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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


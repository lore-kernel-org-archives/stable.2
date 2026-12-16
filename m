Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441159;
	b=mgNbZk9wSQQ/r+Z7UuDNe5HaBN5/yYVK46vXbXiIvTlZ78oUSoB0SRwEioVzAoTigNCZ
	 k+G5tbcgc4AcaZvqaOXA8LaCmRnrfKMcUfxHy2NfvXRAlJwKAv3b+fqpOf1Pmr0j/rzou
	 7NPDKNEds2O1YN67IxR1UK6H2fXyLzsr/Kv95e20nvoe2awOsJVhtOv3eBWb5cj6bwz83
	 Z/UWj+Vs9lHrFpMpn8aYd0zGba63OORt5EGkr9ACPCG3cP1xp21nQ0HQRUqQ4bHKRxpTb
	 fqYd9b3Mw6QQ86nOnnqZzLUBrJtv8S3Ts0CE8clTy6fzG0G8m/hW37o3gB8EaFVdJGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Eq871tOT8KCDknq2fP3ReUG3rNZh2Zs74XV8mUBuiOo=;
	b=xaKBF11Iy/LiDSYd4nN7aYgL3i7VMOmA286RJcueaqM37o1MqjIYpZFhxVagGG3CWYfg
	 lImuXKpzr8LlktB+jKsjKH3/sldfitOZrOxZg9+M076/jH6tjB68TZYgr16sD/9oh8/Fj
	 UDobcAC9GgWxxc/6Pv0TPMpX7lNn7sYdTdjE0GKLEefkv4BXyZsN3wQ4l2Cg4s92NW6+D
	 8vnO6HX3/EWdDE0XhZdUSjY0WXmU84Yjx/V6EXZrC78FW6kgCGfCfwT1J3ORtJZmV3/Tz
	 6BIfnxmQZOg3ryWcaZbptVJXWI2sydXJHfjg2xpb6UaDQlD1e5zAe1QNzlWfcOGcfZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LWi6YRzU;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE10606A693
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEE10606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LWi6YRzU
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc28257948so21738195e9.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441157; x=1798045957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eq871tOT8KCDknq2fP3ReUG3rNZh2Zs74XV8mUBuiOo=;
        b=LWi6YRzUoEedMVPZJVJ971TwkTG1myfxAurCc0oox2ytSt3/GyPmkJjlkdK7sR6aFl
         5/Vy9jqs1dM1OiqYqtib2YGRPUx27N6ngJ60I/DatdFxLMKwoHV+ZO/hl7hadDezpVWm
         o2bMt3yji6oq6qm1b0VMO+bmsHE7ORYD1Y6BJ7OTMo7AkKD97eqEDwDRcCmUonPUgg59
         lhVMBXRAHuKE6rFGM/fOdMsNAi09FHTbD7RYMgFaKIzDHFVkgGe77SatbNNTcvhg1BMD
         dp5kxz6wtPfXz4BjhbVG9R2sSuhnxYJYmqGfaHihV5TU3znS32XA7K3s9KYgXiB05bGS
         j7FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441157; x=1798045957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eq871tOT8KCDknq2fP3ReUG3rNZh2Zs74XV8mUBuiOo=;
        b=t+b9jzDTe4NSCQBvQz+nt8nQZH6cBpH77dRU7jWG/SFNp8xRwQD31BFSUY8jzAh+jw
         1keAO7VHeysPn06u1GUJpd15Bx9BU9pbzXztKhMZKSI6hpfVq+d3zf3t+bJ3CW4McySg
         73tNZKT4dKAEppqWTxg+k2fgDN8Pc91jfpAW8McfpCpczI0v81GzpIZCyt9fnqgXhcs+
         KZq3rVMTNduekRThwffq9GHp7b4pxREuhnNI0Iaqm48zWc5NUay7bTYdjRaK/aBiJ4KZ
         bHFn6CChT4Fcf+FxrIUkeL57sbWFfMMIWhZ/6L3rBgEMC2JiF1RYrDCW9qNcaqBJUjfi
         3KwA==
X-Forwarded-Encrypted: i=1; AL+hErHeNisTxU+yVcib2ce9ujMph4JQcVCS6RnfOR/msk2z7KJD2ut9FaAh5KMcYSgo+ikIlg0qlhs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwaDVcejkcV5xjp50CD6wujtJVY6uMxqxrhFctu8bJJmr/LBdY
	aUAtb61Cxo3iXQjtOw8J0niMuJ08NtVMOBmvzUaQi+wcZW5IyKLbwTxK1QpgNReJ78w=
X-Gm-Gg: AZFdTZcLiRGcwJmz6Af/HbuV7L8jeE1RATDnqtj9LoPalzcltRw0OGpTdAgdjq/igHS
	B3uZ2fkA21WbUgUXh4LbMWuOhvoblPgAQuk+MY0y4EChzPWTeQusimjL8ez17rAvAXzFZoYMCwR
	SB7tjMI256GxOjR7Q651L6mqJLUknej3bBGrvC/32PcY4qUX0eueMbrIoYkuV5q1Ap4i0eTb7n8
	ucpMMKDLlQph0OUV6mjg+112LOSAQ8rdHKpUIMY9Wkusfj6cOq2NhzJ+BH6wStUUj99cTUe69em
	uxIwbUtOmAejZG8YWhY7Ws6K4EPIaZ7xO/+yDZn20v4flLFmHNpDLY/HNhs/SjViEBhhLEh6uji
	REESWCJKzry3rRph/gYO1oQ/S6bhpYi+4CD0ekANb4EiKSt6O9oB0thqVUDBjFy1lRDQ1acA6Zt
	V+QvB8WxXhl8k13UlAV3QEhS3dSo1Ivu6H1MSkQPzIkJ5anXGM96hgKUOp89vT/yqhiK6HunShU
	ExeRphVHKzenkuA8PnTjyGpT6HLF5oLdKzcYfiNPo+8eNO6TisgaX5hI+r8cw0BAqhtJr7TJt8/
	vb1oG1MpGGNSn3ahtZIL6fUh0kVhI/O4vBooyvvXsdi9tD7Ye9hLW0eS9My+Pt6HdO4sHGplLJz
	YyoIoyqbKImMFQpjZGsEBq1FdjFJhkvQ0LmAYWwowlcLYyssEYzuhlnlfmLdQDAmICPILTTM=
X-Received: by 2002:a05:600c:310b:b0:4bc:3b44:deab with SMTP id 5b1f17b1804b1-4bd92e699b2mr63976355e9.29.1797441157165;
        Wed, 16 Dec 2026 09:12:37 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:36 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 04/16] ceph: fail new inodes with iget_failed() if filling them fails
Date: Wed, 16 Dec 2026 18:12:12 +0100
Message-ID: <20261216171224.1546604-5-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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

ceph_fill_trace(), ceph_readdir_prepopulate() and
ceph_finish_async_create() call discard_new_inode() when
ceph_fill_inode() fails for an inode they just instantiated.  That
wakes up lookups waiting for the inode but leaves it hashed, so they
get the unfilled inode instead of retrying.

Use iget_failed(), which unhashes the inode first.

Fixes: 893e456b2c0b ("ceph: don't clear I_NEW until inode metadata is fully populated")
Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c  | 2 +-
 fs/ceph/inode.c | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..058f53e24967 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -754,7 +754,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ceph_dir_clear_complete(dir);
 		if (!d_unhashed(dentry))
 			d_drop(dentry);
-		discard_new_inode(inode);
+		iget_failed(inode);
 	} else {
 		struct dentry *dn;
 
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ab5d556dc3f8..6b3df6645155 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -1832,7 +1832,7 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
 				      ceph_vinop(in));
 			req->r_target_inode = NULL;
 			if (inode_state_read_once(in) & I_NEW)
-				discard_new_inode(in);
+				iget_failed(in);
 			else
 				iput(in);
 			goto done;
@@ -2053,7 +2053,7 @@ static int readdir_prepopulate_inodes_only(struct ceph_mds_request *req,
 			err = rc;
 			if (inode_state_read_once(in) & I_NEW) {
 				ihold(in);
-				discard_new_inode(in);
+				iget_failed(in);
 			}
 		} else if (inode_state_read_once(in) & I_NEW) {
 			unlock_new_inode(in);
@@ -2265,7 +2265,7 @@ int ceph_readdir_prepopulate(struct ceph_mds_request *req,
 			if (d_really_is_negative(dn)) {
 				if (inode_state_read_once(in) & I_NEW) {
 					ihold(in);
-					discard_new_inode(in);
+					iget_failed(in);
 				}
 				iput(in);
 			}
-- 
2.53.0


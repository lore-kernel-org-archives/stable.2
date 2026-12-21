Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839593;
	b=1Kwzy3TWWhE08cCJdGIVZoO+5I/SxTCLEWbew/T2/ed2HPf5qmzxH4qqNUVC4rarYmJM
	 w+k1GJIuW+fslY9eKjdhVhrhK81rd0EpoanG8qetwoj3fHQgoU6f7U375gIG8SrrwL/vj
	 pKmAZHAjm6fnC1nQm+W/BWs/FptD8hV6Veskuyob50u2vJlXsPKEptduYGeO/kHHwHmRg
	 F2bKvI4wUP3SkH7nXNx4sR4gj2yUcFBMmkORNwYgYi/qondcwy2LiqUf+SOi+jwRcEMwZ
	 kS+p+9n1FzBeRab9Aq6gGgd1ZJOLJsX26y4tD5RuVprZFIp/bx7cfsqWXDDMT7A9HJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qffPNiI/E6e2CGyT6qfgG2tUBVYQnfJzzl9+BJtP0t8=;
	b=KwbwiogzrbXUKD4cFLMFsejJ5A/auwdjG9zSNUTqBiUMbJPU2aiGNYFebJJIHzXEw2O6
	 9r1kQqtf9mBc+XOdNB8YOWqZCgKDBab00nNvkIC/TQPcCydtn941dTvzgqsVER9yr0kEz
	 lSA6DiwUS5oYKX1GCS6MHzEwCBI+HpjFxijLSIAnkTdjAUYG5DBMESuMgYfLUuzQnrWn4
	 DI5uzLsm86RFT6KGXTlDPCdsYPUzeaBNiBAJ7gK/CaF9PeFstg9oTbALi0v/s8L3a70NW
	 3BWYYvyWRhglX64N+gGzn7oTkgTnIYG2Xkada5s6dvWP7n97gdQRhDYf8GsRXJdjHOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="gSLb/7vB";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93F4606BBD9
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B93F4606BBD9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=gSLb/7vB
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso36511745e9.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839591; x=1798444391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qffPNiI/E6e2CGyT6qfgG2tUBVYQnfJzzl9+BJtP0t8=;
        b=gSLb/7vBbgdUE7TxNKK8mw0/jypmWkOQLrdTHZMTMT04QuqucLmNCkXZa5et6X0jaM
         9TkNb2XT4zL3llBe7SsBI/cVkG12ZZpB7d3cwwspKiTIKsNTMhXRwZBR1lOk5J6t7rGM
         brNepkr6+dtSH85bix0HmGo3+OCaFCUadfBk4DGVVSE8hhEVPtuXZL/HrfjGjrz6TUrh
         oKCxJcZwaTMVwaCWzsY3FPYefdHf2IVi4svyzin+Ivg32M/bzk5eIlIV4/wiD8rt8Riu
         +HQ7gz7DzWIURqEUmpkT2WDn3KclEdw6bLdeXKTKCDVusSxcC+I2kO3OMWi4Wn+VySkK
         Uz1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839591; x=1798444391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qffPNiI/E6e2CGyT6qfgG2tUBVYQnfJzzl9+BJtP0t8=;
        b=ohSecI8n0V9dQGNgBCp9nJsurNWkJbrW9iZ/3/UFhue1BT2l8PUsaCwSn6J5s3D2Jv
         6Gt2vG/fGew7VIuURjRp6Uu0OtSs8uKGf2Exf9UDXXJbY2NN+pmZuNdrhZzeGw+z42C+
         MyPV74WGfYeV5+PN1dg8E8iDYWAiRWsf0bLiwHhkEm9rUXGAv0kKu25QJH6onnaaPgdT
         hMhKWC3thG1aiRRSF7t79R14WU6s+ZjZY+R+bqc+mRV6JrD2XCMzjuI6q7BmMJh5iZiC
         o8rkn8YUNG7CPoWu3j4/wlsFXT5GAsZtekRlM/vvA4kL5UjZnBTeRhjJAN01wqKNfE+l
         WPvQ==
X-Forwarded-Encrypted: i=1; AL+hErHoIYhsXIISAkHWgXJsKJCh6yXHoCxux+Am6TrPJLstOpGUzCUVci9/XFLlji/F+dlu/26fVSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAbiMo27TAnn7OlSTM48M0+m3vMApkK8R4Q8tbqCmLVYTsWo0r
	xeJCHdYbmon9b1MNX1fZIggclR+crZz89mbK/HZQG1hpAWsG9xuzdVAAaKi1ppctjsM=
X-Gm-Gg: AZFdTZcBUqBVxEAURAkNj7y87Gzf8HVXnJuhPJnTeFWXDjv7nR6IyOLN0Vy6Wf73bNM
	FZUfC6u16vY6guOTwxwg9bFdsnoclA0PX24JD9k73UoVWCcMCJy1eUCGIaVvkhn1zN0yz5a9p07
	2+6ysYcB9pqtfbRzN9u/JlagWOeLAjTs4mmRTUJFQ6+h9PjncpojSjg+K1FxJlhWp2NCnr+ZcgZ
	fz93NAHKuxhR6HnB0yG0Kv0fGlp901Xw8CePi19nUXWLRzn9YBWA+ldKLTxU7MHlzOrljvMM5mf
	N+f3jdr/SCy8cKTHlrwKLPVZb/G1t2D/D4uFzvSdY4XNzSlsnoMLf7z+mX7oE3Db9Z3IAqgAFrZ
	+hIVRVtkPINGXahgHHXVZ+qpOmFl9hIiUyNe7mXA4r8OaK7WUFh5nNcCKyBW9X/tUqVBQ+fkZYF
	BQxsUw686+AFpMsXLoHakj+FZ5qSu2a06fl1RAK0Wint+lu2RraMt05zBpiNtiT/Kg+VJz6DGGa
	MBGDm4lpljVzPhSLj/lRaIDMhnmn1al7RqjWR6st7PZzuzrjE5JKhQgl2iLt/dMX0yeJVlihEfD
	162Wny0l1YtztqZ7ahd6Z/fZI5ceMSXdUtUzDQAddB7nq2ERUFBAX+muF+ZTYNhoHQAkCDvvMTW
	eMeXk2ceh1ooAJ8neiUa1BWC4cUTtllVwt+m+lH2N/SzIC2LjXw==
X-Received: by 2002:a05:600c:8b66:b0:4bd:a4e3:a6bb with SMTP id 5b1f17b1804b1-4bdb256b11fmr98482905e9.10.1797839591143;
        Sun, 20 Dec 2026 23:53:11 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:10 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 64/64] ceph: look up split inodes before taking snap_rwsem
Date: Mon, 21 Dec 2026 08:52:09 +0100
Message-ID: <20261221075220.308494-65-max.kellermann@ionos.com>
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

Since commit bca9fc14c70f ("ceph: when filling trace, call
ceph_get_inode outside of mutexes"), handle_reply() instantiates the
target inode before taking s_mutex and snap_rwsem, and the inode stays
I_NEW until ceph_fill_trace() runs under snap_rwsem.  Likewise, since
commit 27171ae6a0fd ("ceph: must hold snap_rwsem when filling inode
for async create"), ceph_finish_async_create() holds I_NEW across
down_read(&snap_rwsem).

ceph_handle_snap() looks up the inodes listed in a realm split while
holding snap_rwsem for writing, and ceph_find_inode() waits for I_NEW
to clear.  If a split from one MDS names an inode that a reply from
another MDS is instantiating, both workers deadlock:

  ceph_handle_snap()  holds snap_rwsem (W), waits for I_NEW in ilookup5()
  handle_reply()      owns I_NEW, waits for snap_rwsem

Other MDS workers that need snap_rwsem then block until the MDS evicts
the client.

The hang looks like this on a downstream kernel, where handle_reply()
takes snap_rwsem in ceph_handle_snap_trace():

 INFO: task kworker/15:0:5852 is blocked on a mutex likely owned by task kworker/10:1:200.
 4 locks held by kworker/10:1/200:
  #2: ffff8884156bc098 (&s->s_mutex){....}-{3:3}, at: mds_dispatch+0x1c61/0x6c20
  #3: ffff888192a613d0 (&mdsc->snap_rwsem){....}-{3:3}, at: ceph_handle_snap_trace+0x93/0x6d0
 3 locks held by kworker/11:1/201:
  #2: ffff888192a613d0 (&mdsc->snap_rwsem){....}-{3:3}, at: ceph_handle_snap+0x388/0xff0
 ceph: [85157a41-0d37-4e41-934e-bf96345b7ef6 74974529]: mds0 hung

Look up and pin the split inodes before taking snap_rwsem.  Under the
lock, look up only the inodes that were missing, without waiting.  If
one is still I_NEW, drop snap_rwsem, wait for it and retry, so that it
is not filled with the old realm after the split.  The realm changes
are still applied in one write-locked section.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Fixes: 27171ae6a0fd ("ceph: must hold snap_rwsem when filling inode for async create")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v2:
- look up missing inodes again under snap_rwsem without waiting for
  I_NEW, so inodes instantiated during the lookup are still moved
- allocate the inode array with __GFP_NOFAIL instead of dropping the
  SPLIT silently on failure
v3:
- wait for inodes that are still I_NEW after looking them up again,
  with snap_rwsem released, and retry instead of skipping them; look
  up again inodes whose instantiation failed meanwhile
- check the realm info before allocating and looking up inodes
v4:
- skip reserved inode numbers again in the second lookup
v6:
- don't warn again about reserved inode numbers in the second lookup
---
 fs/ceph/snap.c | 86 +++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 74 insertions(+), 12 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 9e8823c1b5f3..c576f977322e 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1053,6 +1053,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	struct ceph_mds_snap_head *h;
 	u32 num_split_inos, num_split_realms;
 	__le64 *split_inos, *split_realms;
+	struct inode **inodes = NULL;
 	int i;
 	int locked_rwsem = 0;
 	bool close_sessions = false;
@@ -1092,11 +1093,35 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	if (trace_len != e - p)
 		goto fence;
 
+	if (op == CEPH_SNAP_OP_SPLIT) {
+		/* the realm info is peeked at below */
+		ceph_decode_need(&p, e, sizeof(struct ceph_mds_snap_realm),
+				 fence);
+
+		inodes = kvzalloc_objs(*inodes, num_split_inos,
+				       GFP_NOFS | __GFP_NOFAIL);
+
+		/*
+		 * ceph_find_inode() waits for I_NEW, which may only clear
+		 * after its owner got snap_rwsem: look up before locking.
+		 */
+		for (i = 0; i < num_split_inos; i++) {
+			struct ceph_vino vino = {
+				.ino = le64_to_cpu(split_inos[i]),
+				.snap = CEPH_NOSNAP,
+			};
+
+			inodes[i] = ceph_find_inode(sb, vino);
+		}
+	}
+
+retry:
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
 	if (op == CEPH_SNAP_OP_SPLIT) {
 		struct ceph_mds_snap_realm *ri;
+		bool wait = false;
 
 		/*
 		 * A "split" breaks part of an existing realm off into
@@ -1104,12 +1129,52 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
-		ceph_decode_need(&p, e, sizeof(*ri), fence);
 		/* we will peek at realm info here, but will _not_
 		 * advance p, as the realm update will occur below in
 		 * ceph_update_snap_trace. */
 		ri = p;
 
+		/* look up inodes instantiated since the lookup above */
+		for (i = 0; i < num_split_inos; i++) {
+			struct ceph_vino vino = {
+				.ino = le64_to_cpu(split_inos[i]),
+				.snap = CEPH_NOSNAP,
+			};
+			bool isnew;
+
+			/* reserved, warned about above */
+			if (inodes[i] ||
+			    (vino.ino >= CEPH_MDS_INO_MDSDIR_OFFSET &&
+			     vino.ino < CEPH_INO_SYSTEM_BASE))
+				continue;
+			inodes[i] = ilookup5_nowait(sb, (unsigned long)vino.ino,
+						    ceph_ino_compare, &vino,
+						    &isnew);
+			if (inodes[i] && isnew)
+				wait = true;
+		}
+
+		if (wait) {
+			/*
+			 * Not filled yet, and its owner may need
+			 * snap_rwsem: wait unlocked and retry, or it
+			 * might get the old realm after the split.
+			 */
+			up_write(&mdsc->snap_rwsem);
+			locked_rwsem = 0;
+			for (i = 0; i < num_split_inos; i++) {
+				if (!inodes[i])
+					continue;
+				wait_on_new_inode(inodes[i]);
+				/* instantiation failed: look it up again */
+				if (inode_unhashed(inodes[i])) {
+					iput(inodes[i]);
+					inodes[i] = NULL;
+				}
+			}
+			goto retry;
+		}
+
 		realm = ceph_lookup_snap_realm(mdsc, split);
 		if (!realm) {
 			realm = ceph_create_snap_realm(mdsc, split);
@@ -1123,11 +1188,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
 		doutc(cl, "splitting snap_realm %llx %p\n", realm->ino, realm);
 		for (i = 0; i < num_split_inos; i++) {
-			struct ceph_vino vino = {
-				.ino = le64_to_cpu(split_inos[i]),
-				.snap = CEPH_NOSNAP,
-			};
-			struct inode *inode = ceph_find_inode(sb, vino);
+			struct inode *inode = inodes[i];
 			struct ceph_inode_info *ci;
 
 			if (!inode)
@@ -1156,13 +1217,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
 			ceph_get_snap_realm(mdsc, realm);
 			ceph_change_snap_realm(inode, realm);
-			spin_unlock(&ci->i_ceph_lock);
-			iput(inode);
-			continue;
 
 skip_inode:
 			spin_unlock(&ci->i_ceph_lock);
-			iput(inode);
 		}
 
 		/* we may have taken some of the old realm's children. */
@@ -1196,10 +1253,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	__cleanup_empty_realms(mdsc);
 
 	up_write(&mdsc->snap_rwsem);
+	locked_rwsem = 0;
 
 	flush_snaps(mdsc);
-	ceph_dec_mds_stopping_blocker(mdsc);
-	return;
+	goto out;
 
 fence:
 	fence_client(mdsc, -EIO);
@@ -1210,6 +1267,11 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 out:
 	if (locked_rwsem)
 		up_write(&mdsc->snap_rwsem);
+	if (inodes) {
+		for (i = 0; i < num_split_inos; i++)
+			iput(inodes[i]);
+		kvfree(inodes);
+	}
 
 	ceph_dec_mds_stopping_blocker(mdsc);
 
-- 
2.53.0


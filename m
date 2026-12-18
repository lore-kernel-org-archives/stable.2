Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596771;
	b=Wzj479lJaQ4Dp402iGGXFd4/HxydWeS5AArfvo7UH6lCgKEiEbSZLdXpzLRXStn/cqHT
	 7rn/TpvavPy3ugWLyaumEetnZTYLooNdySpnWjP/jLstXJh6ehj21J6yTDWLrRb9SUvQa
	 9IwdxXyYNTdVTKKTmvMTi/D/wNm4A1AtrcBfCpw+BWIxR5ug7VuRd7KS/J86ekq0V/zjS
	 IVfMd2qd7ZxqlYdLk/PHVR+vmoTDbrKKHOxDXFu+LxgYO9t09d5Awg1OgPKO9bej0ckFL
	 ybuflVYg64UCGQTtm8YYQRFoH1aN97fo84WqAzO5Aljch/MDnS10+EtN/GCVW4eRUIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3WcWyorYeao+fDmlb/H/yP1CvXeIGylbdcMiZ7W0eLE=;
	b=dBWrAK5uDS2Fib7mvsMeoODHxlA8heVYyv6Hykn7CEtThJr9YCdZt7NkSgttMZD3N70u
	 lnLYLCD7iJB6LiRhqEzfD5YSySxcpgnIra4y9K79fCYbQjDt2ke0nnrAjmW+jd0HW7bZj
	 YPTFOFvscj1/dUOaZPWh8cbCpExkhbdFM2DmFotPk97DCwLjC3v3nWKnGqIN0m77LNK4Y
	 yBebKxUwhwwfgKNAwMHEstXuSkHzXICQ5s/dsGd9idMIR3QHAh0Sn9IqCbPvJUGCaJ3Uj
	 eMAsy8ES8Ei58LOXhFZst08hlchxtoTeDrxCuzOjdzwywsuf22HbBVSPtsKbO3DocAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XEOxSEFA;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F19F60A3213
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F19F60A3213
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XEOxSEFA
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so17897205e9.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596769; x=1798201569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3WcWyorYeao+fDmlb/H/yP1CvXeIGylbdcMiZ7W0eLE=;
        b=XEOxSEFA/uCSjpjCcqSvPn4BaBoTo3bYJ+kHf7xRUKqZq+GBb3inXJCNiYIcZiHwXs
         vXHXOtORv0UbjhWVKCtvLlJIrMekgxJ2hj+iFwVcnDXhHhzCVFGxaK4YdK98UIFw6+cA
         ef1mxjL22ESF+qUMDGbKHEhOoI0ReAv5te9Za0H6JL+b4ItgmpaZWE87eXNlrbW7LI7C
         vCh8lRNQyUPIowwml/caMo3Ugaq6Qy9/G+Jh4DKH0JT0m5Y/K4qZhl6Lvt/lwE7QFp3E
         H55zcZU8SFq9wJjBBOaFkfRJHUt8UJ/8euPp9TV1JLrfkIjsShMpQNYJmlAPMuITZRzJ
         v1uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596769; x=1798201569;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3WcWyorYeao+fDmlb/H/yP1CvXeIGylbdcMiZ7W0eLE=;
        b=VB2WZoEemRiqvv4NaFGxMfJQaCA2LhIOhaJ59sOIWZx62KKSp8gLYu/eWXw0Sy0VQv
         rmb9bMIjhjyHMUlxr3o2PnXkoYJfz79Nl7bHFgY7wB7+gfhCW2q6AEXDnw5yDD/Dw7dY
         Zov7Zgcoe2NboidHeeXnAyBSAoRXUMFdVlxi9IxQJqYPzYx6zCEUYjg6dGu77SrdAdmq
         gubCsOI2tZ+YG+2dDSZ6gabkWroJM/UoGwHJSSkPiVcR9OPz7iCHC5BvkU1vqqHvz27f
         ySkVWH+Z7RV8FU3HF9fs9TnOOnhyTPl1c9lcm4kiEOwn7VUojdgI77+TVCREczEAE6pm
         1Q4A==
X-Forwarded-Encrypted: i=1; AL+hErGezeKH53/QkbflgSUXzv6gMp+uVGNMR0GGP/awdYMK63ij09ZaKGwfxSLNii7WIwJAC1ffV/8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBsfP6u6vd9JCg45b94n7ELZUwp813v1XcOoc30lGFhao/5c8g
	ZMZV2cKcrkSBnRGiokccz8KIr3TNQZuTmYuNX0VT1YP0xYcq0PaOnupFEQYN+0IhwaY=
X-Gm-Gg: AZFdTZe0bLyQjC02QXHe/uT+Y0aFOwVabiOu3EuDVDRVnSVkSGqN7P6wC/lgAhaJj03
	uuhap3GKTrk+3Q/G+TSmjI6Epe1kqADM/m4JuQxk6GOBzy90kkP4uw6qApoeiH7PHkkHYBWK9PZ
	gqJppsyPWcyYBE0yZrjEGlKG4oWaOt3itljRf1TaUtxaQr54/52kIUl/JmOfX27Rdr6RUU7fsy2
	yBHDjnB/oLmya7LLrtsKT20+5xoOZOEu6L3QAgT6Biem6j+i2cB39DWd75Sz1vUKHTTaiNvZKmR
	Mjdeji72PHDRMzh8YJa+7LLGMCgBoMKXNS58hThEyqpEAHjEWGBIY6uLLxActPAewtCwR6ildjn
	1GUIRw2VnbkqasAVIRaMiJ1+NLZUrFX2CPO3hXCdSCkaqF9wxh17EJBB96gLw1YSAzUooG6YpIC
	ZhvH4AoSUOFJRLqUtWcQH3lb4mQy7bbIZB2lvobfj7558RcOGj6uctZNnKP0a+UxsmGGHIgzJEG
	YYrlpt2xP7xFpQ9rSz3G9d54vcYnl1cpdOqBbZqGq85us/CThFKImk8I2ZnlIgs4TkwAvlWHlm8
	R59On36QMRd9LldJoUSarXTkZD+nwK9WPMdbqTzMVFrrfVLcoVjxUWES9YEsC/nePo1jXjOn0ZE
	tsNA04sElrILKxkkHldItdput3giBOTYkYEl+suwVI1oIqqg4jVk=
X-Received: by 2002:a05:600c:3ba3:b0:4bd:a1d9:f159 with SMTP id 5b1f17b1804b1-4bda1d9f21bmr71786855e9.6.1797596769312;
        Fri, 18 Dec 2026 04:26:09 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:09 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 51/51] ceph: look up split inodes before taking snap_rwsem
Date: Fri, 18 Dec 2026 13:25:25 +0100
Message-ID: <20261218122526.3429257-52-max.kellermann@ionos.com>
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

The deadlock (and the eviction) look like this on a downstream kernel,
where handle_reply() takes snap_rwsem in ceph_handle_snap_trace():

 INFO: task kworker/15:0:5852 is blocked on a mutex likely owned by task kworker/10:1:200.
 Showing all locks held in the system:
 1 lock held by khungtaskd/164:
  #0: ffffffff8fe5ee60 (rcu_read_lock){....}-{1:2}, at: debug_show_all_locks+0x2c/0xeb
 4 locks held by kworker/10:1/200:
  #0: ffff88811eae6958 ((wq_completion)ceph-msgr){....}-{0:0}, at: process_one_work+0xdd5/0x1390
  #1: ffff88810e6b7cc0 ((work_completion)(&(&con->work)->work)){....}-{0:0}, at: process_one_work+0x745/0x1390
  #2: ffff8884156bc098 (&s->s_mutex){....}-{3:3}, at: mds_dispatch+0x1c61/0x6c20
  #3: ffff888192a613d0 (&mdsc->snap_rwsem){....}-{3:3}, at: ceph_handle_snap_trace+0x93/0x6d0
 3 locks held by kworker/11:1/201:
  #0: ffff88811eae6958 ((wq_completion)ceph-msgr){....}-{0:0}, at: process_one_work+0xdd5/0x1390
  #1: ffff88810e6bfcc0 ((work_completion)(&(&con->work)->work)){....}-{0:0}, at: process_one_work+0x745/0x1390
  #2: ffff888192a613d0 (&mdsc->snap_rwsem){....}-{3:3}, at: ceph_handle_snap+0x388/0xff0
 3 locks held by kworker/15:2/4552:
  #0: ffff8881001db358 ((wq_completion)events){....}-{0:0}, at: process_one_work+0xdd5/0x1390
  #1: ffff888269857cc0 ((work_completion)(&(&mdsc->delayed_work)->work)){....}-{0:0}, at: process_one_work+0x745/0x1390
  #2: ffff8884156bc098 (&s->s_mutex){....}-{3:3}, at: delayed_work+0x37a/0x640
 3 locks held by kworker/15:0/5852:
  #0: ffff888192ac2d58 ((wq_completion)ceph-cap){....}-{0:0}, at: process_one_work+0xdd5/0x1390
  #1: ffff888310fafcc0 ((work_completion)(&s->s_cap_release_work)){....}-{0:0}, at: process_one_work+0x745/0x1390
  #2: ffff8884156bc098 (&s->s_mutex){....}-{3:3}, at: ceph_cap_release_work+0x24/0xb0
 1 lock held by stat/7173:
  #0: ffff888362e9b1d8 (&type->i_mutex_dir_key#7){....}-{3:3}, at: walk_component+0x2a5/0x500
 2 locks held by less/7760:
  #0: ffff8881d092a0a8 (&tty->ldisc_sem){....}-{0:0}, at: tty_ldisc_ref_wait+0x24/0x80
  #1: ffffc900068502f8 (&ldata->atomic_read_lock){....}-{3:3}, at: n_tty_read+0x37c/0x1230
 1 lock held by spawn/7761:
  #0: ffff888193a0f268 (&type->i_mutex_dir_key#9){....}-{3:3}, at: walk_component+0x2a5/0x500
 ceph: [85157a41-0d37-4e41-934e-bf96345b7ef6 74974529]: mds0 hung

Look up and pin the split inodes before taking snap_rwsem and drop
them after releasing it.  The realm changes are still applied in one
write-locked section; skipping I_NEW inodes instead would lose their
split update.  Inodes instantiated after the lookup are looked up
again under snap_rwsem; if one is still I_NEW, release snap_rwsem,
wait for it and retry, so it cannot be filled with the old realm after
the split.  If its instantiation failed, it is looked up again.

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
---
 fs/ceph/snap.c | 83 ++++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 71 insertions(+), 12 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 0eb5cfe7f50c..78e88845c698 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1051,6 +1051,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	struct ceph_mds_snap_head *h;
 	u32 num_split_inos, num_split_realms;
 	__le64 *split_inos = NULL, *split_realms = NULL;
+	struct inode **inodes = NULL;
 	u32 i;
 	int locked_rwsem = 0;
 	bool close_sessions = false;
@@ -1090,11 +1091,35 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	if (trace_len != e - p)
 		goto bad_lists;
 
+	if (op == CEPH_SNAP_OP_SPLIT) {
+		/* the realm info is peeked at below */
+		ceph_decode_need(&p, e, sizeof(struct ceph_mds_snap_realm),
+				 bad_lists);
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
@@ -1102,12 +1127,49 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
-		ceph_decode_need(&p, e, sizeof(*ri), bad_lists);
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
+			if (inodes[i] || ceph_vino_is_reserved(vino))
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
@@ -1121,11 +1183,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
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
@@ -1154,13 +1212,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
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
@@ -1194,10 +1248,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	__cleanup_empty_realms(mdsc);
 
 	up_write(&mdsc->snap_rwsem);
+	locked_rwsem = 0;
 
 	flush_snaps(mdsc);
-	ceph_dec_mds_stopping_blocker(mdsc);
-	return;
+	goto out;
 
 bad_lists:
 	fence_client(mdsc, -EIO);
@@ -1208,6 +1262,11 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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


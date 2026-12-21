Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839568;
	b=gMrPEa+jTit/TE+10UxKWxfIU7C8h/X2aG4kXYimKdwCkEmfOdRulnfkCeUoBooIDZ7J
	 RDQQuhLO2Jxom+8usV/Xa58DhR+8uWtZir6Wep2TYSVc8PLgpB4u+qMRIz+cxQj8ZWup0
	 Sq7yk0wZKeBKssB+yGhpHlMn02uIBCEr+NDb7d6IoxmG5Z2+6U40VYUzjBNgeK6RRs6fd
	 JBfczImTCno8Y60ckeqeBgH0E+fduI/l/UoDFmZWahqPdWyCnzqwnt6M4Usd1b5kfLqgo
	 cXoO/uCdrphJeqrDQjBqbE1jQtofDjD8utlOWsLIh38F1f4huRP9MR5QsFl8sa5oBNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nwVJBmLNau9bQ6vUGmrTqDzgYFQrzjrLN/3mwiCOgp8=;
	b=PjPvKbbXPftGpOfoAUiH6PAhzGhNFmwnYZeqkoTY5p7QManqfbY/YPYHvilvhN3AhHnl
	 ktgz9a5G9iFsaq9wa3BjwqIx7H3Jmtt1Cjh4OyWVHoaU4FYGvffr/G93bjNgo7i9jE7Tk
	 cUZSTGm/OZ6yxWmiO4FXV7/5Kxt2NgyXLoo3UQkmGpTauM1OJTghuY3SViHpA1VhuO/9o
	 34Nnbedq+zKEX3kNxqTRVn4gY9hgv7Andy8nebfb54HclSXSk507Qr9qDDF3FtazJBCYv
	 e5NkfQVz3dcb8HKNAm1gUyJcp1HRYS0XuTKis/bRfnkSFmQC6o3nbA6TnbXBGRY76lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GVy0Ieu5;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDAC606DEA7
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEDAC606DEA7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GVy0Ieu5
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so1479289f8f.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839566; x=1798444366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nwVJBmLNau9bQ6vUGmrTqDzgYFQrzjrLN/3mwiCOgp8=;
        b=GVy0Ieu5HuFpDhURurGszG/1qlTwFMdLAeWZuYH356cPlXbeB4S+X20I7qzGr9RJzu
         0J0NJmSclacRpwE6qevTtRwXvBHEobToedmCEuw+7zFYHZUDjpCrXzQoU5GTeOIC8pbm
         UUrCD+awSwXCAUjhmw3N8219Sb3h0CogG2Lcn3TrQEm8uHQYNM8mhdVs10nbGI7X2sAm
         4yaWlVzUu4VKvCBqs8/8zuq3sDO63LXmlYCuLbcmWkxx2a+oA3uABmN1xDEF0XYSjYmr
         6GbihkuXoOcqdt5K2IePoQh8DZKZdjTqDDVoaMseQd+8nklp7K2lgUGYGPqrUsEzlleG
         7S6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839566; x=1798444366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nwVJBmLNau9bQ6vUGmrTqDzgYFQrzjrLN/3mwiCOgp8=;
        b=OvG83N1m77iWaYuVfELbd2pbZ5t1Hi5njwKts3JwbJPR8SGzw2fyWFAUvFMcBBqcIE
         G8vgppIzQgYmr7Irs6RCUtW0fgzaGGkjnuVr3nSBmPlEey9VkMV+p7fvFuyuqGykpKnE
         0HMeclIYBxSjPQjk/qX8kBlX/VtSBskaBs7PZGE77eSnvWsOuBk9C/k6ztNX6e3EGhJA
         jy/KO9iAi1iuyE/7PzFIz4Hs3/uWxSnxNiqk8G/2ySCKjstklj6siuO893DTpGT6IQzG
         WFFFrnNsZ28joFrBG/3fUhY565HzLrxoKOVagOwnyBS13WjyJ3vZKfBBL17bXgdvAFvj
         dAIg==
X-Forwarded-Encrypted: i=1; AL+hErFOkJzIqIxw4t5VzIMJqFn7HNo/I23HUMvYq1k0jKaugJzCSSqEZzPobFb5diEAz6bWVAwAPrw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKx0LefPTu2S7amNvtI7G3qhbf3yzYrO56Jn/QeZ4vE6Aqag42
	ZVEUXat430IfY3jBQ/Q79ipvuoHZU5BJmC8GOz1Mxg4Iov/MgkYp2CAYQ5K5uYDV2aQ=
X-Gm-Gg: AZFdTZcsEjhzqpHnq16jMAic1yDdPYUQ0SSlX7CvWyZBY9lPZchugwsEf1gyz3NFAfZ
	iwph9QetFB6c7r49B6gno4bvDZheu57R6moYroYis5sqkNto9qdv+eDJFVodM28hGJ7SAOQSCqg
	2fB8dieSMv2yHUwkw6M4KzCSZQyvuEW7UynEWL/3iR3iFnybfBJO/tph+hUDs20HE7iVzHcZvYR
	YJPUzhnzl3qMkZbFoyDMGv420LWqkwV/bna9GoolJvFc8I1j5Fsei5EfpKWgzqb+G8xnw3d1jsx
	AbcOCi+zU3CKLI8aw3+GROpdDC6FZCQoqJMqXwcxv+GEdtbpRCqtuzuDyZUpkcMLxXNH6SJhekx
	b76EdDPUPV6Js3W52fwwZpReer44ZvXByosrSlhaP5xC5ysjHuK4IRFjk9Tenj6ymxoXvLjGz+Q
	zRjqdksXfc3vIf5tXFcYy9jugUAcn6wxGYsjTOL/8rrHPRqCUifOIMWKFyyWJFNaHYjNQUu5Y+Z
	OES++gTkNNaERdEUzGvL5Ze1d/A67M7NyRFODJXeGy+w+KUAyogME828lkNMyNyqdNIucaz6Yur
	uw+aT60JYbvQ9Dae+oOk61omVyiu7QnZw28GiTFA6EKknsA3gJgxac9gg9+keaSQiCleLt0bo2+
	84e5hI7IYjuZKkGsExkwYTHbExrqqhhho1mY0do5xajnCdSKegDnNlU1onH4x3HM3c++6faI=
X-Received: by 2002:a05:600c:6290:b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bdb28c28e4mr105631455e9.22.1797839566493;
        Sun, 20 Dec 2026 23:52:46 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:46 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 29/64] ceph: account cap flushing by the flushing caps, not the list
Date: Mon, 21 Dec 2026 08:51:34 +0100
Message-ID: <20261221075220.308494-30-max.kellermann@ionos.com>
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

__ceph_flush_snaps() puts an inode on the s_cap_flushing list for a
FLUSHSNAP without taking the inode reference or counting it in
num_cap_flushing, which both belong to i_flushing_caps.  But
ceph_purge_inode_cap() drops that reference whenever the inode is on
the list, so purging a pending FLUSHSNAP puts an inode reference that
was never taken.  __mark_caps_flushing() likewise skips counting an
inode that a FLUSHSNAP already put on the list.

Key the reference and the counter on i_flushing_caps, and still take
the inode off the list and report -EIO when only a FLUSHSNAP is purged.

Fixes: 0e2943878942 ("ceph: unify cap flush and snapcap flush")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/caps.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 452b00f99e19..6b4c3b516395 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -2094,7 +2094,7 @@ static u64 __mark_caps_flushing(struct inode *inode,
 	struct ceph_client *cl = ceph_inode_to_client(inode);
 	struct ceph_inode_info *ci = ceph_inode(inode);
 	struct ceph_cap_flush *cf = NULL;
-	int flushing;
+	int flushing, was_flushing;
 
 	lockdep_assert_held(&ci->i_ceph_lock);
 	BUG_ON(ci->i_dirty_caps == 0);
@@ -2102,6 +2102,7 @@ static u64 __mark_caps_flushing(struct inode *inode,
 	BUG_ON(!ci->i_prealloc_cap_flush);
 
 	flushing = ci->i_dirty_caps;
+	was_flushing = ci->i_flushing_caps;
 	doutc(cl, "flushing %s, flushing_caps %s -> %s\n",
 	      ceph_cap_string(flushing),
 	      ceph_cap_string(ci->i_flushing_caps),
@@ -2122,10 +2123,11 @@ static u64 __mark_caps_flushing(struct inode *inode,
 	list_add_tail(&cf->g_list, &mdsc->cap_flush_list);
 	*oldest_flush_tid = __get_oldest_flush_tid(mdsc);
 
-	if (list_empty(&ci->i_flushing_item)) {
+	/* a FLUSHSNAP may have added it already */
+	if (list_empty(&ci->i_flushing_item))
 		list_add_tail(&ci->i_flushing_item, &session->s_cap_flushing);
+	if (!was_flushing)
 		mdsc->num_cap_flushing++;
-	}
 	spin_unlock(&mdsc->cap_dirty_lock);
 
 	list_add_tail(&cf->i_list, &ci->i_cap_flush_list);
@@ -5524,7 +5526,7 @@ int ceph_purge_inode_cap(struct inode *inode, struct ceph_cap *cap, bool *invali
 	struct ceph_client *cl = fsc->client;
 	struct ceph_inode_info *ci = ceph_inode(inode);
 	bool is_auth;
-	bool dirty_dropped = false;
+	bool dirty_dropped = false, snap_dropped = false;
 	int iputs = 0;
 
 	lockdep_assert_held(&ci->i_ceph_lock);
@@ -5553,7 +5555,9 @@ int ceph_purge_inode_cap(struct inode *inode, struct ceph_cap *cap, bool *invali
 			/* the callers wake cap_flushing_wq */
 			__detach_cap_flush_from_mdsc(mdsc, cf);
 			list_del_init(&cf->i_list);
-			if (!cf->is_capsnap)
+			if (cf->is_capsnap)
+				snap_dropped = true;
+			else
 				ceph_free_cap_flush(cf);
 		}
 
@@ -5566,16 +5570,17 @@ int ceph_purge_inode_cap(struct inode *inode, struct ceph_cap *cap, bool *invali
 			list_del_init(&ci->i_dirty_item);
 			dirty_dropped = true;
 		}
-		if (!list_empty(&ci->i_flushing_item)) {
+		if (ci->i_flushing_caps) {
 			pr_warn_ratelimited_client(cl,
 				" dropping dirty+flushing %s state for %p %llx.%llx\n",
 				ceph_cap_string(ci->i_flushing_caps),
 				inode, ceph_vinop(inode));
 			ci->i_flushing_caps = 0;
-			list_del_init(&ci->i_flushing_item);
 			mdsc->num_cap_flushing--;
 			dirty_dropped = true;
 		}
+		/* also if only a FLUSHSNAP put it there */
+		list_del_init(&ci->i_flushing_item);
 		spin_unlock(&mdsc->cap_dirty_lock);
 
 		if (dirty_dropped) {
@@ -5589,6 +5594,9 @@ int ceph_purge_inode_cap(struct inode *inode, struct ceph_cap *cap, bool *invali
 				ci->i_head_snapc = NULL;
 			}
 		}
+		/* also if only a FLUSHSNAP is lost */
+		if (snap_dropped)
+			mapping_set_error(inode->i_mapping, -EIO);
 
 		if (atomic_read(&ci->i_filelock_ref) > 0) {
 			/* make further file lock syscall return -EIO */
-- 
2.53.0


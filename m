Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596742;
	b=bE5jlXoWw50/Jftt4MHooAf8ZSXgD3rs+SBRtbEfyDoRw5jTTuXUPaH6hgF2VNXVRIrL
	 O5hN859TLfnmQ++5g4FWbAZ3K1kwvW7YOh+AyX9gfOwexk157HiwsjRgYos1DeSPqTZsG
	 wRIi8MAclgX+OclP+u0+CU/aACvYtcDI/ObVJtjYYNzz1V7JBsQZ44py7OdaKyWtcon/1
	 wvbD8H/7XWk0OGE+0wTxujb1ZGD3qhl+/YkAHgs7A05IeWrkfnRns9zSlwL8TifVFTy3X
	 LEdzHymdDbfVTeJsa90c2se6FnSzFSfzu34ECwA8bPfaRIJoQGmxpcI93rTbSPFChDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6zj8J98JcogSoF+TSySoJj/yKgtXcl6S3fl90dMVVuA=;
	b=q8DQF8oKfdjzh/Af6780U7d0p9iro6a6txRvVFzX5ePZZ+Pa+xUssa0Ziel1wDmJUiXD
	 fzm+auWGB7ETH72+EfQgi/289K/igqzSSsV/CZPHGbmGyfq8eaCi+pBhTrwWdfcCCkqrC
	 8mb59jKiOI3+f+zYAm1ju0KCTIslth3Aag1liEX5srsKL7e8wSgLOG/IbZIbRaUiCqZ9/
	 vuDsalFLEzmDhURZSeabP8l24WH6vaqU8aYRurbtax2N4EvHvJSV3J4cofOk8U9/vgcbi
	 EOpkECFdXBWoeKQzniRS24E8hQfr6G24qG1yO7a2Gy62KkM1uhFWgP873KSePJ+UWiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YgkiqZ6B;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E8A60A382B
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47E8A60A382B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YgkiqZ6B
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so11532935e9.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596740; x=1798201540; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6zj8J98JcogSoF+TSySoJj/yKgtXcl6S3fl90dMVVuA=;
        b=YgkiqZ6BX9jQwtfWqvmglhyaq5CCCwb+E2KsacRykl4QkCN3EEkLHIuE1O4/sraazL
         ZENzLX32By8ZuhkBBbmZOpZETuIJmkWbLq/0xSJcEoQ6mROrqulbKAm8fmztfrHfgLr0
         uCSjr6lGXkOpK8qM+87F3oxa7Qb/tyyXbPG/J2UCUj8HeB2QoJKuR/ThZqp8pikAJLEU
         KUZbvQNreQ2EN/F8lk1fUL9WrL2+MxgGNOZR540SVDdYQHbcuW40eEqNj0XtJ5blANDM
         RmQxpt7Z7x6rsBeAJTrfuwnQwoei+6me5PIEfVWLMzY4Rz4FucOYa9szRWkYNIYZ4al1
         gPzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596741; x=1798201541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6zj8J98JcogSoF+TSySoJj/yKgtXcl6S3fl90dMVVuA=;
        b=W984TZ5Dh31bBBsnyRoA0aurH/TiWCMvxTuEmgn7W0grryHce4ZIZB/faXP8Wihjdr
         KfBqYfC8djdysKSDne0O3b2sVUUJwSNd1ADObJ/rQ0pDpIQSh2tJHaXgwpoT7Sd0G+QQ
         qKwsi1FjGgd3YwEwGfBAoFOTwqnRiMKT0iqhLR3kUnyPYn7jSZ/RZ/l8RplIA9d0SSRY
         TzsCKfVZ0ZymCrXct2oYoB+MB8uQjJax3aWkhx6TCysXT/YgOTdefQVnnd+SGwv47TYg
         zcPrnHD45tOY49CTIOGNWy1qhqlGNhLVRpRYbqQK4suaVUe445792euJUU3M2Rff3UtB
         MAxg==
X-Forwarded-Encrypted: i=1; AL+hErGSpwMkn90pKE3jOT2W9V8O3FeycH+LarLwz0FB2dN/ClEmjeTeqeucGn2JWgfGr1y8Fr7fLA8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvKMoItm9b4UDGuK+EPHrRHyLoQmBwPn1fynplrSvXwjoxtzu/
	pfyyKICqYUwexYVwRkR9iEKq1lZODz194JEe1MIrjBfFj3zza/gGa3A35WQTUNZY0Ic=
X-Gm-Gg: AZFdTZege+biCnON1IZFFySbLZPWd2webF/MUrGExr0+Q9Wvgw0wRxynnTTg9E7+JlE
	LsGKx2vOvjgAUGF4BGIM4ss85y4TLBk3WKfSJ1u1z/9k/+flD4kWphKxwazVpXAmarNOMxw65bn
	n1zwl2OnThse7MRhWuDx3UWhDMUqj9TBDoRamN/qsftnQR9iqDAtoYyw/6jf++m1NH/yobWrMXs
	P61it+hTuK58m2dhl7PZUI8r+JqG4bFYMIsuJbrnScVM4I6qOQ8IuqfThDbtCtYWbwIPSwD0O/K
	3Uh5pdM2aW+ySVBOpRu+l0nOFklZ7KgxMdjBHDLapzBEvYOVb0JUuscdkZB2WjZGhPJyQLfB5/9
	5mttck+SRBfnUXNYGfg3/SOT58lWOHmuGbfGUWcLgHUHNZTRE97l7s7XE/xpLpIdCrQpERedIiT
	hb+B0bbTq03yINMaz8CPqT/+RLwWZ8Uht64TAHhPC2OGc3CiYbzuJoxHJfzmCe/czxjt3nxdaDY
	ujKP4ooB2B+NhU3XfTnb/mUvTrqO2gsOb9nETq57poU6c0q4vYXCv9UOfg9BLge80A0VxKdsB1U
	xyhTQ1lEVceNqec2QytW/RRN6xGvoO9uz18Q4/HEdC59QGCibnsKl8Nzw+j5QMM+ON5eMI2Rlvy
	7F1lB3haN+VHNc0Jomu2mVGjMel5ue2GtzRny+5/c8Xu7LvyWeQ7SZNgPhJwv/03gVNXZaPs9
X-Received: by 2002:a05:600c:a0b:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bd9dee88c5mr88831195e9.0.1797596740604;
        Fri, 18 Dec 2026 04:25:40 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:40 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 10/51] ceph: don't look up a new r_parent with ceph_get_inode()
Date: Fri, 18 Dec 2026 13:24:44 +0100
Message-ID: <20261218122526.3429257-11-max.kellermann@ionos.com>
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

If r_parent became stale, create_request_message() replaces it by
looking up the base inode of the encoded path with ceph_get_inode(),
while holding mdsc->mutex.  The inode number is not pinned, so
ceph_get_inode() may create a new inode, which is returned I_NEW and
never unlocked; releasing the request later does the final iput() of
an I_NEW inode.  Or it waits for an I_NEW inode that another thread is
instantiating, which may need mdsc->mutex to finish.

Take a reference on the current parent inode of r_dentry instead, if
it is the base of the path.  It is instantiated, and igrab() under RCU
fails if it is being evicted.

Fixes: 15f519e9f883 ("ceph: fix race condition validating r_parent before applying state")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index c0fb13250ab3..1e8d8a8c7afb 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3316,8 +3316,18 @@ static struct ceph_msg *create_request_message(struct ceph_mds_session *session,
 	if (!parent_locked && req->r_parent && path_info1.vino.ino &&
 	    ceph_ino(req->r_parent) != path_info1.vino.ino) {
 		struct inode *old_parent = req->r_parent;
-		struct inode *correct_dir = ceph_get_inode(mdsc->fsc->sb, path_info1.vino, NULL);
-		if (!IS_ERR(correct_dir)) {
+		struct inode *correct_dir = NULL;
+
+		/* no ceph_get_inode(), it may wait for I_NEW or create one */
+		rcu_read_lock();
+		if (req->r_dentry)
+			correct_dir = d_inode_rcu(READ_ONCE(req->r_dentry->d_parent));
+		if (correct_dir && ceph_ino_compare(correct_dir, &path_info1.vino))
+			correct_dir = igrab(correct_dir);
+		else
+			correct_dir = NULL;
+		rcu_read_unlock();
+		if (correct_dir) {
 			WARN_ONCE(1, "ceph: r_parent mismatch (had %llx wanted %llx) - updating\n",
 			          ceph_ino(old_parent), path_info1.vino.ino);
 			/*
-- 
2.53.0


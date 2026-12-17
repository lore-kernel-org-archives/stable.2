Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526812;
	b=oqszaWgi5MGiuQkfH5r0OuuCgOzVSwTZkstSX8PJ5kxkNfXRvqMUgIRrSyAyaDRuW8Oi
	 fLNcdP3/4Hzrsdrr3K61Lt2G9s3v9px+HC8ivXgMHVtZ4GnUsl8ID7G4uu/i8Pu5myPYo
	 vRrGCZV4T6u/1pmwJ90Xb6j5XVCsytaP4/xRMh6MCRRwBmP/Y5fz3mDa05qd+zqCuDj38
	 HM3ZgqWDKLxaLhC8AGiaJtkB/VsrQm4d89/+FpZDz41jsZRTPGoA3PVSmFnjxMY4sVZJi
	 29kENHwjPxH4u91JLnL/it+68WgdvdMe/ahUWMvj2i9+Y6xvW+38pwOdUxGIUyDI4tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eQjh+Uvk2KhrVwFE9avo3GoE9qnxgVOgE/aN0WD7BZY=;
	b=vovn67sbpEsk7HU4W5zja9IjEdF48h6jI7d60SK+OPX6DwYb950Ft8HoODCgQ+YRBbGp
	 7VCMTHXzrufJqsPQoTZ+NuMG65qn70rKYfvBOeZLXS4xonFyvX/5PDd/MSmmMQiEy9Ar3
	 siPblTzmqFKU066rtQa0aDMZjGEHOnPNcuywworKn8IRCuTg7AIlqXAy2h05p9OEmukVG
	 glzey8GHZ5wGclcV6Y1C+fKkYEucFE3cFsO9CTmGAUIO8YCuB8asq322qBv9QRddW7bQo
	 B1OWhJVJ5OloIAmpRdC2pmofKWC9GvjCf15lMul5xHiN7iqN8xcTjSUMXgGYxGiV+EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="YKq/hqMd";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48D660A262D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E48D660A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YKq/hqMd
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so7431845e9.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526810; x=1798131610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eQjh+Uvk2KhrVwFE9avo3GoE9qnxgVOgE/aN0WD7BZY=;
        b=YKq/hqMdt3cFmrHg7m1ewV/PYiDJLCie0Odld9UV1NlmaiHNI010nhIjXPVwcy1tth
         rF8l/rcqOO7p+Pl1uBRhvKJIRis2PF/APvIjBWLAuB4PvYbyBtUVk+xZoCYF08oel7oR
         DT099ENfoQ1liETxD/G+nnhjXwi/hutIjJhv5NOHqpfOtc0ED+jUZz39wgYdcHZkAYc3
         14viplaWBb0lmmn6rKVAHpceAxESI4SYS7zpkjNmQZa+s93cor02jYEFaRDRTuAK1jNy
         w0fvCM1wx/Xfp7FE+sHgTGIuS5tIhVo5Jf3zBSFCN0R5UZ3Kcb1M0h8+5uY+CamMYMOD
         5Kaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526810; x=1798131610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eQjh+Uvk2KhrVwFE9avo3GoE9qnxgVOgE/aN0WD7BZY=;
        b=l8HpwaT6Ae3awJNNfXWos3pfFj7Nwt0fQAjz3V6bhk+0zgUyGuEyPRkGo+DJcmL9o2
         iSb4o24EMcXM5grJkCp2wzAJAdXoxf7tg/dxgU/NwonNWnwKYj+nzZQJAKfF130zGOJ/
         yIyD71o1+MhCFtHvQD4B1aGecNgTZe6Ewxw8eDSG8/AgjO1KR0zPopqn9MxqLCL2tlHt
         mwqdBroWXtq4tLv9qmpq/xAfnJTnRz6LpDzViyHt6mqD0qCpbcCRUVEvv+1RwWFwxrpx
         VbxFHLC/9TvzWln1Jk5Qg7t+A2zQhnOpWlcOxcfnDoYGApKjLuOq1LLkL6tAeZp/JrO4
         DNQw==
X-Forwarded-Encrypted: i=1; AL+hErFsh3ZQ+GPsoOCkdsuEqMnFyvsLmo8T1z1WN35Xxck9+7g7KRxUbJDyG2SicEBiwGUYvxgAfy8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGay28Blscd0m5BJ36N8Tx8AEwwmXW1r9p4yJPuB8E+5SNDJyWR
	KjRTaVGN5zQWhJl0/zONKejD0S+6llyJHlYYjVTkisMy8srOeJiV09Yoq6xkwfPlHOk=
X-Gm-Gg: AZFdTZeXwsY/cebLV+pIXX1M6Dqz8kwLIsAEkcXZOt+RerTfU7QUlCyCDeCtsTpL//J
	wPo+cAwyq0qGJzIE7U8BqBCAkVFluFavae1Dkp13bwzpCQn/Qqm+BD0XeS9hpxEybB9rsi6hppm
	zx9vF6xzmZshYj2lCyGWpZ4bM4Jmml/xSzyQYTUz7DAMFIX6EEP+LXxNf3hF7wYSmQLfAZJco7y
	pbTNalcoAyWquDaYtba9Lr9ZYwEtGo8j7n+y9BwBDwHFbcUdBrBKpWNBla85zhJLOUZL85DnXjo
	Hq+1iV3Y/aQM3KqDwUo+rxY1ml6SXnsS7UcI2j2Gc1Z5ussmVVjISysvxQmb7N+qR4WKVukAvQ+
	l4P4+Wj+AIiMwRJJjpr0a4tdkmbYqAeY1I7QCup27vQf/LNOc/YpmRr4vtCTteQ6mELUIYdwdFr
	7OkuKYZd3ylWbrCzA43Cb16APh9sQT00yK0fVXeedNZEhOu+KqbmZl3wREdIUVEOWR7TFvwVn3R
	2jO2PPz9/879wPvJnRoKGR+y6vgabKzLL8/gIh1Fak5dT3JLcWK6+cXut7isxWBITpFgmFEskwq
	ZJsAv0rxDsAkg83l1HNhiZl/WSVhksPDXfUkzEWtkwFG3m2HASv81QFkZE0OUYxJcpy/figY4zi
	6JbL8xYuKs9vd2xB7x3SIUW2uedjmhvJ67I/lgJyDbyEDSssoFj57
X-Received: by 2002:a05:600c:3ba7:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bd9e0b0e2dmr43820725e9.9.1797526810294;
        Thu, 17 Dec 2026 09:00:10 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.09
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
Subject: [PATCH v4 08/43] ceph: don't look up a new r_parent with ceph_get_inode()
Date: Thu, 17 Dec 2026 17:59:20 +0100
Message-ID: <20261217165956.2732454-9-max.kellermann@ionos.com>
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
index 5fe29c2b42dc..480f6b4b86a9 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3309,8 +3309,18 @@ static struct ceph_msg *create_request_message(struct ceph_mds_session *session,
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


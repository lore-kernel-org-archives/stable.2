Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526834;
	b=k9HC7z3QwFHd+vW5CRHaLmn5XJyXjI8Xb/o71d3N8tLY2uMtchD7wUk1UOFgYyM/xjRl
	 tF59Rf/rg/iwBRQ59L/CVWui/TedRtPzK8EiKB/6/JaryqK6oSSW3EMykZIIDK+70snEh
	 L+gCpZ2nwiJ5hdyr4c/ilLCVMzP8xSltinIhtKY8DV9sxxaKn0hQhftxh9j52H5NeMt/6
	 He+yCpO5by+AWYlzcx8uXVdIZzvsNmweoGqerVfS0JznmD496Kt3mjNlo+SEx+/sYv94h
	 6Yit84cAYDhDLn20c/I9vA6UeAxISkgZSk4Al/fhbbc3r9vRqLPNhlUIfyK1iKyS/oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pJzyIOU8rtsv+pTzDHFvXRQ8a4/e2aCz10d7WqAMqfU=;
	b=ilLjdB/Xdr/GcRUOSNXmcUjxWb/pkiwIPRHZJtq3jhpsZ0+wljdWU6LD9Fs6+Q0zSHzg
	 lYDfUaJyQ0fjJMit3Bd3zu8HoyxN4Z42NZhYoqtTuATfd+khEBkcBderwBzJVxw2w3BvH
	 zx67czKAQ1dgZHZOSiZNPJfnvSJwuTBv0Tuh+DT3EAdrYi+goGDcjwp8ELhq+pOks/JnA
	 FMiaG6eD9UIk9t9cQBALUrDbXKE4DL/2xdXHlFVMRwumoKz6NyE2ZA09Yn5k6BMNYOxJi
	 tYCaZ8XnDcwWlxjzaW8sxQfJC7v9l+FizyOEN0/xANa+2JzmppRiLN1W5APHouCiIlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QmB6nMdy;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDD6607055F
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABDD6607055F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QmB6nMdy
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ec860521d9so652007f8f.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526832; x=1798131632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJzyIOU8rtsv+pTzDHFvXRQ8a4/e2aCz10d7WqAMqfU=;
        b=QmB6nMdyqvfafhe0z4FQAk3j2FQ8ji8/zZGOP1gE4vahRT1sXX9Ymlwvx6UaARhzC8
         2JM48fB+8h4A/glRd0XzTqF5+12EJk5qX1rGmZKYX70NyFNwNqtLkBrnqv8jdpOqwE0p
         428A2xs3+WzM1vCQ8FVZKyvuQPsSr4+F+C7QHXbPOQpuu+6oXaktSl7nw6xcimuXnYvZ
         VX0wLBxDS6VXHuN/6wJfoZQ9/m78fnkFS9LU4pLrPSE8j05jEGUsF38QzHClc8i/QwC5
         krkclOhJPd/bQXAv7QmHuL1o3f6avxw1KpatNBSoAqW0YwtGVj1j5QuKmEnmWcNZuJV2
         iu4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526832; x=1798131632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pJzyIOU8rtsv+pTzDHFvXRQ8a4/e2aCz10d7WqAMqfU=;
        b=VcTcoEWVw2Nb9QwQxHsqtpgQXwrarSm1zPkPODCfSFejx9IpbBPdBuuszCo8dcYGId
         5twSUujmRJytFUo9EvVJxBvfIWJYpW+UbXuozMYhPjtMk0S0F3gVDvf4Pb89qsS66vvr
         ZVLhtaL58eDXV7xjL0+ghjty3dDkWZaLQ3c4HqwmeRpvSEhs/BaON1GSzdNlKXiCZEog
         HPM8O+ew1fpUuRmUd143WKylga93HDEw1dUUXcgWm02Q4gUIL79Vh3A7EPluz7g9/xCa
         YJMnjTgsLJMq8YPb3FV9CXW+ebh2MQUcISvuGLPK+bzhNbv7YnCxf6im1g9DJ3tzCQiF
         hgTw==
X-Forwarded-Encrypted: i=1; AL+hErEzSJf5EQaefavYVxbr6KUm6g8dS9UOgPiG8mWsqrgSgjDflKz9roVBY08tYrydH5P2I27PHmg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgEkFZTNhRSPyfCQAEXc/t+Ebzi0lr3iytUKzqfjqe2QEjyGXb
	grZNTPnM5+fMHz6aGxrpn0Rz74bzfd5Ct3OwNuyrgQGXV68+miZGVU+iF1y7wPrWusw=
X-Gm-Gg: AZFdTZdlndogK9sQ1i/KgAMsRdhW5fU2oDYrn+aWu2u0uPhTXxXvLXSlr1xybC7/inF
	V5fWi7D3efkVFw6suvde2PBP0A+f3Nsu5qHKK/YlkyYx1hm0XC0M8MSvHOmGkAzqWgAEUxyJTtF
	WoMUVvsnZAHl1BK7NfacjD/Xj4vvsPJEfyoj7aK3A5H/YCueZ8FmlDDgRJ/wEiwRLbR/F/o9p34
	bAsY3htze3NyLNz9Lsch6/xTBHEzEfSy/DyBoop1gtHvL8Dx6RuTMZRWZL7UyjQeSEeo7iuTz2f
	ROhTHVBPiaV0/p0su/VveAoIeIAHGmknnQiwzLu6Cgcxgu1n3aXzR7b0XEXhPSqy3dghc6CQ9js
	HeciLaMqg54IesTAFxrE5TqJJy7dG9bTk3yK34xPGba8Kle1FhBj9qmHLBP6kYa7gtn6S/JKkzB
	GdzaLsprMNiedGHC50IUI8qvuS4i+TxHUwX659dqLmxzseUZjx607n8o5qnmo5y//OPD8ZxRTk6
	bbvT9xphvIzxjVS+B13+O/5LB7DuDZHhHwsZI3ElNgF3GlLvlmvfbVIa7hHp1FU5mq9yz43RFBl
	fryhUwKlkHJk/r9vYjr5x7cqP9w+xIiQUbL9mIur4ziniSJzh18Gu+b0VqWR/HGrEnYjVZaa8M2
	p/pEtG86unT1rGeOpYA5tWGsStDAeGIlBBXEjzJuv0qldVmZNvpk=
X-Received: by 2002:a05:6000:2dc9:b0:48e:6419:ddf2 with SMTP id ffacd0b85a97d-4ec1e61230fmr4942645f8f.17.1797526832230;
        Thu, 17 Dec 2026 09:00:32 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:32 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 35/43] ceph: release the global snap realm pin only once
Date: Thu, 17 Dec 2026 17:59:47 +0100
Message-ID: <20261217165956.2732454-36-max.kellermann@ionos.com>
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

The global snap realm is created with an extra reference that pins it
until unmount, which ceph_cleanup_global_and_empty_realms() drops.  It
is called from ceph_mdsc_close_sessions(), which no longer runs only
at unmount: every fencing of the client runs it, and so does the
unmount afterwards.  Each run drops another reference, freeing the
realm while inodes and child realms still point to it.

Remember whether the pin is held, under snap_rwsem.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.h |  2 ++
 fs/ceph/snap.c       | 14 ++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 301ffb1e9cdc..d68d3f7ef84d 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -537,6 +537,8 @@ struct ceph_mds_client {
 	struct rb_root          snap_realms;
 	struct list_head        snap_empty;
 	int			num_snap_realms;
+	/* the global snap realm holds its extra reference, under snap_rwsem */
+	bool			global_realm_pinned;
 	spinlock_t              snap_empty_lock;  /* protect snap_empty */
 
 	u64                    last_tid;      /* most recent mds request */
diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index e42ae922f4c2..101d02ae77b2 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -123,10 +123,12 @@ static struct ceph_snap_realm *ceph_create_snap_realm(
 		return ERR_PTR(-ENOMEM);
 
 	/* Do not release the global dummy snaprealm until unmouting */
-	if (ino == CEPH_INO_GLOBAL_SNAPREALM)
+	if (ino == CEPH_INO_GLOBAL_SNAPREALM) {
 		atomic_set(&realm->nref, 2);
-	else
+		mdsc->global_realm_pinned = true;
+	} else {
 		atomic_set(&realm->nref, 1);
+	}
 	realm->ino = ino;
 	INIT_LIST_HEAD(&realm->children);
 	INIT_LIST_HEAD(&realm->child_item);
@@ -273,9 +275,13 @@ void ceph_cleanup_global_and_empty_realms(struct ceph_mds_client *mdsc)
 	struct ceph_snap_realm *global_realm;
 
 	down_write(&mdsc->snap_rwsem);
-	global_realm = __lookup_snap_realm(mdsc, CEPH_INO_GLOBAL_SNAPREALM);
-	if (global_realm)
+	/* ceph_mdsc_close_sessions() may run more than once */
+	if (mdsc->global_realm_pinned) {
+		mdsc->global_realm_pinned = false;
+		global_realm = __lookup_snap_realm(mdsc,
+						   CEPH_INO_GLOBAL_SNAPREALM);
 		ceph_put_snap_realm(mdsc, global_realm);
+	}
 	__cleanup_empty_realms(mdsc);
 	up_write(&mdsc->snap_rwsem);
 }
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596766;
	b=saEg0FgxRxHfTMg/lrqDCfnDndpBpsXFpXudnh9O4VkEkhqZ6f3N724ZugciG6si2B2X
	 Rq0L6L9/2yaInZKGrJW7TwuZKiQX7BFYHIe8s7EkT9nI4EfnPGHMzktr0y2UpggRSJbJv
	 7mwdFdeFN1IsTPkbwoCjQfT1sTWTpUTwX0l0bQ9Q/gtJVm06NxFvA9duykJi2upZ0rPLa
	 3qC+Bmsyxtf4lSagEIR6Zj/OX7jfwFCyA/KmGHnTp7JKlpzrExobemusKAzO6jl5Z5F56
	 w+9YGQGAv6TZJU4hLAFXwe9sQ+dqDOSZNjSYMIQdnfw6XwTsbtJdTv2iR1IxYPUfX+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jq2u73K4dsb2eYy4ZszfLphlsq71yX8gnsleeZtw8aU=;
	b=ZrTrOrU4xWpvi5PjwguZ6j5o2CvQe1aixgDO++5uIQf1ins3kktuw0ztO18Bk5CbxnEP
	 iMmVesaYan3KYm+/zII5UWYqFBI6lCaJJSZ9s/YeD92q0aH8+gXPcOnItbMxsgILk7G3o
	 2dZJ5p7jPEtTXjTB93EDZ1o32bGK6H4rumUxKe9wjys5lWFLuunzAW6NSMco9HM3MTNix
	 hlUZ1jW13eTUWPe1jMX54iKKpoyQyhUli7+Eryc/6+5AtFonaeawldarKd5bIbhX1oXoa
	 Ln+a3BY6x6vQ2j/Q5bGPbHqc6v7EMQ/M7rU8ikm6AfGipIcx+5S35aK+uQnttwEmPcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=X9gRiEHm;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8446071AAC
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD8446071AAC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=X9gRiEHm
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so11168415e9.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596764; x=1798201564; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jq2u73K4dsb2eYy4ZszfLphlsq71yX8gnsleeZtw8aU=;
        b=X9gRiEHmTbk/BnwPahFHGSCpYoPdYyFil7upNE3XN6FDB4Zhmm/Hk5XL/vtRF4eXLD
         iF6LPdxJQL8bjHGel8FO/dnpiLyGTU2rH9EDZFLhi8avz0SH4QMbQcy6w6MlCK1hIwR8
         v8oU+iWnUgL39IIVqo8U9LqmTqDNa0DjIY8IhMaLq1CdliK+FP7bDvJeBRwq6T1b7GDx
         9KBJrG+n2dcVdbTq28Gt/UJFbdC+WHROmwERZOr8XyfFKoRVffAOy0ZjuI40M1zAP7aC
         8KyVZgVA8ROLE196PiSiuq9NBnTh0aQHLTu1UIH2KfppYJkpgM4sMQk+h+0J2/zWyaq5
         VkFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596764; x=1798201564;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jq2u73K4dsb2eYy4ZszfLphlsq71yX8gnsleeZtw8aU=;
        b=stmIFf59eYpF3PTS19m3ZFJi9OrzuRGV58jzCZX/Axx0TrDbi2NCwbzX5JZvCrt1r1
         MvB7W4XN5BV1nNyEyVrgmbqK7Ai5U0BNGA5yBjHkoLrZnCptcU0gTVheqXMFWpUkFMmy
         igHR4eLiUqiYrsawoDjrvN+oys2brFDQgzdTVhKdpA1Oq8J3Ii4inGsuZCIAVOZYQSl6
         +dznO0ENpBAgV8ylwsQQM+140W1r+ycH4ZX82wfoAd0FuZsz8dRevkCTYaVgN4HIfyR0
         FNAwIsQ9lphKeIh7hWoUmS4/vHsIaIm4Vokhw8lWl4eM/gWrgLT7O+RrJx4a0rSoQLfF
         6NgQ==
X-Forwarded-Encrypted: i=1; AL+hErHGvkclg6jFqtpEbAUd118slQJ8IcXWszGsikEdZHIh+ODgKXc9dzAjyr87FiIib638G+zL+pE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGs5DNPCwKqdEoh4HQPPjr7+3CYjzyU+TLXJyB0PnjCgDwX99Re
	nG+PXxmvMaYPu+wDczZzn9KSOc5EmYMztUMRq0mN5xb1T/y1F5VvUkkLdr6TLXCDwOk=
X-Gm-Gg: AZFdTZcuES74ONTa0gwQ+dpDMv01r2PG2aIXN181ZOALn1lWPNufW1ESiT3rxn9ARO8
	o6dao+2H9Z69pfbZ35UyOm3gOc5j/XmqLagKDY/fdeORemIQqHag07vCKDNa+CgHvBeFBALxptV
	XyLVXL7Tr8mUFdvag6qMk4itMM31e6w+jFlGzWOvMbT/GdQPzeIJVKBxbLjeb30IiYJsVIoYn/h
	kjCq2jBo69qmOH7YNTV297kPbBh5KqgkcdksjXJQIWV6wP1icJdVYz1Kpy31pck6BnEL8ytjrq6
	ruFKKBzJNYgHseitcvRLoHRjFim7dU2uRUkzz2mNM8qtfvrWAqELZCMMe3c1+L0dIPHlMT1u37P
	9dPdUB2rvkqofNRQjenjNKcF1RLTPnX6U1EzB8CtIhmpvmg3wmb3NO5KFJPrKKEqJkIDO00uyxp
	BAaRjrk/kUAvpVqAvaNV89s1hQCxKQe1nbVYyYnSAmMKPmyNSCjzDDU8CS0rk9+fBxZlzIzax+K
	1Igl1b4421NDhnR4DEtm7XD0d5DXEL3EpsNqtibV6Nr9T/PMC5MMWQHF2hwtWsK3EU+kqUt6dyc
	q2AE4bKc0QRM02O8W50bwsy7o2SIpDBn7PgxnScYHdCJhLoqjXfzk/dFIxn6LbB6KloWVoXY5l/
	Qp1zyUJCksJ4/wbRT2fgtVm0JcFl7DkFjJu5R8C+GiT2OrjbWBaHZ0+ML+XJ25Bgjwpbo4HUM
X-Received: by 2002:a05:600c:a00f:b0:4bc:3399:c9a6 with SMTP id 5b1f17b1804b1-4bda5f4f632mr37499195e9.16.1797596764437;
        Fri, 18 Dec 2026 04:26:04 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:04 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 44/51] ceph: don't free snapid maps that are still in use
Date: Fri, 18 Dec 2026 13:25:18 +0100
Message-ID: <20261218122526.3429257-45-max.kellermann@ionos.com>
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

Since commit a68e564adcaa ("ceph: blocklist the kclient when receiving
corrupted snap trace"), a corrupt snap trace makes the client call
ceph_mdsc_close_sessions() while it is still mounted.  That calls
ceph_cleanup_snapid_map(), which frees every snapid map, including the
ones that inodes of snapshots still point to.  Evicting such an inode
later puts the freed map:

 WARNING: fs/ceph/snap.c:... at ceph_cleanup_snapid_map+0x40e/0x660 [ceph]
 ceph: [...]: snapid map 2 -> 40 still in use
 BUG: KASAN: slab-use-after-free in atomic_dec_and_lock+0x1b/0xa0
  ceph_put_snapid_map+0x36/0x2d0 [ceph]
  ceph_evict_inode+0x59c/0x9a0 [ceph]

Remove all maps from the tree, but free only those whose reference
count has reached zero.  Leave referenced maps and their anonymous
bdev IDs to the final ceph_put_snapid_map(), which already frees a map
that is no longer in the tree, and now releases its bdev ID, too.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 101d02ae77b2..f11f7443d25a 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1314,6 +1314,7 @@ void ceph_put_snapid_map(struct ceph_mds_client* mdsc,
 			/* already cleaned up by
 			 * ceph_cleanup_snapid_map() */
 			spin_unlock(&mdsc->snapid_map_lock);
+			free_anon_bdev(sm->dev);
 			kfree(sm);
 		}
 	}
@@ -1351,7 +1352,6 @@ void ceph_trim_snapid_map(struct ceph_mds_client *mdsc)
 
 void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
 {
-	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_snapid_map *sm;
 	struct rb_node *p;
 	LIST_HEAD(to_free);
@@ -1361,7 +1361,9 @@ void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
 		sm = rb_entry(p, struct ceph_snapid_map, node);
 		rb_erase(p, &mdsc->snapid_map_tree);
 		RB_CLEAR_NODE(p);
-		list_move(&sm->lru, &to_free);
+		/* the last ceph_put_snapid_map() frees it */
+		if (!atomic_read(&sm->ref))
+			list_move(&sm->lru, &to_free);
 	}
 	spin_unlock(&mdsc->snapid_map_lock);
 
@@ -1369,10 +1371,6 @@ void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
 		sm = list_first_entry(&to_free, struct ceph_snapid_map, lru);
 		list_del(&sm->lru);
 		free_anon_bdev(sm->dev);
-		if (WARN_ON_ONCE(atomic_read(&sm->ref))) {
-			pr_err_client(cl, "snapid map %llx -> %x still in use\n",
-				      sm->snap, sm->dev);
-		}
 		kfree(sm);
 	}
 }
-- 
2.53.0


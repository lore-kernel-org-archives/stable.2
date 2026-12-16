Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441163;
	b=OqOG6I2q0Vb5K8wM9ujP1PwS3j/DY9ADhEmUOVy8M1seV9IaQrJSi6UmqVZuKU+DznIC
	 5wB8NUnsF167fZ7p8xidEcVXuTNJuBdQc3/fPwxP5A6P5A/bjtWkkanWQk+JvXeolysBS
	 Zo+vQzrlulZEhgarsxj9pHgOuFdWR8Yldgo1qsNvCL/eY1WAuxvlkqL/prMsyfUjHx7wp
	 XdB6uSZa+eWXa6S+WY9CeLsFE0VT7UBZC2sBxE/XLnd69rbYhpyAtJOU6rXnnHlb/HtNF
	 XOFNhUpho0PQd1J+whysNhFtrRvY5a5yE1x1D1Fpi8W7LqoTON6w5uwggTBV1D/YgSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rj7soFwY2k2T8Vn/MlSmVHNo+b0rCDecXZ+c9LEMS2E=;
	b=yJYbOFNWikyZUFjz+9Foehm25k5RRtezpFTsZFxa2Pnr+jlYbzZyHj3A14gNj+ETqq6K
	 +H3VPWaKbqpPWFS7ofQeRXn7hDSKT2ZNtQoDzjh2eV0SdWDfYbKApS7yiyOp4PC3zMi7a
	 3oWSnMfaDluwRiu0KdoPL1UaKJMC88IeNRqLetFo7sSwnKTbZJMNk2V5k2cMOiSiA4hBV
	 HUVVxqFtDzOUg8yvO2iF29SutK7ChyDJ/nHsk1x2OjLjVzNKKivro5mttMPkmqNyLBqjX
	 jE3NYGaLMI55x5G2mZ0znBC+m6g2woiNzgS+OjZPjBGBA7hUMX9MCqlqB+mB0MmprVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XJWptCzb;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5377960A381E
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5377960A381E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XJWptCzb
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1680021f8f.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441162; x=1798045962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rj7soFwY2k2T8Vn/MlSmVHNo+b0rCDecXZ+c9LEMS2E=;
        b=XJWptCzb09k+wpEhK5GCU6s7F+nfZa0uX1mNGBA7nr0ZTSDjPRauJjsLrTyeuOPb4J
         /CtY/IVIrLNU+MWKlfaHsao91jxHKQH1Mv/1mwttrfc0klUmouFV5RRKDWOcRpMEysrY
         u44xbYuUcCAensqHbXPb8oXl5C94jIra7CZyFZAYKI4UUGC26VMGJwUd2jZpDoc5jkrV
         JqRJ+GerFHPm2oSR+1VlrOvlKSWP0I3oG7hgjUYMzS61r/Do8WIPtB/z9Zft7ZkJsD8R
         2kvJQQ4Cx3wgzA4ivqwBQ8X+M1zdPt5GzoZ6SFIisb/1PhQ/8LMUpgcnCwssD7hdhF+l
         JX+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441162; x=1798045962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rj7soFwY2k2T8Vn/MlSmVHNo+b0rCDecXZ+c9LEMS2E=;
        b=FnNT/fgHD9oFUiU92Tpno7jY1a7ZNPdI1gB0nzcBi0EsbXXFY4sUONQgVNIHuu2gyW
         Gdz4ev0V3EkVlLq8hlxrSQ+kOZDdc5iEHWX4ES76xlwegtcyrGddaEPFv8AT3ETke1hF
         SblA1VF2JD2hTi9OOoGpeDZmsp67GaYQT9DzbMvYSKOesSNcy6QAJn2oiMnzGGMRp3LL
         VbHfkTgSX/kcgj7c9IYGn6L347Im14q4Jc2Dnpy8Fw7qv12lq23HTMaGMyGnlGuSXfbD
         TZUx8RWTaYZ4iBc6zdHpbRrM/mwyUEKua5xLusy0JJjR7Wr1FdqEwo6wv5WJDQw0CeQh
         ELWg==
X-Forwarded-Encrypted: i=1; AL+hErE89XBOtXt0EE1b4Qr1+0Wx1aVY7WG7ckgIt/E7qL9EgtVVsd1WVQAA+SsmLrKLSug0FDTkv34=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNG1vdsJLXc7NVkoonpVRCqgla8+T8kye/pXl9RIss9GnHkf/t
	2GQm7x5EiABhLK494lDBcevVaNRdoAWTOTpjodMGHYopiYTLKCaYYO/KSDI0BWVyn18=
X-Gm-Gg: AZFdTZdnaOBBoAcHuTXqXjl8f/51G+1csj0foZeJnBNuLkc2v49f4aaD2JTrkL5a4tQ
	egOR72vAShvIyCbCrA1401RgYPD+aIEBDPgSVywVJDJU9SX6kjfozz50kBpJlniSlR3lorNao1N
	fbFch3lNcwUxazWcIUq4iKlHrW6GJohyI0bm825LIpKYWb0NypKEVYIIyqZNGobXwd/I+ixeRsC
	lRylLzpqFLCJiuYUVU3ZwUcgsWhizN1d1qhlAQrLx0zxFqJEnPF6X7vbmmHovX9bcdNbf8St1dX
	qq37Ag8NHnIP+NI8zbTLJcV1lvXS7Y5Ei4hQCO6L/h1hrnBSq1hfIiM0+//jsttB9xkV4YvIfQQ
	bn6c205lh316GI+aE5PovbNX+swulqS9F/+nOooMQV6cLudKqNQWsNkM0iv7CUCRfyquRqenv6h
	I5wbcP38loZq7+brqmuq9MM1zsQ4wM/bAzGvQaAFhmiy2pUrFD50Jhy3PM2TU2/PrxwwkNiZeIG
	psop8YSzde3cJAxSH/oEdLPpryoGqVHdwP1cX45xYW218Hj0Bfnkz8P/dV2/ZMniD3JoYDEd4TW
	PSVm55W3u4mPE91T0LZg2yIwkfJNlmUzI0GAr7XzusFB5ZwvibW7lz1qrXESYzIChwTXZ//kWfs
	e+CU6borm96Z/5HHjA08sXCK9ADGOkX4rdujts8xdXl8DzjIsNw==
X-Received: by 2002:a05:600d:8:b0:4bd:812a:58a with SMTP id 5b1f17b1804b1-4bd92ffe3ffmr52012175e9.3.1797441161553;
        Wed, 16 Dec 2026 09:12:41 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:41 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 09/16] ceph: don't free snapid maps that are still in use
Date: Wed, 16 Dec 2026 18:12:17 +0100
Message-ID: <20261216171224.1546604-10-max.kellermann@ionos.com>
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
index e42ae922f4c2..d87b3539c342 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1308,6 +1308,7 @@ void ceph_put_snapid_map(struct ceph_mds_client* mdsc,
 			/* already cleaned up by
 			 * ceph_cleanup_snapid_map() */
 			spin_unlock(&mdsc->snapid_map_lock);
+			free_anon_bdev(sm->dev);
 			kfree(sm);
 		}
 	}
@@ -1345,7 +1346,6 @@ void ceph_trim_snapid_map(struct ceph_mds_client *mdsc)
 
 void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
 {
-	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_snapid_map *sm;
 	struct rb_node *p;
 	LIST_HEAD(to_free);
@@ -1355,7 +1355,9 @@ void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
 		sm = rb_entry(p, struct ceph_snapid_map, node);
 		rb_erase(p, &mdsc->snapid_map_tree);
 		RB_CLEAR_NODE(p);
-		list_move(&sm->lru, &to_free);
+		/* the last ceph_put_snapid_map() frees it */
+		if (!atomic_read(&sm->ref))
+			list_move(&sm->lru, &to_free);
 	}
 	spin_unlock(&mdsc->snapid_map_lock);
 
@@ -1363,10 +1365,6 @@ void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526834;
	b=ktVbEmi8x4fbQXCfnDX0GHWvMo+WMEQu/7g1FVhjQAECQmL0AHGUJE1Fh0hHl9mCaR1j
	 1ZDIOM1xXWZ5SA38bvAMJ8P71rEAsH8HzcBNtRDhAJc9lANn9nVTvV8t7Ow7ZZ6KaWQNI
	 afjHKRvyGQaov51s5nZB9D9qPnZMl9oPIQYiOFANy0v+PtkcJwkk/rj6+Zjbk+5+W6vqB
	 lWA+FeTfVxoFna77iYaABg1f5UwuVnd4bBkMgggR8Ck5F939+lnsyQHKNVKqP90uGtRYH
	 W8QzQ+Xbr65MXMaqvyEFpcFV79e6WdOvbIBgthDR6ubYYrQ+tloyIzX3nWwwx9PbbvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jq2u73K4dsb2eYy4ZszfLphlsq71yX8gnsleeZtw8aU=;
	b=t0D0eIwNgqkWqAeFlOgHTeT5tJiKguFr3k1hcYV3SzEP1FtObxoK29OHzBlhkJRvJF4z
	 tvB4osQurm3PToCrhqP9rJa5fvuysZCzwE1JuIUa2AYErGMu53W0cEfZL3G1Iy0yQC7Be
	 B7IQVS7+eJN6mqE3Dg36RXHeMNrlo7DbGiVMhYXvpyr8AV60N573xs29zcex6STGnnPVF
	 NlJ2sitiY3mj14RWZc0VHt95NWVROo7sn50A+DFV7cmUKf8nYtl98khQalgrgnPc4QXMc
	 qtLOTTg5LOrH4tR+m/OfQwZJFuVz62XB6aYmgqVTnQiXDzFMb+i9/dKKXlc954wf1ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bhywRp7v;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69034606A862
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69034606A862
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bhywRp7v
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492690dd5daso747833f8f.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526833; x=1798131633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jq2u73K4dsb2eYy4ZszfLphlsq71yX8gnsleeZtw8aU=;
        b=bhywRp7vz0WCbUUQ5iC+hyNDRigg6PXbwOauTzEZjcQfX+oGC+5VDU4vdULCUEp8kE
         gN0di40ei2SMrw1TWNm1W5VMsvm1UX1idmnXsE1bFThf5UN5zgVJauxFFGodykyTq9gM
         F5tPNT3hgk4eIsMQ+1Iq5Uo6QVS58+xCLSkX0W9xAHhU9grlm2lZUeaEYANfEjrTWTG/
         TNjNgHE1vIQeVbgNdia6Dngao5xEN4UX45KzZb94X1EeS+OZ5k+D6PRTi5NnF7ltWVn3
         WeXZ4fXrMB6th4/pQ4V3R2nJAGjh+k8RAvOBybUWVUSTrww4tQeiCfwUEbYtVUbnxIdy
         uyzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526833; x=1798131633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jq2u73K4dsb2eYy4ZszfLphlsq71yX8gnsleeZtw8aU=;
        b=Q1gdiB85SxbgettA2ymCxzzyzpY1feCbEk2wkJ26RylhqPoU9RswR2RifK63wRP/PV
         8gl5qeEa/HC7BJw289nKPvGBboIiUXAhQxdK9Ry04qdodAWGOYG0S94VaiN7flN6Dkf8
         bK6/LZwhyMjeHMMBb4lE5727l0HuQ5nfDmbLcha2+iSMg6lizt5eMDmLM+vbCxBho2AZ
         sfgNCqUNVK66tfgHakftY+ulkoI3KfC+0Y3XJODOC/SOHwi3C+GBNdF6O6bQnc5jansP
         28eg9PAPsV/nMWAdbeQ9fFoe6e6VHOiajTb+IsYlsCVIUSjafB1HfpkBDQFiG0LL30Xu
         t13A==
X-Forwarded-Encrypted: i=1; AL+hErGlThHDtResA/3h6zl20UNwHOBkabJ/WL21QoSa0IjREg03uSSfjrisP2cGBebJwjGDKV1kXuA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlNzqIYr+MiT15LqnsDmE/UqLi3RVE1xVEb277cNkKPR/OMEB0
	XcuHCRpPSINQVvM0Mw2JPq7jiV8Nf2kf+6NmD7ExFm/fNUNpAdeUMZoDO2fMjHPBrpM=
X-Gm-Gg: AZFdTZfq1kPDe3mj+fMOevsDtUhkAXQs2jSK5lxaM9Kc3xhsorsPjVVIANMjZYyvVWu
	e/jBsvYIvruGi5x8HgIJRVLe/1uohZaiSR/C/MLFmO/+tTD1dtynxWApN7TjwIA53Eyk9rpzfI0
	bODuhcF5a6v7/3N74r8xXP9YK7y8i2tFOektpgA7Djh5gR+oGbHSYdrZ5jaRxrt+mUuwZfrdYrU
	SjIhhgIgK8DXiGPLuj6K0v+6eBqIxiHtZ1R7BNjbNvRmAqS7QkPfKDLaJyvlqc8AnZjSHMRXAV/
	yyDB91x+EBLb8uU1nA4wzAQM4G3VB0y4HeATAS21Ca0d1zO7XMiEiLmFOiNMOhIHJzfH2r7D1Co
	J8sdjolQvoKGgdA35B4GRHQ46jrlccjTK668t0n9eZPjq6cxUOaCMBNL/Uv70aX/fQPv7s3udii
	8sh+KU7AXkHRCMeGxb22VcvrcyUvVoYvewnlxDWI/jItW8OhkhYkrO96V2HPWl1i9P0kvSzZZNA
	u/0lzVErT1sQKDIA2QlNzoEuNldfkLy5idfiRTsVdxFyr7VMaLWmcm5pVi6LdFVgT47zAJNT0nY
	Gl/sFDznKoFSHmNWbz8UUwDHDsHf2ZVpj3mTw015/UJLsfr1CGXQy5FffpWKklOZMOxa3ZwfQz5
	bkuWOy26vntRMDjA7WA/hDbaW7mOtkglN5OJ0f1UuP096WUifGCebxRZyC0kvdy0mx5KAsinl
X-Received: by 2002:a05:6000:4a05:b0:4ec:a2b6:3615 with SMTP id ffacd0b85a97d-4eca2b636c3mr3236309f8f.54.1797526832855;
        Thu, 17 Dec 2026 09:00:32 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.32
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
Subject: [PATCH v4 36/43] ceph: don't free snapid maps that are still in use
Date: Thu, 17 Dec 2026 17:59:48 +0100
Message-ID: <20261217165956.2732454-37-max.kellermann@ionos.com>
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


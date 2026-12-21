Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839588;
	b=uN7s5F27Z7B00os1YN1I+E8UqZ3VEJiaIc5Mi99DrT/I5VFbxii4HOusDatYYKkjjJJJ
	 Qr1l64V2pZcr7NRxeJMWrQLPYMgu1SEwsP9xtvSGZ1qMZCti9gHJhv5k/g+pUoOzK3atY
	 QvMD0AVu8A9dl67EEKtY/MuMsGv5PYklVmY56lMofwxEW75/VkUympEKmWieWC98eIfsa
	 wbo31zcKqQD0RxsEXYGkupSyEaehqMXTZnjgzrjxhMRryecSu4V3NIt8134R+BSJSTBgR
	 8cQRUv6vCuuiWI5SM4B2ckOgemNG/4ElHEHrzGSKC8GqTIbUGMw+mDeWz+OlZQ7l84g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OXEZQZ7E/KJ825eeXJZhLSd6ivKXo7Uzrw5cEaepLJM=;
	b=1zbOihgRCeCChE44mXuv8iX1W0Oq9o2QoV97WLryRmkvoaDJFiJHoaaHq8s1dgJJ4NMg
	 uEtj3UdR3htJjHwycZ3xnsL7aVIFXT8HtHQnndA1yg3Nk+6eDSFpMtpw28Dgmapfkjg7+
	 ohZmB4lzmZdK2KenL5av0XIXlvRMAJoGjMmHgNM3UKXvJaEYQE8HygCudPZiJCfgIjhZT
	 zPUMNVQV+OLdogMvocBEwYg+2r4iu5QAcp8gscaTk6hPJEw9O7kas9MNxwr2WiSvw1nFv
	 0Aw9jx6gFPLXpyA4H5KreAjdzV1jmMrGLz+vqWtMofuaCa6zN3H2uefm522YhG3yuBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=c1VAk0zh;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F1260752E5
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0F1260752E5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=c1VAk0zh
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso7000155e9.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:53:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839586; x=1798444386; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OXEZQZ7E/KJ825eeXJZhLSd6ivKXo7Uzrw5cEaepLJM=;
        b=c1VAk0zh0LaGNDZSq2TBB5xHfRv58AdgccJUXzeQnYGVPeDrnGM0TaUUOAyCPrxKLa
         zU6/3bshFa3mQELYYMh9osehEvRo669UhhtrEduJQs7A3NmcCGg7FmotSOY1RpE0ODzS
         43YBluNCC0Ozdnx7O2lZmHqFaum1yvtUz/BGT3uwsjtE+CSzCHnD0duEu+hNZXghAbED
         bXGakWcGq3cRlNODiVhjktqdd3raQjAJGRJYDz4sZUK7HoZtxK1Gu1/550R3WnGexT0b
         WhRoTrWl2j2kQXFlcoTZkdfEIzZ4O1IulwuXRtfcsz2Pm4Lb3yRDwgmoSRB7GOKxcbZE
         Y8OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839586; x=1798444386;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OXEZQZ7E/KJ825eeXJZhLSd6ivKXo7Uzrw5cEaepLJM=;
        b=Vz0TSD1ZgPd8Hp4VwXlu5XJ61jZYgICxHyWS979K76sHnYQuXVu6obZaA6sS09xITB
         HIZequesHwHnKxO44IjGWuye7qZz0G+o3VlPczRqbUvremzAvac5BubNM2z/5btBN6Oe
         R1R4CzSabAFsTcJGQ2gICzrEVD05WgZIXbX1zNfwEJQUX28Mn9piBeaxqDcQ29LksjPa
         c9OdXXmUubwm9iui/HEjf2Rl4sC96vM2jxid8qI+S1B832b0WJsDRfaFtYc0VBuSxWsW
         JDfJfqGB2au3DAL0LqAftBd3sdza6tkWXl27nh3+isYFYOnK5+FxJshTb3XkwtmY8FGp
         1yZg==
X-Forwarded-Encrypted: i=1; AL+hErE3Us1v3x6qIC5DuzVrDlgYQahXI1lIdGLiSgy+fSlGQOlN69Ggq27RaNTQJOdsMjYIcYAsn8o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuN8HjPpRM2DPbYQYYQt5JZApIN6u/XYuguKYZIyffmaNcoZAT
	tnOqfu+kLoDlkhnfV5wAM/xBClbb/XJ6c3AxVVMr2q15xfL4wpuyd7gHC/HC1UNYHR4=
X-Gm-Gg: AZFdTZfDgB2Mw4a+upNIlKI/GXXJ1ZtkoWxd5TJQZhFfwtxSJjy0ZW4N/MO4zAJvNqF
	0iD7BScMYbW13hD5Unr6i3io9UUZW3rTLhGwj6ijDeOPRrT7eC/lEBPWEu+c9sYNwlhQlVkjiqD
	EFYSQ4kKjVzANOBwjT/whiVTyZznumyiKNlAbS4gXm6FXdZSIjPFL2G6UsUsLQCvaGZyuRAYMvF
	Tzgm9SRLTrBtJplery0AdT/Lg4Ic91hw1UIg53Wh5s4Jdu7HvcSFy87FcZbQCI51kHx8lC6x8qL
	xjIJu2NdSmec7xO2hPPfj5d9WGx3+RJDXtOPv5smYXE5y1mthfTmloQ4wZs62VHWuHu88vFRD9e
	hGRZH2UfmOfjEkISHHXY34Jn5ycksseCPqLH4U/slPdbrfJcRjmA7pftKIRJas+WzYKtTIB47u4
	IVXAd4hEjicLQDUf27AdUdoaozZLbmv6kEQx414L32FGPslwfcdUa/K2JuAFT70Tuca4IJnpwBv
	zhTqT5bn4gbV1TdQNezBLLkxsyVEE9nN32ePok0QvxNE5hK58lylNPOS7168jTrMwRxULf4tZ4A
	QnKR9eyVoS4WCVjHrC661baCy55/M2tNShlBRIEbc+zcBUrULPyXe8lCwQL6KYyTRikAbDQK4Be
	IK/s8rDvombgPcci4XEiE+KsiLm/V/NU/Xuzb2/vKyF/DnneKag==
X-Received: by 2002:a05:600c:c16a:b0:4bd:b6f7:7adb with SMTP id 5b1f17b1804b1-4bdb6f77d0bmr77908365e9.26.1797839586114;
        Sun, 20 Dec 2026 23:53:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:05 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 57/64] ceph: don't free snapid maps that are still in use
Date: Mon, 21 Dec 2026 08:52:02 +0100
Message-ID: <20261221075220.308494-58-max.kellermann@ionos.com>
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
index 36dd47ab6feb..138455a5e7be 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1316,6 +1316,7 @@ void ceph_put_snapid_map(struct ceph_mds_client* mdsc,
 			/* already cleaned up by
 			 * ceph_cleanup_snapid_map() */
 			spin_unlock(&mdsc->snapid_map_lock);
+			free_anon_bdev(sm->dev);
 			kfree(sm);
 		}
 	}
@@ -1353,7 +1354,6 @@ void ceph_trim_snapid_map(struct ceph_mds_client *mdsc)
 
 void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
 {
-	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_snapid_map *sm;
 	struct rb_node *p;
 	LIST_HEAD(to_free);
@@ -1363,7 +1363,9 @@ void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
 		sm = rb_entry(p, struct ceph_snapid_map, node);
 		rb_erase(p, &mdsc->snapid_map_tree);
 		RB_CLEAR_NODE(p);
-		list_move(&sm->lru, &to_free);
+		/* the last ceph_put_snapid_map() frees it */
+		if (!atomic_read(&sm->ref))
+			list_move(&sm->lru, &to_free);
 	}
 	spin_unlock(&mdsc->snapid_map_lock);
 
@@ -1371,10 +1373,6 @@ void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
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


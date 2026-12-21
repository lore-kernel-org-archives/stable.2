Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839567;
	b=yUnmoANkK6npLi7UzjcwmMNElxkS9kIW6Bx7zJjA6VOj/GV8YHp0v1JUGCwspW5oYgDm
	 6bxmibQh/zNXbuEgjVLCPhJDWz68kGiOnZKLHjTYzrcNx1nl5Oh3ZIzQMkCeLcEni8XzR
	 GBSMg2yvDy2sTKdr0dMHFDAU1bWMB/HyBlEQXzWWa7ConkfThlcz9JRbQrAQG013Xw1XM
	 g2Xq+hPyjEAbzJF+9D16rLti1p8qYwapRE6jnaqMDDDR2hhgtEAoxCCY2XXYSfWbnXXnp
	 1piLNnPBL/k4I2I2cMPlYjLEawdEnynSH7Mj67vmt9UutTFfgJfMfSGib9OVkHODFpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vtkfwssNPT6rWIbsDLeUHHd7IK0AEYLXODHz0UJ4gqw=;
	b=ICKjO0OXeeNQgADuRQDJRCXnlCG23wK1dSFsqQBhX6Eiby64oc0uczFTUFQZ6yLmL5W8
	 +noJ3ue7ZeIbwnfn2JudERRZEJgUvrmD3DtaUbHzRfvf5/Uvs6XMU+wDYj3cl72jHi6yL
	 mKjiUYCWWscE7FfW3pLmRXuC2As5ss/OEJhcwMiDTypwlqetvO7ooESRoDmCdiwnw0xjQ
	 jAK8eT7+N9YL2KFK5/HzmljM5M3IW2Zu2oJdrGuFriRTSDJDuXOb+IM2c+5U6k7TiAlkD
	 HKVq2i33wBZOLS1OfQb3dpzySSKrcGGrxUn5teMazee4tsse7dI4Nbg1S9dYi4TFcwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bS6h7CQg;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F8C606DE91
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F8C606DE91
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bS6h7CQg
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso2356214f8f.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839566; x=1798444366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vtkfwssNPT6rWIbsDLeUHHd7IK0AEYLXODHz0UJ4gqw=;
        b=bS6h7CQg5veKGo+1K1OCSN+1e1+VR1gQLNZuCpgkKXVs2U5WvVb6WEY9oNfgIXBbAh
         M46tqAc206qc4sGorMpW7b9Ju7p6t7lJkGiFBQiYCWpk6zhRlx6QMYttFA4KGxJt+8Ki
         KdLiMvk031O2SCbhViRNCi64fKLmTRV9CIZxYMw8HmGVnh0oWtA/E8tVL1JUQcPkF2xT
         4NT/susesc/0C206GirtulCDQREfZki4Ylq/cKTrewY0c74rAhllUbVuCGpLodU0/uvS
         UAuUf3eEalrCmBbS1ff7+iAsr5nfCKJcsOYZzI0it0/UmM3i5IGGFC3LIUGZ37P9AOuE
         zzTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839566; x=1798444366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vtkfwssNPT6rWIbsDLeUHHd7IK0AEYLXODHz0UJ4gqw=;
        b=J7ownrqHU1S2NNAAHyBH4reja5k2+rYoB0DS/Zt2gK1m2enPNf/RNUpLaq2DYuY/fj
         2bj0pG1FDi0HS4PXd3ExzkP7/+M9eQUeHD09bmhdlb5uoBfjX4x50LDqGcvSbX5FKQ7n
         7/QmZ8BlSCeJEbBrP1nAAjX7mgNsCGXwXg2vCoeYdCeWuy43rHOShgt7DN1UIesAxvXy
         J5zEqFLx6j1yQjsu5RYAZ1pzB06M/nAOGYsWaLMEk+H5bhe0hTa9BU8HCyMvTsAW0VVF
         vpj5KSXIfxvSQ9rxD83gF7u0LZfg7X8ro8Hi2JQhn4bRW1Z7sbZRM1YRh18y/Gb7Sn7W
         kDaQ==
X-Forwarded-Encrypted: i=1; AL+hErEoXScYTY328nMe2dLTTmRcluuyBcqmzKC1tCpqc5BKzvrJOkQHi2dFA3HbzY3KkgRzIBQU2eM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkuJ1ajBxBTq3pmygdYSl/9taHURI+W5iAZheoRg89XQVqEB6J
	gMB6oDxw9P7U1BP2PCGPA8s5vJnmrhbaZ5JqeniGKwkLEwqcR1rY3mvJ0bwwwkBTrs0=
X-Gm-Gg: AZFdTZceFZAH+zXEgm/v0I0sjjcvroiG6jnYdQX/Z8o2c+2my8o/XUrw5CK1ZSRk1ku
	MgbjvnvaCmUWvT2FLVnSdaTb+bJqru2JsJ7elje05n7KXu81aZqh0llbveSXPStisOVxrJS0xB/
	wTWrm5grtaF1HjmiimNjeW0gcJw0dPGSKrCbivVyjMKDCzJ5kwluhCCdRcQs0YYOsaTGEJewj1c
	t6djTB9hBQPzx96Hmy+T9Yr7gVrC8LOv9/ZcUdr15rcn17BmKopd34vT/flBJb3IpN/26NiXbuZ
	vKrPDsNCePqRUXvkv2vWkOjwnNMfYiyQe5tN4/ANFbAtsswoEea2kNRYGhcfV4Gi/75WtqqoRK0
	aCjjqs4kJFgq2O3hOVogH/SeXbrGIMDJC2zfsYqwv4vW8nfHGc9op5j3KJhP9wiznTDfEdYlfCq
	XgqfP8fANWuPCJLtZEHfS8o1JDyhGIc590iGFkjmdxI+WU8onpJHPC5mMeRqpf1tjxyouvMRv+4
	z/O8983hgmJARwRosEycS2DaaN2a8k+tpMJxCPPoWZtczlSZ0R6Rj2BHeB8EANRUecOh4GVyRbn
	a4JevFt6NOd9h4y72MY9mXRuC1zKaoqP/HMPeq4vnSU36OIhQ9HAj9VwLHyOgLouCuYhPu86PEU
	pEkwkDMY3kDmM9imUktKfwB6q6ooirHkWICkb9HhuyByTA1Jccw==
X-Received: by 2002:a05:6000:2302:b0:4ed:43d3:56df with SMTP id ffacd0b85a97d-4eee32f1af9mr9991668f8f.20.1797839565816;
        Sun, 20 Dec 2026 23:52:45 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:45 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 28/64] ceph: wake flush waiters when purging the cap flushes of an inode
Date: Mon, 21 Dec 2026 08:51:33 +0100
Message-ID: <20261221075220.308494-29-max.kellermann@ionos.com>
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

ceph_purge_inode_cap() removes the cap flushes of an inode from the
global flush list without passing their wake flag on to an earlier
flush, as __detach_cap_flush_from_mdsc() does.  The ack of that
earlier flush then doesn't wake cap_flushing_wq, and wait_caps_flush()
notices only when its timeout expires.  ceph_inode_shutdown() also
doesn't wake cap_flushing_wq afterwards, unlike remove_session_caps().

Detach the flushes with __detach_cap_flush_from_mdsc(), and wake
cap_flushing_wq after ceph_inode_shutdown() purged the caps.

Fixes: c8799fc4674f ("ceph: optimize cap flush waiting")
Fixes: 5d6451b1489a ("ceph: shut down access to inode when async create fails")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- add a Fixes: tag for ceph_inode_shutdown()
---
 fs/ceph/caps.c  | 3 ++-
 fs/ceph/inode.c | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 7519fdf7e2a7..452b00f99e19 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -5550,7 +5550,8 @@ int ceph_purge_inode_cap(struct inode *inode, struct ceph_cap *cap, bool *invali
 		while (!list_empty(&ci->i_cap_flush_list)) {
 			cf = list_first_entry(&ci->i_cap_flush_list,
 					      struct ceph_cap_flush, i_list);
-			list_del_init(&cf->g_list);
+			/* the callers wake cap_flushing_wq */
+			__detach_cap_flush_from_mdsc(mdsc, cf);
 			list_del_init(&cf->i_list);
 			if (!cf->is_capsnap)
 				ceph_free_cap_flush(cf);
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 91ea0d87f9d0..c3cc84637e8f 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -3474,6 +3474,7 @@ void ceph_inode_shutdown(struct inode *inode)
 	 * instead.  remove_session_caps_cb() does the same after purging.
 	 */
 	wake_up_all(&ci->i_cap_wq);
+	wake_up_all(&ceph_inode_to_fs_client(inode)->mdsc->cap_flushing_wq);
 
 	if (invalidate)
 		ceph_queue_invalidate(inode);
-- 
2.53.0


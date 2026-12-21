Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839564;
	b=Y/sN5s041v4ce54Lovx+y7brEbXnGjcSCYogqzd6nzJepAFV1Ot313G5sQK1jsIOZUao
	 faJETjI2PiG5h/usVOsS8opnHwATen1/6hRFhDciCg2zLcVrFry/MAuCCPHHNfa9XSuqr
	 vzuw6fZni1/tQ+QN73S2GiwUvhfBFCJ+ERvRTHPdXAO40VEJmIVcN/XJBv6MiCCT5btb0
	 qdfUcc7Bu944CJpNAbqP7iOHA2dpP+rkQ2t0tEaZRSqdDDKk0/qnZ/wvzE83Gj/OGbZd3
	 k2vTvWpaOT3UFwhC40R8TaZdeqbdYNw1lOnVqoyAaIVPk2/pM5zygUdjamY9dYnJRBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WmfqPZfBLUyf+cQ9LBhQfVFZveiSjxhcuoGYcs8Ores=;
	b=x2y+GNpKamWGXbhW2VDoIbBiyFxjRGcoZxj+6lHU88ZoGJ6/adVciMe+VbBAKDPTSkP9
	 YwLYyYLo5PccXKM8dotPrs7jRbmW7t/NcI8XEBQhI7evZCmrfNnGmB0U2eBY7vWzXUEUb
	 47koiyPgM8XE/JsJfP/yqI4jgoPjrUP4G5VF+g3IfXwaLv077ijnsAXlQKooL76Mm/lVd
	 JprM072y+u+xRittffxa06IJvG+vT28+rKXvvWq9FYKZfLMwYHo8B53/nEhr7tr+WN3ax
	 lw4xvETKlsahjMTUlLeprwmqu7sKBYMrc7YEHWfYX6H+A4WJbinXp/cnTrj+MUBDckw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=WojYFxUx;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97AD9606C871
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97AD9606C871
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=WojYFxUx
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ec860521d9so3313776f8f.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839562; x=1798444362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WmfqPZfBLUyf+cQ9LBhQfVFZveiSjxhcuoGYcs8Ores=;
        b=WojYFxUxwXrcU3iktqaCg578jDld6xtmv8ulR/8edSYGtEA5/6d7jd48FBse6FsnMc
         GXCBSwlah7GyRjr4z5skfMPigTIoQ6U+GVqs5k+nmTW7fC05ma8WY96vXVwla+OIgInZ
         PoxTX99VyOBtj1QXvdXaCsLzN0q5SfOPJxNSr1nWJZk0B5NaixoJd2pWA9qKcy2LDS/u
         yY+PCdxBa/YidkgDOYNrRUS2E6vPzTM1nN0PlwAHhk+pcLq7giqPvkaPT4UfzQiJp0B2
         bCi9T16EJTih4M6yRpdqf/SzOZMkG52Rta2TUDNZIs55wvAdY9mjxYXWg8QgePUdpMjN
         57uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839562; x=1798444362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WmfqPZfBLUyf+cQ9LBhQfVFZveiSjxhcuoGYcs8Ores=;
        b=nz++r5Gp4Z7uPe6xlwawpfSg+I64liWJzSb4eVuz4z3JwBTVwMSPPEt/HkXgSAgkLJ
         gJWXPnnlPZUvi8OD0xYgD2Q7ntr3/2Ut8Z5bqrCc3yg8Wv5L/au4LUaWaFtTTBRa02I3
         6dieoRhTqHtpuzZsGSduFQ88JDMpppTKKrwQ0PU/YAuqWBHpCbDjBOnn0B+91oddAJKy
         dm9aRunNC3xHU09GWPVX6lgPDs8bSN/4bRuFlsTQ+XUaxUiswK7gHoa87y9IxL3/mPrE
         6/vWAsb9MoXOSQapvDj2WpOEQ/lI4EEm3IBeL5lsB4RZ9MPSa3ORV5X+JclWtiToODZF
         U9xw==
X-Forwarded-Encrypted: i=1; AL+hErGuvL5GXkqwR354pqAzwoaGOCQQnXH0YDr9Dyvy3OPy5FE1YnIzlWfMog1UHxSoPtSs5RwbGyw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgbHZJll3TmqvZXGCljLF1xvgAwLRqFsFoNdOuaNc+eEhs1H6s
	r5IHgS+RsCMeKlyLD9h/7JJp2W8qj0/LI/hVFpp9tmbdZtwCVWxyLLGvqJUQNai37M0=
X-Gm-Gg: AZFdTZc6cJQYQGjGyMF3m+RAEwi6Mh0ywWTiGxeaKooRSrwnZVm+VFerqdyln82MuU2
	DTSmk4obZTU6PO+srPghoRpyJKpeZiGpgaDaJR2Pic8hwyAKwtl4GGj6k2ZReMfqrxtFBQoYo1Z
	nzC6SK+Ms9TKk6eZVg+9ADuQHCKSeT2SeRbVafLz1+A9LzIKePMZ31o130Ixx8LbGD3qIKMKLMf
	QObGIn2ZeBZ0FVHNsBkp2EH1jhgzwBJv+rAnUXqZh03lj4YRCQ5X49w7oT/G7KryKvmQrYdSk9f
	N4OlKtoHv00gpcQDRuzuoHZycubR80p1QBFACRywXTvIfBJsUBmNUA8N/FgSUb9hqvXkyvtUGSg
	vWSJyAMZwkH6tu3DB50LO0kAI78XwBbp5z+K7HC1f3avTOC25WwcmAN0PVyS8Acf2OFt4iueMSF
	mbDgsJkVbEgqZHdNo1IGASXG/RmLjHSLr4fWjx2sGrcm18vijxaUJCWQZjx7xGufYS5fDB1hHF+
	rAw9lS/9tyumHFylgXoxviGVry52l7lNuEvBMgWRSYjhWDyhsIISDShdQ1dAFEncOQ5IcwgQn8Z
	E7z7Dan1KW1OLM4rkGhhtnHu04CjSd3fklvRvU6DDA6gGGVQxl640Af3vyBkhCW+l86kZYyx1Zc
	XsOaE7x4WSkAmMH28xvZtgwv1bDs+3VvrwfE4nLRyztdfxahliQ==
X-Received: by 2002:a05:6000:2285:b0:4ef:df90:e893 with SMTP id ffacd0b85a97d-4efdf90eac1mr2087636f8f.36.1797839562019;
        Sun, 20 Dec 2026 23:52:42 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:41 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 23/64] ceph: don't let session recovery override fencing
Date: Mon, 21 Dec 2026 08:51:28 +0100
Message-ID: <20261221075220.308494-24-max.kellermann@ionos.com>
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

ceph_force_reconnect() sets CEPH_MOUNT_RECOVER and, when done,
CEPH_MOUNT_MOUNTED unconditionally.  If the client gets fenced or
force-unmounted after maybe_recover_session() checked the state,
CEPH_MOUNT_FENCE_IO or CEPH_MOUNT_SHUTDOWN is overwritten, and requests
and I/O that should fail go on.

Change the state with cmpxchg().  If it changed during recovery, abort
the OSD requests again, as recovery has cleared the abort error and
reset the blocklisted address, and skip the rest.

Fixes: d468e729b74e ("ceph: add helper function that forcibly reconnects to ceph cluster.")
Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/super.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/super.c b/fs/ceph/super.c
index d6fd7a241491..1a450fd1dda7 100644
--- a/fs/ceph/super.c
+++ b/fs/ceph/super.c
@@ -1720,7 +1720,10 @@ int ceph_force_reconnect(struct super_block *sb)
 	struct ceph_fs_client *fsc = ceph_sb_to_fs_client(sb);
 	int err = 0;
 
-	fsc->mount_state = CEPH_MOUNT_RECOVER;
+	/* don't override fencing or a forced unmount */
+	if (cmpxchg(&fsc->mount_state, CEPH_MOUNT_MOUNTED,
+		    CEPH_MOUNT_RECOVER) != CEPH_MOUNT_MOUNTED)
+		return -EBUSY;
 	__ceph_umount_begin(fsc);
 
 	/* Make sure all page caches get invalidated.
@@ -1734,7 +1737,12 @@ int ceph_force_reconnect(struct super_block *sb)
 	ceph_osdc_clear_abort_err(&fsc->client->osdc);
 
 	fsc->blocklisted = false;
-	fsc->mount_state = CEPH_MOUNT_MOUNTED;
+	if (cmpxchg(&fsc->mount_state, CEPH_MOUNT_RECOVER,
+		    CEPH_MOUNT_MOUNTED) != CEPH_MOUNT_RECOVER) {
+		/* fenced or force unmounted meanwhile: abort again */
+		ceph_osdc_abort_requests(&fsc->client->osdc, -EIO);
+		return -EBUSY;
+	}
 
 	if (sb->s_root) {
 		err = __ceph_do_getattr(d_inode(sb->s_root), NULL,
-- 
2.53.0


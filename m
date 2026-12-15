Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333703;
	b=vbshNt0fyG14yQX4NP2PUng5Yh3sBFpu0SYbNWLI/vThnx03DbZrMOhfLV0xXQH/AMTP
	 u8rKT9/bX7MzIKOPrngYCSEiwXbnBvUJWkGyQIrZo926DRyQ8ymDl/vP2KlqbTMOZUAi0
	 Q7EXPFGQHU3b9C4DmoL8s8bqhQG/jW3U3DP30ZSEKOM0DeB7rrjZMAkCnf2HmCRu1NNG1
	 F8IXkSTBcYegt4MumodOHS5cQveRq/Qgqm5b2qyZtWiQ/5blFBE7jRRdWKtc3+idKuI+W
	 94/LZfS+nNAjHCT/wio0y6eXWkxzya18Dt2l+7YNZyKTIhvvBU92VQOQgteRD9Lww6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SqFCheSKDf9Zif8/UbFGWuBOLOUzhOt8kL+ogYG4Phk=;
	b=SyXJ8bKosH2hQFD4+MdJk5vut6cH6CwBVNovI/2Ol7QmzHWj3qHyryGjpwnsmXyFDdsY
	 pBJkY7qNqtrKv+z2XPT0N+dMFpieeYX5CK8nGEuBaD2E5Cl5KpGlDNokjSfY8J3glgpmN
	 Wmdn4AyNsLb36R0QJs9/+BZ2vYjsgL0rvvNL91KyEt+JGP7cCzKPUpTy/yybdQl3JzI9W
	 UwYuHcgSA7gTyg7r5LZds+Vbzyvqu9ghUE4Y6QSyPGWDrXNj+OFViyx7eei0ahWaiHzQ/
	 I8YGy41htj8jCy6T+WCNwH13luQlmWGJvOIt/DUa/OlaPOp2JTik3AxpaJYoBkAfkBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOqoIfB3;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B84606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 11:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95B84606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOqoIfB3
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3869f03af6aso710595eec.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 03:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797333702; x=1797938502; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SqFCheSKDf9Zif8/UbFGWuBOLOUzhOt8kL+ogYG4Phk=;
        b=zOqoIfB3Z4qpLRyKZLsi14P5CstpRawYz8dYVA0mtDukQ6AxyJxtNTPpBxf6OFueW/
         bXeOm5pbgj4MwE/dybZ6c1u9PeLJs5/q46wxfq03Gfo8Kol5mM1Qx1DwRYPhhLV3hm7k
         N+tkSDFhkwlmNMawajZBY+g2Eq1QlhSSMzHSc5+WCEZQEnOpoH54ACl7PwW2nRJegsfj
         YdYvGnGitlMfj9VTslLkHEPKS8ThqxBFADhyp1s4cvfZ3NZAgjnfYa3l7FHMO5IJ1asz
         SYixLeBlP6zvQoItvlxWDsu714QpjN+UIGeWsVCc3k1521orC9HVbSomfdIFa3U3VHvP
         B3hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333702; x=1797938502;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SqFCheSKDf9Zif8/UbFGWuBOLOUzhOt8kL+ogYG4Phk=;
        b=wZQpJXaEawIAzlMxxh+sUYiZhap/2RD2y2Hjp6pwL/LJR2UlD16nGQPAF4g8v63/sX
         bj2VATGCDBaxeIsvjEoUkp9C1Nm03d3Ff0LXjtsv20z5dfcm5FByYD2UaOI8sl5+4sZQ
         iQuYNPO0QP07v2ZIOyk4Ouq+MeS+ughtFJutzYhZf+4xPVULRCpqJdg8I9AKLcd3Zp0+
         YapjmYcPSuILjnSk20OqcRq7cmKqOnMp1QLlXCfhfQKyRTb5rMevfSB6AaoTtFW84J+C
         DN+nyDIbhVC4eI0McXM0pQ0vh7XZe9i/P1ElT3kmxQRTBgqVBzJPOXC/uREpGLKVlKkQ
         Ihlg==
X-Forwarded-Encrypted: i=1; AL+hErEn7pa8X1qg3XkH0AcDLInCBLtBiKlqELDVyt9yv4MwzqxtCxgKcQPXe20Ez1XF+fIM7GbOJ1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDzLPzJFY6BG/Oantu0O/ELJ4gZqtaC21+CNmePUGD/lr+0BNq
	kuf3Qgsge2xHiDU02s2DBa1Q5n2YaEE+TdwO6aZcc0K9AXpHIX0SPQBw
X-Gm-Gg: AZFdTZdZYtYUxgbGvP2iETNBab3UASewoawC/6N+rIeQpL47XVXKJeN0efrXT27UxAZ
	hkxMBSy+j0LAoR30kC0IVxk4i7Pps3hdM7Q7E0LMGAJOKdzNrqdNgy5eUILTrm91ZmI5dGSONTS
	7yWV+M70Y+XAam+rRp1Ehc1//LIK+edpbGn7SREuYO91FOQajeH3MoEl7DB48mdmXd3Np0XSnMr
	tloyoWvSGMsTLphP3XdExGgGI70OyHvwq9eaWOGRuPGeUnhv/e9A8qap+C/WRGN/e11ZNDoZtSa
	8tzSXg3WMIAl0kkG4KmiCBKwdRZISVZ7m6tZCcFQOItpgmovUbQl+5lLIDx9aQUfZnyhPc/dO0S
	zfqekAG5VWCoUVTuPSISW6KIuADHnMk6eMgwE7/1kqC8T1fFZWfO0Gc0mU8w15l3ahKAeLDiYdQ
	qUuowLnCImts+bwCLtzFihVcqAC43GwSApJgkZwvYb/It3ro6Uc2baJsJMtXKOP4s/nrFKZXXWP
	dYQb63MbL1rttk21oRhxlg4aw4CMNXuJP/LEpvA6fG4tleR83uhCbXnaQO+piiN9jIEgszloyRq
	p12LRY3/2/+pDjo9aR23Uctx8ZxmMqrr8rQV6T2CJDnDFj3QjhcW356jqKEaQWcuBE97sWEDsQM
	VXq+dneOM1fcIDr29fs0tvj0at5hPrtRBjSFOWHFnr0u8Og==
X-Received: by 2002:a05:7301:9f18:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-38a448d4200mr1776525eec.4.1797333701409;
        Tue, 15 Dec 2026 03:21:41 -0800 (PST)
Received: from 135vml.. ([121.152.194.236])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm4307716eec.10.2026.12.15.03.21.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:21:41 -0800 (PST)
From: James Kim <james010kim@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matt Porter <mporter@kernel.crashing.org>,
	Alexandre Bounine <alex.bou9@gmail.com>,
	Dan Carpenter <error27@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	James Kim <james010kim@gmail.com>
Subject: [PATCH v2] rapidio: mport_cdev: fix use-after-free on failed RIO_MAP_INBOUND
Date: Tue, 15 Dec 2026 20:21:31 +0900
Message-Id: <20261215112131.1610598-1-james010kim@gmail.com>
X-Mailer: git-send-email 2.34.1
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

rio_mport_get_inbound_mapping() returns 0 both when it creates a new
mapping and when it finds an existing one with the same RapidIO address
and size.  In the second case the existing mapping is returned without
taking a reference.

When copy_to_user() fails in rio_mport_map_inbound(), the error path
wants to delete the mapping "if it was created by this request", but
ret == 0 is always true there, so the only effective test is
mapping->filp == filp.  That is also true for an existing mapping which
the same file created earlier, so the error path drops the owner's
reference of a mapping that userspace still holds a handle for, and
leaves map->filp set.  A later RIO_UNMAP_INBOUND on that handle still
matches and drops a reference the caller no longer owns:

  RIO_MAP_INBOUND    kref_init()                      ref = 1
  mmap()             mport_mm_open() -> kref_get()    ref = 2
  RIO_MAP_INBOUND    same rio_addr/length,
                     copy_to_user() fails
                       kref_put()                     ref = 1
  RIO_UNMAP_INBOUND  kref_put()                       ref = 0
                       mport_release_mapping()
                         dma_free_coherent()
                         kfree(map)
  munmap()           mport_mm_close()
                       map->md                        <-- use-after-free

Userspace can make the second request fail on purpose by passing the
argument in a read-only page: copy_from_user() succeeds and
copy_to_user() does not.

Make rio_mport_get_inbound_mapping() return 1 when an existing mapping
is reused, and only undo the mapping in the error path when this request
created it.  Clear map->filp before dropping the owner's reference
there, as every other owner put in this driver does.

The mapping->filp == filp test is kept: the new mapping is already on
the list, so a concurrent RIO_UNMAP_INBOUND on the same file may have
dropped the owner's reference in the meantime.

This is the same ownership pattern as the RIO_FREE_DMA fix [1].  It was
found by auditing the remaining kref_put() callers of the driver; the
analysis, the change and this description were drafted with the help of
the Claude coding assistant (Anthropic).

Compile-tested only (x86_64 defconfig with CONFIG_RAPIDIO_MPORT_CDEV=y,
W=1).  No RapidIO hardware was available, so the sequence above has not
been run against a live mport device.

Link: https://lore.kernel.org/20261207090027.619224-1-james010kim@gmail.com [1]
Fixes: e8de370188d0 ("rapidio: add mport char device driver")
Cc: stable@vger.kernel.org
Signed-off-by: James Kim <james010kim@gmail.com>
---
v2:
 - Add a local "new_mapping" variable instead of testing ret == 0 in the
   error path (Dan Carpenter).
 - Keep the mapping->filp == filp test that v1 removed, so that the
   error path does not drop the owner's reference a second time after a
   concurrent RIO_UNMAP_INBOUND.
 - Shorten the comment above rio_mport_get_inbound_mapping().

v1: https://lore.kernel.org/20261214021935.1451944-1-james010kim@gmail.com

 drivers/rapidio/devices/rio_mport_cdev.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/rapidio/devices/rio_mport_cdev.c b/drivers/rapidio/devices/rio_mport_cdev.c
index 40d2953a9a7f..61c05f0f3e17 100644
--- a/drivers/rapidio/devices/rio_mport_cdev.c
+++ b/drivers/rapidio/devices/rio_mport_cdev.c
@@ -1230,6 +1230,7 @@ rio_mport_create_inbound_mapping(struct mport_dev *md, struct file *filp,
 	return ret;
 }
 
+/* Returns 1 if an existing mapping is reused, 0 if a new one was created. */
 static int
 rio_mport_get_inbound_mapping(struct mport_dev *md, struct file *filp,
 			      u64 raddr, u64 size,
@@ -1248,7 +1249,7 @@ rio_mport_get_inbound_mapping(struct mport_dev *md, struct file *filp,
 		if (raddr == map->rio_addr && size == map->size) {
 			/* allow exact match only */
 			*mapping = map;
-			err = 0;
+			err = 1;
 			break;
 		} else if (raddr < (map->rio_addr + map->size - 1) &&
 			   (raddr + size) > map->rio_addr) {
@@ -1271,6 +1272,7 @@ static int rio_mport_map_inbound(struct file *filp, void __user *arg)
 	struct mport_dev *md = priv->md;
 	struct rio_mmap map;
 	struct rio_mport_mapping *mapping = NULL;
+	bool new_mapping;
 	int ret;
 
 	if (!md->mport->ops->map_inb)
@@ -1282,16 +1284,19 @@ static int rio_mport_map_inbound(struct file *filp, void __user *arg)
 
 	ret = rio_mport_get_inbound_mapping(md, filp, map.rio_addr,
 					    map.length, &mapping);
-	if (ret)
+	if (ret < 0)
 		return ret;
 
+	new_mapping = !ret;
+
 	map.handle = mapping->phys_addr;
 	map.rio_addr = mapping->rio_addr;
 
 	if (unlikely(copy_to_user(arg, &map, sizeof(map)))) {
 		/* Delete mapping if it was created by this request */
-		if (ret == 0 && mapping->filp == filp) {
+		if (new_mapping && mapping->filp == filp) {
 			mutex_lock(&md->buf_mutex);
+			mapping->filp = NULL;
 			kref_put(&mapping->ref, mport_release_mapping);
 			mutex_unlock(&md->buf_mutex);
 		}

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.34.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179336;
	b=qg9IMfBp7Xmt7WPf2rAPRO7qDn7hYXxAPc81s7bmBZVbiCIepGbNDBt7xZkX0wTg9sZo
	 /jPMjF595IQWZfI1jhMyutWuf4JZJkolYSbUMNK8l14IjkLitpzZhSawZEWnDNcXYwxEp
	 LvEsnlHgzMy0/OmiXELBF8DNnQCJuVZG/WgTMHDkmXy4YaNzxPY3nzoFJp3tmcSwksx3M
	 qwm7yfGa3umhTzBDT901P23wvaThXEbf03lSLwIzNWI7cVJSrESw5YtKKWxTD8/eKFXDe
	 LzPLqNjabhSlE8Mal9MN1HzuvMtlQ7c9yAoFTd4VjmpWm2Ih4281InTneq29uFttEmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O3GXNa5GEMfPuh56wZrl9swh9PJIynpUWsxUMZDbqkE=;
	b=x58u73zLeunp+Kc0P6zs52+OQvgTyXrh1BpHS/7scsxs0GNE81Eqz5fgVTPguPGmo367
	 LU4YpT/kBw7gvNHiFAt2noKXF3KJORTN9+KOqNsfOmTz+nNUISCceqUPnw5Mn290UnpQT
	 lCl2RJlxM5TlI2eSfeqA5ed1wdferYjO2zQ44SiI4syh0VkvC8WUba+iW44xZjl7e4onx
	 GXS2oU/ndoG0YeNG2FfAlZPR2BZfmp2cYpWe7nXaF0m62rwapWw6TPDFAU9q5pQxFyHnv
	 eit9+pnQLsL7HJW5hmeMS29Jr39yE/RfT/btBTr21/gG9UygJeTAfe58OmPDqWGQgBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZC4Boc2;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8223606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 16:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8223606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZC4Boc2
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc35989ec3so10236045e9.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 08:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797179334; x=1797784134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O3GXNa5GEMfPuh56wZrl9swh9PJIynpUWsxUMZDbqkE=;
        b=FZC4Boc2SaUvxrVD0rLNF/cgGB8qRCiKsL3rQ0Hqb+Tg575L6RDMLcfFEk7TuyzT7+
         GocBAXM4TxdXDR7zQn+7q+93En0hoH1IjiwC87UTZBM80byimbHNeSe5uWEeMYUEI8sd
         l/W47C5G83ZiRgJZ49YwUrmPwnk255YcoDZOkkW34SAoaytr0DFsETcKVSRFiFmmgTYB
         DpwUqiEooFeblDENzzXPrnPvjSEZ3/QsqQu+DlGLmVZbVEFhuBIQMWgEOaSwLu88Fbqd
         Ae8DCU7FLSmNc2+T6ACaOF/TP07CWobPK161Kc+Uxdv7+yGwtI7+KMuU/2glUfLsA+mk
         D/1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797179334; x=1797784134;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O3GXNa5GEMfPuh56wZrl9swh9PJIynpUWsxUMZDbqkE=;
        b=ciTuzYuSe8ogMEX5VGp5jJ90JkbC93vRMqCFhx2+5uzbIpoeok11+xi4z4J++vhU0M
         Gblu7KtJlpwOKbgWqq6bRDPcdvAqeASJDi1G1bPVMrgXxtKb/6M4aRPqAujJo0FG2o3W
         8OP2dDkTcPuGkobemGE8vrY5t8C2Qd5F8HKtCKIRZkkfi0b4sa4g4oEjtIfOgCUQBL2v
         3uowfRdMyK6vYUMXI/kWIg6CqKl3og9wcFvYd+g11tyGFqElGz7cx2L/QgyAYQjw9U0z
         vcCBT+D/pvteYTZUKSTPwxz67jWdeWrDRJJB1MQOra4pTJvsrSjEcRYtJ1AYayg2np4E
         ob+Q==
X-Forwarded-Encrypted: i=1; AL+hErFMnL6JboroBaA1Rpmc4co76WfK1O9xEu5PWV9LQxEavb0L/ob+yOkOdo0bWXFb5F0j6TMrUzA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hXvdF5OeKtxcO/PuJDxmF47p17f3Ptn08+ruUfU+cgbbB2aCl
	F+1KA70mKoVN2tTW6iX2xBWvTyoqvtoCOlOqZDCEXVRSOwwbwIdu8TaD
X-Gm-Gg: AZFdTZcVmkU+qgUTa6TRwnnX6/XMpAEBMrZoWZD6F813IJ1OwCQw6L1JqHbRUA70ukG
	IEQjDrk1SFLVZmr9tIV1JZNVqhOO7iI3+Yg5aj5E4uE3OlhvEwHQQnhOYTG684tqcZY+7iUAeic
	aw9s/CsrARlgoYsexpCAZo+VjwBbNZ/fBRnfwfWBYSBeKdlXCArPZ9cU5L4I553IVaYkxsU0Gla
	cBvom9H1is1dv53fLmn/6E95kNySbLjn1LVhouzW11N7nEp2VzdG5rj+0cEnjKqJFDmuIWGvw6k
	7cNAcl9yHNGo26bt6VFZfqlp13vfFX/67Y1V7j5eFkxIZJdby6dBBdl+YwKpcRaWslxjJFaLRuL
	jFt3v08czLPVGlzJ6PEI40zZSOnHKY0ZVwGCekCDI+A1hXyU+d/ZQkWZYg9ZPqAB/1D9O7QLOmp
	lC8MNHfcEPLGKm1ibmX/3MN4CXIaU5e4kF0mJ+Qgfg0cB/ZBZ1c1dlAEPgDiqFnlYy2w6jJRHfd
	8BPGd9EFdkCQVu4I8fL+ctcyLdKe9WzX2lcVCfZMIeNNLYpLTmps17g1V5k0kELYcM3hBTPVnD4
	VcwWptIcGv0qFZ3Ko42ISHZC
X-Received: by 2002:a05:600c:34cd:b0:4bc:e61:2011 with SMTP id 5b1f17b1804b1-4bc34cb7c81mr83142585e9.2.1797179334035;
        Sun, 13 Dec 2026 08:28:54 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd7f355eeesm42751155e9.2.2026.12.13.08.28.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:28:53 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] xen/gntdev: don't unlink another thread's map on -EFAULT
Date: Sun, 13 Dec 2026 17:28:41 +0100
Message-ID: <20261213162841.3746050-1-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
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

Commit 7620a997e485 ("xen/gntdev: fix deadlock between map ioctl and
mmap") drops priv->lock before copy_to_user(). If the copy fails, the
ioctl re-takes the lock and looks its map up again by index and count.

The index is not unique over time: gntdev_add_map() hands out the
first free range. Another thread on the same fd can unmap the new map
and map another one of the same size, which gets the same index:

  ioctl thread                        other thread
  gntdev_add_map()  /* index 0 */
  mutex_unlock(&priv->lock)
                                      IOCTL_GNTDEV_UNMAP_GRANT_REF(0)
                                      IOCTL_GNTDEV_MAP_GRANT_REF
                                        /* index 0 again */
  copy_to_user() fails
  gntdev_find_map_index(0)
  list_del()  /* other thread's map */

The other thread's map is gone, and its next unmap of that index
fails with -ENOENT.

Hold a reference on the map across copy_to_user(), and on failure
unlink it only if this map is still on the list.

Fixes: 7620a997e485 ("xen/gntdev: fix deadlock between map ioctl and mmap")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Reproduced in a Xen HVM guest (i3.large) on a Debian 6.1.192 kernel,
with xen-gntdev built from 6.1.192 plus the stable backport of
7620a997e485; the code of gntdev_ioctl_map_grant_ref() is the same as
in mainline. The op struct sits on a userfaultfd write-protected page,
so copy_to_user() blocks; meanwhile a second thread does UNMAP(0) and
MAP(count 1) on the same fd, then the page is made read-only and the
fault woken, so the copy fails with -EFAULT.

 drivers/xen/gntdev.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/xen/gntdev.c b/drivers/xen/gntdev.c
index 385ba47..67d0017 100644
--- a/drivers/xen/gntdev.c
+++ b/drivers/xen/gntdev.c
@@ -670,19 +670,25 @@ static long gntdev_ioctl_map_grant_ref(struct gntdev_priv *priv,
 	mutex_lock(&priv->lock);
 	gntdev_add_map(priv, map);
 	op.index = map->index << PAGE_SHIFT;
+	refcount_inc(&map->users);
 	mutex_unlock(&priv->lock);
 
 	if (copy_to_user(u, &op, sizeof(op)) != 0) {
+		bool listed;
+
 		mutex_lock(&priv->lock);
-		map = gntdev_find_map_index(priv, op.index >> PAGE_SHIFT,
-					    op.count);
-		if (map)
+		listed = gntdev_find_map_index(priv, op.index >> PAGE_SHIFT,
+					       op.count) == map;
+		if (listed)
 			list_del(&map->next);
 		mutex_unlock(&priv->lock);
+		if (listed)
+			gntdev_put_map(priv, map);
 		gntdev_put_map(priv, map);
 		return -EFAULT;
 	}
 
+	gntdev_put_map(priv, map);
 	return 0;
 }
 

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798665504;
	b=4EGqqBvAATJ415pr9aq+gDIAhG6SG28fPuOE46VrebBs8liAroQPdjrQr/l1ktudFykR
	 rCJpb6qAl+9ler7IRSZjuSbF+m5XwCJIhLmH3fR9epzasTGB+8M7uf2QHhzVH9/IoeurV
	 H+2DIVboNwh26fz84PxBG2HEMAia3ighKAgT1QjQN+RLttkaqT79evuVx/EV67ET1Z8GU
	 2ZXJJISgo1vggiIlFvybPx3YIZZBoqCKTz3DM49w508/8Ua/7zAaFBqrI4MwMeYmWA8V2
	 qkjf94/bREDSYXobvPpHdkYyN07CilvIjgh+vt3WuG+SAp9bPwZb9j9AUDKI6ZrFtJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vGP5wCKwTW29QS/UZX8XKCc08eJNzSgXnujnQn8MnDo=;
	b=QB8hz5nF2uX+gfpS0nOB4ibhic17ehsGgJnBYAlL2DenESayWvC0Pwyc5lyLUB4PWAFB
	 EN1NNkw/74WE2+A6T89EeDZeDNPWNT9G4REv467l5yqZVyVgnYCLeaXBlPGoeuOHiDn0l
	 0ZSpse4y/L/v2PgHZ7GxT0OTjksJ6+3i3Kto1QjmgvcL09nstCFkyay38b5evlSkku9ae
	 0VjKoN0DEGCbbop+wtceXfvGx3ezPgsy5QFrUh1qIYq423Y8WoxmzVj1Ig/sKJwsckI7Y
	 goS5CVOiq3EBwuRNn/o+6UKvn739REzsva7pHoSIu7xe5ehGVuvXJfGprOQikqnM/xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=edera.dev;
	spf=pass smtp.mailfrom=edera.dev;
	dkim=pass header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=as84WS7A;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50466606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 21:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50466606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=edera.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=edera.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=as84WS7A
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94c649bfee7so571646485a.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 13:18:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edera.dev; s=google; t=1798665502; x=1799270302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vGP5wCKwTW29QS/UZX8XKCc08eJNzSgXnujnQn8MnDo=;
        b=as84WS7Aap30QC/c94AGGAUONLHUv2ZKEmhMjn5WPebYPUVBOoVD6DYjROGYiBhvZR
         f6CnBSIIU3G6/Rb/e2CU4O1RIZ+737lYFQPcMylITpk70gK9epHhJZWsHczSy2+OzoJX
         4275wHFlxzZ0irrh6D8nc23qQEQPplYpypJ1ISy6Azq/QGWkg60+z+p4xW2psY6bIxG5
         W6qOxBu0hV/O1r9bhlMolIj0yCjT1d38TMyAuyGYCYjIPXo5pBIXbjJXoXDyAbqEF+bq
         y2LWqMVgEVdajDAuv9/DhtxNk9gza2Gx0s0dA5cEuqF+byHXyncYBQyF3QzQEVbtD7Y6
         0rpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798665502; x=1799270302;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vGP5wCKwTW29QS/UZX8XKCc08eJNzSgXnujnQn8MnDo=;
        b=24i6HLmbGQoeG5Qd8uB5wpMc8Uv9IBae9RVyK90+shss6D4TntKv1Aih9rydDZS8vb
         ukjk8Qh8kYtfqeC8U+KoL4rvJhMxJrTV42LABjAfmGSRhjKmBycbcd74oH1Uy4dxJ5DK
         PncsedcyXsHl3+pKcP0Vd5xh+KWyqkAxbc5iSYL8DyfRpxKE7/RXwxZDe3UoXqWmPOo8
         fZ3iHxowPxeOAis/SduAw0hGPEkrYW+fssoD3ugHK+xqlMgl/yry3axpKmP2i9jMqNPE
         O7xPSykOvyg1DV5eE+eCjVmCyuFpI3Dx2d86PeOolhM2ktFGvH72T1Fl7t8sx9mFe1t2
         eTJA==
X-Forwarded-Encrypted: i=1; AL+hErEsXOURAGYw37L5zpPe9Au0Nwxqh/P0RfTxLAt+N4QPXwtwwvREwlFoCKclARC4g5JlvvjkC6Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6pki09OGc/lDjhxB8OlbRMmOYhFrnkx+bH5V5kKFQFrEdK+PP
	mn0I6QEjayg82GMLtgipYlmFee4vy+QmNRM0edZNVpBorS6oCZJufgwtiEstEqM87UQ=
X-Gm-Gg: AZFdTZcEIcoIAHXfN6pewmHk0/Y6ieT3HtOMtuqRYMOMmSDfhtIElulDpZMpR5hUOFS
	oggsdDrZW/tKiGIHxjTEtaLhQM4voDrF7Cn1hVVHdzvklm57J5y5KVdXxgmm8mZGEtD1MgrnGlK
	pSl6jlR9h85xXFI85eJKvgaWTg123dsKyy6gEJ2etJuXVP24LzHvGqhglouv3rppXdMlOBb1vZn
	y2pNORxPN4qeJ5eJW/sMylCaFDDj8Bv43+4SvcLgmIk7xVNOIG2nRzNl2PRYC3A1xAF2jpLg5P8
	AzTRxGMto0T809Fc65AW8BgAoOM9A6TuT6a5AhqHRfM53kklu3ddCKd2TP0S9+Im+NydIBHrMFi
	96k6a3ENlH9of9/LqHsznhT8Y8fw+bD0S5wwROEk1StU86Z34+RcYUX9MWvIUkZmmsVhU/OveKy
	JRwm1Jg2N4yVgTUkoDFXsGieFZkpySmxpCV9BQnJ7QO4LB354qa4PbYfe3Ljxjga4rsq+2zgPAn
	DRNh27AON1clwlPDzORUA02KXW766oEApRfVdW6cPPG0flklOtI6CjknkNSST7kELjB5C/9NmER
	CFQcO8dI9VpNheWadxtqQOFE25HK9zBfKtFPlOg5rI+uj9sIkt2VeJGVMP8V7NkCIMKHRIaeOXP
	HDP/iH0Nn6cBwxA/eYYLuodNpfUprjJ0hAA==
X-Received: by 2002:a05:620a:171f:b0:96d:d01b:9b8c with SMTP id af79cd13be357-96dd03ab39fmr19170685a.72.1798665501977;
        Wed, 30 Dec 2026 13:18:21 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9529c19192dsm2576379685a.33.2026.12.30.13.18.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 13:18:21 -0800 (PST)
From: Kavitha Daula <kavi@edera.dev>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Kavitha Daula <kavi@edera.dev>,
	stable@vger.kernel.org
Subject: [PATCH] xen/gntdev: track which pages of a copy batch are written
Date: Wed, 30 Dec 2026 16:18:17 -0500
Message-ID: <20261230211817.52087-1-kavi@edera.dev>
X-Mailer: git-send-email 2.50.1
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

A batch of grant copies has a single writeable flag, which is set for each
page that gets pinned. When the pages are unpinned, the value for the last
page is applied to all of them.

If a segment that copies to local memory is followed by one that copies
from local memory, the page that was written isn't marked dirty. Reclaim
can then drop it, and the copied data is lost without any error. This can
be seen with a clean page of a shared tmpfs mapping, or with MADV_FREE. In
the opposite order, a page that was only read is marked dirty.

Store the flag per page instead. It is then only read for pages that have
been pinned. The single flag was read even if there were none, and was
uninitialized if the first segment of a new batch was rejected.

Fixes: 779055842da5 ("xen/gntdev.c: Mark pages as dirty")
Cc: stable@vger.kernel.org
Signed-off-by: Kavitha Daula <kavi@edera.dev>
---

Notes:
    This replaces "xen/gntdev: initialize the writeable flag of a copy batch"
    (20261230210101.51389-1-kavi@edera.dev), please ignore that one.
    
    Tested on f69035c81d74 as a PV dom0 under Edera's Xen 4.22 tree (in QEMU).
    Each IOCTL_GNTDEV_GRANT_COPY call copied from a grant to a local page and
    then from another local page to a grant. After MADV_PAGEOUT, the copied
    data was lost in 64 of 64 pages without this patch, and in none with it.
    This was the same for MADV_FREE and tmpfs pages. Pages that were only read
    are no longer marked dirty. UBSAN no longer reports an invalid load if the
    first segment is rejected.

 drivers/xen/gntdev.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/xen/gntdev.c b/drivers/xen/gntdev.c
index 385ba47d0..e141ab846 100644
--- a/drivers/xen/gntdev.c
+++ b/drivers/xen/gntdev.c
@@ -64,7 +64,7 @@ struct gntdev_copy_batch {
 	s16 __user *status[GNTDEV_COPY_BATCH];
 	unsigned int nr_ops;
 	unsigned int nr_pages;
-	bool writeable;
+	bool writeable[GNTDEV_COPY_BATCH];
 	struct gntdev_copy_batch *next;
 };
 
@@ -809,17 +809,18 @@ static long gntdev_ioctl_notify(struct gntdev_priv *priv, void __user *u)
 }
 
 static int gntdev_get_page(struct gntdev_copy_batch *batch, void __user *virt,
-				unsigned long *gfn)
+			   bool writeable, unsigned long *gfn)
 {
 	unsigned long addr = (unsigned long)virt;
 	struct page *page;
 	unsigned long xen_pfn;
 	int ret;
 
-	ret = pin_user_pages_fast(addr, 1, batch->writeable ? FOLL_WRITE : 0, &page);
+	ret = pin_user_pages_fast(addr, 1, writeable ? FOLL_WRITE : 0, &page);
 	if (ret < 0)
 		return ret;
 
+	batch->writeable[batch->nr_pages] = writeable;
 	batch->pages[batch->nr_pages++] = page;
 
 	xen_pfn = page_to_xen_pfn(page) + XEN_PFN_DOWN(addr & ~PAGE_MASK);
@@ -830,9 +831,12 @@ static int gntdev_get_page(struct gntdev_copy_batch *batch, void __user *virt,
 
 static void gntdev_put_pages(struct gntdev_copy_batch *batch)
 {
-	unpin_user_pages_dirty_lock(batch->pages, batch->nr_pages, batch->writeable);
+	unsigned int i;
+
+	for (i = 0; i < batch->nr_pages; i++)
+		unpin_user_pages_dirty_lock(&batch->pages[i], 1,
+					    batch->writeable[i]);
 	batch->nr_pages = 0;
-	batch->writeable = false;
 }
 
 static int gntdev_copy(struct gntdev_copy_batch *batch)
@@ -921,9 +925,8 @@ static int gntdev_grant_copy_seg(struct gntdev_copy_batch *batch,
 			virt = seg->source.virt + copied;
 			off = (unsigned long)virt & ~XEN_PAGE_MASK;
 			len = min(len, (size_t)XEN_PAGE_SIZE - off);
-			batch->writeable = false;
 
-			ret = gntdev_get_page(batch, virt, &gfn);
+			ret = gntdev_get_page(batch, virt, false, &gfn);
 			if (ret < 0)
 				return ret;
 
@@ -941,9 +944,8 @@ static int gntdev_grant_copy_seg(struct gntdev_copy_batch *batch,
 			virt = seg->dest.virt + copied;
 			off = (unsigned long)virt & ~XEN_PAGE_MASK;
 			len = min(len, (size_t)XEN_PAGE_SIZE - off);
-			batch->writeable = true;
 
-			ret = gntdev_get_page(batch, virt, &gfn);
+			ret = gntdev_get_page(batch, virt, true, &gfn);
 			if (ret < 0)
 				return ret;
 

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.50.1 (Apple Git-155)


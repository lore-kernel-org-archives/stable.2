Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634059;
	b=l3IlG43TRvgNhXT8HAFWgOeQQZTr7w5fNBY4xe9F1PCbqZLvhXOt6Jxza0OsTPQ9VIxn
	 A4Up0oCOB6YeIl7GRX1GSPpg+MsNAcEuqVtkHt1YmbTOip6ewIZuo5CV8Akmt/7qBcLgG
	 oBhmG+DBCiCAnRGS9eHvvhfG4RV4IEEAK61KYc0ChwIpOlapxzJXjrWiUq4AcJFiDdp7A
	 h5V1tWjyR9cPtLC602a4neH/vAfW9Ek4RQVVFI5Azt7mh8s/tNNgz4Ll2cJ7Ev6cmqniQ
	 FPN7x2fcEBkjc/eTI2aa7kWwMzccz3yEyJJzK8RD2Co1OSMuQuxYsmE2zdSigY2kQ7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=INlLCdyixkBSxsqPS75gMAGVzpEqbGbxcI1TH4g0/MA=;
	b=cPZDQYm8+zpU3LJVqD1mRwNKx+A2UXig9FQf+m8mg+fuOO8dP63GBjaaE8nwXrHs0fXT
	 XH8U+vwMMG+9vtEC25YTOfEM6XzG9YvKl/RW320+Nm25WUPpjcT0r7m5eGj/KmANP3x/6
	 HpTLixTtwoXuOAoHWkHm2cfBVB/3iOYyuTyMez5ULYTO/qMsm5Jjb77nmRA1WTb5sbEkX
	 Eqig1o5gDZ4ici9Fz4AAL/blcjLGFneQ86umRqMVgALJkI9qCpmK2g2vSf2WPQRILFS3j
	 Tb5D7HF/vYHhoRKC2aFxaqRN2xb22nWHgeVkxLS7eovbELg+1XrycEDWShkS8EHXWUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jt7gnl+i;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3A2606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 09:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E3A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jt7gnl+i
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso6962183eec.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 01:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634058; x=1797238858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=INlLCdyixkBSxsqPS75gMAGVzpEqbGbxcI1TH4g0/MA=;
        b=jt7gnl+iFdr9L7w+TSFeZ2A+1hC3w7V6Eza30ToT12oQ8/wCz4ea79RRHNKhslrxTy
         ygJSAHZHIOnggR/GDEnYAdTYOCzKZgTXtFQPC0iTd84AZ+Z6mnDmJr0HlVXmxQireugd
         RPd+/uC76Xoiv3Hw6EcQkfMXlg/y05FEMskR56zZB/d4x9rBoACqsfbmsCzBnxxWYpLU
         7woBqXEn3oIYiEEDSl2PJbhiBW9jEy0TIW5zJtI/JD5tKazZ3e7X4uzxVPGxl5jjtdc1
         AiFijhzIzJe+CdzNJnG+SfoatLd3opNdbZNkHvs3sLsPEKQeyO0XREIwbR2luwqFSn80
         K1zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634058; x=1797238858;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=INlLCdyixkBSxsqPS75gMAGVzpEqbGbxcI1TH4g0/MA=;
        b=CNaPy04mxGPonL+3qnfZbEqWkYHRscMfjEgtS0plEJRPmLW/1vdsrgIKViwhbY8Zyb
         13uR8VBXZmEonNJjH0S6LAT9Bp9zsydiuP8cPdtdZUflgZ2jfiYMNHqcfnDjA73nNxdZ
         +hFessYnbp/r16dN5McJFwLhoHEgw6nNfi6sQ7HqFJD+mn/FTa7ygw6HO4O4gAtBEJ+p
         LuwaGqMRtU2QLNDDRbSjmW42/YqQAcwdZVoS7ct8IB3eJjOPe3GawKcoVk79TSjoNfC3
         URM5D375hWY1ewzB7ez/aXyt6+TeA9wlBNDHI1Ay6iX886pe87u5W5Reqmh5FhXODl9y
         9pvg==
X-Forwarded-Encrypted: i=1; AL+hErGQObehPx8wr4QRc64zBgv10nH2cBAjMCnNjzNY4rxwq1lWhelhDx7zGHf4X7XLa/YtNmewZ5g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDOk2Vpeot49u/WDBoOwLobSJD+2uI7+SSzJhMKENGb91iFn0h
	xmYqvk3Il9g0f6ztJQf0ki+0IRwH37MWxR9ezTfm2hWg1y6oXGZHv081
X-Gm-Gg: AZFdTZeQdUQabUdqF3eHt+gumLSNzVtvtap5mWfLv7WgA+v/uSOxYPWguOAIQQ81Avu
	tMncSG5ejhXCqXHlbEeSZ1/dQYx2Kd37c9DFgCSir1XGD5vBOuGjTSvmw725s2hE7Dkf0DFTSoE
	zObhWQhROKtRFZRmCvkIkhbhz+e2UyjdPWMbDU8X5EORKzjsnalUDobfCWvZx7oTjhbbfjgu9FD
	M8t7VZUOkTLvi4EUmIYRG3Ag5RpMYMA2il9htylhTIAhUCETAxFGRPU49RbiRxZ8nRC5IHWTHhM
	PoK8eoWBeGEUZSR3NVfka3pA21V6e4eImZGDbVqlaOukbWEpO3BLu+MPt+SFhGRM6McujvQtaoe
	afZZ8qlhA/7fHNP7chX87P87YMwy44O2cdO1ymYEFhKqOCuFsihu7w8LG2zv18hpceeJBCTnHTN
	y/dZncXh38iFAEfx/MGvEw/KbSr7pN/Ub/Mk9lW6ykgSuNkaQsbbr6916nQ4StmEqaNioq3E3oC
	bO4EuD1EQMjLOA21NJ7d+XJnDEQbWtN8fcyC2vroUE8AjEpGRExcoxT/5v0t7FDYcdkA41AVdZS
	+mM6oXJZ0W67l3OtJq4s82AL3kYTWAkWHbRdjmus2tV6CfozG4KoWfGpHp6mhYhNOLRia0bsF6f
	lBmf//Sp2DI9kWWxtssdQAVOo
X-Received: by 2002:a05:693c:638e:10b0:378:314:4042 with SMTP id 5a478bee46e88-387520d0588mr10391122eec.14.1796634057567;
        Mon, 07 Dec 2026 01:00:57 -0800 (PST)
Received: from 135vml.. ([121.152.194.236])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm36496431eec.16.2026.12.07.01.00.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:00:57 -0800 (PST)
From: james <james010kim@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matt Porter <mporter@kernel.crashing.org>,
	Alexandre Bounine <alex.bou9@gmail.com>,
	Dan Carpenter <error27@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	James Kim <james010kim@gmail.com>
Subject: [PATCH] rapidio: mport_cdev: fix use-after-free on repeated RIO_FREE_DMA
Date: Mon,  7 Dec 2026 18:00:27 +0900
Message-Id: <20261207090027.619224-1-james010kim@gmail.com>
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

From: James Kim <james010kim@gmail.com>

rio_mport_free_dma() drops the owner's reference on a DMA mapping but,
unlike rio_mport_obw_free() and rio_mport_inbound_free(), leaves
map->filp set.

The initial reference taken by kref_init() belongs to the file that
created the mapping, and map->filp is the only record that this
reference is still held.  When something else also holds a reference (a
vma set up by mmap(), or a DMA transfer that is still in flight), the
mapping survives the first RIO_FREE_DMA, stays on md->mappings and still
matches the caller's filp.  A second RIO_FREE_DMA on the same handle
then drops a reference the caller does not own:

  RIO_ALLOC_DMA    kref_init()                      ref = 1
  mmap()           mport_mm_open() -> kref_get()    ref = 2
  RIO_FREE_DMA     kref_put()                       ref = 1
  RIO_FREE_DMA     kref_put()                       ref = 0
                     mport_release_mapping()
                       dma_free_coherent()
                       kfree(map)
  munmap()         mport_mm_close()
                     map->md                        <-- use-after-free

The coherent buffer is released while it is still mapped into the
process, and mport_mm_close() later reads map->md and drops map->ref on
the freed object.  With a DMA transfer holding the extra reference, the
same happens in dma_req_free().

Fix this by clearing map->filp before dropping the owner's reference, as
the outbound and inbound free paths already do.  A repeated
RIO_FREE_DMA then no longer matches and returns -EFAULT, and
mport_cdev_release() skips mappings whose owner reference is already
gone.

The bug is reachable from userspace via the RapidIO mport character
device interface.

This was reported as a pre-existing issue by the Sashiko AI review of
the dma_req_free() fix [1].

Link: https://lore.kernel.org/20260723235220.588424-1-james010kim@gmail.com [1]
Fixes: e8de370188d0 ("rapidio: add mport char device driver")
Cc: stable@vger.kernel.org
Signed-off-by: James Kim <james010kim@gmail.com>
---
 drivers/rapidio/devices/rio_mport_cdev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/rapidio/devices/rio_mport_cdev.c b/drivers/rapidio/devices/rio_mport_cdev.c
index 40d2953a9..90f037060 100644
--- a/drivers/rapidio/devices/rio_mport_cdev.c
+++ b/drivers/rapidio/devices/rio_mport_cdev.c
@@ -1140,6 +1140,7 @@ static int rio_mport_free_dma(struct file *filp, void __user *arg)
 	list_for_each_entry_safe(map, _map, &md->mappings, node) {
 		if (map->dir == MAP_DMA && map->phys_addr == handle &&
 		    map->filp == filp) {
+			map->filp = NULL;
 			kref_put(&map->ref, mport_release_mapping);
 			ret = 0;
 			break;
-- 
2.34.1


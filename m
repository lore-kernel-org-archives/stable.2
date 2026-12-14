Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214787;
	b=zHhcdHSw0NCTLXfNQQKJK0V07rmZyZeCpJiCK2noI63eBz3jJhTQS9HnfVnwK+pT7R0R
	 ZG4S6pHLUM2/v8ejHISfQrG92+asklGWku9QQ5uroHNV0w9y5LPY8eRHdqY4NtNT5gB18
	 rXkowACC2dxb7CcUBFFapO2KjxSK37xjiRo5qgrp/xe8sYyivX9BcJwUU22boBqotkbSc
	 fC5nmYEGSs3qoCjStH0TG/UUigfNGthE1C7kZLe6cB8/ZciLYW8F9uiCEpUy5KnXx7gew
	 cHt9ufUDGNur69boMzDhwbUffWsZiItPYnNAXEvJw3KMLQh4J08QuPmFAXd8sXJfsoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=efcofG7wpTJ1rcOwTJIh9X9UbVBrA15uoPXVv/AVAdc=;
	b=uXT3+ShIzfTIOlgFVOLGwuQHv+GjPBuH7HT1Xq3wsNjT3C+I6RWs9o7tw0rAMzWFu6m5
	 FznESu/gJfarHdlsE5j2kcdnyP3UK4kzKtHBRaDoWlOmVMb7QWcmBcdH1fgmtrAmw4jut
	 Wc92YNL4lRmRiTIZlMjaJkRN7n5Y2II+UC22lyBm3Pu9MRQRtOMOFBcfprp4IzQLtvc+x
	 kxAw8Xa8lQ+fdMyqcVlHZ3kR2b4Nzm+6k287ZIUFOp/pVaQFKSXzl7J1dd4oWkJZLbCS+
	 i8NgEobLb+3o0PrpCwyMjMhHN9n7uwRNDn66gUxj98mjDPSz/jRb2w/E7UJE7MBGppQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qe3OhVSn;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 757DE606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 02:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 757DE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qe3OhVSn
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386c336eab8so2725087eec.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 18:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214786; x=1797819586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=efcofG7wpTJ1rcOwTJIh9X9UbVBrA15uoPXVv/AVAdc=;
        b=qe3OhVSnPdBfElZlqBdFOn/O4C7FhjNWnYDDKZSsGk40+406OqhNjJUyNF5z6gLgaM
         0ENXodULnic242Wd7S0b9LIJ9sVHG7OqjKyL11ZWGGSzkXyELWUTOUVfjbIWpOdRDYxn
         aZniqftZxLy4/5fHRSQLfFN4HR0BImUB+KM764WVlkh7nfthmCsBd3kll9VL3tEIRGbW
         am1qOHf/pZT4lweDNonECNpru92X0C737jSqTYSWMaVlRHGHw1xDLWzXgxuCsayKsIxV
         9w2NAc2Q9VvQqgHfpb90CBj8nPpJSuJC1+P0M2s0qBTNXdcaw8u7Vs7q92NEaDAUxGo2
         7ukA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214786; x=1797819586;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=efcofG7wpTJ1rcOwTJIh9X9UbVBrA15uoPXVv/AVAdc=;
        b=l6tt18nPQm7/W4keQYtdxT0Z2k8vTs9fN32j+53SyrXdZ8trFZnaDj2dOE/BUaHQtg
         b7pIGBMRhnogiBAI6Evf7WYaZCgQhfZ+kgzrzBF3XzQs4g95fapt2Ac9N2VE/S91MeWy
         n4NjlGJItEToxURiwBTOXJQs5Yvm9JAUq5C1XixSVSJPHJ7pt9IBGXKqyXRNuSqeX6mR
         DlrS3HQgGfAC4QeUjBS1Cg5o1GjdcsEtG0HVj7cvvj44ZpJ8j6cANpq8xlHjwGAxF0IU
         1fsE82IqmsUrCDZb1+5kL+YVHWQcoFOxtFcrMQPT/xQhz6YNyaohNgKfJ+vJKvO2foY5
         cxLQ==
X-Forwarded-Encrypted: i=1; AL+hErGR8hm267WeXbpdBqTp5ljZAoyhhSqjBzjafZboTqRXpxJVMKFvERXsRYmfaR7WAbeQjLZaoWI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9u4YaaC2hPOF2wHyzKtKUZUbpYs0rmE9obezu/aEPGUP89GW2z
	Qal5QzeX3mkcIg8/9Cfs5FYuh5cX/PSFslAz6L2/91g6+DSTv4GoE7qr
X-Gm-Gg: AZFdTZf1YiviqPLVZ4e9ktVN5AO+9+JEdPHILmYuRIbeV/5MeMu4Q0XawaP8kcwTXA5
	34eVe3kye32h0QOjveVA1k9hmNEXxEASxRZQ/rqa46NN9OBb1aMp99vRqIsCX6VS6ORdyoeqCBt
	DVVmSbcQr8EUuke3uKWU+wLAHih4UClSLcea0msuEVYDQaX7ZubBUxKh49B7z6tlUZYjvGkRV+X
	CXoHmY3SxtreD2zJNUF+BvOjqYD0NcT5czaZbgHFH3v4BQelQekVvqsFfSGu/2IM2BFLQoQBgSC
	F2PHmtwwnn2yQcZNzumr53l63xLdaQhK5W6lUUckpEQuVKJbrj5TGb0ySz4WA6cPzoGNSXy4+ci
	wlQ/0Vr9ga2w5QH9eAgFhagoeOzsAyCGdPOfG9ro5c+YLOaMZPoLz8iHlfJ1/ahvW6BC3qD8xK1
	r1GUc0xIGe627rJK3yxB6CjJu+cq+u7T3mUIxrhsZsHxB1938T5p4dlbYjUj21C8hcY1nhWPxVD
	7TSDdZmgJXM/wbUuBBcJgBjjjsWBgg3nX2+DrpmFmAbz7jgigyH7fh0kmJVJ8I7fa6Gh5sQy4Jj
	CW3Wr+lPSBAKIjf2mH9xLox4/a8n9I8Dh/+I1DtoSZdrB45WiHDHr6K6Z0BQQmF9gzxikJJpAAA
	wyzOecvVE6DQm03bC0PKWL0e3buJFVyAtnoZ9YFLw6mcyxQ==
X-Received: by 2002:a05:7300:f40c:b0:386:ab85:a011 with SMTP id 5a478bee46e88-389f49738cbmr5229742eec.27.1797214786363;
        Sun, 13 Dec 2026 18:19:46 -0800 (PST)
Received: from 135vml.. ([121.152.194.236])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7289021sm22807185eec.2.2026.12.13.18.19.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:19:45 -0800 (PST)
From: James Kim <james010kim@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matt Porter <mporter@kernel.crashing.org>,
	Alexandre Bounine <alex.bou9@gmail.com>,
	Dan Carpenter <error27@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	James Kim <james010kim@gmail.com>
Subject: [PATCH] rapidio: mport_cdev: fix use-after-free on failed RIO_MAP_INBOUND
Date: Mon, 14 Dec 2026 11:19:35 +0900
Message-Id: <20261214021935.1451944-1-james010kim@gmail.com>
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
wants to delete the mapping "if it was created by this request", but it
tests mapping->filp == filp instead.  That is also true for an existing
mapping which the same file created earlier, so the error path drops the
owner's reference of a mapping that userspace still holds a handle for,
and leaves map->filp set.  A later RIO_UNMAP_INBOUND on that handle
still matches and drops a reference the caller no longer owns:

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
 drivers/rapidio/devices/rio_mport_cdev.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/rapidio/devices/rio_mport_cdev.c b/drivers/rapidio/devices/rio_mport_cdev.c
index 40d2953a9a7f..ae5187b2ddf4 100644
--- a/drivers/rapidio/devices/rio_mport_cdev.c
+++ b/drivers/rapidio/devices/rio_mport_cdev.c
@@ -1230,6 +1230,10 @@ rio_mport_create_inbound_mapping(struct mport_dev *md, struct file *filp,
 	return ret;
 }
 
+/*
+ * Returns 0 if a new mapping was created, 1 if an existing mapping with the
+ * same RapidIO address and size is reused, or a negative error code.
+ */
 static int
 rio_mport_get_inbound_mapping(struct mport_dev *md, struct file *filp,
 			      u64 raddr, u64 size,
@@ -1248,7 +1252,7 @@ rio_mport_get_inbound_mapping(struct mport_dev *md, struct file *filp,
 		if (raddr == map->rio_addr && size == map->size) {
 			/* allow exact match only */
 			*mapping = map;
-			err = 0;
+			err = 1;
 			break;
 		} else if (raddr < (map->rio_addr + map->size - 1) &&
 			   (raddr + size) > map->rio_addr) {
@@ -1282,7 +1286,7 @@ static int rio_mport_map_inbound(struct file *filp, void __user *arg)
 
 	ret = rio_mport_get_inbound_mapping(md, filp, map.rio_addr,
 					    map.length, &mapping);
-	if (ret)
+	if (ret < 0)
 		return ret;
 
 	map.handle = mapping->phys_addr;
@@ -1290,8 +1294,9 @@ static int rio_mport_map_inbound(struct file *filp, void __user *arg)
 
 	if (unlikely(copy_to_user(arg, &map, sizeof(map)))) {
 		/* Delete mapping if it was created by this request */
-		if (ret == 0 && mapping->filp == filp) {
+		if (ret == 0) {
 			mutex_lock(&md->buf_mutex);
+			mapping->filp = NULL;
 			kref_put(&mapping->ref, mport_release_mapping);
 			mutex_unlock(&md->buf_mutex);
 		}
-- 
2.34.1


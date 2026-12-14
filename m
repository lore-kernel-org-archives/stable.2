Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.177.127.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218190;
	b=hT8h4qW3EdD9cWw/fAUShs8T1jndft5ARGl2+8ULibYlbbbKf8aO8BOVffQB/pwISU8j
	 +ifiBOQZTHU8Kpz/eel4jYw3hjbE96Ir4KOuLqfuHnX/A6oCqkp5PXZJZ2hOOSfCCPnEF
	 0wtOX0+yfYI8n0IUIFPTZxuBOHyib0aQVyq9/TupIa4Z16oYHmzCkwYxpGQQMzf3hh7wu
	 loceqS5sdszCoV9V9KgsYG90RFoQKhNsh6G+bTwR6Jde7oLkpKILk3hjBwFZXlZnkfwg1
	 K4TfYg1DQO5cRwTqOUj6DSuEFsc62PW1bbUR/zm+qjxdt6pRb52ssTCnSbKU0Vja1Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218190;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Envelope-From;
	bh=eqFy4U6dl/7C3yd9U+L5dE1iS9KgL6P0lSEUpv0JgTE=;
	b=WwHoESj18NDaDry1HDS2NHB7WucBX8QkDtURhk5n5tp4LP0kB071JEa8jAE6bjTvtMwW
	 210WbIAuHHsco8wJLetBptJrSz+nBZtJXeRSNs+zYIUJZ/XTTndqDiR8xF8YvmV6AsQW4
	 Jxvlx2a0jNjT61V2qE1HlFORkKNpEp8Zm9s2UI4b4VWumn11IDfUeb37R1CBxXHchvua/
	 mq1ZNZ3Den3jX/RFnyTGcm174u30gnsk00afdEZSUnEu40Mj1759HGsiLHl4sMz2Sc983
	 PabcG0xLIdOWgjxgbY9qwt3Bkr2WhBTV5F5ri+b8ydirPeP4IOMGB8clHPit0/UiRrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=198.177.127.193
Received: from out-utut-a193.jellyfish.systems (out-utut-a193.jellyfish.systems [198.177.127.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE023606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE023606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [64.118.140.61])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jnlgl24xJz8sWP;
	Mon, 14 Dec 2026 03:16:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1797218167;
	bh=eqFy4U6dl/7C3yd9U+L5dE1iS9KgL6P0lSEUpv0JgTE=;
	h=From:To:Cc:Subject:Date:From;
	b=iXabjCmqFPJkqas5D+ck+ZBVbFJPPFuO8Dj+ur1JzPcbnzMdUMC8HPRP58BIfTiFX
	 wE/vanHiA3tYB/ovRE07h+ZTqIIBui0LUgs97JmdBB/jorwoj0YJt1GKsgLRIisQMP
	 gKdxUqNze6PZzLN9rjcqGLic0L6eB83vnCXU1LZ0MdXWvz8GWVlup40QxtUaGZEHpv
	 /Pb/olRlvjbpbxz371LtpXtdNKPUWxgYbtQ1UWFS1T0Xo9Im4tTo/NAeLO2MzauFFG
	 06NRh64YIqpBgHlFlB0liOOaAdMam0D7XXPCsQIAddF16w2H7zQ/OTkTCIzODMB9af
	 OwD5Do1TXJ1LA==
From: eltavine <me@eltavine.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iommufd: Hold objects lock around iommufd_lock_obj() in unmap notify
Date: Mon, 14 Dec 2026 11:15:58 +0800
Message-ID: <20261214031558.26563-1-me@eltavine.com>
X-Mailer: git-send-email 2.56.0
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
X-Envelope-From: me@eltavine.com

Concurrent iommufd_access_notify_unmap() and iommufd_access_destroy()
can cause iommufd_object_destroy_user() to fail with -EBUSY:

  WARNING: drivers/iommu/iommufd/iommufd_private.h:241 at iommufd_access_destroy+0x7c/0xb0

Because iommufd_access_destroy() returns without removing the access, a
caller freeing access->data afterward can hit a use-after-free when
iommufd_access_notify_unmap() invokes access->ops->unmap().

iommufd_lock_obj() increments obj->users before checking obj->wait_cnt
and requires callers without a reference on obj to hold
xa_lock(&ictx->objects). iommufd_access_notify_unmap() only holds
ioas->iopt.access_list, so iommufd_object_remove(REMOVE_WAIT) can
acquire ictx->objects after zeroing wait_cnt, observe the transient
users increment, fail refcount_dec_if_one(&obj->users) with -EBUSY, and
restore wait_cnt to 1.

Acquire xa_lock_nested(&access->ictx->objects, SINGLE_DEPTH_NESTING)
around iommufd_lock_obj(&access->obj) in iommufd_access_notify_unmap()
after skipping internal accesses. ictx->objects is a leaf lock with
respect to iopt->access_list, and SINGLE_DEPTH_NESTING avoids lockdep
recursion warnings between the two xarray locks.

Fixes: 6f9c4d8c468c ("iommufd: Do not UAF during iommufd_put_object()")
Cc: stable@vger.kernel.org
Signed-off-by: eltavine <me@eltavine.com>
---
 drivers/iommu/iommufd/device.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/iommufd/device.c b/drivers/iommu/iommufd/device.c
index eb86619bbb..2068a8abd9 100644
--- a/drivers/iommu/iommufd/device.c
+++ b/drivers/iommu/iommufd/device.c
@@ -1388,8 +1388,14 @@ void iommufd_access_notify_unmap(struct io_pagetable *iopt, unsigned long iova,
 
 	xa_lock(&ioas->iopt.access_list);
 	xa_for_each(&ioas->iopt.access_list, index, access) {
-		if (iommufd_access_is_internal(access) ||
-		    !iommufd_lock_obj(&access->obj))
+		bool locked;
+
+		if (iommufd_access_is_internal(access))
+			continue;
+		xa_lock_nested(&access->ictx->objects, SINGLE_DEPTH_NESTING);
+		locked = iommufd_lock_obj(&access->obj);
+		xa_unlock(&access->ictx->objects);
+		if (!locked)
 			continue;
 		xa_unlock(&ioas->iopt.access_list);
 
-- 
2.43.0


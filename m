Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617400;
	b=46vW5Q+PVl+SrleJ8iMT1j7WwYoJtZjD1lXvNpISAbWLf71zZXKWunLJnLKpeubncdKk
	 6emleksmwnbRi1W3OkcnfBkco6dUQLDOQjjz45fa0C7EWUBZoDKXAbteBztMVUP9iST/y
	 uHrEHd28AYMPk03H8maVDMR4xI4Efh91JACFKcWbPMWirsNK7tUzdBjAuyvYbt5Tb+dZ1
	 EmIdsUCNn96P1wZJ8g8w/4oOlwudA3ZsyZ4IKgTnTENBzz62dD6ubIG46l6754mOuVduT
	 bBqq9mIE1qN9Qpo/uM+6akmMdnL0ilBzZtV53IUUk5ysMGjfsDH7Dbz5DD8IEgUTVnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=go+3+CwteY12dU4Da/1nbeyawYT8M01IA3PlguOClb0=;
	b=vVQSMTeqYWtpUW5CKl2vrDz1v/GtcDRbj2zGsf0RF9Jy6pYHJT/k63l0B10hBEpLMyrJ
	 2RJnAOl84nsSdgDNL0Ci04WS5wDR7djdQqXbaqwJXckhrfPZyGWYSUX9DKJ2n3hB27Fb1
	 YQqJAK2TbjXxUTzUKIa7ubRO4WivcHjw8bfUVcp2geMETodlGRX4W4cUJ06FslUWgocob
	 ZExzyUYJg6EGz9A9OQ3FeKywdRe43ZX66BPK7aqmMjo+z8BfJkd0AycDdTqZ5Pg2Ab0bR
	 CgxMzHsrplK4VrmamHcXbe0GXgPjaGQxIZYekxHMsc6NqDjsKIlLzB1OttGDG5mwOIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RI3jzmmU;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838F1606A333
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 18:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 838F1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RI3jzmmU
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5365d26ccbdso25862911cf.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617399; x=1798222199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=go+3+CwteY12dU4Da/1nbeyawYT8M01IA3PlguOClb0=;
        b=RI3jzmmUeUntTHOlIupEU2+P1+oh1CsgpkF4hWX0DYgGKJu4fExT/v+KZlx7RFN8Nj
         jYvGCUi3Ni9n5cQgQ38ph0jvFfjfCIpCXISDhRNhI15mQR0G9RrrsXZCJsmKn+jM9SLE
         1Px1IUroMQt2FDT3ejqV3pjIiPp2txrANNnSV8goEVBZIklX40vKrIdn3G/NqZ7E45GT
         gCdQGmFOWyD2YwisIiHQPSbtnfvULyZtGwInRqiqRXnePPxjFR7qYIIEBvtslnzvBDPr
         dQRuqnQqHLnhl3+t3RK1vSVBf5ljXoucT/j65r0rY5/6JHE+VA9Oe5ZJoCabo7PoPHSM
         dG2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617399; x=1798222199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=go+3+CwteY12dU4Da/1nbeyawYT8M01IA3PlguOClb0=;
        b=Bf2Fmul3brPOQ+EyZ7q94XVr6yEj/qARX4IHywmy9A9vNfKATukjxCFdpRQNvKfkkJ
         Nq5ZPeulbBiwtNPz+VOhKAsXx85A7kzYeVfu5zb7nxX32xZemVsh+24JdNDVoyBLKOHp
         Wl3d/czHxaoOrOk1Dxpq2SCRwyWcq1B2RI95EMg+1eO+1zmf0FlBpIn0piuAIMQtpjiK
         gfzI7SFP4sEKWkG6BKxhL0cwrF6bXgRJHr8cNdGbUyX41eyAfpjU4z5QkNA9tMudJCyV
         1VaszDZ+BdPXHXcAHGKHkJeSjfnFU2aug6ngAq9Pc4F3c/vK4+L/XkNHp0PvGearoGjq
         keQQ==
X-Forwarded-Encrypted: i=1; AL+hErE4zDNkxct+2/Glixav8b/AFJqYbBspNYoW3BoC0ocS/sFWHuUpX3VlpzYLF7eBIu7IdQp8mZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhAUPqJBJmzHRYefz1gA3nqmKLdDEc8Eda2QEvvjiFirNVPc+H
	ilpVu/wRyWEoaKA8Xot1qfudjTCuhQMPwJpg+kAVDFUrK+SuItuaJqWS
X-Gm-Gg: AZFdTZd1gtCdKzERrmUaegjn3JJT2B8amauySXf+w1rQ+WxiExCohREWda4vworp5/S
	uPVxf/owUsLlRjdTt3yFVvKWCZCb9PcJuN3aziE0l01ogxkjJhQfAexdRHeBD3Fc8XVsfr1EKdw
	GnStpnVt2lsYAE06SbaDwEIKBztClLEUGLxV7TZa9pCznfCwK1FFRNw2oz0CdBjNAS0BkXjoJo+
	41JcQZsrAP2MIlWyq7G1iFRy/kn0p7QW5gg26akRMr0cidpF8P7W7y97er/tsLf2L34cQTcYthN
	cx5Dt2sMOifKCxv48u5nAqgc4/hfdPTIcqhW/rN3fExEjxKnuL4nAiyTNWHn2yfhLmgKoBuGJ5X
	HNSPuqTNEeQrw/VfDEElpaU/ZEwrk/Ax2RGNgeoi1yy+kpvtFnFND/+E535GW1x9Z7kHoclFDrd
	W4e2rq6rr2y9cskuYjVEPuzBjNGhSq+i1Vh8BGxOEocV1Sfa4yMWvietzORUqlitfNUW8M3KXYw
	kIBuGKX5tTVoaF0YMxv+9PYWq+ghBbA4/lr/PppOAKw4WnexzQ2MwskkwSnFrINBZMMUAqofcrg
	N0zb+PReowBHT7NhnvBtwCJ0btgIjFVYaeajHdgr2129VtkOZJGhA/qCwsoObqP4vu7MsJay1Lx
	EG+ggzavtYww1a+sAlKy6IatkFA==
X-Received: by 2002:ac8:5e4d:0:b0:55d:876:8691 with SMTP id d75a77b69052e-56050865ec4mr121394021cf.4.1797617399232;
        Fri, 18 Dec 2026 10:09:59 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm74671441cf.19.2026.12.18.10.09.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:58 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/6] ext2: fix 32-bit directory page offset arithmetic
Date: Fri, 18 Dec 2026 21:09:43 +0300
Message-ID: <20261218180946.77-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180946.77-1-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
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

ext2_last_byte() stores inode->i_size in an unsigned int and subtracts
page_nr << PAGE_SHIFT in 32-bit arithmetic, so the byte count truncates
at the 4 GiB boundary.  ext2_readdir() computes ctx->pos as
(n << PAGE_SHIFT) + offset, which also truncates on 32-bit kernels for
page indices at or above 2^(32 - PAGE_SHIFT).

Use loff_t for the last-byte calculation with a 64-bit page offset and
use folio_pos(folio) + offset for the readdir position.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ext2/dir.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index 5de32c221a83..7bb97035a895 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -74,9 +74,11 @@ static inline unsigned ext2_chunk_size(struct inode *inode)
 static unsigned
 ext2_last_byte(struct inode *inode, unsigned long page_nr)
 {
-	unsigned last_byte = inode->i_size;
+	loff_t last_byte = inode->i_size;
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	last_byte -= (loff_t)page_nr << PAGE_SHIFT;
+	if (last_byte <= 0)
+		return 0;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -289,7 +291,7 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
 		if (unlikely(need_revalidate)) {
 			if (offset) {
 				offset = ext2_validate_entry(kaddr, offset, chunk_mask);
-				ctx->pos = (n<<PAGE_SHIFT) + offset;
+				ctx->pos = folio_pos(folio) + offset;
 			}
 			*(u64 *)file->private_data = inode_query_iversion(inode);
 			need_revalidate = false;
-- 
2.43.0


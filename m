Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437235;
	b=13d/77p5D/vRSv9SxP8aNqi73u1IHcMW4U11apW6U/SZOrfxHgHMC8vm8v8lBNpaOTdQ
	 Cnc1W1csMNJkjoNgGX3VNbr+KVYRgI6qKVPFCOwNhIzgdJ2biHxQpdQktoy6+lJVtdF3y
	 mqQa2hH2DojPSdSxrs3N8+ActrCqdZEw0H3mCwyZ4+2cFceuhymq7IYTWimeBF4SOUkK9
	 YcZQbagoT2F3lGPfWUCBE4eEscen6UiJrOytpRXxt0KTniX+dUV8B7B9AvYjfbItKP0YC
	 QfITJBEKiNxy12Q7Ol97molI9vSWD1jwsck8EM9i7nLi6eMbwBfKQwAuNBi1rmeqdkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LD0ZWGob7QKK5+18gLw27etLKWgjfrnu/EXKXDqb3uA=;
	b=BwiPlMA28a5vHh+dDNTVGBp5dwbbvdaAHuRcmPcB3opCKZ7s+aOE3/ZhjJ589/0u3FWe
	 mWk0pijDZV25FuqUlXWa6eBS8BQ7zToSc0UWigFW3fddRwUx7Uh3Yr3dp/j08CVkmGPUI
	 EiTTyZzDHgzcmX3Qzg2XszAGjIMzyAroNxxvo/Ck7uwMg35aQPW/GKIyrqv3faqeK42Qj
	 7CgEffD2zEwB6VqZ9z/OP7naQZMr+tRdmioCwsQE8qRDitX1xqHTRf9Nx3zSIG0z+yYrH
	 aqbWeGGVnBT1UuwHCB5di5YXXdAbc3SbrvAri6kmU8MA5nVZXe+OGwXqLlaJF69cYHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U31IYMDn;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD384606A68C
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD384606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U31IYMDn
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38d03109f4cso1630986eec.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 21:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798437234; x=1799042034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LD0ZWGob7QKK5+18gLw27etLKWgjfrnu/EXKXDqb3uA=;
        b=U31IYMDnLtd17IptHk2xy2v147o7SjBIwKJX2+OspXfLuvA5iHWIvRziyjZg3lLgyc
         ITaS9euLEY1syyItyxpyrXdQnab7BGFGXHns+NPBkQ5N8TSxgZ7/1JHhHr8KkwcpQZZS
         nqmB0qPCATY0Mo10yprK6j8K/Iva3bLlr2eJ149eTZK6bIph15BeWP0l1nU5pDhr7Ek7
         Gsa3NJtLy5bNp7dsVZcmDR8FUd5IU2HlSbj7t8aWunfnlQwNBSBAQV2J3NMMe31a05K0
         rQl7tU3jOBgV76XnxgnNGNzBdvtGuXeCduuSKNZt7KtTakXyOwVdN4J2YipirnCYb0Kk
         s46A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437234; x=1799042034;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LD0ZWGob7QKK5+18gLw27etLKWgjfrnu/EXKXDqb3uA=;
        b=nJlaWgO1roFHOmiqtNxOU8IBxVioB8H7REx/Z9DjzoD80Hjz/rJDD/aL/L+0uaZam1
         IzfNXSct+pTkjzAdRIHQebFYWzZCO85nAex4y9maoYKEdRceE+Z0NcDf/fEfIfYXbUts
         z+/jhgP901FoTfYzdwjO4IRR6FLDHBpBPV8Pp4ONbcUvBxcdZKY2H9jYKUXdPm+mPBhR
         bpdqhQSFpUysAt/ZiMzbzAIezInk2W0NhG+4teyKkQ6OdOdn5A8Cs4wQ2j7vyA4J6LhX
         0uLKXloZIlJgkbLsqpyup/B63qjjaVTCVTaaIpCjiHhahL0HysaXr4u4d4inQqhRW4iw
         F2Qw==
X-Forwarded-Encrypted: i=1; AL+hErH5LzcKPKWkD6lcOctHI38pG+mFOlBBGEAncOFFMmlXodv1FLgCh9S37VH1nDbQvbkJLXPNSp4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9FeiovaJzwumC6oJlM9436c0VOqwOSkFyXms5rred5UkmM8D1
	fujnAHL3T34UW8Kvqz8kF+tpByvavdtAoTY2nloTWY9hYXa6BUN/CFSY
X-Gm-Gg: AZFdTZcchm3B6FXnV+u5864Sb6OPK2lhNRwR5d13r0Oxz9EwjOi7uc+4okhclu2AXab
	OuFaoJUXco1QyCnfCYn7MNE8CF9/APbS6Yg3UNI9Tz0zX9TPOJoiR7Z1VbE0ZBcmhWwWXLzs6oT
	QIu3LYdLjxuFY6CR6AyaMgZYLEOHNWr6/aiD3aNu9XMXnO47y+zsklwpG01RjIrOZNU5CpNalYs
	oAygByxjzvIGHGEvjfHw/f2usBzSwihOi0mg8H7j/HqCAWRDgkApZJFw+VJBJsc6l7pAZWGqOK+
	n5O+9BNqt0RoL+zZlCSEJ3nH4B93UTPgVYRCL4jzARdWg+BeFfPhJAjzfXfzs17H8OIsYnYyoqk
	+VC4aNLP6jAoMdFG9rBRbr7BIJf6jjXpFTefHZdH/eUY63myGv9I7i0lRe+Q23sk9weZ4nOsoiK
	Yn6Puqijo10YMbQj9Ua4QeGHw9Lba9QU23ZgGKPQEV77GZ+xe4Hs6zRrpumA/y/cNJ1ECLAuNfT
	cT8k/AnXq2jlSi7BUlBZZpHK6H/8y67UkjS3ZyLQWJo9yg/xyVUjUgkBWUBADB48/PMFxXXWPV2
	vyaVSEYsvyWrsnT4Fl1EDcLdvDffEwQrcB0/qVnkv1Ghqp8EjJmRgAC6FHAFH27GXueCDbKy6o8
	FImlsaGSGPsmX
X-Received: by 2002:a05:693c:a8cd:10b0:38d:3b1c:2c61 with SMTP id 5a478bee46e88-38d3b1c36b9mr7887749eec.32.1798437233791;
        Sun, 27 Dec 2026 21:53:53 -0800 (PST)
Received: from anon-laptop ([2401:4900:8903:521b:2e71:6672:3c24:e06a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41476312eec.11.2026.12.27.21.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:53:53 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: linkinjeon@kernel.org
Cc: hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ntfs: use ntfs_index_iget() for index allocations in fsync
Date: Mon, 28 Dec 2026 11:23:44 +0530
Message-ID: <20261228055344.2084116-2-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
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

ntfs_file_fsync() walks every non-resident attribute of the base inode
and gets each one with ntfs_attr_iget(). A named stream of a directory
uses the same file operations, so fsync() on it walks the directory's
attributes, including $INDEX_ALLOCATION, which must not be passed to
ntfs_attr_iget():

  WARNING: fs/ntfs/inode.c:258 at ntfs_attr_iget+0x1260/0x31d0
  Call Trace:
   ntfs_file_fsync+0x576/0x1290
   vfs_fsync_range+0x1ab/0x2e0
   do_fsync+0x42/0xa0
   __x64_sys_fsync+0x32/0x50

  ntfs: (device loop0): ntfs_read_locked_attr_inode(): Failed with error
  code -5 while reading attribute inode (mft_no 0x42, type 0x0, name_len
  4).  Marking corrupt inode and base inode 0x42 as bad.  Run chkdsk.

The volume is healthy, but it gets flagged with errors. With
streams_interface=windows and errors=remount-ro, an unprivileged user
with write access to a directory can turn the mount read-only:

  open("dir:s", O_CREAT | O_RDWR), write(), fsync()

Use ntfs_index_iget() for index allocation attributes.

Fixes: ae6985a0d20d ("ntfs: flush sibling attribute mappings during stream fsync")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
v2: correct the Fixes tag (Sashiko, Hyunchul Lee).

 fs/ntfs/file.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 0e168ed348b..ab3cf142a00 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -379,8 +379,14 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 				err = -ENOMEM;
 				break;
 			}
-			attr_vi = ntfs_attr_iget(vi, ctx->attr->type,
-						 name, ctx->attr->name_length);
+			/* A stream of a directory walks its index allocation here. */
+			if (ctx->attr->type == AT_INDEX_ALLOCATION)
+				attr_vi = ntfs_index_iget(vi, name,
+							  ctx->attr->name_length);
+			else
+				attr_vi = ntfs_attr_iget(vi, ctx->attr->type,
+							 name,
+							 ctx->attr->name_length);
 			if (IS_ERR(attr_vi)) {
 				kfree(attr);
 				continue;
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264558;
	b=ovLkBeLYq1+w+614XBgFfT76LZnAMIIqX4R5Lx2CMkXd6uhaEFJqGXLV5DONWqT9pRMm
	 bgJih3tx2ob1TnRlBC4FD1W8em8E0soJYjiUQd7KohyRnFMqMkBvX5j5afr9iAtVoBfS4
	 yw8Wdlhv6YbyMYBQE++tMRjHz7aKCClh3jHmqCmCeQ+ErlWB/wu63aI5BQFt9/YeeuRCC
	 pZhLytZw9C40CNPLSFDjIm0VvxY4axmfAGArDLrxy+wNzSDn43WwtPh72fqxqux6RW2Mn
	 6EV/jpK8DkQyQRCRjkmP70SrwtZQ2Fkp074DYODo8kidLXjpi+fiuVUWpibf2JGo+JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nf9B5rCzKwz3WUSOD7YGwv5Qsox3KwOQb7Qhe6YzPNs=;
	b=klZypr9kAWkucJWmHQRpu3T8jn5di8YMClcKTUKgnmbydPNIlLH5MJz4oguibRzvZlFv
	 IVCAqmOo3Yy67D7B8c6sXoADKSn6mn43l31jg1BKw/Mx0bgQ39HlUa7Fq4A43zkAiS7oH
	 Nisr2lMBodc+WSU3GaKBXf829CB45SxxKJCMMkEb4wiZ/kKU6FwPM7TXHh4WXN4/nWdZf
	 5szMQpNjbMeslUpL4n6Y9j+EEsiPRRhltE2bO+vBrfUcxAWcO5ZVP+1Q1ccodApPq9Xwh
	 MDrevFR0Je0yteasvKMzSnakxUf4Ei6YgtSHuTtDQ9ZmUspIbj8yjJM39qWxlzNcLkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=LXhqHQvu;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7192A606A337
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 02:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7192A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=LXhqHQvu
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9213922de73so133589956d6.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 18:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1796264556; x=1796869356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nf9B5rCzKwz3WUSOD7YGwv5Qsox3KwOQb7Qhe6YzPNs=;
        b=LXhqHQvuIev0kt1OKhZbKGIbrhgq+5+wzaWwrXvhx3vPGV9o4yqWz84Y/qE939agGN
         ZRlk/+2kSmlHixcmtwxMyhvnpLvUPktOV77c0RZVlBViWl7lBvh133C5OLCfGOba3Yy7
         5NqPJBjd4yTI5WUWk4wdtQbfc8nbEB+0SJ8lKo6+RF+eYS3XPwrQOvNamNQlv3EpFPBp
         gOFjJADQx1TA8iFyarGfNsUrVb4hLwBHO54URpc/EPVZoEkaNYdh4i8N0blVma7aMWgi
         eep1OE+BeLey6KVk9oOw2yBoynpyjpnSKbDOMnh2SztUpM15qT67xVZrH96QO/B4L9u+
         g+XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264556; x=1796869356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nf9B5rCzKwz3WUSOD7YGwv5Qsox3KwOQb7Qhe6YzPNs=;
        b=voh/48v4ziLYWV367v9SKSMNKDQHPQov0TXZ0KgMA57jLsjvDBFjtT2gj05sPWs8Mw
         aUU5BwZjvHN33vl34lKcvkHOGsmv4Cgmd366WANvCXqNseCryHoHpMq1hgojdkYEFGV5
         fFfo/ECVYoZbv0qpZLeDqAuEXK5cxcLcgGqohtStkPBTlAnhZ1N3QE+YMxE4FvQamoS9
         fHslubbuz7UeZDI2W0JlB28JEMFCZ+k5OCC1GzGWHCAEnj2PFKdWvHjIFbkhbSWO0bzU
         Bi+fcHGGk7kqYuDTo+6ynYcT5kgIlNU/0WmQ1tryms5zF3ugNKdjKj8+pIYXM4Xjdjq7
         2d1Q==
X-Forwarded-Encrypted: i=1; AL+hErFp9dPVcNxUXauunASVmjyCEp54Aqj1uo5SR1pFjk3Kshkfoz+sUQ8KN6drmr3Td+Rkz40mYZc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7zPSRiGwHJstq4PyR8wJLI46ILpBwCrI1BpSSxn1J3Fpq6Xye
	lm4SUPIGQvCYhT3XbhKK8k19iKQkGigPEv7polUnZfTq48gv+2aVyFtdN+csnHvxFic=
X-Gm-Gg: AZFdTZdDHosPrMkzB4POL7f69TX254U8wnID4ahnrVdI+SxEKCaDRrLya2Fo1lkAlo0
	NSTUKCeJbOJM5vghcLZ/wSlVOOtFaJ13uQKicFBfRxljlHVO68rPICUkxHf7K8d+8LnWaXBxAky
	zCq/QuVe1GRHlYmC23k5xI18DFV9N7xm6pBPE6fkxu90Du2mHg6PI+JSyp7feLechyAsUjLZvIO
	2KheV3J4OHZAC+7BDjqD7LH3WmKmHihz4J5GMVV1bPAH+IZZiqgX57COo40xmxEphGyyKuZGIrs
	NeqEk6WsnmviYbuwHFexmv6I+MXI7O7w+c3rJ24Am53BUaq58UUE3+ZC0lF/1JZscxkV26Y+hNh
	VxrWoFnhkhcnDmcOo5mdGF4nmB3Na0nu05ZISlqcaXLAC6ii3BQ+DCJGECr75JA+9Zw1BApgAz9
	bNdCbnboz195UkjMk76X8yf9+++HGZkmBF6ob4Cfs/RmEVgo6B/xY1XFrkFqyAPumnWu+iohXUt
	ORt9BcUEK8fQ7U0v4t/Sbp+FyoJPS0FzfRbTNRgxuBtX/lygOXC7uyXPDq/aiz+l4g1/aQGkpkw
	ntN9QR+qqHPoNHPwM4BeFtiBueBmhF56JS9WHQ4XJrJSM69Htq8CLeEWmKbNCgyiY89FWPEAPlT
	YpqYN1D2lZiYZgmocRw==
X-Received: by 2002:a05:6214:41a0:b0:921:b98f:7b7e with SMTP id 6a1803df08f44-921b98f7ba6mr162115816d6.36.1796264556259;
        Wed, 02 Dec 2026 18:22:36 -0800 (PST)
Received: from devbox-amit-63ec.ec2.internal (ec2-44-214-141-241.compute-1.amazonaws.com. [44.214.141.241])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217fd18b2asm211195766d6.21.2026.12.02.18.22.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:22:35 -0800 (PST)
From: Amit Prasad <amit@modal.com>
To: apopple@nvidia.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk
Cc: jack@suse.cz,
	willy@infradead.org,
	djwong@kernel.org,
	alison.schofield@intel.com,
	nvdimm@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	Amit Prasad <amit@modal.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] fsdax: check the mapped length for all dax_iomap_direct_access() callers
Date: Thu,  3 Dec 2026 02:21:38 +0000
Message-ID: <20261203022139.1022927-2-amit@modal.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203022139.1022927-1-amit@modal.com>
References: <20261203022139.1022927-1-amit@modal.com>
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

dax_direct_access() may map fewer pages than asked for, e.g. when a
device-mapper target ends the range early. dax_iomap_direct_access()
checks the length only for callers that also ask for a pfn, so the
dax_iomap_copy_around(), dax_unshare_iter(), and
dax_range_compare_iter() methods may use memory outside the device's
returned range. Additionally, dax_iomap_iter() passes
dax_iomap_copy_around() the remaining length of the write instead of the
length the device mapped.

Thus, unshare, dedupe, and copy-on-write writes which cross these
boundaries can read/write to out-of-range data and corrupt it.

Check the length in dax_iomap_direct_access() for every caller, and
limit the length that dax_iomap_iter() passes to dax_iomap_copy_around()
to the mapped range, so that these out-of-range operations fail with an
error instead.

A PMD-sized copy-on-write fault with a short source now fails with
SIGBUS instead of silently copying out-of-range data.

Fixes: e28cd3e50f30 ("fsdax: output address in dax_iomap_pfn() and rename it")
Fixes: ff17b8df224b ("fsdax: introduce dax_iomap_cow_copy()")
Cc: stable@vger.kernel.org
Signed-off-by: Amit Prasad <amit@modal.com>
---
 fs/dax.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7ef3ef..0bb029e6a1eb 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -1281,11 +1281,13 @@ static int dax_iomap_direct_access(const struct iomap *iomap, loff_t pos,
 		rc = length;
 		goto out;
 	}
-	if (!pfnp)
-		goto out_check_addr;
 	rc = -EINVAL;
 	if (PFN_PHYS(length) < size)
 		goto out;
+	if (!pfnp) {
+		rc = 0;
+		goto out_check_addr;
+	}
 	if (*pfnp & (PHYS_PFN(size)-1))
 		goto out;
 
@@ -1688,18 +1690,19 @@ static int dax_iomap_iter(struct iomap_iter *iomi, struct iov_iter *iter)
 			break;
 		}
 
+		map_len = PFN_PHYS(map_len);
+		map_len -= offset;
+		if (map_len > end - pos)
+			map_len = end - pos;
+
 		if (cow) {
-			ret = dax_iomap_copy_around(pos, length, PAGE_SIZE,
+			ret = dax_iomap_copy_around(pos, map_len, PAGE_SIZE,
 						    srcmap, kaddr);
 			if (ret)
 				break;
 		}
 
-		map_len = PFN_PHYS(map_len);
 		kaddr += offset;
-		map_len -= offset;
-		if (map_len > end - pos)
-			map_len = end - pos;
 
 		if (recovery)
 			xfer = dax_recovery_write(dax_dev, pgoff, kaddr,
-- 
2.54.0


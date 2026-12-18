Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596741;
	b=dkNFQh5K+NVini98lqCY+wFpuGLxg4pfX7wqkHxssvQuZ3yjoMqSkhKHDTjlbXC+vr1J
	 jIjlMXOGrILDrrX8/hijARSBMsSpFil4O/2xX0muga+y/j1g1W79lC7T2FHjykj1CaCt2
	 vWxtZvAXsqm3mBW+o0DmgsC8IqgZc4C8ptcA8K+o8e7jLWQ5s0r22kT4jBB2FWm8x8Bf5
	 eUNzR5BTEhjtE024c196Y0+tX0LBe30qsbWZsPS5ua1PLwKJR7yhkxq9WOSqtvGYGLMMb
	 wcEErrlQALLk6oMLoDkZeMHOgbe7WSOeALb+VRPe4GBJYh8IEDnj00/yBVMoTmeHACg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=olK92hnH2ptxLuLUNdFe6u4mRMu9eyd1PubVdJf/HAY=;
	b=lwA0qkoekn+njrnS/bflLxIctcCF6Vzh1HRO+V0wDZ9bsoTXn99PcPOd+yrUmL630dhj
	 HseDy6fcSwrzyBYr3/f1FxtZfBWkhzRGp8TpwWWG9RVlZBk19u5RHXMXS268OB4yD3umm
	 RXl9RWeok3+9H7WJCtq1uM7yU8+Rt1bCI9+oVL3wSzFaA/CYHfjI7rO/0MQEQHleO+9av
	 z+/mmrnzQ7AZtgFuilLej/p38oqQfeSK0EAZs6VpJB4fEgtV8JRVORLelkhGpSOrv7UO+
	 y/rf1U56dLsH+NtjkjRNPI9IUBViChMpp4Ei8t55Phy78dtXnlDuySlfNSLmKpb3K6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=caWepACy;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A66260A3816
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A66260A3816
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=caWepACy
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso14201575e9.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596740; x=1798201540; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=olK92hnH2ptxLuLUNdFe6u4mRMu9eyd1PubVdJf/HAY=;
        b=caWepACyrbhTbSeuV5Au5c1rzBR2itVUjS1M52N4+JUyNabWcYOM9XROEeVXTraYVY
         gaCeRVMJMb9LsNoXMW69UhT5tqcGm52cYp5kaY50U5eR6L+L6l4EoRxy63HN1WM+wCTa
         SzgFkEeV6xnV9okWSMoUL/CBdnIwlThdciVLdH9gFjiZpIjqPuEowTv4mHfj2iU2W5zW
         srw6ktrQ2McpmyzfFQMG4VGuQ+U5Zvy9Vez7AjU0EFKi6MS9sQ7hL9g8HgjfjTuqi7uT
         tKUzIv5Xo1DKFvOc6ZbKL1tPtJHFaIEk1ceAJ+LHTishZJyBXLcRiAxXbgrLCOZ8DpO+
         9zXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596740; x=1798201540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=olK92hnH2ptxLuLUNdFe6u4mRMu9eyd1PubVdJf/HAY=;
        b=wt2pBWCqqPYVr78N8LyHwGJ0Ni78VAJ8QeiRC2LrzM2vC+p11tsXiGfRSCDOe7R/WI
         Jj2lNxuI+iwGCwFGBy/b/grT/z+aTtQFzwkTdLj6lVtnyuRUrNslbW/5GEqmG/JUjXs/
         01mFxASMH0/t8e5d/yTPMmna8FNK/P6B4PlKR2p71VRlNHLMlkjLi7CPS0EXx3bkZjfi
         Mmi89LKwelkvrcG8mY3lYYpbwVBctS4QzhVAHqzlSw8HcXCeS5EmLcrA0HL7aTFnVszD
         cbCnY2TMuOFdOzqroNAIerm1SsGAhLmaDLjb8gEQ4D9ox5jSmt68J7phUQOh5icPtUTK
         gxfA==
X-Forwarded-Encrypted: i=1; AL+hErHxpMBf8zEGd9701zEs9dhd3w/si1WUQ0I+keoeby8mBvMAmxtkQgiBzI+KnOEDUmyHHqG0hRs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKQ0dZVS3oeSnP5kaTwsTgAjTA4xW/wFPa4FFK5i+wOueePigo
	5UR82sl6IXewa8QMoo8mIm4porMMcjQeUR7tsZ4RmlspxszhpU+PJPrZcuOaqoEEcnAQzVzUgep
	Q7pbL73M=
X-Gm-Gg: AZFdTZf/KdhvpXpOBMTQvyahMNMGqIrQPZ9JqXERvvEqVdH4K9Be6GzC+UZqxv2ROWd
	GXUL+DvCCwLsZ2ParAJbDc3L90LIKvjFnAkQaNmxzBrIfSZ+VvKjtitEwUihvDtXkv0T/YvlrdI
	EZY9aCxh8JJHDV957aOY4T8NkM8RZU/zPA9Cr1DpzskfonSJHjAX41gTsb5QSOazKOgPPOrSLMx
	Ny6u7UHj6FFkfvdzuxR42treyCy8UpoPN6tKHMgXyenRNeurcdaWZ77fwP97AiTl0mQ+rwjho4K
	Al0XWM9KCyrnzlUSKJs4AHVjCFp1LV8waZKoofCTYbojgySsSFwWR6Tya8FciL1Br++Q5rpviMG
	8zWqo6HacVCOvq7DWecBATzFSZnxwTlWYzx27z732BerqYLmZdUAFX+ZfVdm+Gobvk+ciJMBTr6
	z03krYjlXq6jZt3+0iswmoQBKUUwyC7C9L2JzhQn5V66Lmyv0OGAg7s/2fw7hwcQYOh7ztIJOYo
	YgdzWsy60anfabPD/qj49j2JbNIamxRYN9RQrXEzBbyn0YHETl85csNT2m1vLEFXJp8H0QR/gp5
	v4K+e/AcBy1ae0/ZBc+0yiglIuUUviPa8NRpLEZFl4Bf+saXhlqby5StwhLS+elLGqC4SudX5Xc
	JgrEYgZ9TYI2Jb3sc5VC7GdwvJDrMqzTv5UcxDN2aoom8NamH1C4=
X-Received: by 2002:a05:600c:1d24:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bd9e0efd9dmr93196365e9.7.1797596739837;
        Fri, 18 Dec 2026 04:25:39 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:39 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 09/51] ceph: fail the new inode if an async create cannot be submitted
Date: Fri, 18 Dec 2026 13:24:43 +0100
Message-ID: <20261218122526.3429257-10-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

ceph_atomic_open() hashes the new inode of an asynchronous create before
submitting the request.  If ceph_mdsc_submit_request() fails with an
error other than -EJUKEBOX, e.g. -EIO because the client is fenced,
the inode is released with iput() while it is still I_NEW: lookups
wait for it forever, and the final iput() warns about I_NEW.

Fail it with iget_failed() instead.  On -EJUKEBOX, the inode is
discarded while still hashed, after its delegated inode number has
been returned, so a concurrent asynchronous create may pick up that
number and get the unfilled inode.  Fail it before returning the
number.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index d01ea72e959e..7f2e2f9e6722 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -950,15 +950,19 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							       &as_ctx, &lo);
 				new_inode = NULL;
 			} else if (err == -EJUKEBOX) {
+				/* before its number may be reused */
+				iget_failed(new_inode);
 				restore_deleg_ino(dir, req->r_deleg_ino);
 				ceph_mdsc_put_request(req);
-				discard_new_inode(new_inode);
 				ceph_release_acl_sec_ctx(&as_ctx);
 				memset(&as_ctx, 0, sizeof(as_ctx));
 				new_inode = NULL;
 				try_async = false;
 				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 				goto retry;
+			} else {
+				iget_failed(new_inode);
+				new_inode = NULL;
 			}
 			ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 			goto out_req;
-- 
2.53.0


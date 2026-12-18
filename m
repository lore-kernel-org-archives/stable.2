Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596744;
	b=BKuoTIyakBmi1JSeTdxvGGZCchDMysOG6tWwrYfqydch4y8AA6TE6wRs+VfwyBsYCVV0
	 s/AVxl7h3lb6JPNcomW4SgL+SyQG/RaiKOTt67NL6VGIxci7O6z9kgid19AOXcWijzxFs
	 rGbQg+EiaIytUpXEdq34H14cjTUoc3GzpJuyjx1SfLy4Khq0WZsNrulA2QAsLz728ELr5
	 63a6JDgfNShLBN3XCa7JQ985bNlVmtYD1pucZuKQijz9gR+qY+BNP9YWSHVkYJQS9+ClN
	 IUrgStxKg8+kLIgFmuvPA85phOIgab3ijJFHaacClIiXUzhT4x9JIQhSBRE/MwXAxtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eYBY6Eo/7I73nPC3gTEzgtM/e/CwwWZsVSz34SLJYbk=;
	b=k2aj0e9Q3i92t1XyDZcDrLmqTv93QKwHa9y/w2LZ6iAlOdRO+szIrEwI0MjT8TkrxLcI
	 S9COSF/LLQuZVgKUUmM1Uuyxibxx50rNOwGKWPWl6C51cxJOJ0XoSz3kipAN2W1WM/Ntc
	 E9XR3LCUCSjmb6kdCOi4Wb115/VxelL6FxLqM0Fw31DHxrSR5yW+xj+vLNMq7moqKzdQW
	 2Rr26KkRlauI7GKhGjP1Z6Sw16eUU2KsezGM/ZwVMOlZJ7q0PxYQFyEUJwCX8Gv3fxwv7
	 YFQzn6gA9z/DtHqsnb005S3iuOaGg1PH9VOkhM1BBDkHd6QgMbVi/zoVTrFgwtO3W1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DzjnSca2;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB18860A5BC4
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB18860A5BC4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DzjnSca2
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so16510515e9.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596742; x=1798201542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eYBY6Eo/7I73nPC3gTEzgtM/e/CwwWZsVSz34SLJYbk=;
        b=DzjnSca2+D8VYSP9mNU9LLCxUL86wcWfdCC42yt5GNudFHwSCuuvY0u1USa/AMkspA
         zaYu2dYQGMRkSxYkDlEs7IGs9h6RCxLU7WtghYgUWjoafNuB5ySXFOjZ0FbwnNxeH59N
         2ybl+PP+JG9hVlnoZTD5R/vaM0pgn+C6OoGzwxMuzCd3EbgXNk8GfUjE00o53OBI6c9J
         ndsDTp8SnuCp3suEW/6qC6ZRK6/adaF8zov8FB8ShWOOSm5haTjgGr1KcY9vhFj0qFzf
         sNQG1+dKw5o0FB78w5X1tCkb8huHOxmr2iA0xMlztFqBefhOTtt5QZAW3bDHX0eekyvf
         k18w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596742; x=1798201542;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eYBY6Eo/7I73nPC3gTEzgtM/e/CwwWZsVSz34SLJYbk=;
        b=PEiDso+X1bAiK4/+4kcs855xQ6dP536rllYxE+e9pkOlAgWv0l2eWAa7VwNLpvXujJ
         xwrphI/Lpzlew/aaeuBiWa1m0FeFN7VgNNHFJlVTDoEy7uOL5SQrt5gTWKTU/aoG/R+T
         hJHN3CsIc7nqp9BFhgZ7douGpdX+lGTcVwuMQU3AlD5CrCKc4GqBa5eRrYlfmjVLJ5Ma
         +OUYl/KJxxeJR/ZOyuYfw8BzqsGbpZBVL8EQHyK++NHiyB4fok70MM5Ly/aavH27xZB0
         XqAcJAewe5oaiy82ea021ZbyptqvU0l5IgAma9yRBUIlDerDj9PYZAgkIk3S+z9aVIQJ
         E4cw==
X-Forwarded-Encrypted: i=1; AL+hErEudbuqhLGQYtKDWHnH6uox8Z1pSI60HlbgLIBYvJTfdidMyglOk930w3BSnDwTFEL0/DKzxD4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHje6YWOKnkFT+hD8O6rbrGJHAOrmv1YglN5scaIY8Awzd9EhOe
	fy2LOWekPrhrqRWa0ajt7DBhjhPEu5O4gRtbBkKUpkawMzt9j2ropj/ES2TMxC/xrb0=
X-Gm-Gg: AZFdTZcy0bPgHYmJG2/beAdAvmf9eStK2dud5saaBJ4X+R9FxbGRZi4uMC4uGCwVhUI
	NIkSJRq5USmc7Gzg4Tlk+71ZmVSgOjigcgKw8d6EMH7QZjuB3RZDcBzrkVMQh2wTq6t/5YxEMcK
	+g6lprv1bKx0QdUzeZZ8dTzDnlKtMYq00VA+3wux+MnmZY0UzjN9TduTe/wUCFmXTLK/rDgaCmw
	eTM3HOMYT+XuD8T8tBK4OXbpVzxcO5RtTo8WYQK1nogjn5RaQKztdNu3uYa0qG7I9DJhlAgwxK9
	y8NVwzsy/eSmnO+O7tUFqiyXlsxkgnCrugmUsBTvS0Yj8Z7IJVJnBHBSTkdKHyk0JqHrsIZUK1N
	ch+j2TF04G2cfmjzk1/GxhlUN0hXpD+sVVmcowyRkOz5/yIXSOG75OVFFX7Z46VeNU1iD6RFqUB
	5S2Uo5ZNlxVR9ecsp7lQpTxwtLYt1z+gEJQitbrBnDxet4aAMnxKW2T3pTSdOtGbd4uvMdk4vuh
	TQlYgtm+vXihkA127J5nbwKWFtSkXed49/xw+2TWQs2ePffi/WPB1nNQRcXuvztXY6TGcCGBQiw
	ovyO+EH4FO4WDpH/V36tRIomK/kZ8OI5anBjHLMNlJib/6yXDQJfTqUz8XdE4VXOF5qmKwnMII9
	eoi5pqmVbb6a/Qr2hwZdlTgCD4sM3+3D8Nv/A/j83HYWFvX5SYy0=
X-Received: by 2002:a05:600c:1d02:b0:4bc:2e89:8cfb with SMTP id 5b1f17b1804b1-4bd9df4516emr81097545e9.2.1797596742110;
        Fri, 18 Dec 2026 04:25:42 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:41 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 12/51] ceph: don't wait for the reply directory inode under snap_rwsem
Date: Fri, 18 Dec 2026 13:24:46 +0100
Message-ID: <20261218122526.3429257-13-max.kellermann@ionos.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the directory of a reply does not match r_parent, ceph_fill_trace()
looks it up with ceph_get_inode() while holding s_mutex, snap_rwsem and
r_fill_mutex.  If another worker is instantiating that inode,
ceph_get_inode() waits for I_NEW, but that worker may need snap_rwsem
for writing to finish, e.g. to apply the snap trace of its reply.
This becomes more likely now that create_request_message() leaves a
stale r_parent alone if the dentry was moved again.

Use only an instantiated inode from the cache, and fail the request
with -ESTALE otherwise: the parent was renamed meanwhile.  For a LOOKUP
from ceph_d_revalidate(), this invalidates the dentry, and the VFS
looks it up again.

Fixes: bec324f33d1e ("ceph: fix race condition where r_parent becomes stale before sending message")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index b5ada477f1e8..b50a99f30c15 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -80,7 +80,8 @@ static inline bool ceph_vino_matches_parent(struct inode *parent,
  * moved between the time the request was issued and the reply arrived – fall
  * back to looking up the correct inode in the inode cache.
  *
- * A reference is *always* returned.  Callers that receive a different inode
+ * A reference is returned, or ERR_PTR(-ESTALE) if the reply's directory is
+ * not instantiated in the inode cache.  Callers that receive a different inode
  * than the original @parent are responsible for dropping the extra reference
  * once the reply has been processed.
  */
@@ -89,6 +90,7 @@ static struct inode *ceph_get_reply_dir(struct super_block *sb,
 					struct ceph_mds_reply_info_parsed *rinfo)
 {
 	struct ceph_vino vino;
+	struct inode *dir;
 
 	if (unlikely(!rinfo->diri.in))
 		return parent; /* nothing to compare against */
@@ -113,7 +115,12 @@ static struct inode *ceph_get_reply_dir(struct super_block *sb,
 				   ceph_ino(parent), ceph_snap(parent),
 				   vino.ino, vino.snap);
 
-	return ceph_get_inode(sb, vino, NULL);
+	/*
+	 * Don't wait for I_NEW or create an inode: our caller holds
+	 * snap_rwsem, which the owner of an I_NEW inode may need
+	 */
+	dir = ceph_find_inode_nowait(sb, vino);
+	return dir ?: ERR_PTR(-ESTALE);
 }
 
 /**
-- 
2.53.0


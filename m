Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528208;
	b=hFmazXeeHwcSCMxAnxicntgK3BmWuE+wWdH6sA3+G5cjlOUIdiNZm8EIhhvrSxHt7rxq
	 ZM7X56h0aAArQ+e3vdCJFBD9sEDxitSB0fM1HZhKFtBDH7QDSsD6Ql9SzqlwdSUXObOS/
	 g9IwDKcLeJD1r8UGtlfqBFor9PviabR+1zsCCPi2zeEqbiTvey5xQ69UG2T/RPFx3wOVe
	 9ZIsifgWR+5jehAhbRTaL6fq4mEdrGyKyZMOztDO7fHomzSN/UD1o8G9zheFz+mv5osyT
	 7SW5qWOCglr0QatVkWbkD7GGVyUEUh8EuyKwKp4UUZ890CWfpYncW3l75tYOswOBVWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528208;
	h=DMARC-Filter:DKIM-Signature:X-Mailer:X-Lms-Return-Path:Cc:From:
	 Subject:Date:Mime-Version:X-Original-From:To:Message-Id:
	 Content-Transfer-Encoding:Content-Type;
	bh=VKzZvxlcSDdncWNFAfTIq6NlFgVNwUB6PILLktb8Mpo=;
	b=ypfFxbcet5DJcrxB4We/mQXfNcPCRNTtueJKK7xJK8Jj+nPRmps9gV67xpd93USpku+P
	 UEKQPPVWttyChzYOnw2SFZxVxnefQtFv6Z8/M0kaYmVj63l+vmC2PnfxuBU2OoyhftiZi
	 vEYkjYoDvfXQaweF2IMLr4t7NZ5dqkaCX/zQAG01YOoTX9pAC3NnSJo59t0G9sChYvzUR
	 hakt8kgUYbc7j2/hIRwyPqbUHeHyeumgwmupw9aWQe2Zn0+l53m4SXBgLSR2aSsvU36iu
	 KI1lZ73Jp/ksvoQX+G2pleSU3Y4dbK3OAJyJF5HlhvOvElklbs8YPTnXH9ST+CT4CSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=clKlJGOk;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDC6606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 07:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EDC6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=clKlJGOk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798528202; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=VKzZvxlcSDdncWNFAfTIq6NlFgVNwUB6PILLktb8Mpo=;
 b=clKlJGOk5kyRT3eBXvXUfqIvFdF6wNsXxm0YJbp5H6AiCkcDLWMAlvKomFTJ8u2gwI9Ebz
 lwJpX7bveCDvSKKB6UxExbKgg0aU7fQxxbTQwAXoDlK9Duy2ZdqjkkCmYqmM36xHNgQt0u
 Y92YfprtMCshTQXy+bUsErJr/8sDB1g+lOhY3oSZqrqdOS6P5SvPQ6+xV0bmeQSkzIDoaF
 PFxDUXzmwnHQcDgs4dNayK/ACBidWL4U5Sy0WWXY94LJ+LASkssaxXsWS6OcHJQbI72eur
 fuNcF2TktqeOotec7Nrdtz5xwa3vAEoIoxRn2We7n4Gouibfo7GZDjB1022pHw==
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Lms-Return-Path: <lba+26b335cc8+ee7ae7+vger.kernel.org+zhujia.zj@bytedance.com>
Cc: <fuse-devel@lists.linux.dev>, <linux-fsdevel@vger.kernel.org>, 
	<linux-mm@kvack.org>, "David Hildenbrand" <david@kernel.org>, 
	<linux-kernel@vger.kernel.org>, "Jia Zhu" <zhujia.zj@bytedance.com>, 
	<stable@vger.kernel.org>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Subject: [PATCH] fuse: use FOLL_PIN in fuse_copy_fill()
Date: Tue, 29 Dec 2026 15:09:56 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
To: "Miklos Szeredi" <miklos@szeredi.hu>
Message-Id: <20261229070957.34283-1-zhujia.zj@bytedance.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8

In production with lxcfs, containers occasionally hang in D state on
exit (request_wait_answer(), waiting > 0 with idle lxcfs workers) or
lxcfs crashes with SIGSEGV.

fuse_copy_fill() fetches userspace pages via iov_iter_get_pages2()
without FOLL_PIN, racing with fork() (e.g. lxcfs scm_init_pid()):

  T1 (read /dev/fuse)     T2 (fork)               T3 (same heap page)
  iov_iter_get_pages2()
    -> P_old
                          copy_present_pte()
                            wrprotects P_old
                                                  writes -> do_wp_page()
                                                    CoW P_old -> P_new
                                                    (copies stale req)
  fuse_copy_do() -> P_old
  returns, sees stale req in P_new (-ENOENT / SIGSEGV)

The new request stays queued in fpq->processing and is never delivered.

Use iov_iter_extract_pages() to pin user pages with FOLL_PIN, matching
commit 738adade96b2 ("fuse: Fix missing FOLL_PIN for direct-io").

Fixes: 334f485df85a ("[PATCH] FUSE - device functions")
Cc: stable@vger.kernel.org
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
 fs/fuse/dev.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index e6a9aab17b2df..b4cde7632013f 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -1014,7 +1014,8 @@ void fuse_copy_finish(struct fuse_copy_state *cs)
 			flush_dcache_page(cs->pg);
 			set_page_dirty_lock(cs->pg);
 		}
-		put_page(cs->pg);
+		if (iov_iter_extract_will_pin(cs->iter))
+			unpin_user_page(cs->pg);
 	}
 	cs->pg = NULL;
 }
@@ -1068,8 +1069,11 @@ static int fuse_copy_fill(struct fuse_copy_state *cs)
 			cs->nr_segs++;
 		}
 	} else {
+		struct page **pages = &page;
 		size_t off;
-		err = iov_iter_get_pages2(cs->iter, &page, PAGE_SIZE, 1, &off);
+
+		err = iov_iter_extract_pages(cs->iter, &pages, PAGE_SIZE, 1, 0,
+					     &off);
 		if (err < 0)
 			return err;
 		if (!err)
-- 
2.39.5 (Apple Git-154)

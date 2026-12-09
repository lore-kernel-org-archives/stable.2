Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808075;
	b=Q2pgAJo/gbAbPeAlxXnLrLpfW914KFSFnxYp8ZIpzWmr/orY+pJmF0B7MUYbvmYDNrUD
	 OdawrcTDlnxAPk6Nei+f4NbB7/V9TkiXicm8Kt2Ol+m4r/RvAIsZXuvKGCiTZ4OPS1iel
	 07/aYjYQKNUUXpeoxmNxHW962r3RAEskkOXjR/uyii2EkSRMGDOLujlbczsHXfagS9Ack
	 w6mHD4jI1E9/+0+EiE92eJDaKZa9Fef6Ob0p91SMh815shkAN87omZW6IR0OaV1Dph1Qp
	 4OfU+03c3CG5vuoboLImuDhG5kTsWqnDfSKfllPpE0Hs7VoZmINmkT7XNvsYbNw+ZfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ovaDaBgjBTUSl4+cgC4r1ckgZeIoFJOnRkAhvtVboMY=;
	b=oqCNqxsSN94XEAVxlbLJvadE40lnV++GxfSygddy8tyNQI+80kDeKZ7pFnmGj5J9Rk9j
	 +4qkKMycLGfjRmNGkVTFXnpCwg0wlNJkIDED39FTSF8TgYik7BDK0cB1YVNrfzrpFtdEI
	 t6TU2BmOzhCGvUPhZ++gGeDMmTasdTpsqlvGxyejsmO2MPSPiqJwpqUI04zEeLWBPmR1a
	 at27Sccab25MYoWCIPTT4aXPbaG1iojN5S5cvkFq/iI1mqMYavf4yH4RDQKmj6M/yTBjt
	 Unx9vRXuvgnjwbhKES99agxRSp4MZ8RVQQKA5cZfy7lPCzsO12WEYPVQs1vM+9QKuQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DVqpZqKs;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4354E606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 09:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4354E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DVqpZqKs
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so5326065e9.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 01:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1796808072; x=1797412872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ovaDaBgjBTUSl4+cgC4r1ckgZeIoFJOnRkAhvtVboMY=;
        b=DVqpZqKsthe5fhrFgK4pyObZQ52GEf7XnmRYOBNDTRFzlts+Bswtr1g/qIRG9wCcYx
         yheV4T6gRXmANQsYfMj8ihTYksOkv66904+TZsvugMNVJkoaN/cwLTvYii8XFHWhvnVd
         eb6CwI7rGZIxYw2erZX/+d3c7EPTmP6wURlceZ9M1WW/Lp6CF4qt+r8SQbTc33EE+/Kb
         t5TpO+I9KCA7hCV0NFB3BQV7rrndT+FYUAVVCxbdHMRiMnRSjoU0XDORGSte2pRdCUA0
         kEYJ7CCGnKn+BBH3Il1RLeHk9pwEQAIQR3YvJjtnWoxsBa3CjVEcuyG+JD9LK+ZsSazU
         8z7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808072; x=1797412872;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ovaDaBgjBTUSl4+cgC4r1ckgZeIoFJOnRkAhvtVboMY=;
        b=tSBetG07/xaTJ8fybLT/wf3kfd/dXsUoSE8zoAw5yRMHpzlcqJIsZP3p9CBirU8gxI
         RIW1CfaK+w0yy+6mzfq90NPT0FC9t0NOBbGZ+EfqnmqcHSB2AWDiUv+QJRhgbhu+0sLZ
         AV3wa4BZ42z473jZNgfZYuShFn2bxVm/yrl5J7j2QQKLyw+t0C5nj6rsORiaAdtg6sfq
         Yl81m6AVTXfjuwCJIbdeMXhu0Qp6uKoQPnXw7NNybl4RpwHrb9TWzNqJ0Rx5nGGJrFIm
         HYHHZrvNDeceYD1SoEDXCuGYtNwVMKoi8MV/AX/hSLf3Gnbo2KOhVk3GOsjl06uZ8pl0
         d0rg==
X-Gm-Message-State: APuU4Z+Cxs4x+6BaQ9CYG3/DoGNbkdseA2Bh3xu2yiOPRuWmwxKUGf6/
	sEPtXEPtaFr2D3qsPRJit+jMBh9ITWvkT9sfmFu2BSq5NsHtOJiliSZ8Eg3iA0KvnLg=
X-Gm-Gg: AZFdTZeKa2mu/osoUQLXgbcd5vDOIezYoDsTdU9wo7DpPzPG7MWiB8Ebf0z3d/qPrcM
	2ih+0gTTu0J6lhV1TkQlNWVeKewHPmtxRewqsUyY8l4/r9lFuTEY2MKfAHkwKIW9dBz7UjPkue0
	uksBHjRZH9RIE8nX7Fr6Qn9Mz3fnUBVw/TQL5K6gb2ukYQfzjl04prwjWsmZ0inXKzMXqULQdKC
	EKkD6QJNmFo6Ad015rEPJIkiuZp6ja6+BK2jsc2OJ6iKt2xh/muGVmZRhn0GXsftbz7hdRqFwnZ
	CVlZGRuIFwg9C6RnknGkyBWojX8+rO19akvK5jNtTJRJDt34TEuRrjNu555JDmLHBIvMo6qwd/W
	p9W35DUCmsNzPxoM2x4g2oZFkjklHbp/mEKlODI9K24znTh5T7ZzkvhgVi2l9V535R8dble8w94
	ql5qaSFFUJGaiusnwS7FwSQBcw/L5fWSA+codmbNKuDAoqaQwhcksjfye9eWlnHobouwslaLr0+
	/RMqlHQesvmNnQUz8yltsrh64AbgJHy5agdw0h52rhD1GyPVx4r2ZoNPPEvLMoZ5E/lQC0suOzG
	meJLzLwcUBsX1BKK+epFM8MZJBa9EH+PtdH1XtY4yiEsEzVLiLQ5/gnLYX2OKVAdf9Dk+75Pear
	6Wfdc1ws+W5aT3ba6+0qkyq1/yC4uzYw=
X-Received: by 2002:a05:600c:81c9:b0:4bb:6871:8f21 with SMTP id 5b1f17b1804b1-4bc0ed52ca2mr37386485e9.23.1796808072511;
        Wed, 09 Dec 2026 01:21:12 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5affsm5096072f8f.13.2026.12.09.01.21.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:21:11 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: David Howells <dhowells@redhat.com>,
	Jeff Layton <jlayton@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Max Kellermann <max.kellermann@ionos.com>
Cc: stable@vger.kernel.org,
	netfs@lists.linux.dev
Subject: [PATCH] cachefiles: don't stop the cache when a truncate is interrupted
Date: Wed,  9 Dec 2026 10:21:03 +0100
Message-ID: <20261209092105.2271710-1-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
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

Since commit d68687564280 ("fs/open: make do_truncate() killable"),
vfs_truncate() takes the inode lock with inode_lock_killable(), so it
fails with -EINTR if the calling task has a fatal signal pending while
another task holds the lock, e.g. for a DIO read or write on the same
backing file.  Filesystems may also bail out with -EINTR when a fatal
signal is pending, e.g. in iomap_write_begin().

cachefiles_resize_cookie() runs in the context of the task that
shrinks the network file, so killing that task at the wrong moment
makes cachefiles_shorten_object() fail.  It treats every error as an
I/O error and stops the whole cache:

 CacheFiles: I/O Error: Trunc-to-size failed -4 [o=57f40c8b]
 netfs: Cache 'mycache' stopped due to I/O error

The cache then remains unused until the daemon rebinds it.

If a fatal signal is pending, invalidate only the cookie instead,
which makes fscache replace the backing file with an empty one.

Fixes: 7623ed6772de ("cachefiles: Implement cookie resize for truncate")
Fixes: d68687564280 ("fs/open: make do_truncate() killable")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/cachefiles/interface.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/fs/cachefiles/interface.c b/fs/cachefiles/interface.c
index 4a31904aaf0e..44f925ba3ac5 100644
--- a/fs/cachefiles/interface.c
+++ b/fs/cachefiles/interface.c
@@ -11,6 +11,7 @@
 #include <linux/file.h>
 #include <linux/namei.h>
 #include <linux/falloc.h>
+#include <linux/sched/signal.h>
 #include <trace/events/fscache.h>
 #include "internal.h"
 
@@ -152,6 +153,23 @@ static bool cachefiles_lookup_cookie(struct fscache_cookie *cookie)
 	return false;
 }
 
+/*
+ * Handle a failure to shorten the backing object.
+ */
+static void cachefiles_shorten_failed(struct cachefiles_object *object,
+				      struct file *file, loff_t new_size,
+				      const char *what, int ret)
+{
+	cachefiles_remove_object_xattr(object->volume->cache, object,
+				       file->f_path.dentry);
+
+	if (fatal_signal_pending(current))
+		/* not the cache's fault: discard only this object */
+		fscache_invalidate(object->cookie, NULL, new_size, 0);
+	else
+		cachefiles_io_error_obj(object, "%s failed %d", what, ret);
+}
+
 /*
  * Shorten the backing object to discard any dirty data and free up
  * any unused granules.
@@ -175,8 +193,8 @@ static bool cachefiles_shorten_object(struct cachefiles_object *object,
 	if (ret < 0) {
 		trace_cachefiles_io_error(object, file_inode(file), ret,
 					  cachefiles_trace_trunc_error);
-		cachefiles_io_error_obj(object, "Trunc-to-size failed %d", ret);
-		cachefiles_remove_object_xattr(cache, object, file->f_path.dentry);
+		cachefiles_shorten_failed(object, file, new_size,
+					  "Trunc-to-size", ret);
 		return false;
 	}
 
@@ -190,8 +208,8 @@ static bool cachefiles_shorten_object(struct cachefiles_object *object,
 		if (ret < 0) {
 			trace_cachefiles_io_error(object, file_inode(file), ret,
 						  cachefiles_trace_fallocate_error);
-			cachefiles_io_error_obj(object, "Trunc-to-dio-size failed %d", ret);
-			cachefiles_remove_object_xattr(cache, object, file->f_path.dentry);
+			cachefiles_shorten_failed(object, file, new_size,
+						  "Trunc-to-dio-size", ret);
 			return false;
 		}
 	}
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797886320;
	b=EY5lasirba+k2LQxPjsz37c13KKUwFxAkffaN3rtzRNnSRqQXGf/9W1wODqBBlOKLZ8h
	 TNlTlPQHwxNvCdJe9wBxt/nR+JO0H54NwHoSGVcakUBp0T2IA4Q+irEoIw/nKayjItzc5
	 eUi2tPLfdtWFGoLFRtSxklWdJFdcDEGzFCF/E67lcbJpVqK79GyHwWwdpY+F1PdETuNel
	 hq5uRbG5D5lMoNC6NZmreF71JuLSvTXtqL5Y+8NK38l4s2UP5xS55TIhsQgiUmDpgkH7I
	 vEA9OTWLnGd6Fl9/1yN1l6H8vFZ00WV0/GNw7/PBj4p1sVstOCRHn7gxoA9zXNCjz6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TwQRhh8B6nfYrOfIrOWFWgJ8CC3+2ylmU1OOP8oJb2k=;
	b=c1+n4YSyYXS9+y480bCNqXlieNsW1p8EJBuTJ+woLz+Blc3+8NaI7/4e5DaeekLoXWFB
	 WfydAk5IhMxE5as3K8N9UdiJZ9r5OSMdqpHciJeQvjExIsnN9rc1CGPEJbiERPkpfA3hB
	 kWNUZw7te3DAGHTsoZkO+fUFF3Mjl1NubmPHAjyJ0q8hi3XKg+zyW2hTfSBOWU8LE7ymd
	 fGvfKD7T3iqCkSuevBVYyZwhMfHLj3pNzeCmkLMfo3y15Qkksbm59TePTB/egVQ/rwX8o
	 iMPO8kB/EtTKc+zhkcvPdHkKc7CwJdglbm2EE/m9LB19rfxNAX+EE+T0HXo7pn0jLvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GyHzMZKC;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F8E606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 20:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54F8E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GyHzMZKC
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so830575e9.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 12:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797886318; x=1798491118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TwQRhh8B6nfYrOfIrOWFWgJ8CC3+2ylmU1OOP8oJb2k=;
        b=GyHzMZKCZEBD3jDlHs9om19F/qEtgk9jJystp6ZsUhRUk23ytXDQ/w1YNEHwj5XoUU
         7eZIDTdzkiCKqerYP0ywxVhSZuHA4FtjbYLF/rXIjrW9VXaH2g469u3rwmzql7N/FSmw
         LZ01YJRZC8A6/HHVUfQd44KRj5dox1IbAIN1pZ3j2Q1N1jRfDsL6SysnRx6+6ayBnvx/
         lV7D95NgJ6peHY7j7Nc3jon8sQUaPHuRcg2CNqbWc4mScbOMXuYg1Vw43UhziWL3j2Mv
         w8vDggBryPYmFeTSmXKx6PNmHmOCaBFJ0MDySJK/b6VxDQY9dG9ZVKEI+RnLqEEwpmLs
         QvLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797886318; x=1798491118;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TwQRhh8B6nfYrOfIrOWFWgJ8CC3+2ylmU1OOP8oJb2k=;
        b=J5Qx5TVK7F0pJV/JxA6DbZxU8Us7H7voMmvnxrtqTEBCaVWdOobE8bGL9mNZ13tTs5
         cXwrkFnIzxGrJNqGDoL5NdDbVQXD0/H9lMxF6gjkpWflEmwmFRepDk4Y8R6J/jwp1WHi
         e4mKFu6WeOzeqxuv8xlOJtg4wG/eFTGb+vYCXjbNLTPwxcJFpQcFlNqexYMZbPB2cQwY
         E+7+yqgI/nL4ooOO0vzJoAKPGkcZOsEXW7Chv2ezOTUF/0j8PmXyUbXnpMnNlRej44a+
         pUZL4+7Q4zOkHAWClIjSdH8dMnmRGle5CK0rL1V27WkCl7QHpVXgNLArX+VaPyct84WD
         +CFg==
X-Forwarded-Encrypted: i=1; AL+hErFc7RDNTOylSifdt7yzg3p/lY7Of8Flz5yliyiHg3irYGFzSXxY1IEIUtiaD3sPh4iohCjz+tU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIogljsUyDO5DBCKdojqQlpL9vsB+0BO7hlP6Oc42wfyXL30lT
	l7fC3ZTfxIa/ZPG0tUrivwGuZu2+dhZGitDBrr1j09+wj0MRctBeifWzhaSyFZC/0fw=
X-Gm-Gg: AZFdTZfY1gyW6gIzOhkjkilF1a99g1x8NCXq0CG3uTQJIdfuTMW8Kx07zucx0DRhK7D
	jK2SF0AJF6hPR20pH8xlTY0GikVQfVZh2fX3YrWQMITcdsQoaHGSh27K0Md786QQB0yLHwT6PAX
	fy4zgqLYYnEpGHRxCb9xQxshZImBZZcHnivU6/sTwnuET/dub0mFoVLmP01ZsBcL3zeFol0nu8b
	G297MAnAShALmKpMWVJltET8uFSRyWRWwjC1/UrBU1L41/yxKmmWEcDE47I/EsARVp1AGYCu2/A
	FvLA0573LzxzI4dBi5r9JblS7XLis90GDseahu5FlPBLBzY7X+oIJfWalMgE3nthK0caiVK9OW6
	84MW2OJxs5KAEXJp4cvbQ7OJsmZlle19AUYxuBwIJeWK2wZ4o00uVEEuFiMr2Q/fTdjbCEq1Dca
	UGFeobpYEBiWkuwikT5Scpbz+vduHGj5mDfxIBuBiGPISksSn5kynESYQ5RmzSbLz0vBIsTQzng
	oZSsp7zL9MgcCwdTcuSLC4ZsraetpZ2//gE14Ep9KhBDm1RXrHzIqlJXGppdo5J9zSRgdYPvqeK
	BqzMGM2HtAwyhxCoAHIjp/4IqyCvJG5nv39+2lZsS9/iDAj+37PRQi7buq5Uhpr0nAP0KQKJroT
	F2FSi6jnvQVTaSpjwzc3Dtmx1hvJay3F0rSZIhCRdNX2NzuWv5Lgzk2+PDHnmfcIGJ8jQ4psi6w
	==
X-Received: by 2002:a05:600c:c107:b0:4bd:c114:f278 with SMTP id 5b1f17b1804b1-4bdcf8a16f6mr226515e9.17.1797886317730;
        Mon, 21 Dec 2026 12:51:57 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm206733445e9.2.2026.12.21.12.51.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:51:57 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Christian Brauner <brauner@kernel.org>
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] netfs: don't enter FS reclaim from the collectors
Date: Mon, 21 Dec 2026 21:51:48 +0100
Message-ID: <20261221205151.915740-1-max.kellermann@ionos.com>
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

With PG_private_2 copy-to-cache, the read collector unlocks the folios
to be copied and appends them to the copy request, but their cache
writes are only issued later (when a subrequest is full, or at the end
of the read), and PG_private_2 stays set until they complete.  The copy
request's write collector ends PG_private_2 and may reissue short cache
writes.  Both make GFP_KERNEL allocations (subrequests, the rolling
buffer, the cachefiles kiocb, read retries) while such folios are
pending.  Direct reclaim can then reach netfs_release_folio(), which
waits for PG_private_2 on a folio that only this thread would ever
finish.  The thread deadlocks in an uninterruptible wait.

This happens easily when collecting inline in the app thread of a
memcg near its limit, as memcg reclaim scans the very folios that
thread has just read.

Run the collectors in a memalloc_nofs scope, both in the workers and
when collecting inline in the app thread.  netfs_release_folio()
does not wait without __GFP_FS.

Fixes: ee4cdf7ba857 ("netfs: Speed up buffered reading")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/netfs/misc.c          | 9 ++++++++-
 fs/netfs/read_collect.c  | 7 +++++++
 fs/netfs/write_collect.c | 5 +++++
 3 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/fs/netfs/misc.c b/fs/netfs/misc.c
index a0cc248a284d..b99257e86162 100644
--- a/fs/netfs/misc.c
+++ b/fs/netfs/misc.c
@@ -7,6 +7,7 @@
 
 #include <linux/swap.h>
 #include <linux/rmap.h>
+#include <linux/sched/mm.h>
 #include "internal.h"
 
 /*
@@ -306,6 +307,8 @@ static int netfs_collect_in_app(struct netfs_io_request *rreq,
 				bool (*collector)(struct netfs_io_request *rreq))
 {
 	bool need_collect = false, inactive = true, done = true;
+	unsigned int nofs;
+	bool collected;
 
 	if (!netfs_check_rreq_in_progress(rreq)) {
 		trace_netfs_rreq(rreq, netfs_rreq_trace_recollect);
@@ -337,7 +340,11 @@ static int netfs_collect_in_app(struct netfs_io_request *rreq,
 		return 0; /* Sleep */
 
 	__set_current_state(TASK_RUNNING);
-	if (collector(rreq)) {
+	/* See netfs_read_collection_worker(). */
+	nofs = memalloc_nofs_save();
+	collected = collector(rreq);
+	memalloc_nofs_restore(nofs);
+	if (collected) {
 		/* Drop the ref from the NETFS_RREQ_IN_PROGRESS flag. */
 		netfs_put_request(rreq, netfs_rreq_trace_put_work_ip);
 		return 1; /* Done */
diff --git a/fs/netfs/read_collect.c b/fs/netfs/read_collect.c
index 75c8874ec459..77daf3722d5a 100644
--- a/fs/netfs/read_collect.c
+++ b/fs/netfs/read_collect.c
@@ -10,6 +10,7 @@
 #include <linux/fs.h>
 #include <linux/mm.h>
 #include <linux/pagemap.h>
+#include <linux/sched/mm.h>
 #include <linux/slab.h>
 #include <linux/task_io_accounting_ops.h>
 #include "internal.h"
@@ -530,14 +531,20 @@ bool netfs_read_collection(struct netfs_io_request *rreq)
 void netfs_read_collection_worker(struct work_struct *work)
 {
 	struct netfs_io_request *rreq = container_of(work, struct netfs_io_request, work);
+	unsigned int nofs;
 
 	netfs_see_request(rreq, netfs_rreq_trace_see_work);
 	if (netfs_check_rreq_in_progress(rreq)) {
+		/* The collectors issue and complete PG_private_2 cache writes;
+		 * FS reclaim could wait on those folios.
+		 */
+		nofs = memalloc_nofs_save();
 		if (netfs_read_collection(rreq))
 			/* Drop the ref from the IN_PROGRESS flag. */
 			netfs_put_request(rreq, netfs_rreq_trace_put_work_ip);
 		else
 			netfs_see_request(rreq, netfs_rreq_trace_see_work_complete);
+		memalloc_nofs_restore(nofs);
 	}
 }
 
diff --git a/fs/netfs/write_collect.c b/fs/netfs/write_collect.c
index 532f44af83be..270fa619ea75 100644
--- a/fs/netfs/write_collect.c
+++ b/fs/netfs/write_collect.c
@@ -10,6 +10,7 @@
 #include <linux/fs.h>
 #include <linux/mm.h>
 #include <linux/pagemap.h>
+#include <linux/sched/mm.h>
 #include <linux/slab.h>
 #include "internal.h"
 
@@ -512,14 +513,18 @@ bool netfs_write_collection(struct netfs_io_request *wreq)
 void netfs_write_collection_worker(struct work_struct *work)
 {
 	struct netfs_io_request *rreq = container_of(work, struct netfs_io_request, work);
+	unsigned int nofs;
 
 	netfs_see_request(rreq, netfs_rreq_trace_see_work);
 	if (netfs_check_rreq_in_progress(rreq)) {
+		/* See netfs_read_collection_worker(). */
+		nofs = memalloc_nofs_save();
 		if (netfs_write_collection(rreq))
 			/* Drop the ref from the IN_PROGRESS flag. */
 			netfs_put_request(rreq, netfs_rreq_trace_put_work_ip);
 		else
 			netfs_see_request(rreq, netfs_rreq_trace_see_work_complete);
+		memalloc_nofs_restore(nofs);
 	}
 }
 
-- 
2.53.0


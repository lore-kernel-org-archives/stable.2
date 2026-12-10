Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862330;
	b=pAtJFyPCxcfGLhYxMjGExhB5JLkA7lLJAj0Yjuy+a7b+XpSH4iOK3HPM6tWFXhfcK8vG
	 +9JB90ZKgOGtFzhC6ES+i6Xf+vmK5PuNdf7u94TpPMBNVs49U3Gtwyn09jmN8DGdLkMGe
	 rvCGwcwetxyndB9iIGDTpY6Wh6wQaSO0hCZZ+FqbA0XaqozQyDJVqrfPM/rfmdDePYU6H
	 hUImbgs6B8pWzwR/i44s9sWtnHOtLVJjZdiVLNGYogE1TmrwWwWqwZuJQ1Op+zAf+NaMo
	 Be+QX638qRIgGbSOpoD4wkL0eqdmlo6Gnujqz3KmeRMgrUiF5GxGs+5lc6aFTRkERiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J4Vee5HQgiADTW1c3AeiJMW7L6K06gIy+OD1BfMQ4dk=;
	b=y8ECo6223fnNl046nThz1sHOMOmn8OgDKEyRXGcOZwZOpGep0Eb8bATZXJ0/H+sEllNX
	 lCDQc/7Rs23uOEANjAx2iHtzmN/yWCkRws2no6R8IC+XH9c4brlsRufyts75THccEggzK
	 VJv4nMsXQI2bqAfsAnjc8U1WGXI+t/SSN+CNYfHNUEBjHdj2uucvkKv/ZJuxO66vs6qwr
	 EfpX3oZrdE4G8GvIydnk8LEbgMc4Qoqf6kdx9bL1t+vFoCqyMfIk5iIUkIj8YXaIPrVGS
	 IOk2/vr1hHNwizXM3PNjOy/SbE2dTiIoKsM57rU6wAuJ0RjvpJBhB5CoYIKpLeYccAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qk8cnmJe;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 280A4606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 00:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 280A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qk8cnmJe
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3874781f6easo242604eec.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 16:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862329; x=1797467129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J4Vee5HQgiADTW1c3AeiJMW7L6K06gIy+OD1BfMQ4dk=;
        b=Qk8cnmJeCve2ZjF+ZApPR6kQJyz9+CiHSFH5ZcEkjEVNOVD+eJ7UX/XA/gvVSD20Wu
         aYjWqkC7oC/QNR8nlhdGc0n3ftJehOq6TaqJLfUEGEoNWzxwhVLNq0t6brfmsSkdEZXL
         fsXSj6r5+OHSVDAHGxM3QaUdtTK+1XOvYeoIp1b3ucvU3U8BTWVVWzN9JCZlvdIOZ9g+
         tD3rkB1bi5fLv5poPQS2175B9IaPKxKblR5SD4zeiOSF2PfnxcQgRS2LmncKQt3tmrQn
         A+eRdy+vVFx84HtGz64oge5QEjLQdxv8Q3yn+ReC+oK5EJs7dd8zskjEV75/YqNM/S6o
         +WDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862329; x=1797467129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J4Vee5HQgiADTW1c3AeiJMW7L6K06gIy+OD1BfMQ4dk=;
        b=pqQnRaUVRwGyzXRTF0Oszriixry4Ht6oW54wvdeOMLG/CxUDovTgQAGf8ynfozKUtl
         X1kyNmQTIzYiPzekgYSBWn7nCrzyHJUAf4uzSoPz0KvjxVkEIOyaVEnzL43E8os36jUO
         0K8jQrn3BtDZ80/+mgQLnpNPzWrpuXpoE0DOKjMYYo4mQ4UQ0i90h+sKOs+ImJWhvbRN
         35tEnX5DGstQXTIr33GydzGZ9Ro5AkizUBPuAGSi57iZrsnjPeePT0cL6fhbF59PsotZ
         5d6Ec+9zoOOqccKLh00X2mT0hn5Do1aY5yy5fn+ctjh/OaUmpQB+aGdD25RMYssvB38N
         3TOw==
X-Gm-Message-State: AB4q+uHhiAMRmeiqd5OYHol+h8kyP57b3+nOafA23SYjHzjJWM3VTcQo
	NDFf1ydWCGlIbpKJVgCcB0hsSYm2NK25g2N7cJJMN8/qYsIZhhxM9fNVI1yPWqTDWRM=
X-Gm-Gg: AZFdTZeZ7CicW0Na//bMhKgWTPtHxRA2ys/hBu079yZg//HOqRLhe6DWT5zbfQ6d2WA
	AHORi8S/nbbag4WxPUE/DNlxZDdBz7kf7ecdSYnC6c7qpkh3hQOmPMRAovxHXZ0l1gwe19ZqSbR
	7gqI+7OgzCXjcVxQmz6Dvlse5h/nbllNZF3okZsXL6B9/weCH7f6rUhTVIYAh0yJ+YmiX64zByX
	nbPeLNAJsqzR28YJ6gQiaStj9xuaixFLvkp7npvLH98V2Wbt7bpz0l4xLeS/rzIyMvKwayFEYvd
	aSCQt+AQn/7iH7c04cC47KJB/fQ9XrghGOeBA5nWk4H8prGNLjA++IyYaDeVbBQ0eMXQrc26nqw
	XbWDsf8k0bVMFjRcUnsXkE8EXDBqvd9n99bV/s3f1taXIOkLwa8+YgVUPEkv57FVnKr8Gc7lCW8
	ra2vsr4ZNTh9/34fX1Y97mx+4GfSObbqpTfA5fbQ3X0oqhT8mz69nBYnXC+tghbZmTBJ6zyKcHC
	y38mTjI+7Ml1c/L1U72QUHF3+WhbGu2sfwrUrs12Re2O5ZDc+0PT6TL7KNz+5Y70ltnPUJkwxIh
	cErzAgokdVHeSTRzUuLfw14a/ixnHRgCLB96hd4NOGHlheA3FZefcDV5NlDIZcqTuBTl1iNC1Px
	TkwW6DxIOvT3SXCxFY6tojVr/kcyfLTeKbSa2diS9za4jZB9g0lJ5cVmT
X-Received: by 2002:a05:7300:a94e:b0:36d:cd5d:d809 with SMTP id 5a478bee46e88-389c3a8332amr5746152eec.1.1796862329065;
        Wed, 09 Dec 2026 16:25:29 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm26365587eec.3.2026.12.09.16.25.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:25:28 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Guidong Han <2045gemini@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Qi Tang <tpluszz77@gmail.com>,
	Junxi Qian <qjx1298677004@gmail.com>
Subject: [PATCH 6.18.y] eventpoll: pin files while checking reverse paths
Date: Thu, 10 Dec 2026 09:25:15 +0900
Message-ID: <20261210002515.2159-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <2026072902-unwitting-likewise-676b@gregkh>
References: <2026072902-unwitting-likewise-676b@gregkh>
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

From: Guidong Han <2045gemini@gmail.com>

commit 8b7e8245e2293078f657521236ac92c045552e5a upstream.

Commit 319c15174757 ("epoll: take epitem list out of struct file")
intentionally removed temporary file references from the reverse path
check list. At the time, both epitems and their files were freed after
an RCU grace period, so unlist_file() could obtain file->f_lock through
an epitem while clear_tfile_check_list() held rcu_read_lock().

Commit 0ede61d8589c ("file: convert to SLAB_TYPESAFE_BY_RCU") made
struct file SLAB_TYPESAFE_BY_RCU and removed its RCU-delayed freeing.
RCU still protects the epitem, but no longer keeps the referenced file
from being freed and reused. A concurrent close can therefore make
unlist_file() lock or unlock f_lock in a recycled file object.

This violates the documented SLAB_TYPESAFE_BY_RCU rule requiring a
reference before acquiring an object's lock. The race was reproduced,
causing a wild unlock of f_lock in a recycled file and breaking its
mutual exclusion.

Add ->file to epitems_head to remember the pinned file independently of
->epitems. A concurrent EPOLL_CTL_DEL can empty ->epitems before the head
is unlisted, leaving no epi->ffd.file from which to drop the reference.

In list_file(), acquire the reference before adding the head to the
check list. The caller either owns a reference or holds the ep->mtx for
the epitem leading to the file. In the latter case, file_ref_get() can
fail after the last reference is dropped, but eventpoll_release_file()
must acquire the same mutex before the file can be freed. The dying leaf
can be skipped because removing links cannot increase the reverse path
count.

In unlist_file(), epnested_mutex excludes another list_file() or
unlist_file(), while head->next prevents a concurrent EPOLL_CTL_DEL from
freeing the head. Save head->file locally, clear it with head->next
under f_lock, and drop the reference after the RCU-protected operation.

Christian Brauner <brauner@kernel.org> quotes:

> SLAB_TYPESAFE_BY_RCU allows a slab slot to be reused while an RCU reader
> still holds its old address. Once that address contains a new live
> struct file, KASAN sees valid, unpoisoned memory and cannot distinguish
> the stale object identity. CONFIG_DEBUG_SPINLOCK exposes the failure
> instead.
>
> The failing interleaving is:
>
> CPU0: nested EPOLL_CTL_ADD             CPU1: close/open churn
> ------------------------------------   ---------------------------------
> p = hlist_first_rcu(&head->epitems)
> epi = container_of(p, ...)
>                                        close(victim)
>                                          __fput()
>                                            eventpoll_release_file()
>                                            file_free(victim)
>                                        // the slot is free; f_lock remains
> spin_lock(&epi->ffd.file->f_lock)
>                                        open() reuses the slot as new_file
>                                          spin_lock_init(&new_file->f_lock)
> spin_unlock(&epi->ffd.file->f_lock)     // wild unlock of new_file's lock
>
> CONFIG_DEBUG_SPINLOCK reports:
>
> BUG: spinlock already unlocked on CPU#0, poc_unlist/150
>  lock: 0xffff8880067fb200, .magic: dead4ead, .owner: <none>/-1, .owner_cpu: -1
> CPU: 0 UID: 1000 PID: 150 Comm: poc_unlist Not tainted 7.2.0-rc3-dirty #22 PREEMPTLAZY
> Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0x64/0x80
>  do_raw_spin_unlock+0x75/0xb0
>  _raw_spin_unlock+0xe/0x30
>  clear_tfile_check_list+0x88/0xe0
>  do_epoll_ctl_file+0x519/0xcf0
>  ? __pfx_ep_ptable_queue_proc+0x10/0x10
>  do_epoll_ctl+0x8f/0x100
>  __x64_sys_epoll_ctl+0x6f/0xa0
>  do_syscall_64+0xdc/0x520
>  ? srso_alias_return_thunk+0x5/0xfbef5
>  entry_SYSCALL_64_after_hwframe+0x76/0x7e
> RIP: 0033:0x42034e
> Code: 48 c7 c1 b8 ff ff ff f7 d8 64 89 01 48 83 c8 ff c3 66 2e 0f 1f 84 00 00 00 00 00 90 f3 0f 1e fa 49 89 ca b8 e9 00 00 00 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 b8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007a657ff3c198 EFLAGS: 00000202 ORIG_RAX: 00000000000000e9
> RAX: ffffffffffffffda RBX: 00007a657ff3ccdc RCX: 000000000042034e
> RDX: 0000000000000003 RSI: 0000000000000001 RDI: 0000000000000004
> RBP: 00007a657ff3c2f0 R08: 0000000000000000 R09: 00007a657ff3c6c0
> R10: 00007a657ff3c1a4 R11: 0000000000000202 R12: 00007a657ff3c6c0
> R13: ffffffffffffffb8 R14: 000000000000000d R15: 00007fffb7de0210
>  </TASK>
> ------------[ cut here ]------------
>
> unlist_file() does not appear as a separate frame because it was inlined
> into clear_tfile_check_list(). This report was obtained with mdelay()
> instrumentation immediately before spin_lock() and spin_unlock() in
> unlist_file() to widen the two race windows.
>
> More importantly, this is a wild unlock. The stale unlock can target
> f_lock of a different live file and invalidate mutual exclusion for
> state protected by that lock. Turning this into a reliable exploit
> would require precise scheduling and same-slot reuse and is likely
> difficult, but the primitive is potentially exploitable.

Reported-by: Qi Tang <tpluszz77@gmail.com>
Reported-by: Junxi Qian <qjx1298677004@gmail.com>
Fixes: 0ede61d8589c ("file: convert to SLAB_TYPESAFE_BY_RCU")
Cc: stable@vger.kernel.org
Signed-off-by: Guidong Han <2045gemini@gmail.com>
Link: https://patch.msgid.link/20260718104406.27897-1-2045gemini@gmail.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
[ 6.18.y: the upstream patch does not apply because 6.18.y still has the
  file-scope tfile_check_list instead of struct ep_ctl_ctx, so list_file()
  keeps its one-argument form and the comment above struct epitems_head
  is the older one. The change itself is the same: pin the file with
  file_ref_get() in list_file(), drop it with fput() in unlist_file().
  This backport was prepared with the help of Claude, an AI coding
  assistant, which resolved the conflict and tested the result. ]
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
Hi,

Commit 8b7e8245e229 ("eventpoll: pin files while checking reverse
paths") failed to apply to 6.18-stable in July [1], and I could not
find a 6.18.y backport on the list or in queue-6.18. 6.18.67 still
has the old list_file()/unlist_file().

This is a backport for 6.18.y. It is the same change as
the 6.12.y backport [2]; the conflict is only the struct ep_ctl_ctx
context, which 6.18.y does not have.

It applies with git am on top of 6.18.67 and builds with W=1 without
new warnings. I also ran the patched kernel in a QEMU guest with
lockdep/DEBUG_SPINLOCK and, separately, with KASAN under an epoll
stress test, with no reports.

[1] https://lore.kernel.org/all/2026072902-unwitting-likewise-676b@gregkh/
[2] https://lore.kernel.org/all/20260809004813.874894-1-sashal@kernel.org/

Thanks,
Sanghyun

 fs/eventpoll.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/fs/eventpoll.c b/fs/eventpoll.c
index 25eaddf..d301feb 100644
--- a/fs/eventpoll.c
+++ b/fs/eventpoll.c
@@ -404,11 +404,13 @@ static struct kmem_cache *pwq_cache __ro_after_init;
 
 /*
  * List of files with newly added links, where we may need to limit the number
- * of emanating paths. Protected by the epnested_mutex.
+ * of emanating paths. Protected by the epnested_mutex. The ->file field holds
+ * a reference to the associated file while the head is on the list.
  */
 struct epitems_head {
 	struct hlist_head epitems;
 	struct epitems_head *next;
+	struct file *file;
 };
 static struct epitems_head *tfile_check_list = EP_UNACTIVE_PTR;
 
@@ -426,6 +428,16 @@ static void list_file(struct file *file)
 
 	head = container_of(file->f_ep, struct epitems_head, epitems);
 	if (!head->next) {
+		/*
+		 * The caller owns a reference to @file or holds the ep->mtx for the
+		 * epitem that led here. The latter blocks eventpoll_release_file()
+		 * before the file allocation can be freed and reused. A dying leaf
+		 * can be skipped since removing links cannot increase the reverse
+		 * path count.
+		 */
+		if (!file_ref_get(&file->f_ref))
+			return;
+		head->file = file;
 		head->next = tfile_check_list;
 		tfile_check_list = head;
 	}
@@ -435,15 +447,18 @@ static void unlist_file(struct epitems_head *head)
 {
 	struct epitems_head *to_free = head;
 	struct hlist_node *p = rcu_dereference(hlist_first_rcu(&head->epitems));
+	struct file *file = head->file;
 	if (p) {
 		struct epitem *epi= container_of(p, struct epitem, fllink);
 		spin_lock(&epi->ffd.file->f_lock);
 		if (!hlist_empty(&head->epitems))
 			to_free = NULL;
 		head->next = NULL;
+		head->file = NULL;
 		spin_unlock(&epi->ffd.file->f_lock);
 	}
 	free_ephead(to_free);
+	fput(file);
 }
 
 #ifdef CONFIG_SYSCTL

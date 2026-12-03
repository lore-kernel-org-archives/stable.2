Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.124.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295314;
	b=uBB2R773uqbSK55kZKW+k0CRbiBA3SlvmBnVyfNdOt6IGRIfBXZEB2CSHgGJ+xXZ70YN
	 FEKHaCZs/lArlcskw7Q7WeXvuYTr82rWwoGUkUqnHUhHqATLYReT9DBCxJVukOfFCb5mS
	 W8zhUf+qoXLPjPo7eW9UJ3qGuBbRT/XwEbUfb+fmK2I82TuGtajQ2h9M0hcIsLqzy1bBJ
	 QZsw34p1AqsR35Skmn1gm6Mz8tjpcEpeoEo4SlqLbF6uA49FN1+i8kj+BLDeoT/2BfcfI
	 5FqEeRaipdzge9AMMZwhm1Kc6rkQXXNkBZoT309hcqQQpUZkYsySiNpnnA1+UzQOAYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295314;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k2vofVI08nYuxo+x2JOoVA2efw+uSSZ7fbRnmPhAmbI=;
	b=XSZRndIGLh+lMGXl4KwMCMU3mF0713T0+CO61+OsWNtQIARzqoco5NulNuUlEif1QZGu
	 QAJuVVxvC7DmZq6ajpRTM9+dnrrLJSJL7KKpJeBHCg3FUW48TLp/YdhiNizUiS4cCK2ZJ
	 0XfNGM+SjLFYbVg7cj+X6KuKPWGClkX9L0fmBLZwlrS+3qNpCuF56FzEPHDwKiAQv+/Q6
	 y/SQit4DW3glcuUayD+kLJGojljDTCqredRL6uRhURfs/xaxvYfkuHKM66UOh+QMdDqut
	 Kx7lrU5hflF7y2cExKH1mn8LaimHfU/kGD3OBzH/B54LvNXKICUvxTk2xoRBDZoIpdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=v3eUxDu7;
	arc=none smtp.remote-ip=51.250.124.96
Received: from forward100a.mail.yandex.net (forward100a.mail.yandex.net [51.250.124.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B517606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 10:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B517606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=v3eUxDu7
Received: from mail-nwsmtp-smtp-production-main-67 (mail-nwsmtp-smtp-production-main-67.yp-c.yandex.net)
	by forward100a.mail.yandex.net (postfix) with ESMTPS id 81A7DC042F;
	Thu, 03 Dec 2026 13:55:03 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-67 with ESMTPSA id 0tJZUJ8W6Ko0-FQQZ3Ex9;
	Thu, 03 Dec 2026 13:55:03 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1796295303; bh=k2vofVI08nYuxo+x2JOoVA2efw+uSSZ7fbRnmPhAmbI=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=v3eUxDu74iUp4lB3LeK6k4jUhAMtT1YdE7bUaNWNb6XtfgZmZ2zlkZJ/clMdcANkU
	 es1l5dX/u1gOQm+W4gh2N9/t/E0CdbaCekSmV0wBtiyhmhcjHdlZOjXLQ2+xJOEcFP
	 HA2UJFKFnuP06L+yjRFbG2VQMR2RgxNXYAHlKqmU=
Authentication-Results: mail-nwsmtp-smtp-production-main-67; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: lvc-project@linuxtesting.org
Subject: [PATCH 6.12] mm/slab: Allow cache creation to proceed even if sysfs registration fails
Date: Thu,  3 Dec 2026 13:55:00 +0300
Message-ID: <20261203105500.1097034-1-dmantipov@yandex.ru>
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

commit 2420baa8e0460b1c35008d6bf21b4e6bff023867 upstream.

When kobject_init_and_add() fails during cache creation,
kobj->name can be leaked because SLUB does not call kobject_put(),
which should be invoked per the kobject API documentation.
This has a bit of historical context, though; SLUB does not call
kobject_put() to avoid double-free for struct kmem_cache because
1) simply calling it would free all resources related to the cache, and
2) struct kmem_cache descriptor is always freed by cache_cache()'s
error handling path, causing struct kmem_cache to be freed twice.

This issue can be reproduced by creating new slab caches while applying
failslab for kernfs_node_cache. This makes kobject_add_varg() succeed,
but causes kobject_add_internal() to fail in kobject_init_and_add()
during cache creation.

Historically, this issue has attracted developers' attention several times.
Each time a fix addressed either the leak or the double-free,
it caused the other issue. Let's summarize a bit of history here:

  The leak has existed since the early days of SLUB.

  Commit 54b6a731025f ("slub: fix leak of 'name' in sysfs_slab_add")
  introduced a double-free bug while fixing the leak.

  Commit 80da026a8e5d ("mm/slub: fix slab double-free in case of duplicate
  sysfs filename") re-introduced the leak while fixing the double-free
  error.

  Commit dde3c6b72a16 ("mm/slub: fix a memory leak in sysfs_slab_add()")
  fixed the memory leak, but it was later reverted by commit 757fed1d0898
  ("Revert "mm/slub: fix a memory leak in sysfs_slab_add()"") to avoid
  the double-free error.

  This is where we are now: we've chosen a memory leak over a double-free.

To resolve this memory leak, skip creating sysfs files if it fails
and continue with cache creation regardless (as suggested by Christoph).
This resolves the memory leak because both the cache and the kobject
remain alive on kobject_init_and_add() failure.

If SLUB tries to create an alias for a cache without sysfs files,
its symbolic link will not be generated.

Since a slab cache might not have associated sysfs files, call kobject_del()
only if such files exist.

Signed-off-by: Hyeonggon Yoo <42.hyeyoo@gmail.com>
Signed-off-by: Vlastimil Babka <vbabka@suse.cz>
Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
 mm/slab_common.c |  3 ++-
 mm/slub.c        | 23 ++++++++++++++++-------
 2 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/mm/slab_common.c b/mm/slab_common.c
index 12d0f5a2b9ff..a0e1634777fa 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -264,7 +264,8 @@ __kmem_cache_alias(const char *name, unsigned int size, slab_flags_t flags,
 	s = find_mergeable(size, flags, name, args);
 	if (s) {
 		if (sysfs_slab_alias(s, name))
-			return NULL;
+			pr_err("SLUB: Unable to add cache alias %s to sysfs\n",
+			       name);
 
 		s->refcount++;
 
diff --git a/mm/slub.c b/mm/slub.c
index aeb9fdd76ef9..d0112638df7c 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -6131,15 +6131,18 @@ int do_kmem_cache_create(struct kmem_cache *s, const char *name,
 	if (!alloc_kmem_cache_cpus(s))
 		goto out;
 
+	err = 0;
+
 	/* Mutex is not taken during early boot */
-	if (slab_state <= UP) {
-		err = 0;
+	if (slab_state <= UP)
 		goto out;
-	}
 
-	err = sysfs_slab_add(s);
-	if (err)
-		goto out;
+	/*
+	 * Failing to create sysfs files is not critical to SLUB functionality.
+	 * If it fails, proceed with cache creation without these files.
+	 */
+	if (sysfs_slab_add(s))
+		pr_err("SLUB: Unable to add cache %s to sysfs\n", s->name);
 
 	if (s->flags & SLAB_STORE_USER)
 		debugfs_slab_add(s);
@@ -7209,7 +7212,8 @@ static int sysfs_slab_add(struct kmem_cache *s)
 
 void sysfs_slab_unlink(struct kmem_cache *s)
 {
-	kobject_del(&s->kobj);
+	if (s->kobj.state_in_sysfs)
+		kobject_del(&s->kobj);
 }
 
 void sysfs_slab_release(struct kmem_cache *s)
@@ -7238,6 +7242,11 @@ int sysfs_slab_alias(struct kmem_cache *s, const char *name)
 		 * If we have a leftover link then remove it.
 		 */
 		sysfs_remove_link(&slab_kset->kobj, name);
+		/*
+		 * The original cache may have failed to generate sysfs file.
+		 * In that case, sysfs_create_link() returns -ENOENT and
+		 * symbolic link creation is skipped.
+		 */
 		return sysfs_create_link(&slab_kset->kobj, &s->kobj, name);
 	}
 
-- 
2.56.1


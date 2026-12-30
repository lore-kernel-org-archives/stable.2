Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636763;
	b=1X6mBjsBKPt6I6Wab5YrKHUMKgfkfYHjdaIMX1o3eCjFlNo9En6BQCjpeX0NX1SSS4QI
	 HrNP33+Kx1+1SIiinbemQb+v+UcrptTTKexbLJ5iKtQeEWxfoeebEA1Wt4T+1scnymAdh
	 Jc06uzwBiEnQO2bl+LK6U9SCf8XdxYTbz9ehjdsyZh+DLYJxdLWG7Qx64vLivHke6hv1u
	 v8crQ0X8jWAWA614YK4GAW2409xp0pnxtQmGX4pPyLn22vrtCzbUJeEvd5ZgECBeRfoew
	 PAxQVbbaA465WKXQ9D02RPIn79yEWiIwmhzomc+I+EXOYBysDFa+mo9AJQAlPRYOI5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gVmokEY5b2gVM+EOifDajE+Kp9Rc8Vv8LHzAzPPXUdc=;
	b=iipzix542JzRMXvX6vLers6V0GHoDkLQM6HoQA1iM+AtKVOaVVD0zb8XmjCKfk3HpVIf
	 DM8+2GEIlffXX2/U/GAXYbglRLzQupAbqGKY1hiQZbIeA71vVET8xF1SgT7QzQcIM3egl
	 xdx9qqYlQfTcsf/nYfbXm0kq7scpXphVXZS6qTgqXnU8EzcRF4+2YyMyeviJ/YykrYXlO
	 /cxd9Tv9/YIGr/XNKC5JamN9zfdFH6uDH04NTpF+b3cwWLzWYI2j70J8m4/y2Yz2kfI1K
	 f/4F2LEsm/BvnwYNz+iXYOGrCDn4t5gr0cDVBElyXq/Ajjy+HUPFsD9frykPp9pxpoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hyd6i+9W;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF088606A68B
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 13:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF088606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hyd6i+9W
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f7656669f6so41959575ad.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 05:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636762; x=1799241562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gVmokEY5b2gVM+EOifDajE+Kp9Rc8Vv8LHzAzPPXUdc=;
        b=Hyd6i+9WP3eE2aLnvproP/NHR1S3cV2YAGAE2veNckfChnjoc+cEnyh5c5naA34Gtp
         jSuKh821F/pu+BdCvC3Bb0htiTJEBwFasJki/DfDNvQz+8j1GAcO9jtvhwZFhDTxQfjT
         VNSdSUlVnVcj0Xd89l2b4DpO6VmGBq49egeDInKq6n909SR34r3Y6pe7wYC821nIHrdK
         MEATS9Ihs8sjtx0/ogHNVXpQZRcwgs7bpd64724EhV5XKJYURk+81J1g18NwGgpL0HkD
         CokYcZgQ1HVqkZjAhoFfoo6r76VP9tkc0tkNNYCD0b5HXKoIAoqGU3X1aP9FslT7Pt5Q
         C5Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636762; x=1799241562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gVmokEY5b2gVM+EOifDajE+Kp9Rc8Vv8LHzAzPPXUdc=;
        b=oxCw8JEVJE3PN7OnPKIVRKdZpaoXcWRWQ1bntCe40gHsc8NwNI291Lbh5eW8xzZR1R
         oQKOUWuy0JfzjTh4vhCcThTqLZ0uQ27bIEvLrXj9YTgGVMcc5nFZg5WCcM5+KIG1yaOz
         e5HDKxDJxAdngGOp77HI/l33EIoldwmRoq/rQp5OekVuwxEeHB5+Qsn6AXbnXBmdQLvw
         CPXjgvpgWeYY/xpbNhY6cvDAZjOK1mKGYMOziAC1Iyp3E67qoNe73d5xQR/Yw3UyMjF5
         ETapvVwinmn0UkjpJjp1gyEvPMVg2If81zQnlmScr/rW3C7jS0CeoWqCfhLLowUs5iLu
         ki2w==
X-Forwarded-Encrypted: i=1; AL+hErF9/r7z4RtgfJnnOWKoI74JxVkbJaTtlbumVtJKu0V+FOAe04NT7i53nmZ8b2WGh/BS+uAFInc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ3sYiqe0gkI1TiAj7ZO8Mo5i4JTZaTXeHMppBY/5UY9c2pUd/
	qKXYA+Za0IFNoY+q12fK1+BSek5NwJEWFQhaOjh8dytdTPR+XQgH+9qb
X-Gm-Gg: AZFdTZeVGQI7G9OKQn8wxPlEEz+COJUrSO7z+OqUv1gbRdGoQjngWz6VDPq5K2JvzRL
	PVmn9SZ8OTNuljBfpIJzAbeCbRgbQ1mQWG1APRhNLo8HAENDcgTf4akskbdcGfri2Q+69NRSheE
	weWFSBHszDmtGwEsTOftxkWrCcWwxjV9SVKi0Ea8l/zuJ1z64YhyS0rqLkSGz5QIrJrRfMojrll
	v7MX2m5tI+FpgEK8IY5iKYnEO2dsNU0eXfgUUImmnNeNSrqrQ2zjm8FGTvrfUThsSSCYivnRTEp
	s3duv1/jjQ7dX/yy+KW1iDS0I3UajiSQmHRm0v90yAvb7EsUsNxVSx4ZFlKQkhRGd1Vnv++P8hi
	nSVj6NuKZU+aMZbSXqO3MVZGlAZGVgpJaEE+BUo+iUh8vxlxZrUeMStorF0Qo4Ho7xspZDZN/aI
	rxUMDkS4qdzkfF+JTxsjm5iGL2D7V3sEJOGyH0bzwVoNtktgcOVfW41Wa5XTFn5COvOqIQXDIO7
	IOrXuC5NJcYfZrvP4ja/VDOT9/pmd7Dk3tWCFN73wqA/hQYa/01PgdVCwRSezm/sUnwdFn4vEio
	9pW5dVjQXS+Qe+5ZIuAENZP1sMyHkRJOE/uZWAzeyE0uUmeAxZa4758mnU0pkXns+cwcJU1KFub
	9MbI2DlyGjZIlA1G5EBqtuvTQQ0zWjN2NMgFqa6Ejngm4vZuDYNAmDAL326ND/QBDvkYPmmBd0m
	AOoHQ=
X-Received: by 2002:a17:902:f651:b0:2f7:1d68:7995 with SMTP id d9443c01a7336-2f772110aa4mr206317255ad.10.1798636762257;
        Wed, 30 Dec 2026 05:19:22 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm221730825ad.72.2026.12.30.05.19.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:19:21 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	jarkko@kernel.org
Cc: paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] KEYS: limit the total search work while listing /proc/keys
Date: Wed, 30 Dec 2026 20:17:43 +0700
Message-ID: <20261230131743.1916-3-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230131743.1916-1-ihopenre@gmail.com>
References: <20261230131743.1916-1-ihopenre@gmail.com>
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

For each key that its possessor may view, proc_keys_show() searches the
keyrings of the reader to find out whether the reader possesses the key.
This happens with key_serial_lock held. Keys that the reader may not view
produce no output, so the lock can be held over any number of them.

The limit on a single search does not help much here, because it applies
to each key separately. With 130 such keys and a large tree of nested
keyrings, reading /proc/keys still took more than a second in a VM with
2 vCPUs, and nobody else can allocate or look up a key during that time.

Share one limit between all searches done under the same key_serial_lock
section. Once it is used up, only keys linked directly to the thread,
process or session keyring are still recognised as possessed. The others
are listed only if the reader may view them without possession.

With this change the same read takes less than 10 ms.

Fixes: 06ec7be557a1 ("[PATCH] keys: restrict contents of /proc/keys to Viewable keys")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 security/keys/proc.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/security/keys/proc.c b/security/keys/proc.c
index aea06a74d..91e793f4c 100644
--- a/security/keys/proc.c
+++ b/security/keys/proc.c
@@ -44,7 +44,8 @@ static int __init key_proc_init(void)
 {
 	struct proc_dir_entry *p;
 
-	p = proc_create_seq("keys", 0, NULL, &proc_keys_ops);
+	p = proc_create_seq_private("keys", 0, NULL, &proc_keys_ops,
+				    sizeof(unsigned int), NULL);
 	if (!p)
 		panic("Cannot create /proc/keys\n");
 
@@ -113,8 +114,10 @@ static void *proc_keys_start(struct seq_file *p, loff_t *_pos)
 	__acquires(key_serial_lock)
 {
 	key_serial_t pos = *_pos;
+	unsigned int *nr_visited = p->private;
 	struct key *key;
 
+	*nr_visited = 0;
 	spin_lock(&key_serial_lock);
 
 	if (*_pos > INT_MAX)
@@ -154,6 +157,7 @@ static int proc_keys_show(struct seq_file *m, void *v)
 {
 	struct rb_node *_p = v;
 	struct key *key = rb_entry(_p, struct key, serial_node);
+	unsigned int *nr_visited = m->private;
 	unsigned long flags;
 	key_ref_t key_ref, skey_ref;
 	time64_t now, expiry;
@@ -176,11 +180,14 @@ static int proc_keys_show(struct seq_file *m, void *v)
 
 	/* determine if the key is possessed by this process (a test we can
 	 * skip if the key does not indicate the possessor can view it
+	 * - key_serial_lock is held over many keys, so they share one limit
 	 */
 	if (key->perm & KEY_POS_VIEW) {
+		ctx.nr_visited = *nr_visited;
 		rcu_read_lock();
 		skey_ref = search_cred_keyrings_rcu(&ctx);
 		rcu_read_unlock();
+		*nr_visited = ctx.nr_visited;
 		if (!IS_ERR(skey_ref)) {
 			key_ref_put(skey_ref);
 			key_ref = make_key_ref(key, 1);
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648300;
	b=Fp2yBUDLrQhLagRKKjB6uqNo1u4IMOfel4Vg3jSqa9zFqH1/fUzCHBaMm9HviiEWXbSq
	 tfdImfWX73obQxAt8w/Q064zKpbiOllgczvIwecm9R9ZQspBAqTm3D4/wW51UvPtw/zZZ
	 96cTr9ZyCJ38qi5G5VcY4ykKZNsn1bRyHfXtbO8d/bnT3M3yeRq2c9CT7/mItFcL9+7LY
	 QwU1HTH823RvceSRKCHjJu+4kDNtvV60wJYon8se1yP3pDZDacVb49jgT89viB5mYA9bs
	 qgxqFYvxsN8oXsDiQ1H0aXIxCrgZZQalMiUNDwwfHUdKP1hezLbDazylSMmINjygUxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cRuCxoDeeCNIKuNhzUXrqWSAoLHqGnNw3T/YZi4V1YE=;
	b=iXSowUGG2PMRhgo2qTtmBCpAQAQftACNA4qzY+pw1GZGiafh4Bf48GnoHyLPyTdfEduv
	 UHQBL0uSYhDeriljKkOfwbEwmas9+TAf3R0oKrRmlSZoLGw7+RAiJLZIYh/u9EDiWHet7
	 L5KU6U/shNZCNyMMNDg/WkV7oLW6gd0Vl9ACXePP3iGHLw71hIK7hO49ZK8u4HLclHIjb
	 dBPWK6exdVJ9kZ8MS2sKa3qp9FxrlRKKfREoc54RZNV7suCDsTPIhyLIqvBVelngyqYd+
	 pDYrdpHVJZjegUOueWhwpdTFIGh+yENC5MOgNBVpfy3dx3VPD/IqmBwyg0ECzLSuwYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQnZlMFp;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E919D606A685
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 16:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E919D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQnZlMFp
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so3004758a12.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 08:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798648299; x=1799253099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cRuCxoDeeCNIKuNhzUXrqWSAoLHqGnNw3T/YZi4V1YE=;
        b=MQnZlMFpJBbF3IQEj7VksOdcAoOTY2PXeAhJB0eibvCgW1nB7Me5GD9sDqizbpnXPe
         +ozPbyVcrRM7u2vJwgQAmASgcNEuqDQXeh4TPMcRfkD84JZO5lf15qQAcU/02/9sAcP1
         kUqyuaa1IX74CH5yhddlqwnIpWSWnuZbDNtffWL6MWzSeR3V5HodU1tCedqM0kEviWTD
         Ae1ffugl/vWnbIv8b7o+mvXtf+8cKFgGJOfgQKbaydKMAIYhOuZcvMuhkOIDuGQHzGZO
         GxSTPDZcllL7AfDwse3Q3iyiR8w/fUGdHHcKE3R7hB7jBX5NfNTxVxcdjwiUJQhi8l6A
         IUZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648299; x=1799253099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cRuCxoDeeCNIKuNhzUXrqWSAoLHqGnNw3T/YZi4V1YE=;
        b=hnmQSExNTmUV8Nx0VLOaby8QnJkD/7ulh/DduMe1/RoSp2WL3+/47Ea4ENmTV3usvY
         kL6sny4UVYmVMcvptAcAx35lRU4/z50z7NfSz94pC77obCBvl0YveKUxzMHMUdvuvQXH
         Sa+pGSnw/h9PbBGCuZm1jWie/krvA/e+EWms08V4gogtSu9x1pp6nC720QRvc2j7QggC
         y9+9FoAUWcaPs37KVNbWz25qpLARSiWzTNCKhqzSqZtPgYwvnY1m9rUTnBJY/1gKH2bC
         km0EDtZSHSUScAlTE1qMhrUHOyDPzfMczmJHIfw7L0c/LueXYmbL2+2KIKWOhFY3QYyL
         1p3g==
X-Forwarded-Encrypted: i=1; AL+hErGk5++F3nEQwP9vuwlCv3nKgAykbaVFGEqXUN23c16gCNW36VdfWKydRbKao8RqeMqIhRAWBYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgclv4pbQPZL6GptQLSgfce1cox/OqmmqFXnqZwLKpJElRXNgo
	C7LL6XzQNL305CAeZuoDPqWn3+5+kJcjRcn+9O7ABNTeHbzpH1PzsuOe
X-Gm-Gg: AZFdTZceh4uWt/oKp43hToVcXZIUubN55UsWo8jmwjRfwIAsgIj9pIiQAPvop6eUBPc
	oibfNILDSbPvAD+hU/q39STRFX6jzBrvbff2Ondyy6STjirltVhfyhDfoImV+dQ8csE4RhJvMtQ
	DVC0ozwmT8Yd6XMaR20mgyQjNw09HEqX0NjsF7Z3zfYCHbT2uwFRwQ5uoSqdMN3AAPFNh0gZcxP
	3RXQ5L5CvTvSqVpxq7bSy8KFFl0wSm8V9Tc4g77xRiQZwoda28Y/ZFneFUufsCV/L1vEQjImnmA
	K4AtKU7ci1UAEVY/z1G7HP/b06TNnWr72u2TCBYFyMFU5IwhbGqlnvQHigmRPyL1lBsHJkHvB0n
	GokZqBq6Gp8y8ZjqjBVawxTVh/H9vz99h4iKFa2Vy0UQX0RO9hkE9moyeCtNu9YtQIYWG1sPihl
	aBcPTSwlmINulTCXcG3+BzeAVku6McxskIlwF/cTi0qO17Y8ys/zXy3cXc19y2RB56jSFkX0+h9
	/qt/zUfg3N6BQSA3yh29UExJRQKR/xsnh5yu43uV8RQxr+J7ub7FRpravb+5B76Nceimoh95sLN
	2+uczUb22tFl3JWfvQfSO5JnoSPolvAUoFLUfogMYiBf/Sxu9gnJmptyUYnQHWiXK8PobjirBQi
	LD3KSFdjW2FSjQZGh2oS8/Jitrj3wiwQKQE6dMeg+4itohkINTq5qlkHaTiZMP1zR19ik2x+1Hi
	ky+lQ=
X-Received: by 2002:a17:90b:5605:b0:3bc:de5:f92e with SMTP id 98e67ed59e1d1-3bc0de5fa38mr15654566a91.15.1798648299187;
        Wed, 30 Dec 2026 08:31:39 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm7590768a12.28.2026.12.30.08.31.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:31:38 -0800 (PST)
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
Subject: [PATCH v3 2/2] KEYS: do not hold key_serial_lock while listing /proc/keys
Date: Wed, 30 Dec 2026 23:31:02 +0700
Message-ID: <20261230163102.1899-3-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230163102.1899-1-ihopenre@gmail.com>
References: <20261230163102.1899-1-ihopenre@gmail.com>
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

With 130 such keys and a large tree of nested keyrings, one read of
/proc/keys took about 3 s in a VM with 2 vCPUs. An add_key() call by
another user was blocked for all of that time. Limiting the work of each
search is not enough, because the number of keys adds up.

Take a reference to the current key instead, and hold key_serial_lock only
to find the next one. Reschedule between keys and stop if the reader has
been killed. In the same test, the longest add_key() call now takes 21 ms.

Without the lock, the type of a key can be unregistered while the key is
being shown. The garbage collector clears key->perm first and waits for an
RCU grace period before it changes key->type, so do the permission check
and the output in one RCU read-side critical section.

The usage count in the output does not include the new reference. Keys
that have no references left and only wait for the garbage collector are no
longer listed.

Fixes: 927942aabbbe ("KEYS: Make /proc/keys check to see if a key is possessed before security check")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 security/keys/proc.c | 77 +++++++++++++++++---------------------------
 1 file changed, 30 insertions(+), 47 deletions(-)

diff --git a/security/keys/proc.c b/security/keys/proc.c
index aea06a74d..376a3230d 100644
--- a/security/keys/proc.c
+++ b/security/keys/proc.c
@@ -61,26 +61,20 @@ __initcall(key_proc_init);
  * Implement "/proc/keys" to provide a list of the keys on the system that
  * grant View permission to the caller.
  */
-static struct rb_node *key_serial_next(struct seq_file *p, struct rb_node *n)
-{
-	struct user_namespace *user_ns = seq_user_ns(p);
-
-	n = rb_next(n);
-	while (n) {
-		struct key *key = rb_entry(n, struct key, serial_node);
-		if (kuid_has_mapping(user_ns, key->uid))
-			break;
-		n = rb_next(n);
-	}
-	return n;
-}
 
+/*
+ * Find the first key at or after @id that the reader's user namespace can see
+ * and take a reference to it, so that key_serial_lock can be dropped.
+ */
 static struct key *find_ge_key(struct seq_file *p, key_serial_t id)
 {
 	struct user_namespace *user_ns = seq_user_ns(p);
-	struct rb_node *n = key_serial_tree.rb_node;
 	struct key *minkey = NULL;
+	struct rb_node *n;
 
+	guard(spinlock)(&key_serial_lock);
+
+	n = key_serial_tree.rb_node;
 	while (n) {
 		struct key *key = rb_entry(n, struct key, serial_node);
 		if (id < key->serial) {
@@ -100,7 +94,9 @@ static struct key *find_ge_key(struct seq_file *p, key_serial_t id)
 		return NULL;
 
 	for (;;) {
-		if (kuid_has_mapping(user_ns, minkey->uid))
+		/* Skip keys that are awaiting the gc. */
+		if (kuid_has_mapping(user_ns, minkey->uid) &&
+		    refcount_inc_not_zero(&minkey->usage))
 			return minkey;
 		n = rb_next(&minkey->serial_node);
 		if (!n)
@@ -110,50 +106,37 @@ static struct key *find_ge_key(struct seq_file *p, key_serial_t id)
 }
 
 static void *proc_keys_start(struct seq_file *p, loff_t *_pos)
-	__acquires(key_serial_lock)
 {
-	key_serial_t pos = *_pos;
 	struct key *key;
 
-	spin_lock(&key_serial_lock);
-
 	if (*_pos > INT_MAX)
 		return NULL;
-	key = find_ge_key(p, pos);
-	if (!key)
-		return NULL;
-	*_pos = key->serial;
-	return &key->serial_node;
-}
-
-static inline key_serial_t key_node_serial(struct rb_node *n)
-{
-	struct key *key = rb_entry(n, struct key, serial_node);
-	return key->serial;
+	key = find_ge_key(p, *_pos);
+	if (key)
+		*_pos = key->serial;
+	return key;
 }
 
 static void *proc_keys_next(struct seq_file *p, void *v, loff_t *_pos)
 {
-	struct rb_node *n;
+	struct key *key = v;
 
-	n = key_serial_next(p, v);
-	if (n)
-		*_pos = key_node_serial(n);
-	else
-		(*_pos)++;
-	return n;
+	*_pos = (loff_t)key->serial + 1;
+	key_put(key);
+	cond_resched();
+	if (fatal_signal_pending(current))
+		return NULL;
+	return proc_keys_start(p, _pos);
 }
 
 static void proc_keys_stop(struct seq_file *p, void *v)
-	__releases(key_serial_lock)
 {
-	spin_unlock(&key_serial_lock);
+	key_put(v);
 }
 
 static int proc_keys_show(struct seq_file *m, void *v)
 {
-	struct rb_node *_p = v;
-	struct key *key = rb_entry(_p, struct key, serial_node);
+	struct key *key = v;
 	unsigned long flags;
 	key_ref_t key_ref, skey_ref;
 	time64_t now, expiry;
@@ -172,15 +155,18 @@ static int proc_keys_show(struct seq_file *m, void *v)
 					   KEYRING_SEARCH_RECURSE),
 	};
 
+	/* If the key type is being unregistered, the gc clears key->perm and
+	 * then waits for RCU readers before it changes key->type.
+	 */
+	guard(rcu)();
+
 	key_ref = make_key_ref(key, 0);
 
 	/* determine if the key is possessed by this process (a test we can
 	 * skip if the key does not indicate the possessor can view it
 	 */
 	if (key->perm & KEY_POS_VIEW) {
-		rcu_read_lock();
 		skey_ref = search_cred_keyrings_rcu(&ctx);
-		rcu_read_unlock();
 		if (!IS_ERR(skey_ref)) {
 			key_ref_put(skey_ref);
 			key_ref = make_key_ref(key, 1);
@@ -194,8 +180,6 @@ static int proc_keys_show(struct seq_file *m, void *v)
 
 	now = ktime_get_real_seconds();
 
-	rcu_read_lock();
-
 	/* come up with a suitable timeout value */
 	expiry = READ_ONCE(key->expiry);
 	if (expiry == TIME64_MAX) {
@@ -232,7 +216,7 @@ static int proc_keys_show(struct seq_file *m, void *v)
 		   showflag(flags, 'U', KEY_FLAG_USER_CONSTRUCT),
 		   state < 0 ? 'N' : '-',
 		   showflag(flags, 'i', KEY_FLAG_INVALIDATED),
-		   refcount_read(&key->usage),
+		   refcount_read(&key->usage) - 1, /* not counting ours */
 		   xbuf,
 		   key->perm,
 		   from_kuid_munged(seq_user_ns(m), key->uid),
@@ -245,7 +229,6 @@ static int proc_keys_show(struct seq_file *m, void *v)
 		key->type->describe(key, m);
 	seq_putc(m, '\n');
 
-	rcu_read_unlock();
 	return 0;
 }
 
-- 
2.53.0


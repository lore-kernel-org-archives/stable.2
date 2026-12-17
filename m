Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526824;
	b=jnRVYXZh/eT7FnosFtFTnsSUB2yvXHDWsn+cy7xlB95TlHTay5vNqsQeVheh5FMlZmfq
	 kg4NNx7LuOafyLPXInu+k3z8UNOhoY5AkDeH44fZIarOtrbZbTJQZL8g9f5sviKMA0nvq
	 yOw+SBeH0eF4uCXmTPheCl4/5aAem854R2oolbr6W8IMwNlp6FE2JsDHWC5WvDY/oLOHk
	 sN1NlomY5hAsB1/PaxmITXi75Hzs6nOqqmKJnICj/3qtpmY77t5DBb0rkun4vLg8Wgohn
	 1QRpStxT1PlcqXYFTSbqxNnMVQBCuxLwwOrdLkqYGDgpumfVO8//O78uEegIdqf2mvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C416vEcLrmZNrdbL0c1Em0rUX4nve3XdEISwLC0T5ds=;
	b=QgUdxtRBEI737AfAiByDCh0sZlnx0N4g2d9bo/cb5NHLoZG085gVsdd0XXBwCgGuZDze
	 PBoRUGnwYk732F/0TVuB7jLvX7FEnvdHzXP3kiFTc5RZ/7elPWDGnIVy/wf1toKJERHmQ
	 x/4amO+GzIx9CFDLFpWl6CmiTRcax3u8tpyIu2tcig5RKfF1a6evidMqtJ64VPoEyxDED
	 cJnKcWr9uTNBi40QOnwBbqwCE0pKcMvytQD1zCyUWUcZh3NOdkr92EjcoZ5mvE7jHhmje
	 ubF23iIV4I69VDCqhho63ceZNqtZoyyxtJthQdzPf68FJCOf4gS8xEs3hlK+iGXoKzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="Ze/282dR";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3771C606BDD3
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3771C606BDD3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Ze/282dR
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so554929f8f.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526822; x=1798131622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C416vEcLrmZNrdbL0c1Em0rUX4nve3XdEISwLC0T5ds=;
        b=Ze/282dRe2hZQQV3HDotNkKxWSx0ztSy4gN42m0HMaZB01oFQOc98G+YExZuoYH4Hp
         45dPufgkZ+MhYvpXqUjU01SdgYFE1W0vsLwcT3hvtZ3UwDkbI8w08V1VSb+1X4M+4Dmv
         wai4wLY2K+Xcv2/C+9lvPj1TbAJlWOfq8woHTj0lvrC5KSL5cbg7V4ZuLBNiYciwQ6ao
         exOYA9W8Li6nAY07U/RWY7CcbgdWL13V2CJrYR89z7GRPAHguFhaBlYSjicoEJNG3EPd
         gyzYtmoXUq2D6BpHIVH4rhW7tawJFBQosqIUk0gW+oQm6r0tU2Az12enshaioCZB0+S4
         Azwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526822; x=1798131622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C416vEcLrmZNrdbL0c1Em0rUX4nve3XdEISwLC0T5ds=;
        b=gK/BKOMPjFiFbY9uABc1ugX5GRjti0aMI91rLFW4r9tYeZ+IaI8JgyD9giAo0o+cC8
         m4rcJ8Agr60mrL2X809NkODddMKAjW7V3ZH+N3cWdmeBgN12eE/RaAIW6j5L/gWKvc5V
         iT1bgbFFJfJuFRBqgZwxBajuPByfW2RCCoOH9yz7B5AZc2I2HbtsKUHNxIeQ+smWhKj+
         Hi/0srpaFRekw0dfmc18iJjjrJ/t+1elp0BWiYGP8OR8xj7JE4BBeXoG3+RoIaGgM4n6
         Tz1Z56EOTUiDHkSaL69ycpCa0XAcwe7eruxTJYESKvSnOREc2cCWYLSZfUzh0RQZoxmt
         dnKw==
X-Forwarded-Encrypted: i=1; AL+hErEnTf2x2jjSmIkob0fizJdQtuWAhRI/3B25s4V8NVuqEa8Y0ECJ+ZGFBHCfwzqz+mq5WKqSj/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWxfuudC+96Oeq9+gkr76wtg7fRMr0k+Hbum6oRt8oTKlDkU1G
	H3B5yHC9DM3C53VzpSc9/M1CpXCj/8xaKms2ehm1uXBzOrFoqPezo0PTfa++fw+feCA=
X-Gm-Gg: AZFdTZe60p0QvZ8Qs2sQxFDlML2xQjCKVaN0kpDovCPXbXBTIlc2esBHmjYL/qIj3yE
	t4P1uGL9pM5iNPFde+Fq9h78Ng0niYIJgb/nskB2FLvSzRdtOgCtHjkQRO3+vO446LEIOFi+jzR
	2RmMZp62mEpAv6zEnvbGB7K66HxbfI2jAhZ33SS8pVJcpsd+fR7nde3ffULA43wv/Y/gSZqvNlf
	PZCGVxidvIyfJ8ZUab33VIWborQg77dCr1Zv/INnbM0yeXvgMFXGIjyJcQmf/KcGZCVIdKO7RkW
	gHLqsjwOdBR7VVzLh1c3S8ADrHOwXADK38LbEKspyAFz59zbyZFxXRh65MFSVnX/gU0+Gvv6v6+
	qE8V8hxWfQc+3h8zP5hqIajeStDFRq1QDH+cgw5A2n0ypbikkkKJdK9DgWT0QgivurCz56T2+N3
	2zE41qZsR14uVLHVfKgG1B55vqRKmpvnZBnAk7Ugq2STW2bqedGz/UZ7givT/3euzcCEwGv17OD
	PwuGmYlh0GePkN8wuRzqTSxoyeWX97JmMALQFOj9wqKEX8/10kyqd6aB1wqQ4in6qngjYRNGp9p
	v40feMEW3yeT/rtSSe7vzrF4b7q5KjvThCoaOrj6s6lfke1nUfxMpKdNwxgmMxOVBYGvJQP4b7K
	cyGF5cb8qns8ZHZGiblva/7TDP20YISQDSmTsCatVyyGZzghbSYI2
X-Received: by 2002:a5d:5958:0:b0:4ce:4963:cbe3 with SMTP id ffacd0b85a97d-4ec1e70a041mr3511710f8f.17.1797526821629;
        Thu, 17 Dec 2026 09:00:21 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:21 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 21/43] ceph: don't wait for an async create under mdsc->mutex
Date: Thu, 17 Dec 2026 17:59:33 +0100
Message-ID: <20261217165956.2732454-22-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

When an async create is forwarded before ceph_finish_async_create()
has linked the new inode to the dentry, __do_request() waits for that
with mdsc->mutex held.  ceph_finish_async_create() may need
mdsc->mutex itself: in ceph_open() since commit 845ae9d4926f ("ceph:
check the cephx mds auth access for open"), or indirectly, as it waits
for snap_rwsem behind a writer that waits for a reader, such as
send_mds_reconnect(), which may wait for mdsc->mutex.  And if filling
the inode fails, the wait ends with a negative dentry, whose inode
__do_request() dereferences.

Instead of waiting, leave the request to ceph_finish_async_create(),
which resends it to the MDS it was forwarded to when it is done, and
opens the file only after that.  Track this with a request flag
instead of the dentry flag, which nothing waits for anymore, so that
the request of an earlier create of the same dentry is not taken for
this one.  Move the auth cap only if there is an inode and an auth cap;
a teardown of the session may have removed it.  Publish the inode
with release semantics for __do_request(), and clear the resend flag
whenever __do_request() handles the request, so that it is sent only
once.

Fixes: 0006164589ec ("ceph: update the auth cap when the async create req is forwarded")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c       | 16 +++++++--------
 fs/ceph/mds_client.c | 46 ++++++++++++++++++++++++++++----------------
 fs/ceph/mds_client.h |  4 ++++
 fs/ceph/super.h      |  2 --
 4 files changed, 40 insertions(+), 28 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 941cb3717de0..8823f256da93 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -683,7 +683,6 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	struct ceph_mds_reply_inode in = { };
 	struct ceph_mds_reply_info_in iinfo = { .in = &in };
 	struct ceph_inode_info *ci = ceph_inode(dir);
-	struct ceph_dentry_info *di = ceph_dentry(dentry);
 	struct timespec64 now;
 	struct ceph_string *pool_ns;
 	struct ceph_mds_client *mdsc = ceph_sb_to_mdsc(dir->i_sb);
@@ -778,13 +777,15 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 			WARN_ON_ONCE(dn && dn != dentry);
 		}
 		file->f_mode |= FMODE_CREATED;
-		ret = finish_open(file, dentry, ceph_open);
 	}
 
-	spin_lock(&dentry->d_lock);
-	clear_and_wake_up_bit(CEPH_DENTRY_ASYNC_CREATE_BIT, &di->flags);
-	spin_unlock(&dentry->d_lock);
+	clear_bit_unlock(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags);
+
+	/* forwarded meanwhile? */
+	ceph_mdsc_resend_async_create(mdsc, req);
 
+	if (!ret)
+		ret = finish_open(file, dentry, ceph_open);
 	return ret;
 }
 
@@ -916,7 +917,6 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							&req->r_deleg_ino))) {
 			struct ceph_vino vino = { .ino = req->r_deleg_ino,
 						  .snap = CEPH_NOSNAP };
-			struct ceph_dentry_info *di = ceph_dentry(dentry);
 
 			set_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags);
 			req->r_args.open.flags |= cpu_to_le32(CEPH_O_EXCL);
@@ -931,9 +931,7 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 			}
 			WARN_ON_ONCE(!(inode_state_read_once(new_inode) & I_NEW));
 
-			spin_lock(&dentry->d_lock);
-			di->flags |= CEPH_DENTRY_ASYNC_CREATE;
-			spin_unlock(&dentry->d_lock);
+			set_bit(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags);
 
 			err = ceph_mdsc_submit_request(mdsc, dir, req);
 			if (!err) {
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index b93de80c6e21..025dc7e812b9 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3767,7 +3767,7 @@ static void move_async_create_auth_cap(struct inode *inode,
 
 	spin_lock(&ci->i_ceph_lock);
 	cap = ci->i_auth_cap;
-	if (test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
+	if (cap && test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
 	    mds != cap->mds) {
 		doutc(cl, "session changed for auth cap %d -> %d\n",
 		      cap->session->s_mds, session->s_mds);
@@ -3803,6 +3803,9 @@ static void __do_request(struct ceph_mds_client *mdsc,
 	int err = 0;
 	bool random;
 
+	/* ceph_mdsc_resend_async_create() must not send it again */
+	clear_bit(CEPH_MDS_R_ASYNC_RESEND, &req->r_req_flags);
+
 	if (req->r_err || test_bit(CEPH_MDS_R_GOT_RESULT, &req->r_req_flags)) {
 		if (test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags))
 			__unregister_request(mdsc, req);
@@ -3942,27 +3945,23 @@ static void __do_request(struct ceph_mds_client *mdsc,
 	 * And then the auth cap will be changed.
 	 */
 	if (test_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags) && req->r_num_fwd) {
-		struct ceph_dentry_info *di = ceph_dentry(req->r_dentry);
-
 		/*
 		 * The request maybe handled very fast and the new inode
-		 * hasn't been linked to the dentry yet. We need to wait
-		 * for the ceph_finish_async_create(), which shouldn't be
-		 * stuck too long or fail in thoery, to finish when forwarding
-		 * the request.
+		 * hasn't been linked to the dentry yet.  Waiting for
+		 * ceph_finish_async_create() here, under mdsc->mutex, may
+		 * deadlock: let it resend the request when it is done.
 		 */
-		if (!d_inode(req->r_dentry)) {
-			err = wait_on_bit(&di->flags, CEPH_DENTRY_ASYNC_CREATE_BIT,
-					  TASK_KILLABLE);
-			if (err) {
-				mutex_lock(&req->r_fill_mutex);
-				set_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags);
-				mutex_unlock(&req->r_fill_mutex);
-				goto out_session;
-			}
+		if (test_bit_acquire(CEPH_MDS_R_ASYNC_PUBLISHING,
+				     &req->r_req_flags)) {
+			req->r_resend_mds = mds;
+			set_bit(CEPH_MDS_R_ASYNC_RESEND, &req->r_req_flags);
+			goto out_session;
 		}
 
-		move_async_create_auth_cap(d_inode(req->r_dentry), session);
+		/* NULL if ceph_finish_async_create() failed */
+		if (d_inode(req->r_dentry))
+			move_async_create_auth_cap(d_inode(req->r_dentry),
+						   session);
 	}
 
 	err = __send_request(session, req, false);
@@ -3979,6 +3978,19 @@ static void __do_request(struct ceph_mds_client *mdsc,
 	return;
 }
 
+/*
+ * Resend an async create that was forwarded before its inode was linked,
+ * see __do_request().
+ */
+void ceph_mdsc_resend_async_create(struct ceph_mds_client *mdsc,
+				   struct ceph_mds_request *req)
+{
+	mutex_lock(&mdsc->mutex);
+	if (test_and_clear_bit(CEPH_MDS_R_ASYNC_RESEND, &req->r_req_flags))
+		__do_request(mdsc, req);
+	mutex_unlock(&mdsc->mutex);
+}
+
 /*
  * called under mdsc->mutex
  */
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 06ca11b57a3c..9d0832f6b5b4 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -362,6 +362,8 @@ struct ceph_mds_request {
 #define CEPH_MDS_R_ASYNC		(8) /* async request */
 #define CEPH_MDS_R_FSCRYPT_FILE		(9) /* must marshal fscrypt_file field */
 #define CEPH_MDS_R_LOOKUP_HANDOFF	(10) /* r_dentry in-lookup, owned by the reply */
+#define CEPH_MDS_R_ASYNC_PUBLISHING	(11) /* async create not linked yet */
+#define CEPH_MDS_R_ASYNC_RESEND		(12) /* resend once it is linked */
 	unsigned long	r_req_flags;
 
 	struct mutex r_fill_mutex;
@@ -651,6 +653,8 @@ ceph_mdsc_create_request(struct ceph_mds_client *mdsc, int op, int mode);
 extern int ceph_mdsc_submit_request(struct ceph_mds_client *mdsc,
 				    struct inode *dir,
 				    struct ceph_mds_request *req);
+extern void ceph_mdsc_resend_async_create(struct ceph_mds_client *mdsc,
+					  struct ceph_mds_request *req);
 int ceph_mdsc_wait_request(struct ceph_mds_client *mdsc,
 			struct ceph_mds_request *req,
 			ceph_mds_request_wait_callback_t wait_func);
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index ae38cb22f29f..1754da0a07a0 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -368,8 +368,6 @@ struct ceph_dentry_info {
 #define CEPH_DENTRY_PRIMARY_LINK	(1 << 3)
 #define CEPH_DENTRY_ASYNC_UNLINK_BIT	(4)
 #define CEPH_DENTRY_ASYNC_UNLINK	(1 << CEPH_DENTRY_ASYNC_UNLINK_BIT)
-#define CEPH_DENTRY_ASYNC_CREATE_BIT	(5)
-#define CEPH_DENTRY_ASYNC_CREATE	(1 << CEPH_DENTRY_ASYNC_CREATE_BIT)
 
 struct ceph_inode_xattrs_info {
 	/*
-- 
2.53.0


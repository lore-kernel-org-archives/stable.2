Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839575;
	b=hKPVh1fsAxlP6q48Qw332xbH8XFL9TF0zjtT1C4u9lAoZQc5mO8LOMiD6n9J/jCB3TGH
	 4IrwpxO9xgWGSyg7htpBfIVnbrb58nT4N+s/HTvgb+lRrwTsJAENr1zkXxL7VfMn6HYsw
	 M/PeR3F5v0m46Ha34RRQS0tFo22JLQf3PVMinGzGU4eblRT51/A1QVKaCEdiGKCGC52Yf
	 +qXY8IYgOyvECbgCpznoxSCNE8SRS6eiHUAGCyf05u+a+MioZ4xPVkulsbEvgkUa8kGUV
	 J+BmJu/YKIFTKQN9A3beY6uZLFfvrxW7rufUiPGssvuTVjCtghWZprSqSC2uzhHwxRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LTBNofu6bR+k0qCmqcH7FwSGumwzFbifehGAOkfrOI8=;
	b=aq6Y1yElWqnXkt4xxKb/GHepoBIifkM3uGJ7RE5eS33TvinODvgJ5gabdKY67a3Bu4si
	 oIBqlOP/hepBYvrOBTfDPWPLNtFMVvrBy18avkwItLxfj8iD3ZsyyTO1uK3yWVqK79imM
	 DjMKKSFOM+sZBSc4/ZeDLU1fPef9t/uzPutpTM6+ADj/WTXv+OxcljRQy6UuNeKVrfvvM
	 AqpaomC5QFJSLD6RsMAdPACLVBI94HOGA02EJpQZFpVMcCkii7PVGEu8LxOoxeCmN88B2
	 rjiHUmkc/ZnK6KVOFKt9ULGDK8gZl+KHuum70lSpG3rvHkRtvZN/3FBo1Ss/9FRxYUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=KGL4tI0i;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B3D60A5BDD
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B3D60A5BDD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=KGL4tI0i
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so2736441f8f.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839573; x=1798444373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LTBNofu6bR+k0qCmqcH7FwSGumwzFbifehGAOkfrOI8=;
        b=KGL4tI0ijnzJh32BYKwqY32JhRS5+7Tp3Egw39DykezhNP4NOV9FMVRXe894WIdyDb
         QGmX5ZOPes/SeYc1Nni4++qkifwyiZ09NREsTIk+7MbE/ZxjprWUPTsgJwAfqwz4kUMf
         APR9JqMHcvtgsV22jq1yuyxr7vxrxm6SDyc3NdRo8sYb6CvnFiaEx2tWn3t8sadoMxeJ
         QXtJtBgeXuzzhOOj1/9+mOoCyT6tq+bsgu6+ySLmpnhgje5aPdxvWO947S3VLJGLEVTp
         AmHbcIT0+iJHKHRcZ0it1S5UTLX9YMSYFnf2RGAhBcjtswvG+ggJEwlZR3vqepe5zzQw
         /c4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839573; x=1798444373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LTBNofu6bR+k0qCmqcH7FwSGumwzFbifehGAOkfrOI8=;
        b=yST/4c4ApSF/Nw72KhcWbCotWMXCUb87b+W6wFxTUCeoMGDn0E4Xw3rhghUF559JHO
         z6KDzZOjznzOIKaLEEE3OTFOH3v8sBnhHf7ARsUe19NaKROpVGcagCCgM9d5m7VYMYrY
         kh64dqAdHSInEhEMTaq8gFw+BI6Xenn4+qhJPKB0+ueKXpvo4OK7iBGNmHmSN33McOsj
         5FyzRfLwIh0ATtBa8O8r0Uyj0O2EeZSdaoxIZIpMIbuAe01PVb5+D491MVRSoZz3rvcu
         2jU2Twv1vGH8vQJxKjspSCTIfun5ewoUH1ioV93NaRblYpPqWw4Mc1fLA5iWTiGn0/B4
         Jf7Q==
X-Forwarded-Encrypted: i=1; AL+hErFWqSMECP5zarv93OfsV4GMoozslIzKrGxuWPrjjhmkjqhZWdeRGfc9zr3Pvm6k7xK6lJSXEHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1LigRiRIGG6gFXCN1JH+PyV0Y1fylmXkrbXiIYVGTV2hIv+qO
	iXZ4do4DlgGCd/uub52I2HD1aBgsfIWmU2cXedBUwlTjrhJ9La/ul7obVwQG6tXwi14=
X-Gm-Gg: AZFdTZfriFaF2+XejAt5rEnBk/6H0KM57C3EzILZgqKOaXu1Fawup+nIUIoUWtEEnh5
	yWu/T8hJKmkKbVlHyRAEiMPU0/Zwi5osluTJIFcUVNVIrJoS9U7hDqJX7u2Y9IK5Ms3qrDsf3Rq
	+m9hY04ayQHB3V+Mfap3XavCgEJtJ5wCSk1MgryN58HFs01JLkGXWwybzABxDp0kJq4O43cvM0M
	jpuzw82mfH0p0k0snEUnJkRGuT9Q4Q2wllDaj0RFgvAlRgZIJWTWb/6H+y3vDE3hvUqiQVxLL10
	X8xE57CH0jMhMBdA7Bc6g6umKBE4r7J2QAMTxg/KZGphTo0NslM+h6ussCH3h+hzFIYcnkowDIF
	8iemxmPY2UoGCa9OYbZ2L28tr4iwtwBnJyISqlx2o21q8u9cFwuixJ6NXJrdIYMdFyMx//02NVQ
	TiU2LS3woOEvqRIDfwZBAoyzsTTGOYGiUd0/UOCOw+lz0I4leopGGUI8WqLFanIBFYvU/scZs0Q
	/qK730tzJczIoIXcbodog4iTmCxn2oNKSLfebkE7fh4D9s43NUUtxgCjvEvCqERqUaLFN7IASv8
	LWbNMlX7se9/jtqFlWmT+MhLIFLsFi4XCbpvHIilnCQrV/iu6x15HT+UqkFwImJzDB3VK6W7lV2
	cPK+QqB9mqzlGQUiKP/WkX+lksE8UfKTxdrH5uRPoJ6v3vck1JQ==
X-Received: by 2002:a05:6000:18a6:b0:4ee:af0c:4232 with SMTP id ffacd0b85a97d-4eee16fba19mr10184015f8f.26.1797839572662;
        Sun, 20 Dec 2026 23:52:52 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:52 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 38/64] ceph: don't wait for an async create under mdsc->mutex
Date: Mon, 21 Dec 2026 08:51:43 +0100
Message-ID: <20261221075220.308494-39-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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
has linked the new inode, __do_request() waits for it with
mdsc->mutex held.  ceph_finish_async_create() may need mdsc->mutex
itself: in ceph_open() since commit 845ae9d4926f ("ceph: check the
cephx mds auth access for open"), or via snap_rwsem, behind a writer
that waits for a reader such as send_mds_reconnect(), which takes
mdsc->mutex.  And if filling the inode fails, __do_request()
dereferences the inode of a negative dentry.

Instead, let ceph_finish_async_create() resend the request when it is
done, before opening the file.  Track this with request flags instead
of the dentry flag, so that an earlier create of the same dentry is
not taken for this one.  Until the resend, reject replies to the
request, and cancel the resend if the request is unregistered.  If
linking the inode failed, fail the forwarded request instead of
letting the new MDS create the file.  Move the auth cap only if there
still is one; a session teardown may have removed it.

Fixes: 0006164589ec ("ceph: update the auth cap when the async create req is forwarded")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- fail a forwarded request instead of sending it if linking the inode
  failed

v5:
- reject replies before the deferred resend, and cancel the resend
  when the request is unregistered
---
 fs/ceph/file.c       | 19 ++++++++-------
 fs/ceph/mds_client.c | 57 +++++++++++++++++++++++++++++++-------------
 fs/ceph/mds_client.h |  5 ++++
 fs/ceph/super.h      |  2 --
 4 files changed, 56 insertions(+), 27 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 40ca306bcfa2..11aaf529727c 100644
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
@@ -778,13 +777,18 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 			WARN_ON_ONCE(dn && dn != dentry);
 		}
 		file->f_mode |= FMODE_CREATED;
-		ret = finish_open(file, dentry, ceph_open);
 	}
 
-	spin_lock(&dentry->d_lock);
-	clear_and_wake_up_bit(CEPH_DENTRY_ASYNC_CREATE_BIT, &di->flags);
-	spin_unlock(&dentry->d_lock);
+	/* before a forward can see that it is published */
+	if (ret)
+		set_bit(CEPH_MDS_R_ASYNC_FAILED, &req->r_req_flags);
+	clear_bit_unlock(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags);
+
+	/* forwarded meanwhile? */
+	ceph_mdsc_resend_async_create(mdsc, req);
 
+	if (!ret)
+		ret = finish_open(file, dentry, ceph_open);
 	return ret;
 }
 
@@ -916,7 +920,6 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							&req->r_deleg_ino))) {
 			struct ceph_vino vino = { .ino = req->r_deleg_ino,
 						  .snap = CEPH_NOSNAP };
-			struct ceph_dentry_info *di = ceph_dentry(dentry);
 
 			set_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags);
 			req->r_args.open.flags |= cpu_to_le32(CEPH_O_EXCL);
@@ -945,9 +948,7 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 				goto retry;
 			}
 
-			spin_lock(&dentry->d_lock);
-			di->flags |= CEPH_DENTRY_ASYNC_CREATE;
-			spin_unlock(&dentry->d_lock);
+			set_bit(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags);
 
 			err = ceph_mdsc_submit_request(mdsc, dir, req);
 			if (!err) {
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 208ddb043a18..6e770602e889 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1392,6 +1392,9 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 	/* Never leave an unregistered request on an unsafe list! */
 	list_del_init(&req->r_unsafe_item);
 
+	/* cancel a deferred resend, see __do_request() */
+	clear_bit(CEPH_MDS_R_ASYNC_RESEND, &req->r_req_flags);
+
 	if (req->r_tid == mdsc->oldest_tid) {
 		struct rb_node *p = rb_next(&req->r_node);
 		mdsc->oldest_tid = 0;
@@ -3785,7 +3788,7 @@ static void move_async_create_auth_cap(struct inode *inode,
 
 	spin_lock(&ci->i_ceph_lock);
 	cap = ci->i_auth_cap;
-	if (test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
+	if (cap && test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
 	    mds != cap->mds) {
 		doutc(cl, "session changed for auth cap %d -> %d\n",
 		      cap->session->s_mds, session->s_mds);
@@ -3821,6 +3824,9 @@ static void __do_request(struct ceph_mds_client *mdsc,
 	int err = 0;
 	bool random;
 
+	/* ceph_mdsc_resend_async_create() must not send it again */
+	clear_bit(CEPH_MDS_R_ASYNC_RESEND, &req->r_req_flags);
+
 	if (req->r_err || test_bit(CEPH_MDS_R_GOT_RESULT, &req->r_req_flags)) {
 		if (test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags))
 			__unregister_request(mdsc, req);
@@ -3960,24 +3966,23 @@ static void __do_request(struct ceph_mds_client *mdsc,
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
+		}
+
+		/* don't create the file the creator failed */
+		if (test_bit(CEPH_MDS_R_ASYNC_FAILED, &req->r_req_flags)) {
+			err = -EIO;
+			goto out_session;
 		}
 
 		move_async_create_auth_cap(d_inode(req->r_dentry), session);
@@ -3997,6 +4002,19 @@ static void __do_request(struct ceph_mds_client *mdsc,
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
@@ -4280,6 +4298,13 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 	}
 	doutc(cl, "handle_reply %p\n", req);
 
+	/* deferred by __do_request(), not sent yet? */
+	if (test_bit(CEPH_MDS_R_ASYNC_RESEND, &req->r_req_flags)) {
+		pr_err_client(cl, "got %llu before it was sent\n", tid);
+		mutex_unlock(&mdsc->mutex);
+		goto out;
+	}
+
 	/* correct session? */
 	if (req->r_session != session) {
 		pr_err_client(cl, "got %llu on session mds%d not mds%d\n",
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 161210453432..2540666218c2 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -366,6 +366,9 @@ struct ceph_mds_request {
 #define CEPH_MDS_R_FSCRYPT_FILE		(9) /* must marshal fscrypt_file field */
 #define CEPH_MDS_R_LOOKUP_HANDOFF	(10) /* r_dentry in-lookup, owned by the reply */
 #define CEPH_MDS_R_PINNED		(11) /* took CEPH_CAP_PIN refs */
+#define CEPH_MDS_R_ASYNC_PUBLISHING	(12) /* async create not linked yet */
+#define CEPH_MDS_R_ASYNC_RESEND		(13) /* resend once it is linked */
+#define CEPH_MDS_R_ASYNC_FAILED		(14) /* linking it failed */
 	unsigned long	r_req_flags;
 
 	struct mutex r_fill_mutex;
@@ -657,6 +660,8 @@ ceph_mdsc_create_request(struct ceph_mds_client *mdsc, int op, int mode);
 extern int ceph_mdsc_submit_request(struct ceph_mds_client *mdsc,
 				    struct inode *dir,
 				    struct ceph_mds_request *req);
+extern void ceph_mdsc_resend_async_create(struct ceph_mds_client *mdsc,
+					  struct ceph_mds_request *req);
 int ceph_mdsc_wait_request(struct ceph_mds_client *mdsc,
 			struct ceph_mds_request *req,
 			ceph_mds_request_wait_callback_t wait_func);
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index b62e0d4cdf5f..381dab003087 100644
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


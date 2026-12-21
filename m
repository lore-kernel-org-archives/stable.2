Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839569;
	b=jEyj6Ud+1YuTSU3y09pnQMA9nqtFkM1Y5oGgc13CpVh35G6zjJbMld/bcICq24r5pTu/
	 T15MOe1jxPhPz9oSaefbqQkiA22jRV9q3Anhe4h2HmK/l57NwC901NTaYzdrlAhM+t2sx
	 JoC9Kmvoyi6CaWB0ok2a0ixpTHse+GM7/j4rfcyx47dQZslsljOipGLujb3CC0R31keEP
	 C0sn5vWZUz4lAHLxRxby1jRIWT1t+jliR7zqTwgv39kMiPxW/I/PTxHn4yCjizBG93jAR
	 3LMTVZsyPtK+3Ia6PFZXj77Ldh2xXVVK6LMkMHaNa0iX0tezXHQCUm2FcJC+UxBz0KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CDcoClfuykqy0VYta3t+L3Z3nwXX9G54b34kytTQesw=;
	b=aA00/Q+MBMpvGmW4zskN0jBfcxbNC52vkm4apICRa38jkJDz6XmQ/FlmD0JxfaTN0oro
	 cTWKhPylcMgSKjY668CWt3vEnCwdrOR1WARFsnetp5K5+w6PS4A2ObCTwbbs3sfrfpi2o
	 hWgBS6++F9umbV0yN0IffAoyASZ4YFL3f5tXUDUA7r5Sak9RsGveZ6ICJVwFYAJmF8r4A
	 wlGrFNZvy0wl5QyFi7FajvyjCYQIyGxI49OXTj39oJFIp2YOu4DLIEZ78/mbxxOU8pfCr
	 tb7QzYWcK8tPr4IQJkWt3EuO+10ALv1Rc3unQ4sGmKoXjvd1NAJrOVR4iczJPJyAC8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=fUjHhcv+;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C208860A382A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C208860A382A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=fUjHhcv+
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso436985f8f.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839567; x=1798444367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CDcoClfuykqy0VYta3t+L3Z3nwXX9G54b34kytTQesw=;
        b=fUjHhcv+WGajys1qdbQvJnXE1m3XBPN1wwiIGnRMNNyOm4RVkGAoNc3L31wvpo7oOU
         S3T2Q5HMYbjl8qLRwKJy04T59sB1kFixFnQ+S24DbS9/1dd9+3SB3VCX9vgL8jNG+Qxb
         c5sVGpYuSiqyuwKvANFH3JYbBh/o5wZjqE+fkoXSxfmTzfBZ539meh8vCPHIEdg/V3OV
         uPEsqvqPgv53f3XN4SI3fn/TEJEFSf/+3EgT/1PyfQHKToPLyYPMKxeNIafj7Zh/B2zO
         2QLzyHfoyY0S4xK+xe9yqzOYgdBg8JBVNP4pn37t8FS0wFCuxAUHWUULHMCNP/T7c/G2
         Hj/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839567; x=1798444367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CDcoClfuykqy0VYta3t+L3Z3nwXX9G54b34kytTQesw=;
        b=Dx1M2EKfI/AWegdTbz48958UP7YC2ubOfOqqDFgRk1aQLq1kO2SDOfnRuqRF73M7xC
         sYgf2zd8AS7P6fy80QfJCK1MmylDQYzn8QuugVay0nGUStIBDl5ydtPq0XP4o7QFKZJr
         smFXU11+r1HmFKELSmxasb7qrOXYGQMeEmbCaGXRJLeU1wejJGVf5XVK0QznLB/lutF3
         NJJLq0iag8P29J78+BIQZ+Kc6c2W3K1XwDmt1M7zR6WU+NfugBfhT6WYfFKcNmHZjAJR
         LB+ZcvQSvz+dc9BocfkMKWfdsybX1v9rN7ZBhHzpZmHcapbsu+5oP9OmxOJPeRbrIe7O
         gZQA==
X-Forwarded-Encrypted: i=1; AL+hErFiLzXuHCWdBWXpAsEqvGuK6UJDoRgE4CMujqZUbc3v3B2CHohULHZjBU1krqhP5VXAXuj/qG4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD72DqW78k/NUViwhe3sMyukAC8pZ+6BnT5V0HGw+GvbtKbfSO
	6e+8xhhkqdniFYoCJ8Y5pII6z73znKmBNTX+ARIC+HQGR4U2llJ1ybhcxQ6yXcF4qzY=
X-Gm-Gg: AZFdTZdHg/Q+dJCkiWvMX96Zxyc7dfzyU42GWxVKLNsPSpXrxRf/KQT71IJdQiuerFa
	DNOQ2webNTMEVsaK3P8oblqb45ng6KNBCYXQkhA1T4PHjHBUfbATLUK2vZN7SwyiGhQJxdTdo/t
	GpNOjUKBbg3vKeA2N4n4DRm1wlx3KNVT8TpJHvg1r7TZLxAnGrE2SdtZIXiXHWa2azHCMG4ndwJ
	jfNyaJDRLg6T/x3q/DTRsqo8CwLjxNl4iKBEbaA2CvDPzJhLDOX8CestE6aIR6jpdqu6YSbWlwN
	e6pWrE6uoP7MgUiGrSolWwYmUJknb4QfcVuOaGrCQxKedGeSiNBodsHzVbsleks8JABklWwYwcS
	aOOayatK4SDCcq4rGZA9dGETyGjNWim4JkSnnfopnGh64Uc9zEubuhmStG1MHAvChkTI5XhmuLk
	evouGxfhYtD8sY9umnwAWF4ZVLMUXnpRVjme+KVsKqvLDGDVyGhIVJZeLm3URSCo6Cq3xx2ba37
	9azCoJpEZK+Yh5d/jIqy2lb9z3VGitn4J1/Mdz/TZdpawp+2SIMoAL0QOgUzS2GSDjoq5HqNEcG
	5fu3whckjuh2VlKrKsi8bqGKAW6cAZN5r8CqBokwdnuNkINfQdCEpIJ4zZs4R+CkIWC7gtZmZ+l
	CqEZMAuaO/hhPUH+R1HMr0XkSiUSVgSvNJZRdiy2vE7mjntC+txA=
X-Received: by 2002:a05:6000:29d6:b0:4ef:e29:396a with SMTP id ffacd0b85a97d-4ef0e293c49mr6172480f8f.0.1797839567204;
        Sun, 20 Dec 2026 23:52:47 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:47 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 30/64] ceph: don't add caps to sessions whose caps were removed
Date: Mon, 21 Dec 2026 08:51:35 +0100
Message-ID: <20261221075220.308494-31-max.kellermann@ionos.com>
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

remove_session_caps() expects no caps to be left when it is done.  The
callers of ceph_add_cap() that hold s_mutex check that the session is
still alive, but ceph_finish_async_create() adds a cap without it.  A
cap added after the teardown passed it trips the BUG_ON() or outlives
the session.

Mark the session when its caps are removed and let ceph_add_cap() add
no cap to it until an OPEN reply, or an EXPORT to it while it is being
reopened, admits caps again.  An OPEN reply for a marked closing
session (forced unmount) is stale, and cap messages of a marked
session are dropped.  If an EXPORT can't add its placeholder, retry
with the replacement of an unregistered target session; otherwise,
handle it like an EXPORT without a target.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- retry an EXPORT whose target session was replaced, and handle one to
  a rejected session like an EXPORT without a target
---
 fs/ceph/caps.c       | 36 +++++++++++++++++++++++++++++++++++-
 fs/ceph/mds_client.c | 42 +++++++++++++++++++++++++++++++++++++++---
 fs/ceph/mds_client.h |  5 +++++
 3 files changed, 79 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 6b4c3b516395..45a7310ad825 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -716,6 +716,12 @@ void ceph_add_cap(struct inode *inode,
 
 	cap = __get_cap_for_mds(ci, mds);
 	if (!cap) {
+		spin_lock(&session->s_cap_lock);
+		/* torn down, see remove_session_caps() */
+		if (session->s_caps_removed) {
+			spin_unlock(&session->s_cap_lock);
+			return;
+		}
 		cap = *new_cap;
 		*new_cap = NULL;
 
@@ -730,7 +736,6 @@ void ceph_add_cap(struct inode *inode,
 
 		/* add to session cap list */
 		cap->session = session;
-		spin_lock(&session->s_cap_lock);
 		list_add_tail(&cap->session_caps, &session->s_caps);
 		session->s_nr_caps++;
 		atomic64_inc(&mdsc->metric.total_caps);
@@ -4499,6 +4504,7 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	u32 t_issue_seq, t_mseq;
 	int target, issued;
 	int mds = session->s_mds;
+	bool replaced;
 
 	if (ph) {
 		t_cap_id = le64_to_cpu(ph->cap_id);
@@ -4565,6 +4571,9 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 		tcap = new_cap;
 		ceph_add_cap(inode, tsession, t_cap_id, issued, 0,
 			     t_issue_seq - 1, t_mseq, (u64)-1, flag, &new_cap);
+		/* added none because tsession was torn down? */
+		if (new_cap)
+			goto refused;
 
 		if (!list_empty(&ci->i_cap_flush_list) &&
 		    ci->i_auth_cap == tcap) {
@@ -4582,6 +4591,7 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	up_read(&mdsc->snap_rwsem);
 	mutex_unlock(&session->s_mutex);
 
+open_target:
 	/* open target session */
 	tsession = ceph_mdsc_open_export_target_session(mdsc, target);
 	if (!IS_ERR(tsession)) {
@@ -4600,6 +4610,10 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 			ceph_put_mds_session(tsession);
 			return;
 		}
+		/* it may be reopened after its caps were removed */
+		mutex_lock(&mdsc->mutex);
+		__ceph_mdsc_readmit_caps(mdsc, tsession);
+		mutex_unlock(&mdsc->mutex);
 		new_cap = ceph_get_cap(mdsc, NULL);
 	} else if (ceph_sessions_torn_down(mdsc->fsc)) {
 		return;
@@ -4611,6 +4625,26 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	}
 	goto retry;
 
+refused:
+	spin_unlock(&ci->i_ceph_lock);
+	up_read(&mdsc->snap_rwsem);
+	mutex_unlock(&session->s_mutex);
+	mutex_unlock(&tsession->s_mutex);
+	replaced = !ceph_mdsc_session_registered(mdsc, tsession);
+	ceph_put_mds_session(tsession);
+	tsession = NULL;
+	ceph_put_cap(mdsc, new_cap);
+	new_cap = NULL;
+	if (ceph_sessions_torn_down(mdsc->fsc))
+		return;
+	/* unregistered: try its replacement */
+	if (replaced)
+		goto open_target;
+	/* e.g. rejected: as for target < 0 */
+	target = -1;
+	mutex_lock(&session->s_mutex);
+	goto retry;
+
 out_unlock:
 	spin_unlock(&ci->i_ceph_lock);
 	up_read(&mdsc->snap_rwsem);
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index b7a5697bfbcf..c1faeb532d14 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1124,7 +1124,8 @@ bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
 	mutex_lock(&mdsc->mutex);
 	alive = __verify_registered_session(mdsc, s) == 0 &&
 		s->s_state != CEPH_MDS_SESSION_CLOSED &&
-		s->s_state != CEPH_MDS_SESSION_REJECTED;
+		s->s_state != CEPH_MDS_SESSION_REJECTED &&
+		!s->s_caps_removed;
 	mutex_unlock(&mdsc->mutex);
 	return alive;
 }
@@ -2107,7 +2108,12 @@ static void remove_session_caps(struct ceph_mds_session *session)
 	struct super_block *sb = fsc->sb;
 	LIST_HEAD(dispose);
 
+	lockdep_assert_held(&session->s_mutex);
+
 	doutc(fsc->client, "on %p\n", session);
+	spin_lock(&session->s_cap_lock);
+	session->s_caps_removed = true;
+	spin_unlock(&session->s_cap_lock);
 	ceph_iterate_session_caps(session, remove_session_caps_cb, fsc);
 
 	wake_up_all(&fsc->mdsc->cap_flushing_wq);
@@ -4608,10 +4614,40 @@ static bool __session_open_expected(struct ceph_mds_client *mdsc,
 
 	return (s->s_state == CEPH_MDS_SESSION_OPENING ||
 		s->s_state == CEPH_MDS_SESSION_RECONNECTING ||
-		s->s_state == CEPH_MDS_SESSION_CLOSING) &&
+		/* not after a forced unmount removed its caps */
+		(s->s_state == CEPH_MDS_SESSION_CLOSING &&
+		 !s->s_caps_removed)) &&
 	       !__verify_registered_session(mdsc, s);
 }
 
+/* whether @s is still the registered session of its rank */
+bool ceph_mdsc_session_registered(struct ceph_mds_client *mdsc,
+				  struct ceph_mds_session *s)
+{
+	bool registered;
+
+	mutex_lock(&mdsc->mutex);
+	registered = !__verify_registered_session(mdsc, s);
+	mutex_unlock(&mdsc->mutex);
+	return registered;
+}
+
+/*
+ * Called under s_mutex and mdsc->mutex: let caps be added again to a
+ * session that is registered and opened or reconnected again; false if
+ * it is not.
+ */
+bool __ceph_mdsc_readmit_caps(struct ceph_mds_client *mdsc,
+			      struct ceph_mds_session *s)
+{
+	if (!__session_open_expected(mdsc, s))
+		return false;
+	spin_lock(&s->s_cap_lock);
+	s->s_caps_removed = false;
+	spin_unlock(&s->s_cap_lock);
+	return true;
+}
+
 /*
  * handle a mds session control message
  */
@@ -4819,7 +4855,7 @@ static void handle_session(struct ceph_mds_session *session,
 					 session->s_mds);
 		} else {
 			mutex_lock(&mdsc->mutex);
-			if (!__session_open_expected(mdsc, session)) {
+			if (!__ceph_mdsc_readmit_caps(mdsc, session)) {
 				mutex_unlock(&mdsc->mutex);
 				doutc(cl, "mds%d stale open ignored\n",
 				      session->s_mds);
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index c87aae55cef9..161210453432 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -284,6 +284,7 @@ struct ceph_mds_session {
 	refcount_t        s_ref;
 	struct list_head  s_caps;     /* all caps issued by this session */
 	struct ceph_cap  *s_cap_iterator;
+	bool              s_caps_removed; /* by a teardown: add none */
 	int               s_nr_caps;
 	int               s_num_cap_releases;
 	int		  s_cap_reconnect;
@@ -639,6 +640,10 @@ extern int ceph_mdsc_init(struct ceph_fs_client *fsc);
 extern void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc);
 extern bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
 				    struct ceph_mds_session *s);
+extern bool __ceph_mdsc_readmit_caps(struct ceph_mds_client *mdsc,
+				     struct ceph_mds_session *s);
+extern bool ceph_mdsc_session_registered(struct ceph_mds_client *mdsc,
+					 struct ceph_mds_session *s);
 extern void ceph_mdsc_force_umount(struct ceph_mds_client *mdsc);
 extern void ceph_mdsc_destroy(struct ceph_fs_client *fsc);
 
-- 
2.53.0


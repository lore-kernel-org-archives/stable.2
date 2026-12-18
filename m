Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596753;
	b=kUCY5o57SJl5FXYi7DmfcQFTIFWz1uTSldiZYQmK0BY27UBPM3sRH8qDEUYtoBB7yDmA
	 kVIHAqf5euMK8llr11oZhEn/YOri93GabpFUVhrYXp0+BbypOwuB35YRmPGgaHZZi2nPD
	 LjfxF4F/f6uNKukmKac/R0FUWjx5O/DH8kv2+FCmp9E0tIExthfCPsl+1UYc1saN01cAq
	 htUqg8FmnnjlNgnEp5xjthBtQjnxhTJuwZvP/b9f7THhn7T7R/PBf3RFYhFDZ+4JqYgrE
	 o16twQdALt8V5CzDV0TwiVf2q42jxlgmUr1LyK/TSGIcXnjFGU/S1DE/L3eIGLF3K3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O2KfskOhYH2sur5dasMwCvLnwWUK7uYXWL9gdabg7Sc=;
	b=TVlSh+u9SXXQvuflQfX5AVGPlCa/TW3GUkkNLEH7ISRWDQKmgt/jeVpoCVf7x7u43BWe
	 18sAOtzlfz5kKvBajd9zcLkLLxCluHo4zKLKrwqxQwp75QQ76ENqvtGEBG+apizY1lHYs
	 ndkwKcxI3E1bhL+ydXRwFLvFmRtNEizFsOeHSpTubTrON9n5Smen6vAgF0jNwFcxMCjt9
	 b0YAjsGmdgcGoHaiY0HJdZua5CQwZgM35jwJJk1h+5ccuMT/tO553rYham3xm0oqclpzP
	 dqXObQTdJKcod/u0WowyaUZfH7Wz6RqpS5zcChweWmLhihZ9Vrln3C659pmCeLWSa5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZBKOvLur;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E2F606C979
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E2F606C979
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZBKOvLur
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso14202965e9.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596751; x=1798201551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O2KfskOhYH2sur5dasMwCvLnwWUK7uYXWL9gdabg7Sc=;
        b=ZBKOvLur5mbYHGPT57F6wcihddeVGCB2irV6sfLZCNw+U4mjtB/hFQK8v1JJ/EDxWx
         41zjeNbuZcO/kuopsD/LkRG14iiVRZKV1jkzHTgSXiBQWD29hEOuFidxLPm5TGyDPhAE
         PSy7496U/MMp8B/RvneDgfPptCkd+q2AoSmUMuAQBuHo1WG9d1I5T+JVzMstWnimvTGV
         aH57XDw2HuNUc7jFUJ/cyTkxqRqXU+awy2CsjNxGulvI+wAHUsTHciD6Keo9ua6xjF5L
         QojEeoEpvbNf6rWAdWKDfaDpCDP28gNu3BLw96Ok4caYCLFecx0UG6SLjCsRMv3/yeBS
         +OYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596751; x=1798201551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O2KfskOhYH2sur5dasMwCvLnwWUK7uYXWL9gdabg7Sc=;
        b=Je6jSeI1iRyOnWY4mScQFoMotmrqUy3JkjlhrS2qOIAWXZQN4vmGMfioozrL7JIGmv
         0B5H3xKcXG/+72Hp0cENLFTH7YJPyzXcK9AhtMlm0ettMB+dlWFHLQJmy6NIYQqckybZ
         64I8BHELYlZh6BqmgaOeTvrLyC6XQ3zk+GzT/BfQVTNdNjIZGtofbckmR9B9rrrs3+5v
         T1Z2UpTNxsBNU5aOw+H/jQdGx477xnXN/HqEF15mf0eAP/wHv0JwXf0Kqx61kjDld83Y
         Uu9EOe/gANaeYOf8pBT8C33r7e20AQV1ndMo3iaILtnNGhKQEQlS+OY9Nb6UqIRCosQz
         zzEA==
X-Forwarded-Encrypted: i=1; AL+hErFRufdU0IX1kMJTb0RIuFYusjMfANzEoTYmWJhdRC5N1UnuclF3Mwtz+25zVqqKi2GXrg9Itxw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTI2pStyTkbrzTAIiHLY0x7NadbYynPpfMY9yixZNrhc/iTtJH
	1nq2Oh9X573K7/2tFZ3zEnxpdqkoHIr89d2xG60LJ3JuJiDn62fbDKFel2R/tIS1YD5lQrNTbFE
	0xLHd0sc=
X-Gm-Gg: AZFdTZeVLaDe9upNwDOdkLggcEg68FKut4JsQ2My3QOpOF36IIb8ewDZ7DlihSZpizq
	Rh5O/Ymg6FORj9gztD8wHIekDG/Q2vQwOL6xBp6Amapj/JyBzd/dcIzZG7HNp1Bw03bTYb+T/mi
	IlDRwsSTk2tSSrEusl3oLxw4EiQrnmgjE6wSci79QC51AiGmW6XGvKnXiOT2YUliF5nLLKerl/o
	UAPv0BFVVdQj0AxREre/RZ1G+RMcMnKWbBDtCTv7JcxHfyAFxSpyGkRVTP28mCfm7DSiuTj+Ad5
	vkQMmhbqFsRzzdySKkO4R8yo5tmoKJAFH45iT4xLuEl3ou8odftsEzQlzLJDzM4ivaY7hrB4v6n
	0cJFztT9oBjoO0K0REIn9XNkGf3xiUGJUT+WN+C8vHwores8+zvYNreepwxppAWr7FSc1NBCVTu
	wae2WVJ/D6sEP02r184YekKBN39O8lYiCzBzvcTirErVjYGwBSBZcGrOfiCLNlhLAG3RrOXOYm1
	ep9MK2to9saPHRL9e/yskjS4nkSOHcq4O+RIymVRRYIK2zmXgJBnQ405F36s8K26IaxD4G0ZrdC
	WiF7HDlHB2EegGnPZgzrARz2ydVX+mMQLU7o5W5t3MUKJh2gWTk7+QTDvYMrK/QFDshECRL2dIE
	627jVtkWb7Va1v6GhmXZ7aqC0Uq/YHXWZ+p/Y9D/SJiu8uwr91+Q=
X-Received: by 2002:a05:600c:a0a:b0:4a3:12fb:1ef1 with SMTP id 5b1f17b1804b1-4bd9e1264d4mr99636395e9.29.1797596751408;
        Fri, 18 Dec 2026 04:25:51 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:51 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 25/51] ceph: don't add caps to sessions whose caps were removed
Date: Fri, 18 Dec 2026 13:24:59 +0100
Message-ID: <20261218122526.3429257-26-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

remove_session_caps() removes the caps of a session that is torn down
and expects none to be left.  The callers of ceph_add_cap() that hold
s_mutex are serialized against it and check that the session is still
alive, but ceph_finish_async_create() adds the cap of a new inode
without s_mutex.  If the teardown has iterated past it already, the
cap stays: remove_session_caps() hits its BUG_ON(), or the cap points
to the session after the session is freed.

Mark the session under s_cap_lock when its caps are removed, until it
is opened or reconnected again, as seen under s_mutex and mdsc->mutex
by an OPEN reply or an EXPORT to it, and let ceph_add_cap() add no cap
to a marked session.  An OPEN reply for a marked session that is
closing, e.g. after a forced unmount, is stale.  Treat a marked session
as not alive, so that cap messages, which need their cap, are dropped.
An EXPORT to a marked session then drops the cap like an EXPORT
without a target, instead of adding a placeholder that points to the
session after the session is freed.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/caps.c       | 12 +++++++++++-
 fs/ceph/mds_client.c | 30 +++++++++++++++++++++++++++---
 fs/ceph/mds_client.h |  3 +++
 3 files changed, 41 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 7519fdf7e2a7..84b100f6f614 100644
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
@@ -4561,6 +4566,7 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 		/* add placeholder for the export target */
 		int flag = (cap == ci->i_auth_cap) ? CEPH_CAP_FLAG_AUTH : 0;
 		tcap = new_cap;
+		/* adds none if tsession was torn down: as for target < 0 */
 		ceph_add_cap(inode, tsession, t_cap_id, issued, 0,
 			     t_issue_seq - 1, t_mseq, (u64)-1, flag, &new_cap);
 
@@ -4598,6 +4604,10 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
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
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 95bb6d408835..659b8232b71d 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1113,7 +1113,8 @@ bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
 	mutex_lock(&mdsc->mutex);
 	alive = __verify_registered_session(mdsc, s) == 0 &&
 		s->s_state != CEPH_MDS_SESSION_CLOSED &&
-		s->s_state != CEPH_MDS_SESSION_REJECTED;
+		s->s_state != CEPH_MDS_SESSION_REJECTED &&
+		!s->s_caps_removed;
 	mutex_unlock(&mdsc->mutex);
 	return alive;
 }
@@ -2096,7 +2097,12 @@ static void remove_session_caps(struct ceph_mds_session *session)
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
@@ -4597,10 +4603,28 @@ static bool __session_open_expected(struct ceph_mds_client *mdsc,
 
 	return (s->s_state == CEPH_MDS_SESSION_OPENING ||
 		s->s_state == CEPH_MDS_SESSION_RECONNECTING ||
-		s->s_state == CEPH_MDS_SESSION_CLOSING) &&
+		/* not after a forced unmount removed its caps */
+		(s->s_state == CEPH_MDS_SESSION_CLOSING &&
+		 !s->s_caps_removed)) &&
 	       !__verify_registered_session(mdsc, s);
 }
 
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
@@ -4808,7 +4832,7 @@ static void handle_session(struct ceph_mds_session *session,
 					 session->s_mds);
 		} else {
 			mutex_lock(&mdsc->mutex);
-			if (!__session_open_expected(mdsc, session)) {
+			if (!__ceph_mdsc_readmit_caps(mdsc, session)) {
 				mutex_unlock(&mdsc->mutex);
 				doutc(cl, "mds%d stale open ignored\n",
 				      session->s_mds);
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index a1bf966b1aff..a1aea1dfe841 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -281,6 +281,7 @@ struct ceph_mds_session {
 	refcount_t        s_ref;
 	struct list_head  s_caps;     /* all caps issued by this session */
 	struct ceph_cap  *s_cap_iterator;
+	bool              s_caps_removed; /* by a teardown: add none */
 	int               s_nr_caps;
 	int               s_num_cap_releases;
 	int		  s_cap_reconnect;
@@ -636,6 +637,8 @@ extern int ceph_mdsc_init(struct ceph_fs_client *fsc);
 extern void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc);
 extern bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
 				    struct ceph_mds_session *s);
+extern bool __ceph_mdsc_readmit_caps(struct ceph_mds_client *mdsc,
+				     struct ceph_mds_session *s);
 extern void ceph_mdsc_force_umount(struct ceph_mds_client *mdsc);
 extern void ceph_mdsc_destroy(struct ceph_fs_client *fsc);
 
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596756;
	b=lCh4LYtd8wkIATpXJeMBDLxMMEoFAtjmhhRwbYz453gcuR/onzWXpagtXvLpCtFjVKlF
	 19b/4ocSmgucIMnj85hwdD20GoMiK8Hdi4j5fKTVk2fNEsQQnuCCz15O2+B8eTKQclBR2
	 ljTrtfBA7Hj90MWNryw4mJVRvESWUhESuhaReDWu1fyGrUdgGMgRkWup0XILIIl2L5UN8
	 1XwmAtdndFyNNFwLBIjTu0NM+XcSK5bA47c4cBYQc/ZGCA1K76xQ5t4dsgjpfOTQU8i/X
	 HBHhpP1fr3yJWN5CdEKznOT5lORERJyjChvVqS0TP03EJdW7KHu/qVQ7voDCGfldh2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hhy0TWzm/CCF5unab0QjBz9C0KM9xjIJTLuZGxEDS/8=;
	b=Zra/rVhLtQaZWD96Sl71QUbQ5Giyd2osFdCFZ5Mw34+ylf5McpXwi/KtWUU8Nn8a33OP
	 qFG2QNMidJI6/XWiEfqaI/Y1ddPm2TPK+DIo4cp/i45/hpFPVsefPnv1kzW35FC2yuPPL
	 wXCh+REH8oagQ2Z+TunYSacw7KN29ZQi6CHCAXAM761xMgDrkWpW3l0Ykc24ijNcqwRAt
	 JSihKjvd3QSNx2UmYP9dqrTukSILTi6VM3y8mumk+T+6nsjPYW3KHa+siK+DuKA1I/8uD
	 E3dWBRkvkEP4F1gFbup0WvLNCis7tHrfXmtX6mtGqJymvIX4F274v4SYjOQNd+D/krw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=NiiMQZMk;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CE9606E1E9
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0CE9606E1E9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=NiiMQZMk
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso16126415e9.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596754; x=1798201554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hhy0TWzm/CCF5unab0QjBz9C0KM9xjIJTLuZGxEDS/8=;
        b=NiiMQZMkY7ntZZWKbhuhx1qlaKjfMFLnew6ttW+JtiFMXIoUX49qAQbz/3PMtBsGwq
         CjRFSXhiULZzEjA72TaxQGoXCIHxwOApR3AHabdsYLc+AbbxVnk++L0muunYFm+hRj76
         sG883IDPlXA2OhlkNovSOs+fDVXJ+Tn7EJAq3OI76eCvFa2xCNiAISxJ5/ItQpkIKJVB
         THjsYvFvhHCCKMqtykCjEehxhXwSldbPhX5cCtthRNUapwx4kVpEFde5H7BGSP/d7A+v
         Xh61MBxU39P2zY84mZSL/eRISKaLSvp4T2yATGzheBoZVAYJaeEyPO779VfQkvGoPpWa
         7V8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596754; x=1798201554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hhy0TWzm/CCF5unab0QjBz9C0KM9xjIJTLuZGxEDS/8=;
        b=R/8hOvsK6HAGhZtgJz8LHAN+hm+odZ8KqE07WsIcVpW9XC7LLbi5kEI3xpMg8nvCB3
         KWDlwpDhdVfVsMggjiQuMRe2jhX+n4b0m/ErOn6d9nVMM71/Alq48R3NYrIXxJNpf03m
         ZzSqr9KBLQQO3ENACNtHDULwfdfE0zU3pXD96a7gRnVrSUVNPTaIqY28409SUzBEs/yG
         M2hRFbaABzSN8lNNvn9z7927Xv1vfEpQyLHMGwxz78Zv0T7iVgpzZFaedYarQA/rVQDy
         Fqyx++qvJmNdXnUZjpnKyS66JI3/sWA7GY6bJ56g/z8Onp0GvXlCCdSHsZuCW62p9Cmt
         IcFA==
X-Forwarded-Encrypted: i=1; AL+hErG7QcW4Vn87yrgv6NAKc6d5haohjcO64SnSdp7izcdDugddxDHu1pvdo533B1ZE11V6FOmzFAQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhOPXvoHaDAv9eaYkW3qB31OUoJCZ0yDvD3VfE5RbU+7wmgr89
	E3ie4h7nnfpGW7IfzUXZUWTIaYlWtwhrNCbEQFL9a6Au790RIF47HO+4P+G4nIxn1eE=
X-Gm-Gg: AZFdTZexV5lyO+hiSg14RE6z94DkpXKcCR5ad1akcry+0HgmtQUlYeWoJN3GvHO16li
	xlKyuPk2E2mK8veCvbaPQvkuNeeGg11Nn8WuMsVncPepywoQTtW6wD0GfDndg2IMUTkwY5b/9H/
	On5ywfDv4Qa5LuPW69a3RsP/d/l6aqld936NT3EA2DA6JOiIrVLX488CWra7JH6MHfgTjjC7yaS
	UyQIWNKBkWGkUdDLUHklgOdws+bp4e+wE34VKFk5u1xiPHWAapy7lR+ak0FoF7KBiquYsKClQbQ
	Mwxcwu5/AL6zAJOebllRD6PCwZ51NQHM13C6CS/AMd3YK+rVkWz9ZRcAd1kpsxPWzhDWiI7K8Ky
	jnzueALs8570q8Gf1qI/bJkj4TBi+PpCAfd5QQOoTQq0+RkIYn2FRdl89k0BT1SinLEjxbYSVZR
	AvbZiQ5XKHuOSCiPRahESM7Fe3mmmwSfwVLkxplYbi92iChrRmpq627ungtP/OPbQ0gp8OKSwp6
	0QT8pRlmZvC5D0e01FiS51TT1Iy0RHEaJzc1n3jTwAqtixPPRhhvVWYTc8RunMyvVET/cqyUB7F
	6m2bffkqaBfnt15WMFLErjRf5C9/VkNEDYEUiJxnc2WVLKjWpIGS7KYBrV9xsJqdpGaF6NdDXuP
	VDIn7hjBHPELXCYkQ9Jewr9bfvRuzCJ5O0GTar7iMMsxfnjFu2ss=
X-Received: by 2002:a05:600c:34cb:b0:4bd:8f9e:f225 with SMTP id 5b1f17b1804b1-4bd9df4bd02mr90312505e9.2.1797596754373;
        Fri, 18 Dec 2026 04:25:54 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:54 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 29/51] ceph: keep the position of a cap iteration when a cap is moved
Date: Fri, 18 Dec 2026 13:25:03 +0100
Message-ID: <20261218122526.3429257-30-max.kellermann@ionos.com>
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

ceph_iterate_session_caps() keeps its position in the session's cap
list through the current cap while it calls the callback without
s_cap_lock.  When a forwarded async create is sent, __do_request()
moves the auth cap of the new inode to the new session, and if that is
the current cap of an iteration over the old session, the iteration
continues in the list of the new session, or from a cap that the new
session has freed meanwhile.

Leave a cursor in the old list at the position of the moved cap, and
let the iteration continue from there.

Fixes: 0006164589ec ("ceph: update the auth cap when the async create req is forwarded")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/caps.c       |  2 +-
 fs/ceph/mds_client.c | 18 ++++++++++++++++--
 fs/ceph/mds_client.h |  1 +
 3 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 84b100f6f614..4956d22cfb8a 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -930,7 +930,7 @@ static void __touch_cap(struct ceph_inode_info *ci, struct ceph_cap *cap)
 		return;
 
 	spin_lock(&s->s_cap_lock);
-	if (!s->s_cap_iterator) {
+	if (!s->s_cap_iterator && list_empty(&s->s_cap_iter_cursor)) {
 		doutc(cl, "%p %llx.%llx cap %p mds%d\n", inode,
 		      ceph_vinop(inode), cap, s->s_mds);
 		list_move_tail(&cap->session_caps, &s->s_caps);
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index f82abbb5572b..e84709ed8a1d 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1170,6 +1170,7 @@ static struct ceph_mds_session *register_session(struct ceph_mds_client *mdsc,
 
 	spin_lock_init(&s->s_cap_lock);
 	INIT_LIST_HEAD(&s->s_caps);
+	INIT_LIST_HEAD(&s->s_cap_iter_cursor);
 	refcount_set(&s->s_ref, 1);
 	INIT_LIST_HEAD(&s->s_waiting);
 	INIT_LIST_HEAD(&s->s_unsafe);
@@ -2038,8 +2039,15 @@ int ceph_iterate_session_caps(struct ceph_mds_session *session,
 		last_inode = inode;
 
 		spin_lock(&session->s_cap_lock);
-		p = p->next;
-		if (ceph_cap_is_removed(cap)) {
+		if (list_empty(&session->s_cap_iter_cursor)) {
+			p = p->next;
+		} else {
+			/* moved to another session */
+			p = session->s_cap_iter_cursor.next;
+			list_del_init(&session->s_cap_iter_cursor);
+			cap = NULL;
+		}
+		if (cap && ceph_cap_is_removed(cap)) {
 			doutc(cl, "finishing cap %p removal\n", cap);
 			BUG_ON(cap->session != session);
 			cap->session = NULL;
@@ -3787,6 +3795,12 @@ static void move_async_create_auth_cap(struct inode *inode,
 		/* Remove the auth cap from old session */
 		spin_lock(&cap->session->s_cap_lock);
 		cap->session->s_nr_caps--;
+		/* keep the position of an iteration */
+		if (cap->session->s_cap_iterator == cap) {
+			list_add(&cap->session->s_cap_iter_cursor,
+				 &cap->session_caps);
+			cap->session->s_cap_iterator = NULL;
+		}
 		list_del_init(&cap->session_caps);
 		spin_unlock(&cap->session->s_cap_lock);
 
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index e2f1791727dd..b4c6998200e7 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -281,6 +281,7 @@ struct ceph_mds_session {
 	refcount_t        s_ref;
 	struct list_head  s_caps;     /* all caps issued by this session */
 	struct ceph_cap  *s_cap_iterator;
+	struct list_head  s_cap_iter_cursor; /* in s_caps if it moved */
 	bool              s_caps_removed; /* by a teardown: add none */
 	int               s_nr_caps;
 	int               s_num_cap_releases;
-- 
2.53.0


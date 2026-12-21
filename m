Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839576;
	b=NJzVBvlprU0nCmsI6cWIXFOTTFofgt1cO60xQWCbse+MeGjFGHpXu7Utgj3fDr28POjT
	 qdoI4ZIAtDmSkgWwjjgRCM7kn8xgxKSlTT4agJJatseiOB3uYSFPx5ehiDAYpxJazpcoc
	 dKyW3VwzlZTSu4ebPmFU+sadKgE2pbmPYV9pSvcL75RnJ7I20XRMKpGHWTtT2VrwZfbSP
	 sdV8nAsRfjssvHF1+dva7hlUYNK0cFVg7kAtqVtGh4p467kqOLelzAC1Wa+S2C5NMieRX
	 OevstCJHk9nCZw3hmWF056V73MBiJkoKB1CF7NAfqRnNZARSTPwYHwyJSP9qiMNCoBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RB8cYy8itpddCD40Wk8cc1YaCWg3jSaq+IHsbKMPZWs=;
	b=rBp9CStVfDLvkiisgBnEoR5KddKCyBFCxLQAxIG4xG2OKrXbCCF4VSOxAFDCknQnzIAw
	 JA/3L7ATec0iLmGNQvnaOSZmYOP2KiV+aFuk7KF+RFI+wBKIL9jEhB3GwQPz+kmRebmTe
	 tR5hRj9hutWmiiX19MjfCTKl6ollcgFubjLUynt2O02kAilEbr9jlF2A4wlq+C1zCYaH7
	 BDmVznRupC/il0U+F2m0x1q863fkJUkjcB0M8QUTN9iK0jFqOWeh1CpE2MET4qEY1er23
	 h9Nl3+jL1HzuvMRuuNEaw+QDR6uCLkABtyOGZShfs7qDQALzahlKzI6Ld+APPS9teXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=coXS+oWJ;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902A260710DE
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 902A260710DE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=coXS+oWJ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so665301f8f.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839574; x=1798444374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RB8cYy8itpddCD40Wk8cc1YaCWg3jSaq+IHsbKMPZWs=;
        b=coXS+oWJ6ztcSJBA9Cnw5iOLHAUYWBCcYkZukBBISekTn5EM35RxkQAqmiLj5qU/g+
         ndWlQqOZqEvNb215WMSdGzEE8TLOuhhe75hmh4P8Kc3oYl7YN8sBIGaivroiUnKjQLMH
         TvkxLOH/K3OYxJ+8Mra6Jxs25MfGtlxGjBs38aAhnmP2ddxi1/gf0kGUcP4iI4iYBGsJ
         gUyJpOx67MjBypqn4lQwJo6qRvZmp++kakjwRUQaQmACAGfur8SIoxzARlOaDHI2XEiO
         PcwrWAvpZWJufTBP6sgl6464yEYw165Qgrnp2rSyLELGF3FgjNS/WEW0m3fJhBKjwqF2
         SueA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839574; x=1798444374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RB8cYy8itpddCD40Wk8cc1YaCWg3jSaq+IHsbKMPZWs=;
        b=o76kSHDalUNTFaOEZ6OCcoeDSbO8TkCs49WMq+TZLk9kDfh1cFZeMV1Li0IIv+bBP8
         FM86EC544qyC7wzTmPH37QPtWxBgYsqiW/Tu77sdYA8tjl1y9HLJmzKGG8qAX5vL8tjn
         QePutOM5WSEC4Rzmtb1gPuzmQnrU4pDLpNU5oNzM2YbRwmCZ7k8s0O9rHAESmonB/8mP
         +/3rx7hUwdA/P5qH1GJN6p3RncqfJW7B+2La5fmz8VnZxSoxCXsnqxV7JbIJ41efnDfQ
         sTFMeFwZ5COB4g89G1c5L/LMLKCzbwqH1Nixh+GlEtez2VY1HQh9m7jXXKMn3r4GvuUG
         CR9Q==
X-Forwarded-Encrypted: i=1; AL+hErEhVF1bBuNGStvxERDk6+M+1xo83gBVpkZ525e5hJpSVuNr9G/iHjq91iMlueK629uB90I+swc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8aHbA2/M6daHc8w/IXhbT9xlleeidQyPg6tsxf+8tG+gcIcEI
	I9HjTd7woL5GTJhINxUGTkihL50gT+lSv0gdOiDh8U4Bb5sDUQ+Ri70CFGmpqdwB2so=
X-Gm-Gg: AZFdTZdkRomyFp4YJVmLrJ1nKcmMFr06ac/MZWPNSnjSDKTYqsy/5kaCFttPaDbnYHR
	PvtlpwBCprhPO4yGUAG3TuSG9ynUoO/K9qQfWNA+fWbeoC5qto1ZIzLe3KgfbHlaGYVDUcBF4s5
	hBGFdGFoOC/ttxuWkOhNfmsRiMi+juf5OPMJxHScS/tqO5uTS4HkSY2rSHAKe+xzkdKWi1/61gS
	/1tlsqoR8/8tfEyOzvTBRt2viapvAtCBolIq0Zkq1EneHJNTnDTfrJdI+f3xeDKd7xjZGi7OFoP
	uDpV2RatWv2YBpYTsDZXn3z73xcm72+pQFTg4D3ri5J33WYhvXhuPrkMHHlFUP5Sa7AcgK3kUhL
	JXiqfz9GKldW0srQlW2Gwotqj89Tx9+TsymX45uJhm0S5nAjzwNFxW8KD23oE8whWjf4BzIlcqP
	7TQBtiDsiKyewM77cqZF+/OSHKezuHKDxogOdJjVNDp6c/N0Sz85P93vVKcP/bputlv2yT2KMWH
	ozAJ81vCl2DEZzNOTt34HxOIZDFY6hXeLflOgHI+iBwzL56F4Ex/Sd7pQcNqPHml+Zsr973XiQn
	uUgSRsP8QMC1gsbkw8hhsp706Ka7smh9sFX8VqEjENAH1v+GT8RgOY9tfsOaOUptCGTRI6uAaNX
	LOgISEgC3JhxXuV2jJhKN9PrRhSq9yfj8clYC+w5WCeWuRaDurg==
X-Received: by 2002:a05:6000:5ca:b0:4a7:a8f:5297 with SMTP id ffacd0b85a97d-4ee52caea75mr14092563f8f.19.1797839574044;
        Sun, 20 Dec 2026 23:52:54 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:53 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 40/64] ceph: keep the position of a cap iteration when a cap is moved
Date: Mon, 21 Dec 2026 08:51:45 +0100
Message-ID: <20261221075220.308494-41-max.kellermann@ionos.com>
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
index a367215bb8e0..6d2255bf37e3 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -932,7 +932,7 @@ static void __touch_cap(struct ceph_inode_info *ci, struct ceph_cap *cap)
 		return;
 
 	spin_lock(&s->s_cap_lock);
-	if (!s->s_cap_iterator) {
+	if (!s->s_cap_iterator && list_empty(&s->s_cap_iter_cursor)) {
 		doutc(cl, "%p %llx.%llx cap %p mds%d\n", inode,
 		      ceph_vinop(inode), cap, s->s_mds);
 		list_move_tail(&cap->session_caps, &s->s_caps);
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index a9e712ad8292..c9ebdeba0595 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1181,6 +1181,7 @@ static struct ceph_mds_session *register_session(struct ceph_mds_client *mdsc,
 
 	spin_lock_init(&s->s_cap_lock);
 	INIT_LIST_HEAD(&s->s_caps);
+	INIT_LIST_HEAD(&s->s_cap_iter_cursor);
 	refcount_set(&s->s_ref, 1);
 	INIT_LIST_HEAD(&s->s_waiting);
 	INIT_LIST_HEAD(&s->s_unsafe);
@@ -2049,8 +2050,15 @@ int ceph_iterate_session_caps(struct ceph_mds_session *session,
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
@@ -3798,6 +3806,12 @@ static void move_async_create_auth_cap(struct inode *inode,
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
index 2540666218c2..de27a9118507 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -284,6 +284,7 @@ struct ceph_mds_session {
 	refcount_t        s_ref;
 	struct list_head  s_caps;     /* all caps issued by this session */
 	struct ceph_cap  *s_cap_iterator;
+	struct list_head  s_cap_iter_cursor; /* in s_caps if it moved */
 	bool              s_caps_removed; /* by a teardown: add none */
 	int               s_nr_caps;
 	int               s_num_cap_releases;
-- 
2.53.0


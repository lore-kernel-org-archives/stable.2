Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596749;
	b=z2eFIMnkwSX0M+I9Q98YMh1DzB85ThP3/pxJT4ZuL2H0MHcLRiCw6sZjXlJjIGbwyIu1
	 iujtjgihrQKeQaxZxjkrezWkIQUaa/KUtz2cJPqQpib+N/E4hydN0y/yOibdjcjB+wx6F
	 EZLfQ7LjbEvVjJ4KSx5QaDy42NzPo3lUHLXO8baaiDbIUS5+Jp+2oO3+WmE7tBV9TAvqu
	 RfXMEPDMeySFTtfJ8Cy2uXQO2Z8p7Bo0Ewwiq4iFRjefPmaKgoJPEfDCgrV8iH769p3YG
	 XT7JsjdSQZCmFBfKNsbbSP7aXv7xJyD0G+MGwPXTr7/CVALytRqITanCdy8Gf4/62/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jLo9GJ4MKt2noqI/tVmeDdg/Qfx8fo3cgVYfTvP7Lzk=;
	b=ahv/+YXmfJg+4FjH8geBlPAZxFLvrfLQb9dUcI1SwTVigYi+rHZKC62F3JzFY76vIWsx
	 76C1PZxnjiQp3RawG5t3yGDNLwysJmMlhfKRb5fF5wgHRVJRULllyRv+g58zN4XHEV/1d
	 oks1D9XI5Y5FXDy7NS2FmMVlNe3W0xqwVxuaUC12lmcy6ebD3l+aGjE/ViDq8hpngSbFL
	 vJnimjO+nUPBps78V40dpO0B22KAKLyY60w4O5QJ4HRhkAvPXdKEJAitFePqTol99OOcI
	 vCvIp9pSGLRR6tBOgxnk9nNfJS3HVjuwVVLNOcQ2dIX0N7SryMZDPXPcO9jCsKK68Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=cG18O2Oy;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A10606B89C
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A10606B89C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=cG18O2Oy
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso1097478f8f.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596747; x=1798201547; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jLo9GJ4MKt2noqI/tVmeDdg/Qfx8fo3cgVYfTvP7Lzk=;
        b=cG18O2Oy3gC5kZw1d2QnCnPSqzdi3aHdxD7t9GjUkNl+49+34EFv6ESUfjS6o3d7vU
         M4p2YK1+dpVm68ogBRh5/TLzqMhYk4ZehrJ8gitxbubBiuU1R/UCDNHWkxOviTdZs51B
         V1cnTlLIiFvtrEPW61B0LWFBEj+WYlPPDt71FkztoWp0+jNF8hpsRXHn3oSzByCLKMqR
         1wuyxSLnaLXlYdVeUEOu2wSfMobQ63OL24MWJ6VeEQwvJguR7fAMnte2ytZpjqjPsqIY
         iuTAfH2Tz8db/Xe3w2A+Y06OcdDyDd1sKpYHgmoVA//1FM0jfgylqUfimgMeuGDWHxxg
         ZNcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596747; x=1798201547;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jLo9GJ4MKt2noqI/tVmeDdg/Qfx8fo3cgVYfTvP7Lzk=;
        b=2VTSZhywLO3z1DDxNvHTPdgRJ+AZ87DzK3+1qrN0bGyQr4FBbVPfPh8rxseMoOZBN5
         LDMP+UEBFhwMz0dP0/X5/ECwGYynwQ0YxzRD8FPNMAbZhe6gQYrQB3pbAkq45earv6yq
         YEA3MX0Ikriaee5eOqgM7D9kEZUbqhKofOkX7RgNbgZiUA7R4zPvfnGCOa6a6/53vM3D
         iKzoU7fi4o0kGcOgtj6xqTVLrKDxxr2pspgOMAsCJi431wToeA9MRPBtSDMFGYHr21j7
         EC/okOtKpYTN4tu+v2nKbrl9Pu2qf51u7I4fdowefGjfxTWea6EF6sGD10i+Z68PDiIW
         D96w==
X-Forwarded-Encrypted: i=1; AL+hErH4Ow8HrqRRhed6nRLRcpK1MUD9yCJgx9c3GguJzGdfPU6Pu4RFFs1Fso9uYU5RqJLlgGf12Rc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2ZXbgNQQjlNQrxRLwpX6efJzuDl8DMQGBVdASnfSg9PmcoQwR
	x7qdANxIxXn6qxoSMc+tbg6TRCNeOBWALGqX492IUfNHE7JGtj7zHZvPXLx+yLnyz9g=
X-Gm-Gg: AZFdTZcRQyOVDJScsRHFkKx/qTRgMFWjZBH5GObsLemO4ok0MxaNxiFCvEWZfJIQtuA
	NwVsHWIV0B4ivz7wBlkXLkPgy1dXQNS2pjA7A0sQNw7B7n8qxMHQkp/wCajUUhm14mU0ViZfFce
	WEgUyxXCBaGgEhidHf/Hjqt0IaMqLNvJ2aS/7EKoGzKLlSxQk+nqXOJ6caxtBzo85qqDKYmGstx
	6xFYa5MVucOhw4WR0CaTOtX73Xdal4RPUgRXm+L2T1oGZkfFgbBbRsKsVfed9uaLXab8+R6k0w1
	xkHVxFAEwQzUBAj7W3Cj2DNUxXjUSdd5RP7hjIPr+A/1X6rHVu+6BwRtwaF7hlYc1Qx+wsQr6KP
	7uKmFfII91GC9cqmg+ZKOQR+wIQj1L0jxcTMomdnymnl9nYkHItnRPolZKYu9G0tn6ovI8xFlKj
	zMy4nPM/4CmZz91aWQs0kcl0wIi+FmCa9IfC1jaAlrVbxTYxh8FcOqnF5aq75nHscprF1sL2jgc
	Mzf1mfZ+IoSx1bSYcPraTa/d0yRQFZiDWbq962gq9ZEbZ0QlH5iLz6IW2ET3lONF1F+YrRunSMJ
	m7ni40nqqNJkmeAmz0cMhSWelAm3/sRvF0+v38h7Ksm0kNZRGi/u1u5sIDHQ4H7j5qKWQ8ExiY3
	e2KtRETbmEkhOSSigEkJrqrMYNgUzJV16DTnrYC4xDaDLlDNdUbs=
X-Received: by 2002:a05:600c:524d:b0:4bc:1564:93f6 with SMTP id 5b1f17b1804b1-4bd9e13a7ccmr89143965e9.35.1797596747413;
        Fri, 18 Dec 2026 04:25:47 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:47 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 19/51] ceph: drop cap messages of sessions that were torn down
Date: Fri, 18 Dec 2026 13:24:53 +0100
Message-ID: <20261218122526.3429257-20-max.kellermann@ionos.com>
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

mds_dispatch() checks that the session is registered, but
ceph_handle_caps() takes s_mutex only after decoding the message and
looking up the inode.  If ceph_mdsc_close_sessions() tears the session
down in between, it has already removed the session's caps, and e.g.
an IMPORT then adds a new cap to the dead session.  The cap does not
pin the session, which may be freed while the cap still points to it.
The same happens if the session is rejected meanwhile: handle_session()
removes its caps, and ceph_mdsc_force_umount() later unregisters the
rejected session without removing its caps again.

Check under s_mutex that the session is still registered and neither
closed nor rejected, like handle_reply() checks the registration, and
drop the message otherwise.

Fixes: fcff415c9421 ("ceph: handle CEPH_SESSION_REJECT message")
Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/caps.c       |  6 ++++++
 fs/ceph/mds_client.c | 19 +++++++++++++++++++
 fs/ceph/mds_client.h |  2 ++
 3 files changed, 27 insertions(+)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 83d98c6d27d5..2302cef28c70 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -4908,6 +4908,12 @@ void ceph_handle_caps(struct ceph_mds_session *session,
 
 	mutex_lock(&session->s_mutex);
 
+	/* the session may have been torn down, closed or rejected */
+	if (!ceph_mdsc_session_alive(mdsc, session)) {
+		doutc(cl, " mds%d session is gone\n", session->s_mds);
+		goto done;
+	}
+
 	if (!inode) {
 		doutc(cl, " i don't have ino %llx\n", vino.ino);
 
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 85512a9a5d23..eda5b6c53ee6 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1099,6 +1099,25 @@ static int __verify_registered_session(struct ceph_mds_client *mdsc,
 	return 0;
 }
 
+/*
+ * Called under s_mutex: whether the session still has its caps.  Its
+ * teardown, CLOSE and REJECT remove them under s_mutex.
+ */
+bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
+			     struct ceph_mds_session *s)
+{
+	bool alive;
+
+	lockdep_assert_held(&s->s_mutex);
+
+	mutex_lock(&mdsc->mutex);
+	alive = __verify_registered_session(mdsc, s) == 0 &&
+		s->s_state != CEPH_MDS_SESSION_CLOSED &&
+		s->s_state != CEPH_MDS_SESSION_REJECTED;
+	mutex_unlock(&mdsc->mutex);
+	return alive;
+}
+
 /*
  * create+register a new session for given mds.
  * called under mdsc->mutex.
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 030238d3e62e..a1bf966b1aff 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -634,6 +634,8 @@ int ceph_mdsc_wait_for_reset(struct ceph_mds_client *mdsc);
 
 extern int ceph_mdsc_init(struct ceph_fs_client *fsc);
 extern void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc);
+extern bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
+				    struct ceph_mds_session *s);
 extern void ceph_mdsc_force_umount(struct ceph_mds_client *mdsc);
 extern void ceph_mdsc_destroy(struct ceph_fs_client *fsc);
 
-- 
2.53.0


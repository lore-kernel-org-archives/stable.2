Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839576;
	b=b5g6CemdD6HaQwQjvYSi3Ko1lvYLfQCMO8WsmsCeeeRBMgchxifdI018kBXFutf0ArpN
	 VjGeHwauTGwMqOVEoq9xJwqeZDCiptbziueAGV+cyfC08R97yBLAQFCjHzjUeYCwo0j6B
	 4DJStVPaPExqs/MHeo/QDFqAmzhqgN5z0Y17HpmbnxwnowMmoiKg7PRrefNzkSaBl2LYR
	 paNIcK6Fe1YFbfGoPYMItPVWO6F6PVycsr7YoHH+LX+DOppKPCkre355p154FAGur0Q8j
	 ba3RVNGPGTfdzv5v9NsQLHRoV+bGCCwhMCsbJCCwq7PoKJKtV/wRgH4/rawVGE7I4Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oQSi3k6cvWYk0I+fKXW5XXGi8VgII+xCOLqJwsJ+Kj0=;
	b=Wvx3kkV+B2DkwzIEElLkpegT4/92Lb6qL0BkDXldXoTlMlxhB+mDMvN3Qs750VAOtg5z
	 2a9eRHOMMZduS5Zaw7oRY8717EdeVVzK2GKlQRW9k71r6cRHcYv9OT+7v/rMv7l3n4QQI
	 fZba6WWAnlnOs1F+SvzPr/wgtjtY2Xcwh/Aph0hxxKgnRns0H9Qbd0NmloBbPUwIzFPEC
	 isNH6wyf020TqwnCwwxGI3k3mHOMOJrdGWar2QdC4kF5laWxVteTWfjj3XqKyefntcakh
	 zaNk5JCePXhIfswOW/5Sa0nkffod1crIk0VYcMsE642DcmA7CkLgrwYs9+rYO4j3tlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="AZperx5/";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3245660710F7
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3245660710F7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=AZperx5/
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1706895f8f.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839575; x=1798444375; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oQSi3k6cvWYk0I+fKXW5XXGi8VgII+xCOLqJwsJ+Kj0=;
        b=AZperx5/ifLjv2LHmolsZk7P2eaZo2OP8WDKXWqUkMHfN7RCBd4t04AnrDKD+gHSva
         VTVU5Y1W3NOCrCvHOQaSk31sRrYPyRZXd0Dlu2GGK+zp7jYAbdrfAbcMr+2tNHYdGivP
         Lf8uMpio7DZq40S63tA8AkXbxCkiQxRn53Eoi6/HX/dL86DEmVJDTDbcMwNA8eScGyiI
         oMp9ptxtbZ0g7m7j89PzmRpOcJ1seIHXVkfMPfi+1j+wisvdSHuw9xM2c08eqsJLuOw5
         gvOHlOSwlpjpUcZPqV+EZ5J/8dqViBVyr1t/DdFd4p0uIyxXzhXGZ6SD50M8ZDFfH5ZY
         81Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839575; x=1798444375;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oQSi3k6cvWYk0I+fKXW5XXGi8VgII+xCOLqJwsJ+Kj0=;
        b=0y3UTcqA1TuaDk0am1JaeMY/HBGF2W8bs8CZ4G9MvSF2fzRXAEXB6SaeyIwpUPOR0m
         j5t5Phclh4KisIq2Lo/Dykyk08tX9+HmdEi1y61hqJ6/Ca39K9wxVhGSrIr50YITbanp
         Dh4HIdkaCSbLB97ajoIfKSH4/s12B0BF3IbKazt8VZ27UvsFCZloD95f7OMmYj+91vDM
         cLQUOnnTHj9UPhhMr+y17oz9AKYMcr5IGLD6EAIXjoIkCTUVH4h2xPodlVwGCIegyoa/
         qkGXc+NimeHMF5/nG6bDNc3/6+eR2Z9Ml9OnMsLLq7oenJ+mBdSQamy7tbOVI1h1H0QF
         KQ9g==
X-Forwarded-Encrypted: i=1; AL+hErE323Oe48QySceSPpTfEP8Gou7Z5iEnriyC1iVMG13RGb9mwu3HqxezFj/vDwc4JDYI348wpps=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAgz4hwfhB7Fk/gwNJGxH3sVChE8FjLLHw+mhXYpePTAzL2qqE
	UeoYqAsjDyqeBtaojusESuTyF2c9k7RU+4tK6JBWgQh1o2/W2pNbl8GoGzMOvJjD8kcIzv4o/dI
	XLYthuNA=
X-Gm-Gg: AZFdTZfVPyRQVLhPpZZHyB2ayklfi9fG0BHO2FnOdWSlULWvwJYgYhW/6PQYtcKOma/
	+QR8tsy+0UUnB3P23guJkH8XjHnuS/JaD3w+Y52HB7d2kmuGfbPNDaYGj8ZWMB1yjeRT6OjZcnY
	H5PWOy52PAbHz71Tw2oPV2ZDLZnQR2QtN/bviZbTeMwrr9GZ6WMj97nAF9fPPM3jcVCgDfLG+BO
	2nmJhcYqjX4OHBT4r9p+qGaJa8xy6D5zAzIU6gQAcRdZYGPphXELKgwB3Z5FQJaSQA0EXktogQ4
	6uSuWo9UMEuGj0agHhGjlrXWMQ4rb/JZOQFWdb1n2NpFiltgYhu2jpQooCDIAAsHdPNRbB2Om0G
	eSQhPocy8+cG/kfJtwD80hyI6HbuFfWvgXMBP0/gSN5m6ogI1BwxEWCGvBIHI8BqsgUkBo6IPQN
	qkFEgIYPhMIX4Skqt5Wojrv+peUL0vdHkDkVAfJ6RMUWKXg+iiBbtUetsxbKXcZjMUNjHZaEqeK
	fEROR/pfzrBpl6zwVDFQY3MStTfvGuzZ79q5L0GBInOhcXss47c5lc+btySmfLln0B+DZgXZkbC
	vtv/cR5RlQ3ESNVxAFCHHXtxjNYBbVsAB6Jmcu1iu66LtiKNBKuIJfJWO9TOkonMOT4YgHInz6U
	UFo99XIo2nbIWPVgBjNyD+6WvoM5UL8ab1YuTANmdn6iX5arjVQ==
X-Received: by 2002:a05:6000:981:b0:4ef:d1ec:db47 with SMTP id ffacd0b85a97d-4efd1ecdc16mr2863371f8f.13.1797839574700;
        Sun, 20 Dec 2026 23:52:54 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:54 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 41/64] ceph: take a reference to the session of an async create
Date: Mon, 21 Dec 2026 08:51:46 +0100
Message-ID: <20261221075220.308494-42-max.kellermann@ionos.com>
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

ceph_finish_async_create() passes req->r_session to ceph_fill_inode()
without holding mdsc->mutex.  If the request is forwarded meanwhile,
handle_forward() puts that session and __do_request() replaces it, so
the new cap may be added to NULL or to a session that is gone.

Take a reference to the session under mdsc->mutex.  If the request has
none, it failed already; fail the creation then.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 11aaf529727c..9c498fba16ec 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -687,6 +687,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	struct ceph_string *pool_ns;
 	struct ceph_mds_client *mdsc = ceph_sb_to_mdsc(dir->i_sb);
 	struct ceph_client *cl = mdsc->fsc->client;
+	struct ceph_mds_session *session;
 	struct ceph_vino vino = { .ino = req->r_deleg_ino,
 				  .snap = CEPH_NOSNAP };
 
@@ -744,10 +745,22 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		iinfo.pool_ns_data = pool_ns->str;
 	}
 
-	down_read(&mdsc->snap_rwsem);
-	ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, req->r_session,
-			      req->r_fmode, NULL);
-	up_read(&mdsc->snap_rwsem);
+	/* handle_forward() may replace it */
+	mutex_lock(&mdsc->mutex);
+	session = req->r_session;
+	if (session)
+		ceph_get_mds_session(session);
+	mutex_unlock(&mdsc->mutex);
+
+	if (!session) {
+		/* the request failed meanwhile */
+		ret = -EIO;
+	} else {
+		down_read(&mdsc->snap_rwsem);
+		ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, session,
+				      req->r_fmode, NULL);
+		up_read(&mdsc->snap_rwsem);
+	}
 	if (ret) {
 		doutc(cl, "failed to fill inode: %d\n", ret);
 		ceph_dir_clear_complete(dir);
@@ -786,6 +799,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 
 	/* forwarded meanwhile? */
 	ceph_mdsc_resend_async_create(mdsc, req);
+	ceph_put_mds_session(session);
 
 	if (!ret)
 		ret = finish_open(file, dentry, ceph_open);
-- 
2.53.0


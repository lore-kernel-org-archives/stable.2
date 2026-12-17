Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526821;
	b=Kv3gKTOJ0g2uCfwP2Av+smuWVcUZGcYm3hfDFjDWugYRFk4rPYd1gt76y34CsAVEODso
	 v8btxQ7L8yQCvIRgWhFul7aXSpqSltRC2GTqw+6mzwHn0zyB8k5NloF41UpBeUl+dX21C
	 b/l3iioVblDTQZZQ1dD1C4Inx1sI7MjdmuYmqj7g03R+P8B2eekv/qaY3PkIJfJhZgKEd
	 a6xxlavjmJzDeLjDDRsJ2XkvsCFIg+oC0A+sG78NZSbsgxNeiNQPtUTb375TLnNjvLvHz
	 ObmkYbbY9ePzvz/ECBVSJd3QMyCQPI4TO4XdurFA0QuZscjNVReuQht99KS3/2Rs7ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fE2y3t7SKC66O7GKUxQrcH4sDQL6XPUFLNJg0wX/Eco=;
	b=UDNGZXR3Vvb+k7JHex4N5F1vVLTkHdWYU5N4JdoygTFRxqedgrlV9AjT8pGjNjQgFDf7
	 nkHC8babQP8yUqDGhhGftvUOoiKa78ut6azuzc21of3NYlBbnidQvGftMP1LZwnkhAu38
	 xHQyxImyBG0mn9utdzyXJ3eMj1WX5i3hWpRtObvVArvOOAQSdObOanIzsbis/65zi0RPV
	 pvHDxsidlktXS6Ct/04yRFoAfZGRao6GlXztGcCAHzYDUxwgZwX8MrDp01MwsEuqGqk6o
	 vRWpeD1ZE5pVHOUUP2sinOVaehdjAceS/bBk3jb6E8St2iogmd06uywLxzW1YHDoCjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LEUhl1wM;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD69606AFD7
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FD69606AFD7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LEUhl1wM
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so800316f8f.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526819; x=1798131619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fE2y3t7SKC66O7GKUxQrcH4sDQL6XPUFLNJg0wX/Eco=;
        b=LEUhl1wM/TrP1lhSuyXjzefyvwwLkJ2/Q+35YvS4ffOpd/0R+z/0ArVlQyWe2ihNW2
         d4N6edY3W7qoTjsMAgT6gilp8VH7uUhNq9Cc1+FRxYTxc4J2vSjihlPjDEHPxuTO5qd8
         Exx12/PuHJPsyNfAvlQqLlxaXur0DLmbgLcgRLflTz7ofwPDfS1VxkAR22lHLtog7KkY
         GERaHTj5HVjTq5XGLM6wszA8R/vHabpgwOADZq0azjY+mTgvtGLw/+EG740PsA+7i3NE
         4jmFLWJqo7SJ/Fc9ny1FTHb02OWoItYHirbfshl9HvudEpwzUjsi+mzBqbQk5RlMUUlI
         HhnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526819; x=1798131619;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fE2y3t7SKC66O7GKUxQrcH4sDQL6XPUFLNJg0wX/Eco=;
        b=EWZY/bdrZ/AZ+uM7H6dxcKMBTz95MX5JsnAGpQAYwG83uTRpp+u8G2Ez2Fy3OXrKqM
         1IUibIPqqw/m1RwWk+Aexdn3YxBO5vciG71CDpnPCp4tnvfLrAHcsJgfLESip+tuG8OE
         wP19O49b901EQXpZ8U8Alkfpa6+Q1WE17rCt1wit898J6b8o7fB15PXSqW0TNHxkXAz/
         yna2UA5A/giCbd3QyQzg/DAzIUei+L6WZ5NBGnOotcFFJwvhOteWwM5jsKqnsY75vWtt
         kUj0YgHfCUao3PgB5BntkZAT0SW1yTbfQpm3lTpo3pS58lQ/I3CLdPqilg5FFgji0iF7
         Jvqg==
X-Forwarded-Encrypted: i=1; AL+hErFCQZf2lmCn5M2ypjVCA2aOhG+iWGNLPk7tFUZVabKoQvJ8BKPLwyseyISJAHM+8TDO18APNkA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFB/lTphciKOunfGrbdgJ6dmJH8nihOiXvrKV442+2RXoJz7mSb
	1Hi0jIO9/dmf9s9ddqgdb6cZftpp9CkCd+4NQdhZFTsMab6W/TJnkWJDlYw/OSI+dXU=
X-Gm-Gg: AZFdTZd4oakHUSnkFtNcZWahHGk4YRJLdnb/6ktzuVl4u5arOoNS99gz//NpvFmkgT3
	02SfjYVqrP3grsU/tk4pOiHCJOsdPn/EHXIBWpY5tc8IVLWUzs+pwq55zGsDXRx414bRC6Jpgzq
	ud40q7QReHNVdk9KYshIqPLRbe85kakE3bEcDm+W424UXi1z5S/Fm8AVQa5fyzbDCz5yRPgZ+hm
	2VMHaRVe0wRvYXVX9o78H12FmnJ4RrubRZQWwyYn+BFXODdYLtTJNKo4gUrWiAjtpXUw21tWJOf
	FiAzzWNX13wMNSh/OUBCv9JmLYXAqlsW9WeetVJmIwZSFp7Pl9BAIhkowv7o6Dlt0b4226/PXyL
	Snv3tRCljSlAi91HUkxPZXIAUxy+2Iz5RfMLJsY1+Zo+Uvf584PcDyC96J2zFwNd/K5hr4LXQT4
	BvNVzCyvkvmKW/HxKEBYhkOgJ/rTG0BWK92PvvxlAMcxVEcjvZ3F7CaanOcXtdqLxH4bhw/ntgK
	t5uZNpLgLnansQxb+W6p4OUfN219VEHWpYPTWuOxfPI8R8wAa46fyCN2mS5V7Q97FEwycWnlrjg
	m7F7cC6Fh1B9T7LnaR01r35qmENfrzQ8vJ1b+v6MNZJTOnnwVpL3uyN3WxzIlKeLVlkSEe+e0w0
	ubg9v0w9D4SIyyMHHkzJe4gjJ01klSmFsTY3eivx6Y5ZqQBe+k10=
X-Received: by 2002:a05:6000:2c05:b0:4d3:82e4:74b9 with SMTP id ffacd0b85a97d-4ec2001b1cdmr4874999f8f.39.1797526819549;
        Thu, 17 Dec 2026 09:00:19 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:19 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 18/43] ceph: ignore stale OPEN replies
Date: Thu, 17 Dec 2026 17:59:30 +0100
Message-ID: <20261217165956.2732454-19-max.kellermann@ionos.com>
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

handle_session() marks the session open on any OPEN reply that is not
a duplicate, even if the session was torn down and unregistered,
closed or rejected meanwhile, or is restarting, and wakes its
requests.

Accept it only for a registered session that is opening, reconnecting
or closing, and check and change the state under mdsc->mutex.  The
authorization info, TTL and features of the session are still updated
before that.  A later patch relies on this to admit caps again only
after a valid OPEN reply.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index ccc7ee162fab..71778ed6387e 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4576,6 +4576,23 @@ static int __decode_session_metadata(void **p, void *end,
 	return -1;
 }
 
+/*
+ * Called under s_mutex and mdsc->mutex: whether an OPEN reply is
+ * expected, i.e. the session is registered and opening, reconnecting or
+ * closing.
+ */
+static bool __session_open_expected(struct ceph_mds_client *mdsc,
+				    struct ceph_mds_session *s)
+{
+	lockdep_assert_held(&s->s_mutex);
+	lockdep_assert_held(&mdsc->mutex);
+
+	return (s->s_state == CEPH_MDS_SESSION_OPENING ||
+		s->s_state == CEPH_MDS_SESSION_RECONNECTING ||
+		s->s_state == CEPH_MDS_SESSION_CLOSING) &&
+	       !__verify_registered_session(mdsc, s);
+}
+
 /*
  * handle a mds session control message
  */
@@ -4782,7 +4799,15 @@ static void handle_session(struct ceph_mds_session *session,
 			pr_notice_client(cl, "mds%d is already opened\n",
 					 session->s_mds);
 		} else {
+			mutex_lock(&mdsc->mutex);
+			if (!__session_open_expected(mdsc, session)) {
+				mutex_unlock(&mdsc->mutex);
+				doutc(cl, "mds%d stale open ignored\n",
+				      session->s_mds);
+				break;
+			}
 			session->s_state = CEPH_MDS_SESSION_OPEN;
+			mutex_unlock(&mdsc->mutex);
 			renewed_caps(mdsc, session, 0);
 			if (test_bit(CEPHFS_FEATURE_METRIC_COLLECT,
 				     &session->s_features))
-- 
2.53.0


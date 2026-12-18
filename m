Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596752;
	b=dpgi9XU4ZIQKrqcSNwKlbVR1sJRm/OrlSrY7B/XSeM4UGn6a3C0lDUw23bd/w7TwdbbI
	 VrU8HyB4y4JFSI1Sryf9defvWywUcELh0Rs39QdjgsmKm271fAX9yxV7XAqwyDvj7GUct
	 ibm5BAGsDSdrTQiOeSGCb13BOR7bveF3EDyUuC6Tj+TjT6YHdJbN5p3O9cXbo7/ApF6lA
	 jRCBOEwGCQydBgE1U243HG1vbs908JsZFvUXvOAEcz0Y3M3Vh0rwrDdVjF8MqcUwDgunq
	 nFPJM+QfJWi7q3fJpMh33zeEBgW6meymrskrimeVXXtbmGH3DysoE7K1OrRwxpIMjuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5AZ3FMXSnec/PMs+q4owJBnSnvwjZa9vwB3jQRNFkVs=;
	b=nD1+aeQZ2ZAdfM7I1ZXevu6mvBLg61cRuwDYkvVLfRvZ7a4ELyjvGDkRWuPIjJz8tfp/
	 TOLVs+eATtmaO7kl9lpid0V3j0s89Owc9CpsLl7W2A8F1Mz2mOKG2nrMT1vgo14iLOCqt
	 lwYktmp4ogt8iBAFcKoUFmbV0zOaVXRlHtd5FCySCiLtYziszNRNRzdi5rA0dZ8ejadEg
	 BIO58uiBXTYDqh+tW38DWsBT8ZMVKVc4AuwIyNpFW0hebUSvycFVGMP4z1WLr5yamlNDM
	 x4C4erOgP7iG6NdeqMXfAwzKnVIUklJg5XmGfv4pIlfxkhPH3y6OevfoKr6oW0qSvTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=JMxkXQm9;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFE9606C952
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FFE9606C952
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=JMxkXQm9
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so5112445e9.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596751; x=1798201551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5AZ3FMXSnec/PMs+q4owJBnSnvwjZa9vwB3jQRNFkVs=;
        b=JMxkXQm9ghYJs6aahGTdF9cG7fPwOiA/NlNyOH9ZN+1z1RzVYTCxXqVj4EUFekwdCG
         g9uIB9Ag0bkWoqfMuUEzpVKyyfCAGldm0Zp/3uhflOSABzSS1n44taWxroqs9mRghKhp
         VcnFLW8rqSiL0P4+4KbdfirYs3nS36dlWTxmf68D7mnckeQWuVaOYYncgtdWQq7daAKo
         YT5GRpQIoMDJiyZqxPd+AzBc2Pp4aoRKubD9XrmWSHIHI3gDtBYppFhe+AhyUx6m23IJ
         VWBuuua0Ru/TYUUOO/usC+GycQi8yPYZsEV4EHGV9BctMvJqcE8EjtgEc59QMREUcQ8w
         jqMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596751; x=1798201551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5AZ3FMXSnec/PMs+q4owJBnSnvwjZa9vwB3jQRNFkVs=;
        b=qF2rbeyYNyQU44av4oA4/zWN0XpZ9ipjZpEt8C5EEvaPJihEA+acDW2EsbSEHvNTMf
         CFKtQrKvZ9r4y5VjtYdRg1ubDVb82CqVCOz2T5/tliSHNvjCUeOI79R4gaU3AQVcPsPK
         X7BZGAsDdwFC9ZZtJYWe/eWhVbQhk8cZdFi8tvp1JY6AZWTcwWJNqqPDtusnA6bID2F4
         AYTKKQcJ9xdhCBVPhD2EbCSWNEqkVrEHvtSFtkChf4ieiXLKRTQwCXLzdhWaDnh480vL
         UujsQlPpuNUrATz4oihdncArS89Nlh6PVAfgRTs7rW/D1ulAxrnZ91Y3RCdXhsd40Aby
         cElw==
X-Forwarded-Encrypted: i=1; AL+hErHDTc190yJevdY3iIxrjnB5ck64Zfim9MGiIydhg9SvuAtjzBFjmX8daOyf6xchy6wCx9sXMoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQeNmNo7qywN81B5dRtVSuVCVKRWwaTbRfVema2YIJi0m+LAHz
	nDrGrXdvZK3M6lMgn9S/o1gEt9CG9OUvMzv5tvOH3pkV7mP/jkeKhv6pvF4cPadWaYI=
X-Gm-Gg: AZFdTZd1riH6LsqDikufc6Vo5Ep4wyvOt0vxXKXxcqlnp2an0vxiuVBtuWClBfULLl6
	crDrrUypsy/C7JZhGCdI/6TmiSjeAQz/M4aWX1E6psU7ftk+DD6ppSLZiVtQOzkzlJ4LXchpHXc
	XSdK2LEYMkEW7J3fRjPlLmQkw0IlaSH1188oV/v8vtIKIBoKldbFn0/1Ix7HzAZFZVFj19zNDKt
	U5/EInQIfqqMoymz0OnWus6Xf2Uph0Tjj1gdJq/jf15GZWDFK+9Kjf3SRBZ+W+3trdsJLXsCxlX
	eD0t60HloEkE6m50v0/kToijEiSpk06A2yOFb/GPp+4gk0cJiEtP9AmMqYpuOkxjcciQCMvZ+A3
	J5c6WQUXci+rrg6JKWqVkDkzZ1ciHLSB0a0LifLZy+lhdlHOJpi/4JtHnDjfFYtO+VPRyahoCsy
	n8zuqvv4daF0vOKE7p2jQBCj0IvQODhxSAXmWL619bjSVGQWUwh87rFJXTIjHyy60iGqGT+LO7r
	fVV9cTEjt3SjOILWICrVMs4kSYQejD1L5Vc50kvqjo82AMopfkx7T7xGLgdPeDc6t0wZC3WiHK0
	uAAtaK+Lp7/2bvpqaaEIXXm74f0We1e2VYvi7BDnuj3vEGZgVShQe16xVs6aQH/ZX0hpxGEtMsJ
	rDB7BqWVJUej3MJ0coSRnUIsxEWoC+XfXKT+9hTQRxxdpckseLEE=
X-Received: by 2002:a05:600c:3510:b0:4bc:6f51:e8cd with SMTP id 5b1f17b1804b1-4bd9e0698f7mr89611055e9.1.1797596750754;
        Fri, 18 Dec 2026 04:25:50 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:50 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 24/51] ceph: ignore stale OPEN replies
Date: Fri, 18 Dec 2026 13:24:58 +0100
Message-ID: <20261218122526.3429257-25-max.kellermann@ionos.com>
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
index b0716db87ad0..95bb6d408835 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4584,6 +4584,23 @@ static int __decode_session_metadata(void **p, void *end,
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
@@ -4790,7 +4807,15 @@ static void handle_session(struct ceph_mds_session *session,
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839574;
	b=XpjKZ0Fe61xrGiEW9qW2Myl0lH+dWjA55LH308JvDaNJ1xF3JGuCJhceA0Zo10OLA9UM
	 oaRIWMF/uXCHpGIrvCbGO+XDZ+Jz7GI6MWxlPailqULD0Tq2jvYSSlm7f6vizwXgnKuGY
	 cyn0OnZiZ0UDNHbtBXje2v5pqdPEBC8req9FmJgp1kUPpD1DEkgO6dEC3/21NDkKqgNon
	 +uMBDU5Ccol2zATIs8G8yUDa6zZbVEVorOy8e7ePOplonBs2BKpxcLMoxdfkBSQ8sho6q
	 oXMFNdQGe/68xa0jd46cTM8wo6b0bgUwK7reOG7Iq1h+gZckOH2MivcdszvQ/7bCfww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E1qVtOjI50CiH7zWVAcySRW2UsQQYxFXuJZTb2m4OVw=;
	b=ESvPDUDxL7EPRT9zfSdQM1agZgjoWjXuP4r2d5WKriApTHtqDzvT6ArRFOlonLO6w8w0
	 i9V4fAaCnhs6O02C7mekHLs1IpoaLEo7mRwerrPjEIxmRLqOthtJ/8botPco8yoVqRm6r
	 bvp/LWvq5eGC28eZRAUbrYABQf+nhggidICUZ4Xs7ZPoyiNldxWU7VN9z4Cn9qJVWnCiI
	 JtrLmiDY7ZBXulEVTuOy4rn3wvUOIfpXzgICdgd3QEQeqklEi8yJnx3488J+NLI7dGsab
	 K2EgVGcUo4TCiz3iaXUSbR32qTd84r5yLiTGPW7sPmbpR2lGyZJp/f+OPvpUeN6Rnag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=OxMJaRyo;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0EF560704EE
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0EF560704EE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=OxMJaRyo
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso608422f8f.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839572; x=1798444372; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E1qVtOjI50CiH7zWVAcySRW2UsQQYxFXuJZTb2m4OVw=;
        b=OxMJaRyojrpM547CE4C8EAdBVrCBtjva57DH3k/ggFDxhVM5vpgPtSGDULYUIawyAI
         rA7eBMhkI+RxQgS9W9Lv92olGnQEISoFxy9AZZU5eeVX2jAKl5vr/xacxx/lAwUT86oR
         /Q76TvAvXdn880BthW2POKJlqT1GntWVzb83GabQY13Xw1PG7XOQ1NZEFJFN0jDxg84N
         TdH56XSZxvvSkAGmvEtMiLxHbTboK9VZwI+deJIDpskG0v0047Jr9Mui+vte/MnvNPkx
         M5C//BQxmSDUwSRCj+qRKGzENsWUlEQbkd9Xqqyr+d7h+aBVjYYT091QVTozsFjOsz3a
         DjRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839572; x=1798444372;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E1qVtOjI50CiH7zWVAcySRW2UsQQYxFXuJZTb2m4OVw=;
        b=cE03TWcPB0YYWIwasxDUBdM0ntyzXZUr9mokeNxDyjOIxHPMWzJEGrA2oxi+7b8Xvf
         HDr4g5TKOUib0ow3PNXTVwjoWIZ3sy6ziDA7a4fRKirwMfwxk1gkp0tto62MRxng3u+U
         wruLHeZ5gk+LdFPe0yerZSDL59BaY23GGOLN4dJ5UxlKak69gafVyz7khv8i7vC7er/Z
         byhQLEfuLpvoGH1G03/oEKktsU7iW8/cFhEVbQE6Qm3iKCTM66AmuzrirUoGD4sW4nmB
         rbRKHnW6dmWPTeh/m6pUuKpAaoliDM42QNY5NanqcsZR9fy2q3W24LkufDFpr23oM1+u
         DoMQ==
X-Forwarded-Encrypted: i=1; AL+hErFk/qZEmyAG61ZG0JPVf8BzjOT9i+XsrGdkStUUhpoo7ZDW31io22S3SkrbyiA4YS4Abttw3mc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFS+9QTWbxNfQqGITnj36wKaO0X5M9hekx7CjuRbjnxMf5aMKoS
	668j/ZZvvpji2cgTpgITuIvlfjQABkj1gZQY7imD0/ykiOsOiCfdZSuav6LzrjxnpPU=
X-Gm-Gg: AZFdTZeXShuDddeQTR5DAn+B5B/osXEUKSboR9U6YkxUIwO77Sv3UdHkJ5lDhEoMAPs
	Gf5pIeuD7fnz3/UY7EGA8Qfo4t5+zmChiUlORVjqGkX3vGd0PZFGlnnolp0L9/R8CTrGbt1zqDC
	4VrV97w2Zjl6h10Z6xlx2/1rP3fKb4OfxmivYVfSC5sLJTni+D/lTv4TPl1fe8YZW4JsDoEmc6M
	O/LosC7zyTx6XW+UC6Sdovd5AlSAPvyta7fuyMnhnzZokccAPK2x1J3u9cFw/1wAkFEiHsrAPRH
	uJQRX2VwpTyT0Tv0+JN7aA5mJjU6YtbHFTcFfpxOPHhKFvPlBqSfIURkuBWVKK5wBhlwCbm1MJQ
	pLB88r3xiT1dHfRTygzA/LsnaWTU5LOG2bIDJ3UB0IlL2X8y7wCkDERTpyD7E51bBEq4TqF3mu5
	qZ6DllEb0ASdplR1s2bb8VSVq8Oq3n+KKtM9J3vy25GMhbBS6qfqsbYwD+1rmq7M2xYfspFWAjO
	QIroOISgzLgLdJjqGcaz0FudaMr5AzDOQiDKmXU6S/pnh7+t+STNYvVx9QhH896CI3FQ53JulEb
	N2dg8oclJOe4NlwnBHFsHenV8AuEWpocjKNhmUGwpQ9Ph2E14pCzm4qWVoS53nz7x1FuFleWDyF
	oJP/Auey+uXSJQt5Z3l3bCPE5KjuyMHaLWKtKJ3hCUc2XmG1jZKQ=
X-Received: by 2002:a05:6000:2dc3:b0:4ef:b417:8a9e with SMTP id ffacd0b85a97d-4efb4179d72mr4903282f8f.22.1797839571927;
        Sun, 20 Dec 2026 23:52:51 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:51 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 37/64] ceph: move the auth cap of a forwarded async create in a helper
Date: Mon, 21 Dec 2026 08:51:42 +0100
Message-ID: <20261221075220.308494-38-max.kellermann@ionos.com>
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

Preparation for the next patch, which must cope with a missing auth
cap here; no functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 69 ++++++++++++++++++++++++++------------------
 1 file changed, 41 insertions(+), 28 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 8aeab0d2550b..208ddb043a18 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3769,6 +3769,46 @@ static int __send_request(struct ceph_mds_session *session,
 	return err;
 }
 
+/*
+ * Move the auth cap of an async created inode to the session its
+ * create request was forwarded to.
+ */
+static void move_async_create_auth_cap(struct inode *inode,
+				       struct ceph_mds_session *session)
+{
+	struct ceph_client *cl = session->s_mdsc->fsc->client;
+	struct ceph_inode_info *ci = ceph_inode(inode);
+	int mds = session->s_mds;
+	struct ceph_cap *cap;
+
+	lockdep_assert_held(&session->s_mdsc->mutex);
+
+	spin_lock(&ci->i_ceph_lock);
+	cap = ci->i_auth_cap;
+	if (test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
+	    mds != cap->mds) {
+		doutc(cl, "session changed for auth cap %d -> %d\n",
+		      cap->session->s_mds, session->s_mds);
+
+		/* Remove the auth cap from old session */
+		spin_lock(&cap->session->s_cap_lock);
+		cap->session->s_nr_caps--;
+		list_del_init(&cap->session_caps);
+		spin_unlock(&cap->session->s_cap_lock);
+
+		/* Add the auth cap to the new session */
+		cap->mds = mds;
+		cap->session = session;
+		spin_lock(&session->s_cap_lock);
+		session->s_nr_caps++;
+		list_add_tail(&cap->session_caps, &session->s_caps);
+		spin_unlock(&session->s_cap_lock);
+
+		change_auth_cap_ses(ci, session);
+	}
+	spin_unlock(&ci->i_ceph_lock);
+}
+
 /*
  * send request, or put it on the appropriate wait list.
  */
@@ -3921,8 +3961,6 @@ static void __do_request(struct ceph_mds_client *mdsc,
 	 */
 	if (test_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags) && req->r_num_fwd) {
 		struct ceph_dentry_info *di = ceph_dentry(req->r_dentry);
-		struct ceph_inode_info *ci;
-		struct ceph_cap *cap;
 
 		/*
 		 * The request maybe handled very fast and the new inode
@@ -3942,32 +3980,7 @@ static void __do_request(struct ceph_mds_client *mdsc,
 			}
 		}
 
-		ci = ceph_inode(d_inode(req->r_dentry));
-
-		spin_lock(&ci->i_ceph_lock);
-		cap = ci->i_auth_cap;
-		if (test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
-		    mds != cap->mds) {
-			doutc(cl, "session changed for auth cap %d -> %d\n",
-			      cap->session->s_mds, session->s_mds);
-
-			/* Remove the auth cap from old session */
-			spin_lock(&cap->session->s_cap_lock);
-			cap->session->s_nr_caps--;
-			list_del_init(&cap->session_caps);
-			spin_unlock(&cap->session->s_cap_lock);
-
-			/* Add the auth cap to the new session */
-			cap->mds = mds;
-			cap->session = session;
-			spin_lock(&session->s_cap_lock);
-			session->s_nr_caps++;
-			list_add_tail(&cap->session_caps, &session->s_caps);
-			spin_unlock(&session->s_cap_lock);
-
-			change_auth_cap_ses(ci, session);
-		}
-		spin_unlock(&ci->i_ceph_lock);
+		move_async_create_auth_cap(d_inode(req->r_dentry), session);
 	}
 
 	err = __send_request(session, req, false);
-- 
2.53.0


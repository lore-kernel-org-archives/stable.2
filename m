Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596754;
	b=carsE1quN08NA0jKUxcsZfp3YX17m+EJyMJcHmMjD3RtbZYBIXk3DYNKnCno+L06BKXU
	 sJWXhq4r+I0RnMJ4x6TH9SAydUJ0zvDdg7nhLS43wdCyFvG8RFqfxfaeIaT0VH+ADxuqh
	 Wl16NIiGa36D52lCUSe16LiaIhlPYSTvXlBdPoIXHMYkd4EKjgDLhoq9dsvJjzN2OXg2W
	 c0m/aLRkIyVfkbGG6eOgxQSRDX1q8iqFbMkvGY815nfoPdfRTCUPU0XphYmivlob8KiMe
	 QmqPe2F896+O6CkAOawRtIEhukO5MGRsCJd8FH7kEehmndt7JeZiFup6gvxCq+Kd/AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GP7tcqYKiNb4+s5cYnEaBPJM0A4XWSvvZ2tE3CFlZKE=;
	b=xWlP/o+3XHiIqw6wPuBQ6xUkzSbs3Eiizw/AL36zqAGN0nBzknRIbW59pii7PeA4mR3k
	 SF6kPnyUykYYqZSNNAzuwvujl/39Mq/S0kCmAh6ZUgFrZQiTpbebU7gWbvc0CeKBErhEG
	 N7UJOWAwslDgqL1umOyV7l318az9/EtTBgufQubMHtCrSTBjXtjnGwzJgoZ/iKv/AJVVS
	 unbjU4Y8SvNvje1DIR7K4qFA9Ue9QuXIjoYqdZMbH2A114FvW+omFEX72WKBch8Zh1IOR
	 HdaahMAmObo6AIH2y5VupHgxVZ5/4ZbhRHqhR7KH9sRmn32HMI/r9BztnltFrufzYnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ATrTKNes;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C141F606D52B
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C141F606D52B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ATrTKNes
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc28257948so14271735e9.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596752; x=1798201552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GP7tcqYKiNb4+s5cYnEaBPJM0A4XWSvvZ2tE3CFlZKE=;
        b=ATrTKNesrPSN+fygzGGIcsEKzcH1ZCIQg6u4muZsD36nY9TwfErUCt50QqtVCyP/no
         TeLfeY4qnIlchiki3hst/PTEd1+bFDN3Wgq+8mQts33hXTmMHiLCEFiFi7jV78CFkONH
         NiHvxAYj9s1jufwvigSNMDHr3atL8q8v9Ac20/qhlGSgNUbwVVf+mVbMzsD7p8RLyY1z
         OKjJSMuGkEoTag07PE5QOi6bgBetO+3+rr+Psamw5JL98yWifxwWDqVwoih5WNNyEceF
         hjKy+p8Z/UiJOusQU7aHTKv9IpIoEeAWLw9vlGIQyLfmONIWGtfjZVsLz5Mg/vp5z5WR
         5/cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596752; x=1798201552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GP7tcqYKiNb4+s5cYnEaBPJM0A4XWSvvZ2tE3CFlZKE=;
        b=ymAcvabn60+5JSo66ek3VZ4dF4b9p2nWKuzaLWuqR6aB+oT1rM44XoKk9yt9B3h3ES
         Zv5tY2MGLu7cPK8k+lD5XzZgP1AP9rywLef3tw7IpczzXbsShba3aoN5ljnq03FJyqBZ
         3OqVp0cCLYzUz2fZHjza/xq1ZwLXt6gmJ2svt3H9062UEN/Erd+Y/nEVPmdCayXu+Ma9
         3JhoWVZ59WLgjeO+w+BaJSaKBYXLpJ/PyGwcaDyy9+FT96coLAVdxz7YGi0AKnXe7Svb
         SEUf3kFUN4zmBPHaQTRDEHrrfmOJEKdUIYftX3Jstk6Xjcn9pW90a6kKIMtfWpH2cCy/
         7G+A==
X-Forwarded-Encrypted: i=1; AL+hErGtt5VPyc3wfQ7QUxzL1960lWDHWyxxCLda6U3iVjaDco538kqdXuBfm0DS9QVxYkePtE1CIxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFs3sOJtX9d68MyKMwGj8sGz7Yk06fyNATS74JPZxVyXWZNZzuV
	tg0efDz+vet4+v75thCgrF3vfgZPhBIIgKT8wkxP0QvhfNgicfI5wr9CugM0N/77Ag1z4s0myvT
	XpbeJfEg=
X-Gm-Gg: AZFdTZeIoqXzd84Tr/+roK0f8tIhZ7a5cbp0SJ0aKt1enPx3uhOBgtNnBz6EVrmKAz6
	kffxK24qhk2ySvyhhAgKVs+kQy83CGe6HQsiczASpDOObhAJUvrRGeigYuOYt84SNZtiNy/Ne2Y
	baBIcaVAh99xdqP2+eH3tnrS9Acvn3WmAJ8y7vRDg0aqW0WNUBpX2sBMC4MP81OJifBwxwc5zli
	+lOjFYMeI/yAujiwWmuYK6wC7m5xdmwtkOYwxTO/Q5m0X7q0EwagDCiF8lBCTuLxKvwHYnE5+Xb
	RekrBTRd0cLBxtvtPsBBxrr0E94oR90FJDdgaNDnBdRLB6EKl1xZed9jAZaTYwSa8KRj8eZVl9v
	Qi/GVcjQl+LyCRf5dpHTUmQrjtwNu70VkPRc2KVmGsjFDbF+cqxU4v6HsYVCrKppmM9TxtvOkUs
	mF4RWikTTZ1R8B+qSwqPieX0b05/jNbB3PCRtIyB0Nzy1pFk8EReUiGuRfqEDdlKPtcg2BS7bvw
	L8q6ymwz9JuX3osn1HirdmhM+SRnEH45nt5JsMaD7Rnpv98BkVI55/CoDBVvmV0sMiGQXJBRdFB
	tmxAn5u6C/YNEn/XgYVT9UVoNBRQoK2Vxz5qLMbvbEAtAN8TRRzKTyLgSuuoNuzvWMDgbDd5nqR
	+124IA575LMfjnpSsmU2QNSlNL/l6e/DtJ6BK+25b4I2MRf4hu3U=
X-Received: by 2002:a05:600c:3e12:b0:4bc:9068:fc5b with SMTP id 5b1f17b1804b1-4bda5f4fe9amr35614165e9.17.1797596752395;
        Fri, 18 Dec 2026 04:25:52 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:52 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 26/51] ceph: move the auth cap of a forwarded async create in a helper
Date: Fri, 18 Dec 2026 13:25:00 +0100
Message-ID: <20261218122526.3429257-27-max.kellermann@ionos.com>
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

Preparation for the next patch, which must skip this when there is no
inode yet; no functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 69 ++++++++++++++++++++++++++------------------
 1 file changed, 41 insertions(+), 28 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 659b8232b71d..cbb3333cfa5e 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3758,6 +3758,46 @@ static int __send_request(struct ceph_mds_session *session,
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
@@ -3910,8 +3950,6 @@ static void __do_request(struct ceph_mds_client *mdsc,
 	 */
 	if (test_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags) && req->r_num_fwd) {
 		struct ceph_dentry_info *di = ceph_dentry(req->r_dentry);
-		struct ceph_inode_info *ci;
-		struct ceph_cap *cap;
 
 		/*
 		 * The request maybe handled very fast and the new inode
@@ -3931,32 +3969,7 @@ static void __do_request(struct ceph_mds_client *mdsc,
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839579;
	b=2YBeqsLYNWd9Y8+8akxMBCgfA94sv8dyO7yNVZXQwjhkoW42fAiMQcbVr2mI+rAOSjM2
	 UTau5iCbcArB8LFJX06jupZl+XrGZT1J8ZxoTVBscHxZOOQu3x15WMDsvmCBOZcIqzj4o
	 OLDhSknB7axxpQJZRaUpeKpXLjsh9WvUTIUAz8f0sTCLGsEJ61S9rrEImZoCE8m7xLkAS
	 LUaKgBULtK5RA08RaCgTYDbZuRHFkAa9R7j2xQ/ZPVez0OwzURkjVTG8NxP8KtWCIcoRR
	 F7/bqwyV25dKjLmXHloH6dXv32FW+gW52xO59BqGTCjFNzKXKXPMnUny2pl+yUQZrTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E3cON2n3AKT+AkcINlbnvlIZoxzUcvsxJzFwnkHnugw=;
	b=BR8F0FRgzIK3Lo8TsJfckIqrTmOmahqHF5myrr9goyYBelq6ezPtLsO0ZWys/pDkWxr6
	 rH5/W2ZySfcdHjOjlP7FgLy7rwO9cNbbz2S/yNBup9TeHmDW/G+n+Ql5cmSl+eyQBiX3D
	 tjtLeqY+WOxGugcQryBx+2B7UX0JSjwfp8pAgF2SXEjY4yBRQ2gHbssfmVg4WC2n7GaTu
	 oOV2QK+ek5xhDfnF7LJki5UUoKhvNBvvcQX7ljMLBygqkzqnpBWqROpjQnpsF6/r3cbpi
	 k3Mg4mBMy+s3UMlkzL7tDZgIcjPueNY9P0zXfMOAte6sMHRwcqWUVUgpeB1MTXlzh7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=a7guWrUJ;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB2960A6F64
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEB2960A6F64
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=a7guWrUJ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so677477f8f.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839577; x=1798444377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E3cON2n3AKT+AkcINlbnvlIZoxzUcvsxJzFwnkHnugw=;
        b=a7guWrUJatEoGorIcPMxvpHHxt5QtZ34VyNh73Qd6t95Hwf/kS8ElP2hZeSyFZeiwO
         tM6JXCJFhFeDdQI2Hno/YSM0IXjmLXb2DI+UkM2wPcrpIoDhr2qzPZT9fQoaDWGigzMr
         VzZqSgSM7c/P83O74jNE/j9kiYgwdAsz5jdnLs2bN34SHb0Fr8DjTf4cHc50e3aWXDM3
         DDIDmWQvvFq4S428PgNTnGVIHng1S/ad4xeUEZoYk2LI9fjlROracZ1708HOLS2hklpO
         1A2m4HYq/ufSWSHzVGbNVpH2k6xfPD1PiZYMDOy5YhIQVyRqOjdPHtGfGBhRJ1Qwe2fl
         KMpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839577; x=1798444377;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E3cON2n3AKT+AkcINlbnvlIZoxzUcvsxJzFwnkHnugw=;
        b=T8TFpGH5mcgH+h5FqOLs6sdbGaZdFqjupAlPAeOx2v99AQPTpt29ylEyddofK7EosG
         h6VW4dGA47pYHQufmmKHZEmyfQsMYJRQsnNwgHAV8nLEaZPy2fLWF+OCLw05jRzrPz3o
         ERoD8rJZ0mla6ZKpHkkr41MLLaR//VfFTWtTAdnko2WkPTCSVRqgjEbWzuepka2WFj7o
         85lrsDHxnWVx/xaNkcK+LvRNlD2L6ScC5bvmpsQWSak1NBwUPnsbKMrEXoQ0+GZMuSkj
         3EfNElmfwjeRCGPZ5sX2l5+BpxO6WrvmXzZuK1PKFiX57GkBs0ytw5dJpupMSy02CvQi
         U3fQ==
X-Forwarded-Encrypted: i=1; AL+hErGnVxWtX5lbw7Nv3fd9gVvy12VXN/hUwoG1G0cLHIPdmKumLAwuoa3bMKH0iQ8mC6yCBfYqVTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2ZTLAzru1pxz8321tmE6hFIqTRPdrR41xtx03dYC79C7yiIOG
	y1r0Fsjd8uv8BrS1z+Ck0zkkl4sBQ3GREIv4EfEGL5x2s+Qh3sDGyBqJNfvLP6yB0zQ=
X-Gm-Gg: AZFdTZccqZ9w4XFt6/Yp5y4zsugrgoXh2le9i8YfbXvbcsBrGCfHGiD+nb5IL5IeVWr
	/u6nKt1xJk92uAzPhVlWkii44+j69dSQocrNkceFVC1MJCbA9NdtsYqv/sC+57FomGD56ckF4vx
	2a4Bz6TGetfmqX+LXlJZcYJ60LHPENBCAOoLaxaIL0lnfjtuZuW2S5phCS+Yps689WDLtR+L2P2
	Ofz9JkLqcQQeO6m1FnJ1OzYqul4i7veUUDPqXFrw0taK1zfs11ZBUm8cdkYijroNg4tS4CzOGKF
	DiNFGSNhq5kICJ8wDKXHExSdhCP/aziGL9Z4uaoJDirNxumrODvtxfOPlNEwpMYdU4XdyhAxtrp
	VFFkOhS0UnoOKggQ4fM9paL2nanMylr2bpfOrxv9+i9F0obW1JuSYob/PbLmFVAII7mWDRTV4g5
	L8O/g3qwgKkV81m6xBXIsOJcT8xECaY6uQuhq2PBhlG0lp5o4PglumtpGCaNJp9obV2GAtKX9gt
	dCSZAXKCcxwToIS9A4SHZJDoXx2d0xpQmMmxzZM3Hrv9N/apWJLx0t8+jNzNNqGb97pxDTcQoyi
	8IsU50MUhqUvzU7vJmU8JXqhzIy41BQMsteBSqm/FvqTrOeyRa+kWwfqklvyRVPFMqhI0QOKaNx
	hHrpUkgPw8P9Twzb+F041iO4FHf87nM+gGt1xar+qSRTV1TUbNA==
X-Received: by 2002:a05:6000:4201:b0:4ef:d1e5:4a3f with SMTP id ffacd0b85a97d-4efd1e54c20mr3213560f8f.28.1797839577536;
        Sun, 20 Dec 2026 23:52:57 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:57 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 45/64] ceph: complete async creates that fail before the inode is published
Date: Mon, 21 Dec 2026 08:51:50 +0100
Message-ID: <20261221075220.308494-46-max.kellermann@ionos.com>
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

If an async create completes before ceph_finish_async_create() has
published the inode, e.g. because the MDS replied with an error quickly
or the session was torn down, ceph_async_create_cb() finds no inode to
shut down, and ceph_finish_async_create() then sets
CEPH_I_ASYNC_CREATE anyway.  Nothing clears it, so everything that
waits for the create hangs.

While the request is marked CEPH_MDS_R_ASYNC_PUBLISHING, leave the
callback to the creator, which runs it after publishing the inode or
failing.  If the callback has shut the inode down by then, fail the
open instead of calling finish_open().

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- fail the open if the deferred callback has shut the inode down
---
 fs/ceph/file.c       | 38 ++++++++++++++++++++++++++++++++++++--
 fs/ceph/mds_client.h |  1 +
 2 files changed, 37 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index a1a87129c307..7448de1a0cb4 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -621,11 +621,21 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 {
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct dentry *dentry = req->r_dentry;
-	struct inode *dinode = d_inode(dentry);
+	struct inode *dinode;
 	struct inode *tinode = req->r_target_inode;
 	int result = req->r_err ? req->r_err :
 			le32_to_cpu(req->r_reply_info.head->result);
 
+	/* not published yet: the creator calls us */
+	spin_lock(&dentry->d_lock);
+	if (test_bit(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags)) {
+		set_bit(CEPH_MDS_R_ASYNC_DONE, &req->r_req_flags);
+		spin_unlock(&dentry->d_lock);
+		return;
+	}
+	spin_unlock(&dentry->d_lock);
+
+	dinode = d_inode(dentry);
 	WARN_ON_ONCE(dinode && tinode && dinode != tinode);
 
 	/* MDS changed -- caller must resubmit */
@@ -673,6 +683,22 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 	ceph_mdsc_release_dir_caps(req);
 }
 
+/*
+ * The creator is done publishing the new inode, or failed.  Returns
+ * true if the request completed meanwhile and left the callback to it.
+ */
+static bool ceph_async_create_published(struct ceph_mds_request *req)
+{
+	struct dentry *dentry = req->r_dentry;
+	bool done;
+
+	spin_lock(&dentry->d_lock);
+	clear_bit_unlock(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags);
+	done = test_and_clear_bit(CEPH_MDS_R_ASYNC_DONE, &req->r_req_flags);
+	spin_unlock(&dentry->d_lock);
+	return done;
+}
+
 static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 				    struct dentry *dentry,
 				    struct file *file, umode_t mode,
@@ -809,12 +835,16 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	/* before a forward can see that it is published */
 	if (ret)
 		set_bit(CEPH_MDS_R_ASYNC_FAILED, &req->r_req_flags);
-	clear_bit_unlock(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags);
+	if (ceph_async_create_published(req))
+		ceph_async_create_cb(mdsc, req);
 
 	/* forwarded meanwhile? */
 	ceph_mdsc_resend_async_create(mdsc, req);
 	ceph_put_mds_session(session);
 
+	/* the callback failed it meanwhile?  Don't open it. */
+	if (!ret && ceph_inode_is_shutdown(inode))
+		ret = -EIO;
 	if (!ret)
 		ret = finish_open(file, dentry, ceph_open);
 	return ret;
@@ -986,6 +1016,8 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							       &as_ctx, &lo);
 				new_inode = NULL;
 			} else if (err == -EJUKEBOX) {
+				if (ceph_async_create_published(req))
+					ceph_async_create_cb(mdsc, req);
 				/* before its number may be reused */
 				iget_failed(new_inode);
 				restore_deleg_ino(dir, req->r_deleg_ino);
@@ -997,6 +1029,8 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 				goto retry;
 			} else {
+				if (ceph_async_create_published(req))
+					ceph_async_create_cb(mdsc, req);
 				iget_failed(new_inode);
 				new_inode = NULL;
 			}
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index de27a9118507..7f4f759a9ddc 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -370,6 +370,7 @@ struct ceph_mds_request {
 #define CEPH_MDS_R_ASYNC_PUBLISHING	(12) /* async create not linked yet */
 #define CEPH_MDS_R_ASYNC_RESEND		(13) /* resend once it is linked */
 #define CEPH_MDS_R_ASYNC_FAILED		(14) /* linking it failed */
+#define CEPH_MDS_R_ASYNC_DONE		(15) /* completed before it was linked */
 	unsigned long	r_req_flags;
 
 	struct mutex r_fill_mutex;
-- 
2.53.0


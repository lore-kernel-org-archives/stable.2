Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839552;
	b=ImTezSq6OAZ9Agk+mlmtPQGEK9WzQbguB/REaaZEXnL0IOxGV06Tlar0sZygvpoJ4N4L
	 WJmDaVza7Q9p1EwUH/SII2PV3cMJNu4MVLsZ5FQlpHEzMGRYcD+lb6m5t6pjgiZ/J0Xt9
	 wgxbtcoxQqHUaAoccXKd/oeMnHX6q004cJcnCTtjBqCFQspv36OVPMgPlDj43Iuhz1njU
	 1Dy5wJdqg149ugFQeIWGPuyFl8/p7HmGLpdcGOQzOM6qwXB1PFVXB4TLU5SjdgYQ0fFk1
	 /EQsckKhVKrDoUsO8F9Wzm153h2SHaOyYkUfXtv0JvkXANwor/LWWcFxUGu/T3p2PEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qL7CGWgs97xNA+gCDDk9EhbcomY/bSygdbJf0zmx0ZM=;
	b=Dl94HAxiuZwwC7ksL07rQtnujC4F4GTChAJ1+3AeNUvRTGPwo0WJRlhdhSgxoExcSaRM
	 Vvu/24Ejei8sj+CjJ/11mTjCnLoGc39DJika9ZeGheacDefGuUAV5/mtnOqMP/Jd+7PY4
	 EJDWzQFTb7fs9QQz7W3jnh2jTwwFCi3pV07kCsYiTYhrYTj50gU/KlbCid6J578+wjsYh
	 k5Onvz4fAYsecKF/6w0lJi3TfwxPINgWxRbNDbNuXofwCuiD53sHrjBdWBBOqKyO4P+Zt
	 xJu09M+x0/Se65leOBkB3ivg9OqymrThJrcSfZWzF907L+eZ2gXCKPA1Fp/zvJUSaLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="ezehnE/d";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 994C460A2612
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 994C460A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ezehnE/d
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so145626f8f.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839550; x=1798444350; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qL7CGWgs97xNA+gCDDk9EhbcomY/bSygdbJf0zmx0ZM=;
        b=ezehnE/dtr3Dh7W1F5qeunp1ZQomEN9JV3PnMgwzpFSqRnqMghY3y5RHOBjqN3CDj2
         P6CQvBnwgLNZFe/3qYBHEJFLqP4QfxAooCbsIDwt9HzXATTuVazNbJcWP5FmiAIG7sjW
         oFBDbZiw8EyVO/xTz5aqLDWb1HclYvNvld6PBnzrSnaafDjcJKBs+NNlZURnaqpCq4Tp
         oKdD7vZXmeVksmJCkYbf5zEjTUbdQrBx2tzyuFVYV26eifn0c+rIeLQuGwVoD70KVkfz
         VRs34wJgR/Gn42ZrMGGyBl1nJO9sw/+srGjcFYafFS//xj6Oqn/4vXJJ1ca8lba9h1w/
         O+8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839550; x=1798444350;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qL7CGWgs97xNA+gCDDk9EhbcomY/bSygdbJf0zmx0ZM=;
        b=rz701+JOJLBa+HAR61LaGJDw53dUzLxMHS9SaNbLLbvdI5FwzxdKoQ4ToxzBt8cL9S
         lqy8HHwqGP3MSptVH+HlSvU6BuDQY8mS4pNUsdZY6oXkehON3/zUupmnIwuNcZ1LRebg
         FEzoU3GiXrvwjgFs9orih6gFAt3wgpeIYohIPABMVS+GX0kWDEOQUHjE9SFCIPQSFPod
         mA/jhMA5yNPtAD5fVDLj/uy/6nZwEOdleBCpQa4hjpL7Rn5m3uuyO/lSE1qky+oCdoBd
         WwVrbP4GVx1uwou9itwGo3PzVkUQzwn9z4nCqA61POq9+5txM+zIq4NUNZIcN+pZ077d
         sHfA==
X-Forwarded-Encrypted: i=1; AL+hErFiDxYOAZ2tjl2ZkQpdTP6ZcFKS7d8/5m3qQMX9qO+81RnhBgDJKtZp492hiJLUwvSfeP+f5X4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7y7qVgAKXUCUtUShw86X8vfZM4ZydpnohRwD15Tz6NbneuycE
	tA0C6dA5V8MXUh8q8LU/feKwtiVqFxa8AdkC44ZGksqVkdOrkwbX6thbTnHtuxWJgJo=
X-Gm-Gg: AZFdTZf85UXUcsINsLblzLuQK6QXsU/fUOMjYGdEeY2KP7aHvfn9Sp0HTrmU8lC299V
	Sh36rxf/WxftC/BP5Yiruhe5tZAtl3NXh/f8aPfR+zpgot0WxD4pCFg5aCsr4vKCwZV2g+5jmSJ
	MIzvEP+iVk+MLwPQaIiBCxjBngn/fLzSigH52teYCUKbDcQm49K1AXlYZb2+wYVPG9EmcAmCIPq
	2hBSy5BycLYO3U9c0WWfQ6b5BgirFptfr2UYkVTnguxy/UIOIbXMfCFbN0HzHQPZ6Bwr5gomgvT
	3gRPwTDbzLCHNi6uVwgvEBeADCM+kNaFA9utCUr+ScrgKM7w0Cw16bkamSZlIgNDNSMJEn1/WtX
	CrWRpJ8MxbdOGiOLN6ZPiLKNdOIY52hQNvUcrDCZcViAfw35EjaB+bSsknhwpwOallp7GDFCIYH
	jYDpz2Qkiy/tHLC/nX8JGyOO/qqjubnIvdgPkKCRWdxT748EcrQOMX4g8aaUwQrngKFcHrrWvxa
	SSOclvTzPXZiOWifpECY5f1M7X2EwfVO4j/cX5CkKschtJIFnMTsV8AbB4n5RAHdUN/z5RnwQQ8
	5ox5fjkxSdJUrnf/eCAMWC0dd0CRR5b5dAMaWNPi5mWhdkxhfg1Pd800JA602Z2O5LI8o3Rv6cn
	8rxhH862lIJk34GfeSsdRiZFZn0z/I6nsRZPh2wNccCWo+B91C+XKyIMFjqr+sfk7RWR2ZrI=
X-Received: by 2002:a05:6000:2508:b0:4ee:e587:88b4 with SMTP id ffacd0b85a97d-4eee58788f0mr9928360f8f.26.1797839550066;
        Sun, 20 Dec 2026 23:52:30 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:29 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 06/64] ceph: drop the pins of a request only if it took them
Date: Mon, 21 Dec 2026 08:51:11 +0100
Message-ID: <20261221075220.308494-7-max.kellermann@ionos.com>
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

ceph_mdsc_submit_request() takes CEPH_CAP_PIN references to r_inode,
r_parent and r_old_dentry_dir, but ceph_mdsc_release_request() drops
them even if the request was never submitted, as when ceph_atomic_open(),
ceph_symlink() or __ceph_setattr() fail before the submission.  That
leaves i_pin_ref of these inodes off by one.

Remember that the request took the references, and drop them only
then.

Fixes: 2f2dc053404f ("ceph: MDS client")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 16 ++++++++++++----
 fs/ceph/mds_client.h |  1 +
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 0ec37d065be4..883aa807c08e 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1234,6 +1234,8 @@ void ceph_mdsc_release_request(struct kref *kref)
 	struct ceph_mds_request *req = container_of(kref,
 						    struct ceph_mds_request,
 						    r_kref);
+	bool pinned = test_bit(CEPH_MDS_R_PINNED, &req->r_req_flags);
+
 	ceph_mdsc_release_dir_caps_async(req);
 	destroy_reply_info(&req->r_reply_info);
 	if (req->r_request)
@@ -1241,11 +1243,15 @@ void ceph_mdsc_release_request(struct kref *kref)
 	if (req->r_reply)
 		ceph_msg_put(req->r_reply);
 	if (req->r_inode) {
-		ceph_put_cap_refs(ceph_inode(req->r_inode), CEPH_CAP_PIN);
+		if (pinned)
+			ceph_put_cap_refs(ceph_inode(req->r_inode),
+					  CEPH_CAP_PIN);
 		iput(req->r_inode);
 	}
 	if (req->r_parent) {
-		ceph_put_cap_refs(ceph_inode(req->r_parent), CEPH_CAP_PIN);
+		if (pinned)
+			ceph_put_cap_refs(ceph_inode(req->r_parent),
+					  CEPH_CAP_PIN);
 		iput(req->r_parent);
 	}
 	iput(req->r_target_inode);
@@ -1261,8 +1267,9 @@ void ceph_mdsc_release_request(struct kref *kref)
 		 * changed between the dir mutex being dropped and
 		 * this request being freed.
 		 */
-		ceph_put_cap_refs(ceph_inode(req->r_old_dentry_dir),
-				  CEPH_CAP_PIN);
+		if (pinned)
+			ceph_put_cap_refs(ceph_inode(req->r_old_dentry_dir),
+					  CEPH_CAP_PIN);
 		iput(req->r_old_dentry_dir);
 	}
 	kfree(req->r_path1);
@@ -4002,6 +4009,7 @@ int ceph_mdsc_submit_request(struct ceph_mds_client *mdsc, struct inode *dir,
 	}
 
 	/* take CAP_PIN refs for r_inode, r_parent, r_old_dentry */
+	set_bit(CEPH_MDS_R_PINNED, &req->r_req_flags);
 	if (req->r_inode)
 		ceph_get_cap_refs(ceph_inode(req->r_inode), CEPH_CAP_PIN);
 	if (req->r_parent) {
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index ff9ba09f3b59..030238d3e62e 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -361,6 +361,7 @@ struct ceph_mds_request {
 #define CEPH_MDS_R_ASYNC		(8) /* async request */
 #define CEPH_MDS_R_FSCRYPT_FILE		(9) /* must marshal fscrypt_file field */
 #define CEPH_MDS_R_LOOKUP_HANDOFF	(10) /* r_dentry in-lookup, owned by the reply */
+#define CEPH_MDS_R_PINNED		(11) /* took CEPH_CAP_PIN refs */
 	unsigned long	r_req_flags;
 
 	struct mutex r_fill_mutex;
-- 
2.53.0


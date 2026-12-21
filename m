Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839562;
	b=Idn7erfmNA7EXLkurPq9Ya7s4iGAOlS5Havl9Y7hcqY/EdUjtZYrFk05XHQGFMyrFvrf
	 IvmIUckzVrM/i7T3CUimMCD+ZnPqComFqMQhP+QPv/kbywiKTlHBprq/1AlVbdP1DoC1e
	 BAiN/sHcJ707FC4VUw+QA+HOVaEyWFJmTWNZI6/o8bPDNKEa1yIIPm65rkncIH34UG3yK
	 n6WUqn/Cm5ipOIFChbVLFewBr+27r833BXkiFQLS91lTALvE3oCSDOlHF6KC1d2/n+ooE
	 W+pv/FYdJDAYl1F3k4KNWm5aOJ+wB8MlYjfAk1s8SzAhfTS/BoVnzJBItyXDSJRvQSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PO7WQ5JD08dcTJmocjeO+74RYIvkhCJVF4HxzW64Mwc=;
	b=Aifd0RbNkNBCp0Z1og84DdOvc9mv7A9AMoy1K33Azsp3CfVPY6Y/lBAH+JiQkk61R7jD
	 //MiibXG9p+uefe0hh9YO84TaqorMIDQajfSFJqVip4s2sZ1B6MfRgzgtfPw4COHkUNL3
	 HL4SH4NAVhnuv+TOEt0HZgZANj/6tXNLKz6lmcj/NRXwSZhgElfC6uDUeIbZbyrGfs4B8
	 PWdDPV77gz5wwW7IOJxSBcqziu5Q/9Sxu/DnazwD9cAqjSmazZFhkJUypOPdSvNq/cOAW
	 7/2bZQLGT2e81TvbN7qmQkn/W48tNeuaRDXFM1v4kyT/BKQHNsXhER69rS1M+fJdu8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=PhhvrldA;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D71260A6F4E
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D71260A6F4E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=PhhvrldA
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so145705f8f.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839561; x=1798444361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PO7WQ5JD08dcTJmocjeO+74RYIvkhCJVF4HxzW64Mwc=;
        b=PhhvrldA4c+204zT+umG4O7fUsVL9yx/LOmuMgTtZektHf6eWbbSGNZ1PBHQPqq4pM
         gGsXFebcC4OvBY9NSpa//eRNIDAEZWeItVVZsQ0mHYIzBhE/VFy/s3SLhR63MdDwUKQS
         wvf9ljxXCGrznF6SBcwOlNZejI15SYMz0d0I72fT5RIkt2qOm0XVTfIYnCxnHRlldijg
         Wjk7469H46M4MoLDXxiHqWHkvNcStx8DCac+uNKiOYM+DjSFgE7nVFCznrXrX4JIG1/6
         YLkxl8tiz9ajissAmxvRrdF8uR7cusHSZWoysH2nvH6HPsFryEtxn94E05/JJUdtM415
         3Kwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839561; x=1798444361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PO7WQ5JD08dcTJmocjeO+74RYIvkhCJVF4HxzW64Mwc=;
        b=JCHspUWfDPA551cVaWKXimDf4RelZdW6mB+QMbENX9BrTylLPq+tm0P/Z66EntyCCT
         VDT6dwkkz8OUtH1ORGEJXTF/B88VRRlXnoN1ZjHx14DKgct4jJnJKQFIpToG823TBmzP
         H0eIvJNar6eo3Y8QOnzvo6QtHBxmq+6kLv2ICnOavPvcGe2nLVK07u4rHcWDs4XH6ynu
         BoRj+G2LIy0/tpMmwFq9RurH1aKxZ0CEy5kWwUg0jdqTM0o630QMWCPzMyXkHZLa5Gm4
         7MIDZAANNhOVOoHpARbGAJYIBX3Rv65puPjsMySwPfoCfbfhlX8nz8d70rhTquPRvePa
         y47Q==
X-Forwarded-Encrypted: i=1; AL+hErE58w7Kd6RkOnu+H1QmD5R7sU4K61FxRkegmJM0+7PWN2iK0gZEU6mdgXezQZ9RF5z4I62SgJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbxvxIUORj5Xv3Oq3O/MHKJTbSJX/W0JV0PcS/RXkAAWdYiA48
	t2VnAtmbaYkr9HrOCYDQJFT0at0NwTFGAKGGMmKUQcjuXuFID3e95Aq8gc+eb/nUPj8=
X-Gm-Gg: AZFdTZcDTEdSjEJC2L+fBzjK8tcvAQMKolV8oeHfzjnj8VFHwA9FbOs46E7vRkmfoQY
	uRtBObsQeSHY82Jbhwh5qz60H2gohagPLCWwfTxCMjYFh4UJQ7r4GH1F2g7P9vQp/jBofP0PJSH
	IaWKyRXYIaVmKoFQ8Myr0imda72lEyWtcBUtAjHs3Z82wxbXkOiH1XUOC4aWohcaRySJBvnkBmb
	8YjHXDr277xmvdzn7UE9miK4wTv31P52/Xa3ZpiZ8wbDKnKXmJh7xNQ7zbnwW5sHFZDGmD6YDzA
	IiyUnY9f/R3OJdr/oclsboBc/1UhGNQ4Z5+vfF7K2p66XycElCB4jzAcmQvEj0uNuAhjCj2vauk
	VbPT4JNto8tT7DhGzTdGh6EFGpXbKtCL7VRB/1Z0RN4VOu1YyPSGPmP1EqHwVxPfocT7UxGczox
	0TSRCzawfiKOzXu6dah3tMtSgnEonMEiL49Vw5wztG1euOW5LhWib8nV6mFKwAR+iCpN9AarH3T
	7sWNuk4/v6wKKiVEI3+JamNVUujvH3scYyPPYo8AnmXbPxI4SK+mukzrBJmHjAVCRNudi7kIzdK
	HrAOSejJfK306wd6Vu113jq9wxpbXFW8ZGx0vF4U9LAgZ/dEQ3Otd0lt1bnSDa4B9+TLjbvR4eH
	illhZkre6acfHnrSoqfbekmjdWXgwI/R4zbUIpJlwI5XBzGvUqkY=
X-Received: by 2002:a05:6000:1785:b0:4ef:a68a:49fb with SMTP id ffacd0b85a97d-4efa68a4adcmr5595556f8f.36.1797839560695;
        Sun, 20 Dec 2026 23:52:40 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:40 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 21/64] ceph: drop a reply if its session was torn down meanwhile
Date: Mon, 21 Dec 2026 08:51:26 +0100
Message-ID: <20261221075220.308494-22-max.kellermann@ionos.com>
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

handle_reply() releases mdsc->mutex after looking up the request and
takes s_mutex only later, before applying the reply.  If
ceph_mdsc_close_sessions() tears the session down in between, it has
already unregistered it and removed its caps, and ceph_fill_trace()
then adds caps to the dead session.  This becomes likely once a fenced
client stops waiting for the close replies before the teardown, as
replies may still be handled on other connections then.

Check the registration again under s_mutex, which the teardown takes
after unregistering the session to remove its caps, and drop the
reply if the session is gone; since commit f812377be58c ("ceph:
reject mismatched parent dir and unlock new reply dir inodes"),
out_err releases a target inode that is still I_NEW.  Publish the
target inode only there, under mdsc->mutex:
cleanup_session_requests() reads req->r_target_inode under that lock,
but handle_reply() used to set it without any lock held.  For the same
reason, clear it under that lock before releasing it in out_err.

handle_reply() takes mdsc->mutex while the target inode may still be
I_NEW, so nothing may wait for an I_NEW inode under mdsc->mutex.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org # f812377be58c: ceph: reject mismatched parent dir and unlock new reply dir inodes
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- commit message: the teardown doesn't fail the requests yet

v4:
- clear the target inode under mdsc->mutex before releasing it
- document that nothing may wait for I_NEW under mdsc->mutex
---
 fs/ceph/mds_client.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 5a0ccfe6f802..2311d804334e 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4213,6 +4213,7 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 	struct ceph_mds_request *req;
 	struct ceph_mds_reply_head *head = msg->front.iov_base;
 	struct ceph_mds_reply_info_parsed *rinfo;  /* parsed reply info */
+	struct inode *target = NULL;
 	struct ceph_snap_realm *realm;
 	unsigned int nofs_flags;
 	struct dentry *lookup_dn;
@@ -4327,7 +4328,7 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 			mutex_lock(&session->s_mutex);
 			goto out_err;
 		}
-		req->r_target_inode = in;
+		target = in;
 		ceph_inode_set_subvolume(in, rinfo->targeti.subvolume_id);
 	}
 
@@ -4339,6 +4340,20 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		goto out_err;
 	}
 
+	/*
+	 * ceph_mdsc_close_sessions() may have torn the session down.  The
+	 * target may still be I_NEW: nothing may wait for I_NEW under
+	 * mdsc->mutex.
+	 */
+	mutex_lock(&mdsc->mutex);
+	if (__verify_registered_session(mdsc, session) < 0)
+		err = -EIO;
+	/* the teardown reads it under mdsc->mutex */
+	req->r_target_inode = target;
+	mutex_unlock(&mdsc->mutex);
+	if (err < 0)
+		goto out_err;
+
 	/* snap trace */
 	realm = NULL;
 	if (rinfo->snapblob_len) {
@@ -4419,12 +4434,13 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		ceph_unreserve_caps(mdsc, &req->r_caps_reservation);
 	}
 out_err:
+	mutex_lock(&mdsc->mutex);
+	target = NULL;
 	if (unlikely(err && req->r_target_inode &&
 		     (inode_state_read_once(req->r_target_inode) & I_NEW))) {
-		iget_failed(req->r_target_inode);
+		target = req->r_target_inode;
 		req->r_target_inode = NULL;
 	}
-	mutex_lock(&mdsc->mutex);
 	if (!test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags)) {
 		if (err) {
 			req->r_err = err;
@@ -4436,6 +4452,8 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		doutc(cl, "reply arrived after request %lld was aborted\n", tid);
 	}
 	mutex_unlock(&mdsc->mutex);
+	if (target)
+		iget_failed(target);
 
 	mutex_unlock(&session->s_mutex);
 
-- 
2.53.0


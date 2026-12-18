Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596749;
	b=qBx2Kw4JXURbyuglCIsc36gSqFAMUTIs6o8uAXFfmTNwpbTkd8UoM5fPcL9PD03vov1n
	 40GFU4kI2bdsbReav7oRqVK9D1U8oTYBcjQf24fAz2+3zZcrpdPeAYGXG3MkFk/PJdV3M
	 2JgnL4W5a26kz5LtM93D7cK2RCzonWtuO6ZyM5xILVcK6HEHOMXSEuqK1txXGfzYnIDej
	 TNGd9nFp9DyxeMXA5jRdl7rqn560ZHxk73jIsfEhoKLIZy2XP2SmXZHWP5ddINn5WckmO
	 lyKninKK26WlqG+a3lC/wNBSD9Zt4kxGpCO31GtyPSVA9Yo19PtgTOdfnf7JSriUe4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wnbe/+kPyU/UnTU1BQdi2ArcCubWtMF/wamDk7N35nU=;
	b=mXShH0R5WAhBRw15f1155EsyBbQ5JJCKfmge7niQLrNry6iE5qjiRRH38tWxZSGl4496
	 Ei2cacprtNDOOghzZzUOs+ss6FVamLOE7Wyd+Qs2nJ2GHwqRAl3SkDf1K/7/3gq+/sXgC
	 6NL7Rbtxzf1W7tsuYWBYvZLoJmJNPTcaGCMR4cyeuC4iCS036KsqfbhfqbHOk/NPlG3Vl
	 Wc5EfoJfUrBvRcza2pdcyqTNLpvBN+clFN3qqZIpAslLl4eYPpxwg0lstbe0/hMyW9wK6
	 T+uWZEDDwCD5IpCctFpfQGMA2OPYmNTAzCqdaITqUCv7RdfJUIJ8uIrVQbFqyTJfvIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=U8ZtIEUS;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 584A0606B889
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 584A0606B889
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=U8ZtIEUS
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so11283315e9.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596747; x=1798201547; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wnbe/+kPyU/UnTU1BQdi2ArcCubWtMF/wamDk7N35nU=;
        b=U8ZtIEUSrDERBW1kxJVhbP6emxdnKLaZJbJGcO9RuIiuX/yWQdP300JAuzWV7eLVb9
         dYgVkr6y4oILMXwZwxoznWpCj2U/PnZarf2AKSslejl7c3Lb/hXxTeOVewDy1Vm1TeK4
         jTsEKUUn8Ml48CfBKVU2LX8TlkXOidz/GoqG5JrAik6ufGtS7clBgtq0YFavxaAw+j0c
         X/wjqI6rccCiVC/JYKSAenk029E+1neJFtQx+BXmeQbSpSmD1lbVeGBqZXlnDS5CF2fZ
         cGATcZKzKxyPMMqDo71hcXFPR9XyapMlelCb+Uc4QWk5K6hkeCpjjg2Fr9SKhlaHmUZQ
         Z3ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596747; x=1798201547;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wnbe/+kPyU/UnTU1BQdi2ArcCubWtMF/wamDk7N35nU=;
        b=Hts2RAr2BX35lK28daY34rKfvxEZ678z53Jk1jdBs0v6/F0Fl/DRuo/AJ827EoGx0A
         bgb2UnyVeBQ1U8u2L72YK8nCw9KR45NHPdek1AX6zCtVE/3PDc3tS9BlKPkMnbxcnFzo
         uMknJEIVOhFA9devY00TsyweYKWsoUZJdtNgQINVfRmdiYlQr2Jmvm/L4kTL/kqI9PpQ
         J0fuHOecz4h/GSCtU5bgYa0G2m6a3EtePiXQe1Yq21t6ieK9DN7Abx/+rYY8nUid7vrj
         +Qh44M8VdmEqgiOZ1o1rXCGmt/9Ac7u/Ra8z1I9gBVIVY0Pwi5IBhFX0bYk0+90htXyh
         FPZQ==
X-Forwarded-Encrypted: i=1; AL+hErFalNz/EU+YFJQzhEO3NVGpzhwZa8JUfGfOyrWN11vlMxE37e+sCJVYzAgj9hv5lCyZ70gPRUI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ/l3GmveiEk7UYWMYcyuQ1RjHCTeB5BX2qXJfsXmdzLT1anP5
	HvPXGA2+nhwL85M2Nd7LwXD6SN6EMcOismP6Gs1/xNArxTmPE52GpqQF0mDoKLuNNvE=
X-Gm-Gg: AZFdTZdYneGLNO3tJ6tiTkz92aSOYEg7QDTZsrsuGny7YaYkyaKM2ZY7wTGBjnjpNM7
	lE5uIvH90hdqwv4KYrwbB60Lxavay2y3xOzov0xXH2lQMHDAiKe89/Zual5VVSM3b4JfaAiOJ0q
	ZL5WIXpLNboX3Ht8u1E5Qi5hO3NYW8xdyA29p3hA1ycjFLWoBvBb6eEItZlyw76UrfQLZwH9oSq
	7BmHhemfG8zXJzYjFVsa5xCD8BUiPZHiFKHH1iELky3haYb/kPwhgl/tyIEPDR4Bum8W8VCfD/B
	1OO7dbztB8VEfwEgsJf/VeqdzTJl2u5IYH5jijmUlQiedqed/NLFy+/1jbrB19/bm1YrSXnXLuK
	AvJqFIJOYeCV8RieozALD8O/k2RwCG3/G2Cl/y1ETkRklbsfVoW2dczcUDZmZUuvk5m3apLlQxc
	TVKpj65EUGxbCAGrwakfkG+6eL0kRVXYXueU+Rxp3yxr6hTOdGL13KY+VEXQ/HHH2HWCz42CfUc
	Eue/M+kq+t7ZPTRNLnNolrZbWRBFlQPluEyQCLQ/FMX/v+PPj7VDo+PqaR1+C0gtINO7JM28f7Z
	6+dtmR6jUGOORJVIXkyd2yjPXGMQ08s0z138RjtvAZ2CvPHav4hIJ1UefFeVzeB7+HrZaxA1kFS
	I4XPX33XUto6v8mrLg/zYCnNOloJVcidQJKrreWBzRxWz0EkKEzg=
X-Received: by 2002:a05:600c:4e15:b0:4bb:a5e1:7497 with SMTP id 5b1f17b1804b1-4bd9e0df59cmr86049065e9.32.1797596746694;
        Fri, 18 Dec 2026 04:25:46 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:46 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 18/51] ceph: drop a reply if its session was torn down meanwhile
Date: Fri, 18 Dec 2026 13:24:52 +0100
Message-ID: <20261218122526.3429257-19-max.kellermann@ionos.com>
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

handle_reply() releases mdsc->mutex after looking up the request and
takes s_mutex only later, before applying the reply.  If
ceph_mdsc_close_sessions() tears the session down in between, it has
already unregistered it, failed its requests and removed its caps,
and ceph_fill_trace() then adds caps to the dead session.  This
becomes likely once a fenced client stops waiting for the close
replies before the teardown, as replies may still be handled on other
connections then.

Check the registration again under s_mutex, which the teardown takes
after unregistering the session to remove its caps, and drop the
reply if the session is gone; since commit f812377be58c ("ceph:
reject mismatched parent dir and unlock new reply dir inodes"),
out_err releases a target inode that is still I_NEW.  Publish the
target inode only there, under mdsc->mutex: the teardown reads
req->r_target_inode under that lock, but handle_reply() used to set it
without any lock held.  For the same reason, clear it under that lock
before releasing it in out_err.

handle_reply() takes mdsc->mutex while the target inode may still be
I_NEW, so nothing may wait for an I_NEW inode under mdsc->mutex.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org # f812377be58c: ceph: reject mismatched parent dir and unlock new reply dir inodes
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v4:
- clear the target inode under mdsc->mutex before releasing it
- document that nothing may wait for I_NEW under mdsc->mutex
---
 fs/ceph/mds_client.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index a8cc14dd1033..85512a9a5d23 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4202,6 +4202,7 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 	struct ceph_mds_request *req;
 	struct ceph_mds_reply_head *head = msg->front.iov_base;
 	struct ceph_mds_reply_info_parsed *rinfo;  /* parsed reply info */
+	struct inode *target = NULL;
 	struct ceph_snap_realm *realm;
 	unsigned int nofs_flags;
 	struct dentry *lookup_dn;
@@ -4316,7 +4317,7 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 			mutex_lock(&session->s_mutex);
 			goto out_err;
 		}
-		req->r_target_inode = in;
+		target = in;
 		ceph_inode_set_subvolume(in, rinfo->targeti.subvolume_id);
 	}
 
@@ -4328,6 +4329,20 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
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
@@ -4408,12 +4423,13 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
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
@@ -4425,6 +4441,8 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		doutc(cl, "reply arrived after request %lld was aborted\n", tid);
 	}
 	mutex_unlock(&mdsc->mutex);
+	if (target)
+		iget_failed(target);
 
 	mutex_unlock(&session->s_mutex);
 
-- 
2.53.0


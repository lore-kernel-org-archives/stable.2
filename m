Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839550;
	b=4Fam6OWZq3dtQCCYz05qm7YDQsEpqLbSkfSs38Q4HfzNEC/Z8m6ZHQDsDj4iBSuAO7rb
	 jj0jaXAG9QYmWMbMIxprqaYnbtDZdUHYqh4JXa365TPHZi+r/4DkAfgov237Jb+Z/nw5u
	 BBstGSO+GYSenz+OmeHBRBuYnZCJwfHB3mNIMRtV6J+Q5E52D/a9IqlTDb22MhqQ1ki+C
	 7x5YeTRf576JL8mwb2LLg/OlQGbtsnLowCfDyV09XwmMuH0ULv0cfbRh7yJFSU53vRb+l
	 d1oJxkZR1GgEi0O+S6BW/IWfP3AwkSvzOJkJS4JPgzJjlgEkDLGdIDhfSB9M9ZbTIQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NkYN8JkAXUwb9bOslhDW/rJMqTRimch29DgpsLq+xpU=;
	b=bj/eQPFZVKBmbxSabJOQH2gLvU8WeX2vcDzC0223fQBiquukAl69qzglFp6Bf9Cg5VmP
	 XmxnxbavbazXhNdBBmhDfJvQe1Nd5ZsK9/Y4tU1pKhm9lmIvmCyfr82h7S/obphVrXU7g
	 s7a0boByPUhmbU4k3KmlRgUt+fQRLjOCVxh6qt4rhFFFGwQqGfiwqslCSWW8z5HSUOHGe
	 oOIUxXku8uZztLLpqkmrSzX9pFQmajp2a38zxGBQ3uj4tMfj5Z4Ugcj5+cGLaW5Rg3y9X
	 6khoRnyARoszQm5kF1yqlWK2OcrEmkSMKLKKhYVUKHkYu9mACTwYlvzZ2ioGRnhqDsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dctXDaxG;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A395606A337
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A395606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dctXDaxG
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-49d05d51553so24842445e9.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839548; x=1798444348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NkYN8JkAXUwb9bOslhDW/rJMqTRimch29DgpsLq+xpU=;
        b=dctXDaxGflycHK7XAhUMnTKInGurr75cUpR2UKO8G2ZFb+9ITa2TW8GMLljnXn1Emu
         29fLowlppV45pXOBEXXbsMfYkcB7Vtg38DhMDGMnZJpWJCz6s5jorGijetZfOyNOPxHK
         WyU3gOGXMrjwzjgOuRUpcZ+/JACc5aLa63ecLuBk8KIfjvrTfSwzJSoGA5JRd+Clzjg8
         3vL8KZDjIo4/GAWnR/mxaZFKHCLXsbQiE0eMZMCf1NtcsojEYJJDiaZRfiiGc5xpGLtQ
         6Nru5SbcP3IpiicKgBNu6FIbamzycpA+hAbUinIQhIlz5SwDTXkCbQiqoXxxt4PRVw4Q
         +PYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839548; x=1798444348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NkYN8JkAXUwb9bOslhDW/rJMqTRimch29DgpsLq+xpU=;
        b=GEJgoOtQFKUOfOiOb0AAH+S2VWrhtjvk10ZHgiwqxblS1JSiNwLmdoXXGG2Q6iCZ35
         5+NUNfUx/XQGDCGrL/LazqANVmQKaSjA3/MhF69u+zCjxyIKpdlHRBpe/CRx2XAZ6PSt
         ND6LMffeqXKh3ljdZ/iLRuOjjY3abCGK1Wp1VdIFIZDYRyfu1+o4AItU3f3Xb9jM9RqJ
         WyfxaVxwoG+jpvpmsSJsX85qCAXAqRZ6USixTn8QF9femS75q9vzKsHZi85zJxWLY8jE
         e+9Ngn8Bi9XMh+KiiHO6FSE6EcwImFHZngPqUNkuvcSPQOfYbXcepJxdKBb0NusIIvyK
         CHbQ==
X-Forwarded-Encrypted: i=1; AL+hErFbFoNkbbQ6QsYD1S7zt5PGUOvIY9uCRWgWZ/jVUdrvfpBuiuhvDgNo1tbO0UcdtJx+drEB9Sg=@vger.kernel.org
X-Gm-Message-State: AB4q+uECjJhcGC9O3+VrQ3oIW2airHWX9kkPRTMuabma7ShlZ8oyXkD9
	IB4hZe+OLtevabG6BeGOWtPscGQ3XGtgaR64JmJQG9XlKsfD3kk8S8d4/8tpMLEIZe7xW4eQ3NR
	ZPmVZ2IQ=
X-Gm-Gg: AZFdTZdgNkm3946l2oVYsaHOr0TApkL1OGXkfjemi6DeOYdumy0suBMT0VA5uwVdau9
	xlUD5y2bO1s7lHD9o9MKXB8ZGdAvskQQZV+zKCpT+hrMTvRwvKmcWE3vW1pwdMiWAQE+kmHTIN3
	ZrQaZFOKbQq4a0sXr7mrEm+68+0304IHPmqsDcfYPGCjhDtCHJ564CiuJtwmYOj8G9NeyDmigtb
	9GyFhdF2SC6zHkXPNuSh603MGhzIdQPTaVeewn/mE366b40HyKuLqFTqH7/Q+oy+g2Jj5rbHyyX
	oTnU57oxvqL9U0r59YozAuBfYhERD6cmdTNv+yHaLMC9EgYTinF48fs0qqx140Aq9SP+Z9GoLeu
	tCUrqIGMEp4Hp+SlHSd4yOcau6sBcnGwC1XA2WVeWTCywK+LzRknu1WLbhI77xBNcGM+wJa/PL1
	uzxsb8O31To2uZ2Id3sA43ppPcofW8mievWCU2De/+6Y27sDbN7d0z6/9Ch+sdyr0zL32fzjOi2
	+VpiphIbbAdnKUE7Ak+GL4eR8sYd8OoOABjsbp79oCz0dZiOWbaLwzMvR6URGrMatvrOsfoYX3e
	hLzB8OU5qCLVj7rxQtiZ03QUmloNyQ89x8LVII3TVlNiaH5A9rR+FNdDh8ynSkLhzxAWCH4E2s6
	2cihY9gWynPJq/HlPUnZj5Ar7H+J4Cu9ws5rtZcQgA1D7xrHRZw==
X-Received: by 2002:a05:600c:4ece:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdb25331a4mr108431705e9.6.1797839548644;
        Sun, 20 Dec 2026 23:52:28 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:28 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 04/64] ceph: don't link the unsafe target of an unregistered request
Date: Mon, 21 Dec 2026 08:51:09 +0100
Message-ID: <20261221075220.308494-5-max.kellermann@ionos.com>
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

handle_reply() adds a request with an unsafe reply to s_unsafe under
mdsc->mutex, but links it to the target's i_unsafe_iops only after
filling the trace.  If session cleanup (forced unmount, removed MDS
rank) or wait_requests() unregisters it in between, it stays on
i_unsafe_iops after it is freed.

Link it only if it is still on s_unsafe, under mdsc->mutex.  Then the
item is only linked and unlinked under mdsc->mutex, so let
__unregister_request() test it instead of r_target_inode, which
handle_reply() may clear concurrently.

Fixes: 68cd5b4b7612 ("ceph: make fsync() wait unsafe requests that created/modified inode")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 6f9c555ef229..bcce96444cf5 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1376,8 +1376,7 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 		list_del_init(&req->r_unsafe_dir_item);
 		spin_unlock(&ci->i_unsafe_lock);
 	}
-	if (req->r_target_inode &&
-	    test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
+	if (!list_empty(&req->r_unsafe_target_item)) {
 		struct ceph_inode_info *ci = ceph_inode(req->r_target_inode);
 		spin_lock(&ci->i_unsafe_lock);
 		list_del_init(&req->r_unsafe_target_item);
@@ -4376,10 +4375,16 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		    test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
 			struct ceph_inode_info *ci =
 				ceph_inode(req->r_target_inode);
-			spin_lock(&ci->i_unsafe_lock);
-			list_add_tail(&req->r_unsafe_target_item,
-				      &ci->i_unsafe_iops);
-			spin_unlock(&ci->i_unsafe_lock);
+
+			/* not if it was unregistered meanwhile */
+			mutex_lock(&mdsc->mutex);
+			if (!list_empty(&req->r_unsafe_item)) {
+				spin_lock(&ci->i_unsafe_lock);
+				list_add_tail(&req->r_unsafe_target_item,
+					      &ci->i_unsafe_iops);
+				spin_unlock(&ci->i_unsafe_lock);
+			}
+			mutex_unlock(&mdsc->mutex);
 		}
 
 		ceph_unreserve_caps(mdsc, &req->r_caps_reservation);
-- 
2.53.0


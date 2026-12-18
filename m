Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596738;
	b=Ny/Te0aokwMTP/mqpY6YakT5aOnEpo3uVhHiYdxG0M42EDQqWythtQtvgX2emd0Z3CvJ
	 Y8K/XDPPCqB8unxatrvq3ZDQBfjAbaK6A453HAvFlVKJul/5Y86HefOCdmhDosgzE/R3k
	 rYi0fNi9YjPzy7tXIEKZpMVnm7WxaD2zC5CqTpS4iKWyr26OKuNSikBFJhsKvO/1RaGD3
	 WvrwzVcK1J7uENp63A2XXueWy/sbgH5MNKaOnm4IMBEoDKn2ldxgCwCytzk0zgXO1f44v
	 lX2x5Xr/zZbz8DUevFpZQn1GNCQ6Dxr61QUs+u3TKLW6SjT7+03XQHBD3qTdUV9Crvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XFcPPQk1CQhAZ+0IFymQn9P9vy+KJVpL25XBVYhgKoA=;
	b=cuNUtUCoy4qdS9ftEoeqrSAm2ZkreC8LbC6FZwsJqJrFFVWpkAhZU7XdSquNnINElxUR
	 OcZe0jsbUFYt1IpGkdwj5C947+e1k0KjSqnJl5ufIRLh872A7qYx7/Yx54RmhpejPPz9g
	 nloWE5Xvu4SW8HnSwGse0fd2sJT4RYlz9lr3yi7Hb6hC2B+eOyiaKwbEXyMTeD4ELeQ20
	 kcNsiKdS9kNvrb//znq6LjcoR+20bDBNGo3kMprzfjL3EdCHonoX2fy7Gl/jstW97ZG51
	 //iDT6ooWUH+l8+nP6hgthAAX1EDQ4vzjXs+uC/d60FARrnErXx1/BM/3Mr3gVD8+Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=R8AbIiZt;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0802606A6AF
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0802606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=R8AbIiZt
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so11532545e9.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596736; x=1798201536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFcPPQk1CQhAZ+0IFymQn9P9vy+KJVpL25XBVYhgKoA=;
        b=R8AbIiZtTUI8OeyjNd2zKIxrqaopBrDfokzYcV+s29Uon5s2ef5vzOREuzMx+A/fQf
         7VYMrCmnUS9eKU/dIKTWqGLcJDZ8wgLfgIMSOhHxbW4u29IhTukwNgsXS7OG1QOG2Lwi
         eJw/HUgaQ+Y42fflkVcM49RKwhBdKx/6puPPz5oX2IWx/h4bwj/9+VY7HdNXAaAbxheZ
         IQ09ZEV8a14W2Ipr2WahOJUGuFPECoHivE82+dDPCwn7aQIMFxPumyKdW0pkfD4s5uRO
         EsWNBXzMG7a5MZOlfgrUIBaNP/Fks0UlTkjP/bJO6fq7RWFTvtBA9EY4ExYjN7AMGh2u
         43ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596736; x=1798201536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFcPPQk1CQhAZ+0IFymQn9P9vy+KJVpL25XBVYhgKoA=;
        b=0mynzv0v0PhpApco3lcus8tTV23qa1UFFRhig1gBKZFcN7/dLsHz0tdzeeAuhCcgt0
         CZtuqFFW1RdA4W03xqijUYF8g8lEpXxb0CReOCodvIPXfmRTga3ieloEJcmG5Zp7u5/g
         3FyjU+TheROUMmSENbW2JmTyP+mMzylxhyQx4lQwbV+RTi+3qjZU8SaMObYdKm8d/281
         po+ZbVliF6vyTzm72Sp3ioo5EppZ9YJMEkLdFOMhLb3DZJPipKL5kc9prNWF/m/OCg2c
         ovbm1jd+wLQA8wa/1StEVQ4fz7nsZRiaNzuzfmNdilHe8NYJ6clRXGXz0/6QyAeTNuv2
         tnAA==
X-Forwarded-Encrypted: i=1; AL+hErHM9NMdQtdiFCTWojT/QXoFOW6nwe+ycQdezIjJddd7wu0qRR7rdmTZyOIiu9tqf0MmgMnL4NU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/wi3FNHbHAsCEVOKS8crOBzyDb0ju3elsqxFepy0w0AAYohBk
	mwlS8MfZruFKRxhP+iX6wTLI/7QdwboYlvqQSyS+/CB9rxvwCg+zmnWyl2UsekOriYc=
X-Gm-Gg: AZFdTZf6vwTAEQmfQBTcGRHBRV2Gbt4F4t/S+/xMzT2HOBCZCKKFtXP1beu5BHim47Y
	fIEEbeSABetoRV227c7ypgs48bcrhr1BtV3Tcche6qN6dw1/bhvJ9xPpWFVbxB10vjdoQMgUznS
	uxw59ZlXda0RpbZryLXQxs0jpvpVMEQhJY/b/WII2jrYsVpKPGH+WxDfvqTuV1LgcPSSZPC3Uv7
	hzxkUf8pBcAIVySDXggisLw2rrFomj+LsicRcZULgQAQuD5w6nI73O9DCSG1riInNTg5VP5VpUT
	NzFySzUdPPlVly5XgRQoO/0riA3iCbZyfaA5tBpA/r4oTssp6H5mN8Mvsa22TkozKSCh8JrkgQ2
	OxED3O7ihjlbvRhYqgy+e9paiL883bCaP8Sfmo1hUovfxVjLP0SB8oAV2k4OoPUMoDG2/rZ0EBw
	oaF4vLkMltxh3xu33JXLWg52EsQcKEZ6HD//pyt1gDBOm3GH1b9JpPlXLgzyi1TH2UJL2JPi2zN
	eQlH+jh2xsTsa6R3UCXxoFtRUUi1TsgPgtFPZiQb8xqEGJMZ7KPa7VBhtXhSI3Hp7FlsGUhhmA9
	nnVo97eQvZQJ/IbT8iUD4NOz2tOkdwzRo7svM8Ht0dIHogH+wXO52v9IAFP+zctUQvsxMopfgLA
	AazuFxkKh0I0N7Hx8XFPBsrm5VTKS+rbA+50f36tH5IYfLzP+jDA=
X-Received: by 2002:a05:600c:5247:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bd9e0ad8d4mr88423705e9.9.1797596736269;
        Fri, 18 Dec 2026 04:25:36 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:36 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 04/51] ceph: don't link the unsafe target of an unregistered request
Date: Fri, 18 Dec 2026 13:24:38 +0100
Message-ID: <20261218122526.3429257-5-max.kellermann@ionos.com>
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

handle_reply() adds a request with an unsafe reply to the session's
s_unsafe list under mdsc->mutex, but links it to the target inode's
i_unsafe_iops only after filling the trace.  If the request is
unregistered in between, __unregister_request() has nothing to unlink
yet, and the request stays on i_unsafe_iops after it is freed.

Session cleanup can unregister an unsafe request after handle_reply()
has added it to s_unsafe but before it acquires s_mutex to fill the
trace.  This can happen during forced unmount or when an MDS rank is
removed, and a later patch also cleans up unsafe requests from
ceph_mdsc_close_sessions().

Check that the request is still on the session's unsafe list under
mdsc->mutex before linking it to the target inode.  With that, the
target item is only linked and unlinked under mdsc->mutex, so let
__unregister_request() check whether it is linked instead of looking
at r_target_inode, which handle_reply() may be clearing meanwhile,
e.g. when wait_requests() unregisters requests after an unmount
timeout.

Fixes: 68cd5b4b7612 ("ceph: make fsync() wait unsafe requests that created/modified inode")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 63cfdc9a9846..49df651408d8 100644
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


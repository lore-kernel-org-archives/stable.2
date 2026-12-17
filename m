Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526830;
	b=lulFVP1oA+3vAUxYbBq9EfPQyXpYStVV8SJKxx8KpjJFtO4lz8cd27Eah/lI7w1hcaG6
	 nv2F/Q2JqD0Xzk7n+pvvMSz6r9FZmzws+v9T/+ssWLVjdvpwZzr20z95Ig16npJ1I8A87
	 mqObSwsqWCC5cGBUi77TVvWdjteC/fWwZSHwaP7MLCF65wYIwtz6kUDNiH/qZx48GS26/
	 xE55QLRjQ6e8W6j7hO4PQgTX62yL028O1RaB/Bct/YPjZdmAPOjbVLVx7WGWjUQ0VHgrL
	 xI9d4CAkfwFFgGEBwszoJaHYJ2AF1L0eZdu1pB8h7iqG8bQQcDdvbbpgbMRNzTAyoKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oBe2VskchFUMjAwEee2nOeiyS6B6ygbbTipuUqGAKQM=;
	b=ywsvc+JoVKgRvbcj/cz0Sdy/M/L49QZyXgjOhjK2RIOkVQQVTizg0kyX/nUa+VnG6hPt
	 +QT5JZXL9/Ia1aYhSSBdktCJd8bduNCjo3067WIeDQQwcJQxePZ89cmDmPVSVNfNLljyW
	 GKnPrYTtis+peQAB4enfViEEMKQs2L2f6s7BrnbI/zdvbnfm9t/OzGWWLObiUdfNdJPmJ
	 EJojPD5/4jDcd+oV9Mzys7LF1aczopsdNFcUgsrPRHs2wLf+BJIgJhhverbjpq1r1WSkX
	 KDWxS9hPHzsiK1YWoE8M5Nvo0EQmlfAfp4YSglE3FLOWQQcVq5YEwlrw6MS1swFTwgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LStKRFgx;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B7E1606A68F
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B7E1606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LStKRFgx
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso769227f8f.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526829; x=1798131629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oBe2VskchFUMjAwEee2nOeiyS6B6ygbbTipuUqGAKQM=;
        b=LStKRFgx4Bweft2xmIFmgn/eXpYDRCSWFqH1kREDU4L/7YOSg0wmxQHuJXeCzvRBcU
         AawRtcevCCwEMizuyNpn9IZenRwxY0jl3v6CGOG9F1sB1vyrZ0wSUmFmU1yeA+ADKXn3
         lzd8jrq9xH8ln2+IgkEIoZMC3R6a7mv/vJ9qHdffx2ZyqnCqNFgSoQ+J76m1MovaazMr
         D/Fgs0HGwLqHkEIIaNnaJ392YXbn4B/rKncByIwut1OAxxz1TF0oQ0eisRpmDqVEOE6s
         SjxnFiqFjv1sqxojfOpHKPiCT60/lF1wYD4w0RyIIptLxIdy4yaA3hTKJodzXoJdLowW
         Qysw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526829; x=1798131629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oBe2VskchFUMjAwEee2nOeiyS6B6ygbbTipuUqGAKQM=;
        b=Z5y/Dl4nUcssIjEFZkQilw7X4ZIfk7rsbhMDRLOq1N1iMYsjnRBxkIpdHxDnIhDSCn
         Z4lMjO3VaeUw7U17TWjB7AxNppX0B/fHMTF32htL2bgKTyerXqw2uSi902g1d2ATIzpJ
         CfcENtHIJH45iUt/sbJZ1N1j5ZEfF0kTRmA6L7prXe79KHl7deyaAa+MDsZGrs4E1YyF
         WoSL7N1VKvVt1tBAJfumaVTKcbV+ay4eOWTbiYpxbvhaTq5eTlkh5g1mW5JZzlvDzxTP
         ReYY3gAx7ly4q3fMl6esvZeD0V7fJACDEgo9iGoCI3pzpN6cAVIiR1PYkxejas4KqgdZ
         giQg==
X-Forwarded-Encrypted: i=1; AL+hErGBJJIprPC3MGOJMKT7uinPah49UovcLyH20FdEMT1GNS36kIYqBebFzeKBebmQ1yG3oCfUhXQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmfOgVOVXxzUNi1cmcIFFRittZifqCVoqnBEGzGE5W/RhGAo+P
	8Vx661yjVhNKRpB6jqwtgYciLadyfZHOqr1L+YX9swaiE4upsIPKj2+HPLkh+pc8OIk=
X-Gm-Gg: AZFdTZeMWXXfyjGJ8Dpprv1PRoE+Gu0srOs87AMJO1UVksHajKvo5z3yVO9IouC6iul
	kYq9j04P2Xsp/hPQQK9xTBKSPEvMtY1zskR+OK9Q+/9SCk44qDBFdZ4gL/GA4d7ZqCjn4KI1501
	ulpZiM6MIJYiBfExcdP/lNM5kij8w/KrBuHeeYD9accdn/siv+K8EuL90708xlE3yhTZyZUJpUV
	qx4OFvW7CPbtu87A//Fib8bejfE1Vv7Xfh4tgzeEsbv9XhIAjOKN2ZNAYv4h/H7avnVB+7mqKaD
	E86c/i8AUHizS32q4QbGgnxEwQcFO/QZeQbFNrmtkhgzutMuMXxuq2gCegur02qpSYXE9JG0Z1G
	qbbwMpdNy07Re5i7qmFbCCmriY9J2kdqGYjdQC1GsbrinCIrjPdY9nsoRdm4y7XVm2/uln3bG+B
	a/2byAJqj6W3OzxoBXL/eNoPoEWw/uAIID3CdVId45RK2NYOZClMCURBE1246305rM+6/HOapT8
	gsCzIKd7WRkCWAqSZsyYau9KkijJdZY74ezmM+AJt1Q3mQZ9F2KlU2uhGNcm89FpDBMD2P6YyHg
	nf81gD1gM2HkWJWIYqW4A8EcQ3kOo4NSBBCwOACtZ87+AOoJzgagkeDD9aweLNTv6LkPpicSvu6
	XonN1AqEs9IQmNkfcSCY0jZSfCbLeQpqrYpbEM0C2r7f88px2b0sdrx+CWA==
X-Received: by 2002:a05:6000:4552:b0:48d:ee35:b3fe with SMTP id ffacd0b85a97d-4ec1af38045mr3711807f8f.8.1797526828306;
        Thu, 17 Dec 2026 09:00:28 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:27 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 29/43] ceph: fail async creates that get -EJUKEBOX after the submission
Date: Thu, 17 Dec 2026 17:59:41 +0100
Message-ID: <20261217165956.2732454-30-max.kellermann@ionos.com>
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

ceph_async_create_cb() skips a request that completed with -EJUKEBOX,
as ceph_atomic_open() resubmits it synchronously.  But __do_request()
also fails an async request with -EJUKEBOX if it is forwarded or
kicked to an MDS that is not active or whose session is not open.
Then nobody resubmits it, and the inode published by
ceph_finish_async_create() keeps CEPH_I_ASYNC_CREATE.

If the submission fails with -EJUKEBOX, release the directory caps in
ceph_atomic_open() instead of running the callback, and fail the
create in the callback otherwise.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 4bc546c72f0a..6fcbe8e35774 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -637,9 +637,9 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 	dinode = d_inode(dentry);
 	WARN_ON_ONCE(dinode && tinode && dinode != tinode);
 
-	/* MDS changed -- caller must resubmit */
+	/* the MDS changed after the submission, nobody resubmits */
 	if (result == -EJUKEBOX)
-		goto out;
+		result = -EIO;
 
 	mapping_set_error(req->r_parent->i_mapping, result);
 
@@ -677,7 +677,6 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 		pr_warn_client(cl, "no req->r_target_inode for 0x%llx\n",
 			       req->r_deleg_ino);
 	}
-out:
 	ceph_mdsc_release_dir_caps(req);
 }
 
@@ -994,8 +993,9 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							       &as_ctx, &lo);
 				new_inode = NULL;
 			} else if (err == -EJUKEBOX) {
-				if (ceph_async_create_published(req))
-					ceph_async_create_cb(mdsc, req);
+				/* resubmitted synchronously below */
+				ceph_async_create_published(req);
+				ceph_mdsc_release_dir_caps(req);
 				/* before its number may be reused */
 				iget_failed(new_inode);
 				restore_deleg_ino(dir, req->r_deleg_ino);
-- 
2.53.0


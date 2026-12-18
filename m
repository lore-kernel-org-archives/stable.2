Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596760;
	b=Y8E+fVLpBHPDcC1vlLN4GFMAuoF5f0charpcLQ10leAgqzY43qtxe7QUTasG3Q25gkV/
	 wxZ2QrJ6vGtgqG7dQxDNWlcYw1XwibzPksQ9h9nN1HdtvX1ctI4vzR0eV83TfrqjHVY2h
	 pCW1yWP0imfiKUfL6HZHKSGQg33I0wZhQTDduaE+asZD3wInI592WC6GrJYYEPWSejg2h
	 q/Zl1+U1daMSIslnIIOlkdJr/XVlPXUD+MQoql/x752wEPUwSg3LrOfEeihsILUl3Hs9+
	 0QjXJ5bDuoz1Ae92eLG01o2MoS3AoRPG/HrjHFXYEnhXxHKqptlz7KKhP9fu7NL8xAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W5B9aNLRxbASuH1RDbMndetg5gEPhz8t7SGfmCqqecA=;
	b=C3U0w3fL64cKTbtHbsU4bSocLV+fgaHRJLnXxNak6hTiNtseWYYwJbzyk/V58NPpo5+r
	 a0FpFYRGFbH5Db2O8FuS2+gIPFm88gT2MgELg/6BSJAgdnd9tom7vA0dbOv37C49QzcID
	 BuwTFu1fY/bYuQlTaZoCUwRBSCO+vur7qQzpYGNU+ii7Sc1eFkf2hKH0o+6AJV8be59vl
	 JKZPabiOpZcsfuyXSUHGUTXi8ioO12BAEekeb408mp4ti7iTQM/cp7HVKyU6XT5YLELBJ
	 84fvdHZ4y8T2KfqZQe6LR2yYxhXQQoOGHxXr2UsN7VKFLSS6OeZKUWSs4HOh9tPjbDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dGDn5kbC;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA858606FAB9
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA858606FAB9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dGDn5kbC
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so11317855e9.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596758; x=1798201558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W5B9aNLRxbASuH1RDbMndetg5gEPhz8t7SGfmCqqecA=;
        b=dGDn5kbCzBoABN6fFDRopEZrFiWi2enLYUbbs48MOOSMj/2lHk4sgukMDGPlwGw8BG
         OtOOGLY6gdWg9Jl0RPD/o+xcIuTz9s+Q6kJeuTJYARAY7OzE52Sqb/Brc9OEp53YFKgf
         K+VIgn/ZDWlAKpm+4rfVUpeVpdpFTtwUwvPpCddCNRAn+HR7ACFluihnFJeb7kxJxwDF
         ShbG904Y0UAz16jgRionC5IsUgy8SEYkb8GpOZ0Jkln+2gl7FWZaZc9tnohKZjpYOKko
         XH1ynMb4GcS+XLBkaGBqMxxFBokedf5EIBHRl1oube9nmEFAFnaiCBN75ZSzp+2UMbNF
         c24A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596758; x=1798201558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W5B9aNLRxbASuH1RDbMndetg5gEPhz8t7SGfmCqqecA=;
        b=FlF/esknFE+uG0xkNWNRSmTlhscMXJgO1LJPOtzBPP0yzR67SC5aTkUfL8/POFSptW
         U/JYUufKH9q3hwT1qgwdvCWKlK1mi6VL5np/MubdZdMVo1s6j7Urgoc+2O6Qfqlepxwg
         40/Z6FDG4VbSbLu0lvWvkDVD5FEh5siRoDa4/j7wuAogBCj3uZeKhdJdx1qfeIXpjwnT
         WrhDPSwT8Su8saQEc70J8eaKfJdEVAD1u6JeV+v4GoHsjLC5vYvgz2J9bgUzGYg079zV
         Y00mem1Xdo3UAI47QmxwVJevhDOANJZM+m+tg1Wy4rfIfpbJbQBTrvpI4Ch9puHV5aSz
         izSA==
X-Forwarded-Encrypted: i=1; AL+hErGrqsn7aXMe6Hx0+f3uFpbKGODEshcT3mNe9n3V8SHHIxhpeSAcWn1t/zuV+VvhfSFKSNHAJMM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNtkSPmsipiYrPrthGmEWU2MmsQqApAhXtaZ8MbPCBctEbFq82
	J52BzTQ4kJ/2dNLvCBu5GN0JOtoalJczckIMIHCEznv7dj/VmMtSlzW9xKGBC167W2Y=
X-Gm-Gg: AZFdTZdRe0PTYWp07Tr4WF9zfAKLqInetfVHEBTlhqjn8tM8Ad+RVVwQo/5RHiSHXX+
	byUwSOfasxEKpf98z6IQZfPazaksyTy7FINp6RcJmFsV3nyptoJgt8rUE1gAc2DRYvdVS4xyyyO
	lB6kkATOxo6NWj2I4p/IiWtab+bKcrM/y/0K51EFEPzAJ9zyOqGqnEz6p5MJ52rxGZ05KSGYt2K
	L1uOamK0wSKAb2/xAfkpe0utp0NVDKzvesBOcK5MRH1cs0vXPr2EnW9D5fEd4cK9jpZgUFCkdXb
	J6K8pCk+m9CecAk6KcsIL0l0g9zTmt6mJnIbmSp5PJWFN2SfdI2DZUTrgVqV6NQUd/Ikzjpe81R
	tQIgV5EJTnC9U97PpRoTKt+UqjmOmi5Y7AtWqh9HFTivwMcNnbAMmKQrl9ZivX7pFYRsMS6Baon
	Mm1ubO5lvX52Gj+2m13BbBvJOiUBsO2ktTwnguhAhyJDGUbLI3aIe6/ZIybU56gBVA5cvo5n/s9
	usthLVdot5QGEHaDyab2SPRP+LDEJT2ix5ZoHwLjOC0RlCrOcD+8ByoPCzJkDTisVJIPuGmSXVH
	MR9qxOe5JVwcG/MEAop9T7UkPLy5Ms4hrsDJ6HWUFTH3x41PkzFphSkxmcIdJSK2X72kCVnZ9gm
	IUmdTDsLNZ4i1vRXjm3HioNK0CMc3Ku7TWsr5uFENTUdSEK2nUmfy/xpKyxlCFr6PQvtOzI3R
X-Received: by 2002:a05:600c:4f46:b0:4bd:812a:58a with SMTP id 5b1f17b1804b1-4bd9e069d07mr83675725e9.3.1797596758318;
        Fri, 18 Dec 2026 04:25:58 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:58 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 35/51] ceph: fail async creates that get -EJUKEBOX after the submission
Date: Fri, 18 Dec 2026 13:25:09 +0100
Message-ID: <20261218122526.3429257-36-max.kellermann@ionos.com>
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
index ea973eb80e61..06a1383ba16b 100644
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
 
@@ -1001,8 +1000,9 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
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


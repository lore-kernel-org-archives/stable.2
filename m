Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526818;
	b=vgLN2fi9/UySSCGbGtqBN8V8kExnZugbBGsjJpjt8TIhUNjIgRhixRCM0AxyR9Yruqyy
	 jgrottN1elrtXvmKu4ii+y0K0apImnZZP3B74xUjPPIiz5WwglG0OHiy/dv33+uwZRksm
	 9PaC6/kyxWeE19caUPe36ftoKbaeegOzMy/Mu7SzZc02jnAqO9X6Jfz547RnCx7ymZw6H
	 28YavbPj1SQvij0Ylxa7wKjLL/2nuUIw8FB4He0YnmDpq/atla3sqxSTATByU95mcbh0Y
	 P4FtuOyUmenCgvrRb/e4FBCJueLgr8C+5FHDYSqfxImh8IviTdPZDqnlWkvbSwgoZLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5kTTIay5EPSRC+irFazsIZfDXCweEO3Hj1y6qMzA9Sg=;
	b=Q3wKlLaUsZ3xL0M0vVRunRjxb8B3qQjS4Glut+YRjJZPVp3YkNXDivFRaZybcQLhtyq3
	 +2PDgO7CcTVhtU4ze7Fh6Xf86WxbrW98QuMqYeoZfNFDFNZyPFqZQpLUhp6rDHPSl2WpD
	 3wqfEELS0yqSFVNUAoTw4YE1ytuRWQ7rjCzq+TxzylKkPB0nqtjmSCSBIJQkNY1CK4hO6
	 +utyFe7G/o+Nn2+UOiialC+Kqsz7U25UXlWlvA+1MRvYAoe60l5W/98Q5vA7n+9fT6+4l
	 z4QvmkCzB9kLAirNN2Vc0iXm55dCpUXqhcNam7rxBTOd/WMupdjqaN0tZw4d2xXvw/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="GRjpte9/";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD210606CE66
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD210606CE66
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GRjpte9/
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so617245f8f.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526816; x=1798131616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5kTTIay5EPSRC+irFazsIZfDXCweEO3Hj1y6qMzA9Sg=;
        b=GRjpte9/K6SvvGtJk070ITWQcEOLPkaaPtmMUkRT4Gwcl75fHfsrS3eyl1C/qDyvwC
         mU4gjaqxH06Uzs/U4N/RxZFEuBuyLGELDuwrHerrgKVJ7Ael8o/H2jr8Xw+Fd9RaQwUH
         8GYzWdOUa1pAYHy9UhBg1jTdBTFl/Ly+4YKJMno4c3WYgQ5tDpfjLY4X1HKB0ToiPnax
         AQiaMOMUjBILn0b+sG2bD+IbhfgMd8VY+sG0MYjYArrY9G3+ajQVVgdHscGSE7Fb5THK
         OldftliD8kx0aQd8Xo+B22vtSo8AEgQ4q9SyTyes0ZyYQ0F9Af1wce5OnqhXyB9i6hY4
         g58w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526816; x=1798131616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5kTTIay5EPSRC+irFazsIZfDXCweEO3Hj1y6qMzA9Sg=;
        b=FV6LDUiswiyWRVciiutbifGFhAStcGsSIZJxM/WZRFJhHMBY863QIkOPErG7UTJ29+
         epYr+nMeSySVnrYxKeKjvm81Wez7qEeuvRRJo6BKDG6d3abMh0CRvPLG9wc846ezX80p
         L1S3Vv5+EIOVziy02sLadQKNoxjleU5IVNKzy2ED+0Y8dCSzW35OtOCeQuW1um0Ky6KB
         XUapkKF+OU6qqtsxObgBsKeqYFjoFOl+HAyJmkZgOLyL1SZEnFFcYKK1pfYBvEBvfAcl
         jnt6tc35mBlJvs+GMoMbr7U9hJ1XqaeDFwlrXxdTTByxz8g5cpD4XrQ2xO6MXUAGEQSv
         sJCg==
X-Forwarded-Encrypted: i=1; AL+hErE1T27gpLUxjizuU446q5kZGYJnelH625wq/zK/jpO6u6imtvGjBuudVFeX+9Hgb/g0+6p3AKs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhkz9f/cleSQfEPMbv/5TsP433apioXKQH9dum+k68hIvu0A5b
	3gW9vqv5vnwAdJe2d/FfWnM15MT/OEVTV3Oy2l5r1wtpsaXZSYAmcsDoYWtd8y04d23mhDM+EDp
	GkV5w/kc=
X-Gm-Gg: AZFdTZeCH/5IGeZih7Aku5p5MKBJvWSIhnxbetGaF3D4n6utDonP9ziEZ4fYfkllWC8
	jwKnADp7x8quOtZhFAPnCIGFd5F4WkZt44jHoERQ1G3GVV1Bqkfdp9DU1hOMg29XO1LLti0xJXm
	tn8HGtOKxiKhhHYZEjAb0rnOvyN9NN43AlwXUkqPLBLGMsOToWla81u0HtHqnCa3EXcAlGYIwek
	bSjTOwv6JnFxKrVEM4zJxo98FAZ7A4WckDM/9eFm3kpWq2HJiAYGb6CjWE4RfaEs+5MQseINTmp
	MiprQRucD81ofLMMvwREYcc8nac9W+fsAkwRA/eo+e/XzKIxHt9uTmXCr4Ra+5t1PCk+xJ2K0V+
	uB6ATeuEt2fUjITt3JY3kbuQMROIBxAP4HoTBt2hiT8b60TRG0yqGG3PYk45dwaNbuLInn0Nc1L
	gxoT+HJhTx1dkCvOiBsCMwVj2MIOxj5TqNiytfvonqIc/VBSx+2GWBJHYOtDK41DMwinLQDvHzc
	5q+zoIHXVq13nyu1hOYYSbdDyzUNNx+da3/hE+BbWhu/R6r8WljszYsaR2jUZdnCrr/U53EE+P3
	Ujle0WD1MpmPBpQL9EPx7YPN/lbNY2HQZ+2HdPEqlM0AZV9+WNNHGG27wrzpH9l1T7DDhzXgB8g
	r6Ir2VhmPVaUlT1TETa4lI8jML6WrLex1rDfFbdjjj1zgTQQFX4k=
X-Received: by 2002:a05:6000:24c8:b0:4ad:2699:74ec with SMTP id ffacd0b85a97d-4ec1d6a6415mr5454073f8f.39.1797526816335;
        Thu, 17 Dec 2026 09:00:16 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:16 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 16/43] ceph: use the target inode of a LOOKUPINO only if it succeeded
Date: Thu, 17 Dec 2026 17:59:28 +0100
Message-ID: <20261217165956.2732454-17-max.kellermann@ionos.com>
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

__lookup_inode() and __snapfh_to_dentry() take req->r_target_inode
even if ceph_mdsc_do_request() failed.  If the wait was aborted, e.g.
because the task was killed, handle_reply() may still be running and
release the target inode on an error, or the inode may still be I_NEW
and unfilled.

Use the target inode only if the request succeeded.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/export.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/export.c b/fs/ceph/export.c
index 1466c46f0691..7e32e35092e9 100644
--- a/fs/ceph/export.c
+++ b/fs/ceph/export.c
@@ -159,7 +159,8 @@ static struct inode *__lookup_inode(struct super_block *sb, u64 ino)
 		req->r_ino1 = vino;
 		req->r_num_caps = 1;
 		err = ceph_mdsc_do_request(mdsc, NULL, req);
-		inode = req->r_target_inode;
+		/* handle_reply() may still run after an aborted wait */
+		inode = err ? NULL : req->r_target_inode;
 		if (inode)
 			ihold(inode);
 		ceph_mdsc_put_request(req);
@@ -268,7 +269,8 @@ static struct dentry *__snapfh_to_dentry(struct super_block *sb,
 	req->r_ino1 = vino;
 	req->r_num_caps = 1;
 	err = ceph_mdsc_do_request(mdsc, NULL, req);
-	inode = req->r_target_inode;
+	/* handle_reply() may still run after an aborted wait */
+	inode = err ? NULL : req->r_target_inode;
 	if (inode) {
 		if (vino.snap == CEPH_SNAPDIR) {
 			if (inode->i_nlink == 0)
@@ -281,7 +283,7 @@ static struct dentry *__snapfh_to_dentry(struct super_block *sb,
 			inode = ERR_PTR(-EOPNOTSUPP);
 		}
 	} else {
-		inode = ERR_PTR(-ESTALE);
+		inode = ERR_PTR(err ?: -ESTALE);
 	}
 	ceph_mdsc_put_request(req);
 
-- 
2.53.0


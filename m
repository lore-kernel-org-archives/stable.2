Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596737;
	b=cOcFMYQwa9JbikRb1tdMGs8yOMe9PMUh2NzB+Jh0daXJMm/mZ505F1HPggT4m2FZ6KPt
	 melDvCb2+bhycWFnKdeu7maSWo8g5mk/bRHG58d4PAPKjV5qZPrwo5PC4Qoz82alwwrhG
	 +wZOIlv+0eSwazXjy87IzQUXH9YVg6uVzdeJSXirF6ASOy3zk8MS3D42HVjg8wLGfUWJw
	 qsS8CMd5o3OJLRPjy1jwIEHlR1kys7vxOJaNC7UBQO/1mNCYkGc87PuU4G3Mr3y2Mp8xF
	 7FBVpMMY0OiGmmF4/CA9tZuIoFailsqIxiIaTpztsZN7vh6y1kusLQRArxen3coYc3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=736XVVPlqjn0BmKyAz/mrwHOFHcW7dhKqlHNZvTPYRs=;
	b=H9g1sgKqE0tdVi+fVUiL6/BYwTrdywQBZgjqbR7L820FKwA37YPoaZR3sIBU2k2R+XbS
	 Z3XqYT2tjIsSLyaieYn2mPK1tRWVyH+3SboekG52ZK4KFMELrwARjR4fJlZxj9AIc4tB9
	 Z9RhV6YmlVWBRIyd7uxDSG7dO5X+aHDce0Q8b7XeTXSeRaXbxTIZMdl43/HaodbN//0Hs
	 RYnu3xvA7NTbbvtNQddQwZmofa6hnEzzBZC3NcLLOmO4xMnGjN2fUaG5HQ0uM00wG0tTL
	 Oaxz4yY6Op50ME7j7c3CDQPgppnPA8Rif7ajYhJZOy1axCPPFIqMhnJn9nm9Ri7uJtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Ql3+SC83;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B82D606A69A
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B82D606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Ql3+SC83
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so15983425e9.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596735; x=1798201535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=736XVVPlqjn0BmKyAz/mrwHOFHcW7dhKqlHNZvTPYRs=;
        b=Ql3+SC83iWBcyY33YHlJsshBZWGFb5HzpIZGxStsHZ3SIdDYqN2qFQs848BI0yUlgc
         Ct6X9yKxQttoBsDlkgmIWtEJnyRWj5zK8U64uzEp7/dZUA25he8UpXNYLTnu+hoRSiL6
         n+33pdpwvdzpaEAByXclmLM+28Rzo/hq3FN1miWdkkGC2/MPnFCGxBYtlP3cCmPG1cCe
         ycNHqSYr67TPnmO7w0H4y7sECl/FFtKEiLyHauPamNbtotDWiAII6hxAthHi37QW1uhu
         KnSC1sH5ma1QTa0J59RtFP5N0iHHWP41c2XfLmOW0mXUWKP/audOKNMzQ/Y00gRcGDyD
         MmwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596735; x=1798201535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=736XVVPlqjn0BmKyAz/mrwHOFHcW7dhKqlHNZvTPYRs=;
        b=gV6p2Sgvj2YSN/CqwEDJ0SDZTQegDLGAHG4fXS58LYbHyKWbowm+RsMYKm/CqnBnyh
         ZrL97FeYWqeuPLrEER+QBBVVnHh8+YEMekV6uyZFOJ/1lYmaTup1C4KLIRaNgWZyHx9o
         Uw1q6+zWLqiNBoFFThVFYSeemy5Iu4rdAE6xfdDNBixcaMe4cUANBSggUy4n7r2FaBdl
         aD4KWm02x9Ha2SYQuAoBJb9STuJ32xq7ZIOoBhII71iO2gw6gJutNhP/udEoGEW6ZdaE
         UcbFkwCufUMxj7Rt0PX+E619eP78CXHznQAkd/abGd0qpqjGLlO+8mZ8biGQ5ceIknLj
         1vOw==
X-Forwarded-Encrypted: i=1; AL+hErE7Y9xKcNjxwDxTJgwqFhUp0OyRfAcaBRgJ80UBtHOPJd64TPZq0eHhLklEUFK9g7RAoGkvgKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFev97AuT0MuWAyLw2WDhzCeoUII6vcC+CuEq414Mf5b688MkCl
	moz9Koq3Ql/Sl6cHurnbbNyqkK98rd0lzqWenThKUAwU9IG6fieolckw1PGQFGfkdQo=
X-Gm-Gg: AZFdTZeoHo/GhqZ1bkpKS4p2O60/D5N0cDNSGcUQHUVjhgKlhsB+hM1TyZMdJk+/T1w
	3Hn6NMbwc7UzxOSW/u+RRuuG3bCZDQnAKBGtDwxihFaaqVq+YD/yWl6RwlYwZPgVB6kEtM6p4Y7
	+GTj6bpdqCMdnzF6h3OoK70BN/MHc8iRt1fPNUcENdO3zj+oT4sKj6IM3vzBsVfF+iK79bgXJD6
	6lwZpSTQA5zYbH+p524K25UKrlrcXdNqdQX1Dumn1aWrd0u5DNZ9ylvxgw+dP5izyGED4gCB3x/
	OtJxxMFHv99gdwCIQfMNTXYVg/hpF82k8o4n4/Us6Kdm5e+vZgLHEcPcsaMqGrLFIHtSgp0Wxvr
	d2vlj4+LfCxy1QTyqLYAiKrHlqljq5AI+ela7QoLB6n/Z/pBuoFUWSCG327bRUnwETdU5TVEPN9
	CWgEMwsrcLH4YbhkyqifFO/08tN9ch1KahKrG9kmlDrHyXA3VU3+D/gWQDyhhWMbAq5eafkp47R
	M4XbgcEq66lKthVDn1nKtCtlA9/B4ecYFDXtKgsjLBqv4ic9fwGfV2i2pFZDmBdE97tERzb8toa
	d/I5AOAoM2fCMp2LKNxoYGfAZKwI+1xlSpAsJeAsfHRfZ0t+AIxXRGTi1OpIhFpKorGGqdTzPx2
	UtBW6L7vUtcEcdtgQcRE9rlHZG+IS63cjDqC/z6PgNrofX0c+ag0=
X-Received: by 2002:a05:600c:3494:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bda5f72c23mr32135365e9.32.1797596735559;
        Fri, 18 Dec 2026 04:25:35 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:35 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 03/51] ceph: don't take the root inode away from the mount request
Date: Fri, 18 Dec 2026 13:24:37 +0100
Message-ID: <20261218122526.3429257-4-max.kellermann@ionos.com>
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

open_root_dentry() takes the root inode from the GETATTR request by
clearing req->r_target_inode.  If the MDS sent an unsafe reply, the
request is still registered and linked on the inode's i_unsafe_iops.
When it is unregistered later, __unregister_request() finds
r_target_inode NULL and skips the unlink, leaving the request on the
list after it is freed.

Take a new reference instead.

Fixes: 68cd5b4b7612 ("ceph: make fsync() wait unsafe requests that created/modified inode")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/super.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/super.c b/fs/ceph/super.c
index 1d6400b5fb30..d6fd7a241491 100644
--- a/fs/ceph/super.c
+++ b/fs/ceph/super.c
@@ -1157,7 +1157,10 @@ static struct dentry *open_root_dentry(struct ceph_fs_client *fsc,
 	err = ceph_mdsc_do_request(mdsc, NULL, req);
 	if (err == 0) {
 		struct inode *inode = req->r_target_inode;
-		req->r_target_inode = NULL;
+
+		/* still linked on its i_unsafe_iops after an unsafe reply */
+		if (inode)
+			ihold(inode);
 		doutc(cl, "success\n");
 		root = d_make_root(inode);
 		if (!root) {
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526808;
	b=hllbI1UWSZCq/wYmvJFWC/K1fPxF8QiR5ihJQPx6sT5y5sFWgSk6gzE1BiCD3GEJcR29
	 LjVapcPBP7iwxUOoJ5QuXpUugnVUFeqpmD09QFzjmJYPIPxF1yHu1cDKPMAnGr525EhHj
	 IhV/Wak7nYowE6Ys2F41yzmTv8/k4xsg21/oUq3NvO7GQ7Z5DtBccP3wlyu4BuXUJYtGZ
	 pp1JuCtcsS/KhuomwX8EYsDeytDQz1iuRwBJ4p8d9jw62YUHOB0I7E4iNblXLuemyWFQW
	 EIsruiGwu8cvJScdME1TMGiUFMFVtF/09RPTt6fYj7MhGmrd2i9QpOKg2rqS1pl13pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=736XVVPlqjn0BmKyAz/mrwHOFHcW7dhKqlHNZvTPYRs=;
	b=YnlAUu2R+Ga0CAy3Goqu8n11q9yfJe2Red/Lxu13RuO3B/vby7NxDCOMKkfQks/qAhu1
	 UyRSqVK2o7Nb+trlsTrBnvOLPdEZXYHrkOZCeNn4lH0l8JTw7jWEOPcBaP88nthjgP5rb
	 XlYxaWIBJnGC220x5sNWUh3foq7mPJAn65N3Igt7AtfCdhEmYbDqU+KEWTGFK4MvCI7NY
	 g41KkmzQiLYs33CvEnmMKDA2aU4aYC0F4CaSESvWWMXCXcmqD0/p0A60/stv8PXC+jVLc
	 no7lsOhC3ljgmNLke8Ty9/obp//GSmsA+MHBWfIX2/DY83qdfeg/K1r//l7fPF/qVzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=EpeqUmch;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C78E3606A6A9
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C78E3606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=EpeqUmch
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso9702825e9.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526806; x=1798131606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=736XVVPlqjn0BmKyAz/mrwHOFHcW7dhKqlHNZvTPYRs=;
        b=EpeqUmch7Ro+74j6SpyAb5UZvHB8w5sw4T29mKKdqUq/vHXVgMr20v1WKtBTYK3uO2
         Qs6AtA6VIuOJOXgXZ226DYiObUQBsfS8K/jGr9HarHOVXXlnSfgppfvrP19B+wJr5j4g
         7fFLmKWSr63g1GYGDVGasfdOzbd8vaYuWBI3IgOBcTyNb9BDPJAxXxEC5LCRMNYRpCPN
         UsFLYbRq4GHbwOU6+MbqynXH+Ot8XPPSAzCAjFT9kDg/DO9RSSPhohZAobPZ0uGV+P2B
         5JMpFYDMUiFg0VZ9AN/5cAO0GLgIsqsoL+irxT+j31GoLkfI+qAXOskMY6xaQLcO9AkH
         KDZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526806; x=1798131606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=736XVVPlqjn0BmKyAz/mrwHOFHcW7dhKqlHNZvTPYRs=;
        b=XrhTF+AWESuJuVsMh6/g9IV79J2gvU41nQ7N8pWeWAZMXFbI1MF/f6aCcR3YFJJGva
         +0hNja8TKQNuGeOKhGpgt1Pt4tKPMizc/SHanSRJa1sliCfOuq3zFNRCsmtuPFzNUe0a
         hDUd3YgDBB5TlLMyFAAGVDS5/SCMMlHXrqUggcPEd8yTdaghC9wYFSNQf6l/iLhswuIa
         Nqgs6qHcwW1eSVmVmH5T+2jMxfoosj4J1rLkz+cINlUzTrg6U5LKUFOMDH4UZFSriieH
         /FLnwYqVvCdjHyYEiwTR+oP0CBc9kD0o7ZwCzfJbToISnNqvTzfSzMT0qgEldyajX7bX
         cbTg==
X-Forwarded-Encrypted: i=1; AL+hErHTs6J+ZWH0aJqsUSIt+uUbPSKlcChVag/RyURUDAY/2HgKXqlfTvyRrimo5fXfeVlTEjddLAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFd+ynht7eH1FIMc0cfcSbaBvUkNH/tadG+G5ulb902M47W0/8O
	cG20GhROvR9lhClqEpZsdgCZTZwq+bOhffJMseWTW6JDHx3JlvFa1P6HtxImm37GIp8=
X-Gm-Gg: AZFdTZcWhvLZQX5BCgZuDcczVN+jXbmzWqCSanw5lWqG0IoqKrQV8EUxd45zVJg9jGq
	PMssvWHVqhqWqHTRxoAu0tB5gkh/x248K159uYm/H6ihkfB5RbjgWQcCu4XOUW3TEC9GmFWIGl8
	xWNyURbvyEGHnaQ1XeCC+fp9Z/nP1pyd5wthYHtthCj1BH2UyJXhS/G4e0VAoovl3jaKiGxFNEw
	VJhG81PqwnO+1hQoUe5jzHSqXxO0poW1n6h3T/CK4KUL4flTBByj//hOp1+eVruxK1h3O/KOt+z
	EjZbza/th094oOkcTujlnNOOcy5vhxbWvw8yBvp7KLNp2kce0AvXxWqR93+vZI//AqjGNXLiaqs
	Cxf1PE26OlQ5N/cCPC3RI8PeGSibOuKrMad3Y/oGdYE4g028WGim5SQiZl8ohtQquCM3twxmPlb
	B4wEvEYdNSFQ+SCC+7BZGZnm2K+q23SX0ZJ6dKtGKh3p6Et+Iro8PRq4xfYLBwmXtXBdPL8HLGo
	hW0HknOHOVR3r/oMLFCvx9KwFyRxfeI77NTtll03ojro0WHX42IjTOa9+Sj/Gq5MHv4AiUlyiaV
	gl8gy1H+XA3g/JqRKtXr/Y3jWRZMi9RPP4e7STgesKczaKXQRuiQoG0DxONbVQ7Tx+0GMQT+AHs
	sotcN7L9QZNGM/hifRIekknuk7QrohURcvShEftzDiEFVuP8IhZU=
X-Received: by 2002:a05:600c:554e:b0:4bd:a1a5:c632 with SMTP id 5b1f17b1804b1-4bda1a5c6abmr24234845e9.8.1797526806244;
        Thu, 17 Dec 2026 09:00:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:05 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 03/43] ceph: don't take the root inode away from the mount request
Date: Thu, 17 Dec 2026 17:59:15 +0100
Message-ID: <20261217165956.2732454-4-max.kellermann@ionos.com>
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


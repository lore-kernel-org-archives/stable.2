Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526811;
	b=p5SChE0f+jhLehOAIMInNjSgx15E7HG9N9nnTUjL4QjWr3oiIZ7HSaYE/Nl+sLYTokNW
	 devqk+VUQ4Xu9Q22UC/xMFBKKQSCzqmDNWdFExIB3xSwXU+nfCGrAtXvOLliVoPUR02SV
	 AvwYqmWfsY/DLLMvp6scSi1czUZhL7mCyDoTfHmijEPGd3X1QGta0rROyz0oXkn4XV/0D
	 vhw47jYz8SMJ4etatsP904eKspS/FNlj2MKTvmegtGDI0j0Jp38sXGrYc0tS6QMO3v9wh
	 Ww/X3PPHgYtkk8tw7Ib+xYR3R2Yp0k/RGv21Mosa7OuiThQ2WkIOGzj4w4j9ktLRP0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oZH9seQYh9jA3SFZds90KdssuGlRtZ99IhsHb46xurE=;
	b=Q3e3VlDTDxz/cVAE3hgC2dzqEgJ3RhDkqljwhimM3lkDaYsQlMjGtuFlAGN2Ie/tN7Hx
	 qPtXhvTC0RvXGHuAP84pjdMDNWdceK+9sQTnLWN0DXzC4CgAg1/L0MuURWgrgChcqp85o
	 FvtP+cmm8aBscZ74wyqSY3OO4bgmTlYmxjhjuW6imoPAYplGtJS74WvPjVDD7vgw4+zwn
	 bbmHYhwiZzJ5Yk4DWqOVudbPamJlGclMcY5+e+tvgbgdnIR+fY4SKJ812R8036gG3vYmD
	 jySJakkEO3Hxe/pX9Hy21XJ/XPRZp3b3iQWFhF5xbHMH4VpPt4EQhC0hEEIv79f9How==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZtWPMC79;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E7F60A2625
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60E7F60A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZtWPMC79
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491971ac844so801395f8f.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526810; x=1798131610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oZH9seQYh9jA3SFZds90KdssuGlRtZ99IhsHb46xurE=;
        b=ZtWPMC79FmYFR8ZV/ULHce/vsRwz10vom7wnvfkqSENqunYOg/s4LERpxmMji9G0Q0
         F1+p4ltHhd8f+2O1ipkZG8e4fUXTh0iyQBMRyBECxgl0qT9G8l60qz4nVpLd9iLD3KjR
         AbFyXCP45xzmSvqIFKyrBu3b6oGcy7CK/kWIiHfmy6gKJHLXnL59q3N9aLXoBBB7SNJ0
         JWshkOM6xMWRKoRPAPliZD5h+W0zYVReDNxT/bNXrPZV0z3U1kqG7Vx5Hazszp51od0k
         ZN/beYwnvAUL/cBktnm/xGJKBKbrTvpiSnwvrIc8FH2PlZfKtWP7J2b9AthyvtliTVKD
         Ec0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526810; x=1798131610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oZH9seQYh9jA3SFZds90KdssuGlRtZ99IhsHb46xurE=;
        b=URYuUO5p9PHXX1ZTHxpCGa+H6OJqm9Mk+xRO5jMRUaXPjkEITVXXskywo244o5Fnf+
         3IpAizsWlriJKQgyyjbeGWS1yQsWpP8Fvw0HrAmu5WnbbpSYCl+5Q0Te83+MMtBbsRMy
         GkKv1SjtA7b8lAd9jKc3TjPSAS3swhG6XJIuX5lI0CogmyC2rbjOXa3oQZV366Ukaq0Z
         Rw9KYsZlF8GgBmOXHvy0/OmVk7aBMHChI/SS94HlMbNRfLCnBkRTKqxJsiRglrFo9pED
         bIRO4/WqiFtJGTVVkRN1x1lrVzrhiGgkP8CoXyOYLrhJT+C2Qnvx2vuSM0WV5EBAloLD
         nIzA==
X-Forwarded-Encrypted: i=1; AL+hErHk5Ycaj6cf8DAzM53O9IxThr0hQQoPveRZlq0QKiXM4C+udhMt4qRq2Im3tLzzyEV/RzYGhVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1S+B8Qn/pGM3fIpL/pt5tqPkEPm87sIky1D9jniEuu8BMkaN6
	n0tiaFG78pl6LYNMwdi+PT2vXVcPwnlzfRM1vqXVLwqPDmjg1Gd7OUf3BcxDPsxPqXA=
X-Gm-Gg: AZFdTZd5nikTS0N7lSSztnm95UT6BMo9bJE8zWSO10+r9HbSKtO67u6zlpjMmqXHlDn
	y3IFkSxOrKoPhjux6nY8PtQEK+Xe146XByIAlMYji2SHEDflUramjfXdFsQB8yu7f/Bw6r5d0OX
	chMGr1Vdt/FBHwqqhRbX8GrcWE5QUfkQHbYw2NYcq/RkPAnCqIM9KXJ17wGNe4sUXztz2YT5bs7
	94hKHOvcfS/6hRCenCzMZGVysL6YrJS79EIOwoXZ3dyGwsxfkqWl+DXiczqKSZshIMViEk0nSl4
	e/c4Fx3MNCnTTqTT2lmx6f5QPMArSkg7+ljrF+UtUgKioCcewi8Gi4p6XfnPQVGd0fUvL+iINXk
	npZC+NTC10dAU1lSiGGSXT6TxKQd8DuUZtekBi8hjpPOXfpEVBMtPUuiX2iLY6+T1ZUPHruC3zc
	pRBsvywDKPXRvapYzA1IArEkcX6hr4XgXD9Hq/nEPujkATKF0VF8WwR23JsHGPMolC9viIcVRpn
	3KDJNGYedH+6ajdASMi4OUddD5D9gNYCx4fZBYR+OF/KDryJZEOwIzJilfRYnsiXiFMOLGqvEv7
	V5sGD/n4JMiIG9HsUltywKNAI8z0XhiZ4JpjGJ27/1ifbLwc/SBOdOa4f/CIYv9a8AfCOPasTDR
	rfR4h3btRJZ7+Ufm8q4BSOpxm86CjHahlJ+//nslUITjXEIDwubMzLd6ZoXwHouPy1uZtZCFQ
X-Received: by 2002:a5d:584e:0:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4ec2001b14dmr4749897f8f.35.1797526809610;
        Thu, 17 Dec 2026 09:00:09 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:09 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 07/43] ceph: fail the new inode if an async create cannot be submitted
Date: Thu, 17 Dec 2026 17:59:19 +0100
Message-ID: <20261217165956.2732454-8-max.kellermann@ionos.com>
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

ceph_atomic_open() hashes the new inode of an asynchronous create before
submitting the request.  If ceph_mdsc_submit_request() fails with an
error other than -EJUKEBOX, e.g. -EIO because the client is fenced,
the inode is released with iput() while it is still I_NEW: lookups
wait for it forever, and the final iput() warns about I_NEW.

Fail it with iget_failed() instead.  On -EJUKEBOX, the inode is
discarded while still hashed, after its delegated inode number has
been returned, so a concurrent asynchronous create may pick up that
number and get the unfilled inode.  Fail it before returning the
number.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 058f53e24967..941cb3717de0 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -943,15 +943,19 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							       &as_ctx, &lo);
 				new_inode = NULL;
 			} else if (err == -EJUKEBOX) {
+				/* before its number may be reused */
+				iget_failed(new_inode);
 				restore_deleg_ino(dir, req->r_deleg_ino);
 				ceph_mdsc_put_request(req);
-				discard_new_inode(new_inode);
 				ceph_release_acl_sec_ctx(&as_ctx);
 				memset(&as_ctx, 0, sizeof(as_ctx));
 				new_inode = NULL;
 				try_async = false;
 				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 				goto retry;
+			} else {
+				iget_failed(new_inode);
+				new_inode = NULL;
 			}
 			ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 			goto out_req;
-- 
2.53.0


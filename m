Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526810;
	b=1nZRrEh+uWAuD+h2l9r8U+gJHom4guAri108u1RiKAdNo6x51V2OaX8SP76nwdqDVRfm
	 AKvBJOAiQqiyQZ1fDGHHm/+S12PXY9b/mHkZvuf1MrWzDnCKYn2ArGtnqZz4wqLzuiThR
	 1CTcMoiOMfZr4fXgcg+auvfN0X8tMwS6DU2qg17ToUOK97WdZhf2Gp5E2UzWAojEI5iyW
	 aVURFS6Fx/cVesmZ0a6nOxF5whYW+nhqD03blVlfObLYh7kJit/00JeiyPDzil8f5QSGA
	 3EesPD5Ghh5NZTPsv9xpe6P9dGbLOBXXOgPqmqbgmm4GM5B0gfww2H/WmSSXIK8651g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Eq871tOT8KCDknq2fP3ReUG3rNZh2Zs74XV8mUBuiOo=;
	b=KVWtdae3sbFg/pu3M0Ws82Kp/ezt2bmsZZKmsdxOvdjL+8yCQf/nOSu5cJshGxgyDp2c
	 CSiFLN6Mhe00fCjB7ViSdMMuD3ZYfrxNDUnz/OuD0PLac3qzEjABAEh8vW+b15WnSE6EI
	 V+8m2srtM5nS0DRtK/DmVDaBbC4yd5vbywjjoKk3mb2m529nsB662+WgPMiLdL3vOexgf
	 rxzlKY7ZjYMrMJBAlfnFtRSgsfil4rzbtg9Iqb2PRkM8farhfzd9G9cmk6POkLtqsYSi0
	 0A07wgRFC67Rkq6EdFub+0p4ihrM5C+x86Sum6HHxAlAeomP5E/3JjWemwF9DZIkO3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DmJgbM7R;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56FDC60A260F
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56FDC60A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DmJgbM7R
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492690dd5daso747395f8f.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526809; x=1798131609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eq871tOT8KCDknq2fP3ReUG3rNZh2Zs74XV8mUBuiOo=;
        b=DmJgbM7ROFIvYqKX4cu+J+z3O4aGlLyiFJcEiY25YYXs8FeNJkp2zC2E7SeQpZLESc
         gBusQAj1wxcCJtPTWbD5rJYp5MywopwKj8qqMQX6cVAIO/k8ux5f9AUIfvaiNeCs39Yp
         28c3Yc/CKm+kExxonIOsy1p/Yo268s1X2vn2AKOxW1PqzTvDgDUAhzACXTmodBGKxIsh
         p96NEHGtwXRyz1GctvDLQa9xp5GZ4r2n+tXGSDQPd0hi/PjNi8KSdl5EfhQcOzrYP4va
         UOyLRdIqlqKhroLkF6AyowgUNLU6ZDGhOpUjiX5HNz6e8e+Rn39GYoGVB8Md6pIggRgF
         P9zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526809; x=1798131609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eq871tOT8KCDknq2fP3ReUG3rNZh2Zs74XV8mUBuiOo=;
        b=XZylwYOWG+IuHCQCPd7nVDQMszVjxa3CPcE4TH56vg62TbzCAcX6HTr66HkgTfEfr4
         wtXnBOiQjEvMaxLQATTIWrUftt8f1tgXNzRoETBqB2+7r2IhV+7S2eGEllw2ktQPScLy
         2XTQqE2rL2DYiDLXIsNofVHs/RsQ32aAppfbDy0vO2p11sN0YY+wXN0onkwi+/DEB2LC
         jQtIHFjPERpZ1syiMaod7Cex8dCW1HlV5EUWKt+jjK+Twld0ng3jNhIFn31TQC042X02
         F+H9t9YKhu147GBnAAD5Vc2/4QXglTiK8n2tsfOXQlzA8A9sK9bs/Bd4OkAYChtsxewn
         3lAg==
X-Forwarded-Encrypted: i=1; AL+hErEVC34pK7bqzD91rV1DYi56bs5e+ZjRzS121r5HJ3366x/JNFdp8dIsoqqLcalwmbz2ey9yeys=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFUHqqjE+5B+b2Q/uo6Zp/sQUuOZnyX9uL73JgZhfdNxVWO3wC
	dgPzTJVc46/nPq/JuFM9nOrt0Tqpk3+a+m2Gjyu9uMK4XaYhPHwwNWm4HoyOIajV/rA=
X-Gm-Gg: AZFdTZecyeDo8cy82J70Cgtz9AliuHIMjApjf4lQTVB5Yf5yy9OY2Zp2Zf+Rb7jwm2Y
	LzWs4Mrw36GnkwnlQi1S2Y6QKoSJYiqh71qgmOtp4V+m55K3QjW5xInQMxtImsL8PvQWKykySY9
	qaPPkA4c9Ar7Ywz2qsh3vEG378azca/xWv412x22THva5JeA8oYcSagJKKuyXGfIg+LWG9Ya/5K
	wDOsSPMy6cmVltArFVKrfj3tVLY4X3sdStVK438Q/uapLrbtiHcolzchhTPq0+born07jRmF23x
	OB50WJRI2zH1yApIB5tOl9Ge8t/1P9qDsrwJwMuDOE9T+lKogdEFpGGLV6E+A5Thz4Dbz4/Xbsf
	Jesf3yeyzA5VmzcKtBFbPhtOCPXMlZ9RlWOwvbOfrw33f4j66NxxxJJXn1cEhkPKhR0FMrrqKu2
	ADnfN8/s1bNObm5TvZrrRAGFg81BcajcvyhhhlagkZ1MxtCMtoHczNvG+ghL3TQRe/jLFTo2RDE
	oWdqUzEZS4s9rt5JywcJJA2h0eWNuFKefNswz3FEoAoRncy99vdj2iAxAq86y6NN9YHMPkFG+GI
	knOegPsvnTGyUg2RBPDrNJ89R0oeltWctCNfly+ul6rmD+uxVSoVBSAje6Wy9uSw7N1Bl25ibq9
	im8BvtsBGZIAtedWjeJ4QYueb/dqR4X5sw/ZOu1TovgJ8ppFaLue/HNbf7DNpWJxYybjFJiLa
X-Received: by 2002:a05:6000:4552:b0:48d:ee35:b3fe with SMTP id ffacd0b85a97d-4ec1af38045mr3709879f8f.8.1797526808830;
        Thu, 17 Dec 2026 09:00:08 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:08 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 06/43] ceph: fail new inodes with iget_failed() if filling them fails
Date: Thu, 17 Dec 2026 17:59:18 +0100
Message-ID: <20261217165956.2732454-7-max.kellermann@ionos.com>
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

ceph_fill_trace(), ceph_readdir_prepopulate() and
ceph_finish_async_create() call discard_new_inode() when
ceph_fill_inode() fails for an inode they just instantiated.  That
wakes up lookups waiting for the inode but leaves it hashed, so they
get the unfilled inode instead of retrying.

Use iget_failed(), which unhashes the inode first.

Fixes: 893e456b2c0b ("ceph: don't clear I_NEW until inode metadata is fully populated")
Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c  | 2 +-
 fs/ceph/inode.c | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..058f53e24967 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -754,7 +754,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ceph_dir_clear_complete(dir);
 		if (!d_unhashed(dentry))
 			d_drop(dentry);
-		discard_new_inode(inode);
+		iget_failed(inode);
 	} else {
 		struct dentry *dn;
 
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ab5d556dc3f8..6b3df6645155 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -1832,7 +1832,7 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
 				      ceph_vinop(in));
 			req->r_target_inode = NULL;
 			if (inode_state_read_once(in) & I_NEW)
-				discard_new_inode(in);
+				iget_failed(in);
 			else
 				iput(in);
 			goto done;
@@ -2053,7 +2053,7 @@ static int readdir_prepopulate_inodes_only(struct ceph_mds_request *req,
 			err = rc;
 			if (inode_state_read_once(in) & I_NEW) {
 				ihold(in);
-				discard_new_inode(in);
+				iget_failed(in);
 			}
 		} else if (inode_state_read_once(in) & I_NEW) {
 			unlock_new_inode(in);
@@ -2265,7 +2265,7 @@ int ceph_readdir_prepopulate(struct ceph_mds_request *req,
 			if (d_really_is_negative(dn)) {
 				if (inode_state_read_once(in) & I_NEW) {
 					ihold(in);
-					discard_new_inode(in);
+					iget_failed(in);
 				}
 				iput(in);
 			}
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839557;
	b=k/0ociFP2AchjXes55QvIf0T5RWWWBYD/2sRwGOLctkdi0cyx+x3CIn/tIgSsrsejSst
	 Le0uV8LMcTipa3j4hClsB5bal70Gwd4/m4xWztR8bs4E0dBc44gvuhAnFV/hfWGjRnj+I
	 4fDQRfZpEY5ZootbsKLigmrrco2WGeIAPyUosCkSKk5c2LXnv5CTW3dxHFTyAa/Lo1G+8
	 NjAbQFshb3hyga4WGpTXEzOQd/T3TzINAwSzMPH5fXghTDViemmpHAXcO7YqIHEB93cJc
	 4hRNF6Wq82o7ZHznk+k3uODkYaatC2Hykb8o5OdAxdGqJiTtOvsKZ/DisoWRPdagglg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2dF+znC1OyhiZcncdYRf3gbvIoUagSqiexgMeNqlwNA=;
	b=Og1v83MGR19NUACI7w52ll2AsyLtL1KJuUTfV19gwwTyMqzIbWLyheEpHGg2pdzS0GKD
	 aKgR1nk918e05XHIL7+MXIMrdMCC42qWzRGxS7YxHqNz0lSNWlDfJUwbtDvL3mdj6l3rE
	 2y6r0UWxf3lfa4NcENXfV+tVpKjfNYO3O7vGvDUQ2JzaZOQkdkgxszCU17K4SxcZgX+hB
	 qGFEj8NL1h4y77SjoLUKgUzYU+62W3yRSTsjajg4bynpoUqqLhFi6SGuYW1yOQ6ILUpZF
	 fKvtHtwl0LZmGQ8ttXOYI58Du83xHeQYO8xQb/u0PTEvELORwQAWHYzWl9dOQUDfeQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="by/PRNIq";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A648060A5BD1
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A648060A5BD1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=by/PRNIq
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef23c94113so880711f8f.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839555; x=1798444355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2dF+znC1OyhiZcncdYRf3gbvIoUagSqiexgMeNqlwNA=;
        b=by/PRNIqZdsEtALPBIuSt5PIGuLuWgB8YqmCFnInulucjrFn/1ku+T7zz08PwzoaoG
         TSrXZAIk7EhPhDm9twFWYvndyyQWGYp5bpDfItSnNYHapAbQ1ED2/Dv6raZeSpMOt26b
         YKSxbEDUTJxBLZr563CgAns/wD9mxWzW93+OduMy8EJZQX1Nm+8o6Ovf4FxlMQGXc9Gx
         CozIpvHk7bZOBOPReBkLkgfVWY34ZhafdBbfVcRsDsvLoQeHhtE1fDtiorvaFu7hngDQ
         qmxHz5ZYA1YMSO1XwS9vBQOCsqjSXb3a0zJvJJFD4gAEPekLlxWK6BzGvcXds/nSAhgO
         SdQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839555; x=1798444355;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2dF+znC1OyhiZcncdYRf3gbvIoUagSqiexgMeNqlwNA=;
        b=kArB5Iz9Y7LhHwltryNpIULpOTIN4WoN9Rr/4hAL1HwLdcVDpBP1YkZwdcfEnpaanJ
         pJgzSPvAyspZjYTV/DmPigDFH+fvWd+EEV+YiptlGqzSbD59ZRiPFhG8jqduCTLtROc7
         tJajmwHAFsooDcnk09pESbFKMqIl9i69xbkFAK+d6BC4qCETRULLA+ELdRozIEWJJRiN
         pqZY/ZRV7VhDlXBcVmmVUOUyPPoIQMnSLKcMGoDyCrnmgD6Ank2fzUXtukey9AC4j3G6
         Ga0ce9MCuxEPgloTl36p7d24DqKjwhlyndxRViS4b9oDR1XbkBb3GDY2tyoUBkXtjn2K
         dh9w==
X-Forwarded-Encrypted: i=1; AL+hErHR5McMYHE2J5Nbn9xtw6w+v2yR1wEof6wt6MyG/BYRyAqOna3aywjt0MNSmPDhnW/4E3n1TTg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6zXAMyHWL2FI88RLaXpHsdsvH9g+WDzDwA5ajFsnDRm9cj0/F
	NNfYKWXhX/IC/N6zJ8epNcInFQj+rGHzOnqAN4jxCpVTbpCuOC/jSoVsAd2EVL5V82Q=
X-Gm-Gg: AZFdTZc5cxg00CVmK+XH4gBLo3/l+mrJT0UncsikqGy4kXAuPSjKXrinip3/iNSX1NS
	ZZMiycTJ/oY+y6PjylEqfDVUsdnW1cXsZDxNha5h1acRGFWrmtUMHEtpjGfIxmdkW6ed4rx1BNR
	/jeb+FHdzEhgWirLHedhzX4Lhu0PPRyp4PJeB4JT+MKseaKAQXrYXH1mt6UgnUT2uEoXxgm6sNk
	9P+3K9VFVddnTdpfK+SqnOeYEFR7U4D+pEZnOELFT4YDfdA8m42HhVKi1PykaPROK6q9njhpiVl
	sRttL1DaYvEZ67o2jBsEyFWgYOJLl7MV5NXZWfhSlVcwiPJJ3ZvXuvUOiAZu3GcA8YzfK3fqMMW
	T5ZYsrt7ybtClCRNHF+XkvBvsibjs0v7MlVAGrdYC/6ljPARkphWMiF5S8omL+Mvyaha7n8uUWz
	FE+yZHIqwtOZexHx1q04aF960KSG7Q0JyBdjMUTLh1mBIN+ZCSmKq1byHASAMnUGDQjpbuwgAfc
	UKaQHdzRNZTlx4IXWqtL/c9dGBIwfW4WYVMSONMmSS0WBSH250xP5r2mV23Yb7mVuUrXassoLTc
	Tg4ma9YTiJDzPn4Vgf7kOuLHDwSBBTQP9gI/daRZSH4CdIuFe4n9hjQKWdL5yTu2bHymLkYcZlg
	4oXdBgq5zagrDsHb1cmW3RBuXqG5CJxXhYlGEnK0vbZ9ca34nBQ==
X-Received: by 2002:a5d:588c:0:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4ee5221607dmr15090933f8f.10.1797839555137;
        Sun, 20 Dec 2026 23:52:35 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:34 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 13/64] ceph: don't wait for the reply directory inode under snap_rwsem
Date: Mon, 21 Dec 2026 08:51:18 +0100
Message-ID: <20261221075220.308494-14-max.kellermann@ionos.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the directory of a reply does not match r_parent, ceph_fill_trace()
looks it up with ceph_get_inode() while holding s_mutex, snap_rwsem and
r_fill_mutex.  ceph_get_inode() waits for I_NEW, but the worker
instantiating that inode may need snap_rwsem for writing to apply the
snap trace of its reply.  This becomes more likely now that
create_request_message() leaves a stale r_parent alone if the dentry
was moved again.

Use only an instantiated inode from the cache, and fail the request
with -ESTALE otherwise: the dentry was moved meanwhile.  For a LOOKUP
from ceph_d_revalidate(), this invalidates the dentry, and the VFS
looks it up again; an async create, whose parent is not locked, fails
even if the MDS created the file.  As the reply directory can't be
I_NEW any more, drop the code for that.

Fixes: bec324f33d1e ("ceph: fix race condition where r_parent becomes stale before sending message")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- drop the handling of an I_NEW reply directory, which can't happen
  any more
---
 fs/ceph/inode.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index b5ada477f1e8..6c0cf7e57fd1 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -80,7 +80,8 @@ static inline bool ceph_vino_matches_parent(struct inode *parent,
  * moved between the time the request was issued and the reply arrived – fall
  * back to looking up the correct inode in the inode cache.
  *
- * A reference is *always* returned.  Callers that receive a different inode
+ * A reference is returned, or ERR_PTR(-ESTALE) if the reply's directory is
+ * not instantiated in the inode cache.  Callers that receive a different inode
  * than the original @parent are responsible for dropping the extra reference
  * once the reply has been processed.
  */
@@ -89,6 +90,7 @@ static struct inode *ceph_get_reply_dir(struct super_block *sb,
 					struct ceph_mds_reply_info_parsed *rinfo)
 {
 	struct ceph_vino vino;
+	struct inode *dir;
 
 	if (unlikely(!rinfo->diri.in))
 		return parent; /* nothing to compare against */
@@ -113,7 +115,12 @@ static struct inode *ceph_get_reply_dir(struct super_block *sb,
 				   ceph_ino(parent), ceph_snap(parent),
 				   vino.ino, vino.snap);
 
-	return ceph_get_inode(sb, vino, NULL);
+	/*
+	 * Don't wait for I_NEW or create an inode: our caller holds
+	 * snap_rwsem, which the owner of an I_NEW inode may need
+	 */
+	dir = ceph_find_inode_nowait(sb, vino);
+	return dir ?: ERR_PTR(-ESTALE);
 }
 
 /**
@@ -1761,9 +1768,6 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
 					      &req->r_caps_reservation);
 			if (err < 0)
 				goto done;
-			if (parent_dir != req->r_parent &&
-			    (inode_state_read_once(parent_dir) & I_NEW))
-				unlock_new_inode(parent_dir);
 		} else {
 			WARN_ON_ONCE(1);
 		}
@@ -2043,12 +2047,8 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
 	}
 	/* Drop extra ref from ceph_get_reply_dir() if it returned a new inode */
 	if (!IS_ERR_OR_NULL(parent_dir) &&
-	    unlikely(parent_dir != req->r_parent)) {
-		if (inode_state_read_once(parent_dir) & I_NEW)
-			iget_failed(parent_dir);
-		else
-			iput(parent_dir);
-	}
+	    unlikely(parent_dir != req->r_parent))
+		iput(parent_dir);
 	doutc(cl, "done err=%d\n", err);
 	return err;
 }
-- 
2.53.0


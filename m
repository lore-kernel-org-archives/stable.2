Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839558;
	b=Rc3qEvoB0fZ2robZyNDlj3QYjpiqcSLQp8Q04AGARgWxXKD6fF/zYDrmS4ZaBg3AQliA
	 +7r9D49cVnAr+8BeF0d8MjRKMAdHxaJr+cQka+T/YNMzHovL4Q/nGk8gUeBjAHEvukI1T
	 yT+ZuWeI4ohFrSglleZD9fHbk5itrNrtFgGeWK6BIKgn2PmTcP/V9rBAjfT4uOCRSe3GY
	 BmPvD2IDGycpaSfvhGUOjrhi68SHi0hbKmWiIVDPfGQq23QVhyeTqGLGD7PLkwExErdFI
	 cNIP/1dsERhJRMEcTw185ubgwCM6rs26Pycakp7dez4KHApsfY4rpglS0Hufp0dl5xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AIujpEJNxRdorNKXNisiuLFsHQibnx3OZVnW1gogg8Y=;
	b=Xg/ChMwy/QdmpF55XTSq0Rw6P9lLvj8sEWA6pGe8wHhExB5nIDd0gLOrVyQZrAe2ecAo
	 jM07gd5s0KL5bFuLWOmJGCj2PMdSH/cFSkQTimho1851yHodMKVWgTJFh8rCEspkyYJIJ
	 yujNPfYJsdcziszO+95fTm9XDZpp9GpNkubGr4MRPUAJvr/PuoaQKjxMPk/NODytbPshk
	 W5mGet5/QAEkBjNzi7cUCP5za08I3g1aM/a5UTKWvUBQvs9dhC+N3avR9QPwjfPTYnRnB
	 1esurpeciOdCHqTSaCXpvy13MmlrNQh6Ez30uL30tPTO8iZVMKl+reTR79pCrOxZqIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=gxjvv8Gl;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1028B60A6F71
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1028B60A6F71
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=gxjvv8Gl
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so6789895e9.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839556; x=1798444356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIujpEJNxRdorNKXNisiuLFsHQibnx3OZVnW1gogg8Y=;
        b=gxjvv8GlcwJ6xgPn3CQ1cZ1nludMOrGgHQow7cwjeKg7fbL8OHrIefnIv5qsXNrc2z
         xcnnNsFMwXHlkf5h9MVgA60eT03KQKb59il6l0aFpx8fxMGpa+LjlfVkZP41WaS4NYcn
         APKP/FAZyMTWircELP5OEwAdek1ziz91o8Q1ku9U2u+Un5yCa2f3iSXDRbPL34Dy5vEx
         Gn83HeB3GGFOdA2Erd0xnOueV+/t0zGOac00Z/obaGHD/mkOpTTn/IVyqziYcpFtXSEo
         cFuekaOSeslDYjv69VhJcEY5W34QIiGlqt7P1gIuaeXfqjPNLsmLzfIoDTHGVw3lOCgC
         tl0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839556; x=1798444356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AIujpEJNxRdorNKXNisiuLFsHQibnx3OZVnW1gogg8Y=;
        b=zXG8ewrvibtTTvVjcPFVWE+XxINyXjrlLZrVEPO4e56mxNDFKf7GB/yVeEehY1NnJy
         bF2xAEc9kurBpu1Y+ogzWi9XoaR/AFf80ENBmNROopmjhP7sauR9eqaimWP1kqzIsfec
         +OuN8R8mcjB3VXQeBhxYfSpyWjxr5+Jo/CJZiUE9jAMdwDe+vD1FiwY8EN/BQwgnDEWK
         budjTUobabS02NgDKUZ9iIBOCwCBt3sj1bu20s+DAYwpwuOBCs/KufHxxw+MbRBS1JtI
         RzHerfmhaaNF1n3aTolRtKQy7QcYqfuyMAdp8b13Y9itggtSEsaF8j42LAGeXAsptBYD
         pwYQ==
X-Forwarded-Encrypted: i=1; AL+hErFFAZxh4gSty3gpOxsi6tWmmJm1K7pKYU4FZEmRBhQkZafT6X0XfrIygosjWTGXEvU1HSNUaeI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUKBEXw1Q+ai5C7h47qDaLRz7mIW4P7gMhkid1cCuc4VPkgcWK
	e3g+MdUtjFV0FA4PMALuVvMdca1/WbC1zceqe5VqBR5QULKCf+YKEkt45VW26p4K+PY=
X-Gm-Gg: AZFdTZeAlQhDKGgGFrA0tDzgRsnnOPNE+ea6N8xZOAS0FOs/Z8UFbVotYgmzsrefAcE
	fEWRrgAE6IAYndYGeAQvgh/FXDNd+rRUWrfxSJ+6HCVn7jfOqbT2oryvv9VzSA3e9QF5Jcx/wlm
	PP9qMUILeqMTB9pz2/aOOCIt5ebLffUHGE1pxLZ87+oAPOEzVzLfCQL5yx7MpHyGNCUi0GVUKHN
	fMlk1fqrkPi1BLh3WUi9Tp+EjB7zq/7VE7NnN/nmpgReED13RBQzR2WEXBjlGLU1bieCAuF2UkQ
	5P3u7237Ld9XLki6fvHO1FxCq/kIzzFZ66gagOJvr3A3Us1u5ORUBN5YVWczjM2EWfh1faKrN9E
	kHLRrie6y5QrM2rAseLvFw7Dn3KpnIEjnRYgZ3o8kwjEdZGHn8pqzG9xY4wDlm9O6u3GuGg9Mc/
	JIcWGBpoEY4Pfhc09nLkfeGZLR+dmvS6URPIHzZT0Ke8k9S1phqKTyNTYP7MT7TPRXcxly3LRK5
	bKIKKLxZMm8FaNPNZNrO1eNQh1yB6NfUvZUIY+G9OeFdNmOpCGX8qkeH2ql+fUlvtn6KZO0tspl
	HU+ZyFzOgEPf69q/B1XWfKyg0OIEqkFrn3yofNGfh1GClX6AhlQSfrf6xpMaG3bsysSEk8TEhOU
	tswDjneujySh6601BstMMQ7fqlGVthke6v+zzKpUd8pRxl43TNQ==
X-Received: by 2002:a05:600c:198c:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bdb2568cd6mr109355255e9.22.1797839556495;
        Sun, 20 Dec 2026 23:52:36 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:36 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 15/64] ceph: continue a readdir with the name the MDS sent
Date: Mon, 21 Dec 2026 08:51:20 +0100
Message-ID: <20261221075220.308494-16-max.kellermann@ionos.com>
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

ceph_readdir() continues a listing after the last name of the previous
reply, which note_last_dentry() saves as decrypted, and
ceph_encode_encrypted_dname() encrypts again.  The result differs from
the name the MDS sent if the encryption key was added or removed in
between, or, for a long snapshot name, if the inode it names was not
available (e.g. still I_NEW) when the reply was decrypted but is now.
The MDS can't find the name then, and the listing starts over.

Save the name of the last entry of a reply as the MDS sent it, before
it is decrypted in place, and send it back unchanged.  A name that
__dcache_readdir() saves from the dcache is still encrypted before it
is sent, unless it is a no-key name, which is encrypted already.

Fixes: af9ffa6df7e3 ("ceph: add support to readdir for encrypted names")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/dir.c        | 27 +++++++++++++++++++--------
 fs/ceph/mds_client.c | 11 +++++++++++
 fs/ceph/mds_client.h |  3 +++
 fs/ceph/super.h      |  1 +
 4 files changed, 34 insertions(+), 8 deletions(-)

diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
index 232e9089543a..d7cf21623d8b 100644
--- a/fs/ceph/dir.c
+++ b/fs/ceph/dir.c
@@ -112,7 +112,7 @@ static int fpos_cmp(loff_t l, loff_t r)
 static int note_last_dentry(struct ceph_fs_client *fsc,
 			    struct ceph_dir_file_info *dfi,
 			    const char *name,
-		            int len, unsigned next_offset)
+			    int len, unsigned int next_offset, bool wire)
 {
 	char *buf = kmalloc(len+1, GFP_KERNEL);
 	if (!buf)
@@ -121,6 +121,7 @@ static int note_last_dentry(struct ceph_fs_client *fsc,
 	dfi->last_name = buf;
 	memcpy(dfi->last_name, name, len);
 	dfi->last_name[len] = 0;
+	dfi->last_name_wire = wire;
 	dfi->next_offset = next_offset;
 	doutc(fsc->client, "'%s'\n", dfi->last_name);
 	return 0;
@@ -287,11 +288,16 @@ static int __dcache_readdir(struct file *file,  struct dir_context *ctx,
 out:
 	ceph_readdir_cache_release(&cache_ctl);
 	if (last) {
+		bool nokey;
 		int ret;
 		di = ceph_dentry(last);
+		/* a no-key name is encrypted already */
+		spin_lock(&last->d_lock);
+		nokey = last->d_flags & DCACHE_NOKEY_NAME;
+		spin_unlock(&last->d_lock);
 		ret = note_last_dentry(fsc, dfi, last->d_name.name,
 				       last->d_name.len,
-				       fpos_off(di->offset) + 1);
+				       fpos_off(di->offset) + 1, nokey);
 		if (ret < 0)
 			err = ret;
 		dput(last);
@@ -436,10 +442,14 @@ static int ceph_readdir(struct file *file, struct dir_context *ctx)
 			}
 			memcpy(req->r_path2, dfi->last_name, len);
 
-			err = ceph_encode_encrypted_dname(inode, req->r_path2, len);
-			if (err < 0) {
-				ceph_mdsc_put_request(req);
-				return err;
+			/* a decrypted name from the dcache? */
+			if (!dfi->last_name_wire) {
+				err = ceph_encode_encrypted_dname(inode,
+						req->r_path2, len);
+				if (err < 0) {
+					ceph_mdsc_put_request(req);
+					return err;
+				}
 			}
 		} else if (is_hash_order(ctx->pos)) {
 			req->r_args.readdir.offset_hash =
@@ -515,8 +525,9 @@ static int ceph_readdir(struct file *file, struct dir_context *ctx)
 					rinfo->dir_entries + (rinfo->dir_nr-1);
 			unsigned next_offset = req->r_reply_info.dir_end ?
 					2 : (fpos_off(rde->offset) + 1);
-			err = note_last_dentry(fsc, dfi, rde->name,
-					       rde->name_len, next_offset);
+			err = note_last_dentry(fsc, dfi, rinfo->dir_last_name,
+					       rinfo->dir_last_name_len,
+					       next_offset, true);
 			if (err) {
 				ceph_mdsc_put_request(dfi->last_readdir);
 				dfi->last_readdir = NULL;
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index d9c1544c498a..489cdc3d1ad6 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -539,6 +539,16 @@ static int parse_reply_info_readdir(void **p, void *end,
 		*p += _name_len;
 		doutc(cl, "parsed dir dname '%.*s'\n", _name_len, _name);
 
+		/* before it is decrypted in place */
+		if (i == info->dir_nr - 1) {
+			info->dir_last_name = kmemdup(_name, _name_len, GFP_NOFS);
+			if (!info->dir_last_name) {
+				err = -ENOMEM;
+				goto out_bad;
+			}
+			info->dir_last_name_len = _name_len;
+		}
+
 		if (info->hash_order)
 			rde->raw_hash = ceph_str_hash(ci->i_dir_layout.dl_dir_hash,
 						      _name, _name_len);
@@ -945,6 +955,7 @@ static void destroy_reply_info(struct ceph_mds_reply_info_parsed *info)
 	if (!info->dir_entries)
 		return;
 
+	kfree(info->dir_last_name);
 	for (i = 0; i < info->dir_nr; i++) {
 		struct ceph_mds_reply_dir_entry *rde = info->dir_entries + i;
 
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 030238d3e62e..4a59f11e3806 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -218,6 +218,9 @@ struct ceph_mds_reply_info_parsed {
 			bool			      hash_order;
 			bool			      offset_hash;
 			struct ceph_mds_reply_dir_entry  *dir_entries;
+			/* last name as sent, to continue the listing */
+			char			      *dir_last_name;
+			u32			      dir_last_name_len;
 		};
 
 		/* for create results */
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index ae38cb22f29f..fa99b0c2ff20 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -1013,6 +1013,7 @@ struct ceph_dir_file_info {
 	/* readdir: position within a frag */
 	unsigned next_offset;  /* offset of next chunk (last_name's + 1) */
 	char *last_name;       /* last entry in previous chunk */
+	bool last_name_wire;   /* last_name is encrypted (or plain) already */
 	long long dir_release_count;
 	long long dir_ordered_count;
 	int readdir_cache_idx;
-- 
2.53.0


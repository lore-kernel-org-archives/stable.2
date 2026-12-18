Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596745;
	b=MIFAWclQU2iU+WKjJ4+W94pl//lRdmaseNGNy4fU3BWlgpTraehLomYIqIAbgDzr118T
	 fHmXBiPH4dxOZujDMLK2sDnuiVnWimzZy3bvDrASCY1Aiua1De9B45rcAXsHaWbyCnhNF
	 hwII3ydjJbzdF4TnoyejSlhy256edDwhnhaFOh529tH2DaZPffhKXA6NSIa8USV7ignpz
	 5DCrQdJwy3LY2D507GBIT2qWbUDvARs2c9fo4ZaVfAp6tRkB/+KNuqRoOrzyeGseDqoL/
	 kvcKm+/1LyfhcApGORcLJLOwg+gNtsnocvzWUQucDxuJVh7lIzeZul63hkDGrfDQIRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DQ5uEGf2faC91lrtAjEa/Bm/aY6JNYUdQ0abZdrr3Sc=;
	b=s6FriUTA6M7jqJJg74v9zETW52DmiOXwr+8WQsKBoFW3oY/01hELd5yMsTZSS4xbV4SG
	 Qzy8kaB0Yd1oa6xZFf9MSiezL8SOdDSfeKHvDz0zrWVBsCXvnH2uF+m5JeMvordVp6lW5
	 jPGuJzWNYZ0bYAM6Z78wbhHi/9rCeVTuFcvhBhDl5ik3r6n0m70FX+dyYxExwOEwSsYYR
	 Fz7GDOCdnzwJHTGV0pangUTYDZy21W1+xhStIE1YZP1Q4xL4hh79jOzdTenTQeIZPZCQ8
	 5kWSXJABOrYqvWO8eSUFLnQn7+J6ury+2Z5Rxr9Sv9gD+xHHeQZaNVBf+iuk7dsNm8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ityf2kQz;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C823960A5BE8
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C823960A5BE8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ityf2kQz
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-49d05d51553so12804735e9.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596743; x=1798201543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQ5uEGf2faC91lrtAjEa/Bm/aY6JNYUdQ0abZdrr3Sc=;
        b=ityf2kQzg1BOAN77ZCz/lHP7D1jQqexM+QFQS1qt1T9K8cUmsfHxIyqP+1GBWoWMfN
         bxgfoqEds9THDtZbz0957UEH853XJCrF38R/I0FDccXGINbkzrTrGgxHO06RhIXgLw50
         1NC1SE4oJkkZYzppQt/bdpVuR9mJT4zrJrMexaq6anfwkNe+8AZo9Y5C0aAKODkijt0/
         OzhO/4cS3Twy/LYmQeKVyOTddCdY7EVXCiiYemA1HHsXL5j8HWgCrbanheYhxyC+7hHL
         XhO/WhOqM1TU1GS1TIVYVVLRBLQm2VNVPkYxkp0KBRIom93Ah+9QpyRzrUXFiYRcJyJR
         rJrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596743; x=1798201543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DQ5uEGf2faC91lrtAjEa/Bm/aY6JNYUdQ0abZdrr3Sc=;
        b=FZL+UA04omXHVHELrbiH8TntWTWiHhDcpvxaiqcNidrL6LJ8G1basX758Rjl6JqOke
         ZknfDGBBiH4OT1smC/ov2seiCGNw+PqQKWS/obJixK1zJcUyVaGJn5qEY74zydq+7hqm
         ZyX1Qa6zQEITQq2ymU+qzL0vbxIt58BJmX3ApV+FT+jZjMzOwmLBnfV8T2k2C5OIIpLz
         w5ZL52Ja2dbn2CMRmjhLmhl9+tMtJIO6gyv4FHo3sq8/qHNl4Exwp73n4QKO+aDIe8IF
         ItLcMGPJ6+OAKeDnWCVONS/m9oSbVkLIcKGMTTJGRllBz4tsntu2BRCl3cAV/UjwHysv
         LwEA==
X-Forwarded-Encrypted: i=1; AL+hErGlg7bylkL8O2UWDipZcREuH4pR2Yo/x3TWmxTxajQR/XDynLaf6pHV8McWX2bN0JgOAHDCdto=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoNaoz42feNvaIoqxSVO+gbrOyJsWwj2Y/bnv/Pkvh9NIqkdtT
	BSWmwfZYgSmZEs64hW+yvz/sL6Nv07a3+JmdJsRraIeZW3Iii2LqosjbwhMyDbMlTT8=
X-Gm-Gg: AZFdTZenFjzz8cAHf75227631enJUVVdXbUx1FkaY/giBBM0sfeU7BQwR1b4ovwriwl
	dHbm15+TEhjYu/e54HV6R6DPt+KUUuNf+BNwtQ6ZrTLtMH9JPKIM7uwKgQknO3rEd/EaIK7fe3W
	cUtF17jYmAKC4GHUGQrnAOYxSsWglNYnd0VbjYaZDccg6UoWE1WAils1tfh3qX3Aju5C0n7WjTi
	9NKcFAaR8YCA3j9leDTffOlJNwxHAs91MhB0nZ9HSsyw7lxVFFWFz/G6fHa6W+0vGkXd7yMrD6e
	FMpZxGaL/T7W45o5nMlD5F72aVQ3do22kmjdupJe7Qb1p3JSR17AFTk9K0rSbaLem8Pq4nTV6pV
	kAZf9fSJl8mtbmcPLL+1+ftrKBDvtYHG5mGTn5QAqzZ35IeeNNdfh/LcyVtEjAk0/fc/xUezqX/
	4SWBHOK20MOA+kGzsqvpRbcMNh92W1NnlrN/g0R/8/dO7ngFBgXHfMX+GvzCBMIASkxNbXulUku
	xTBKr5v/f5XK5ir9KC7mC+r9+6DvdGxPylekF4YXKGwNCWzpJ3L9PpfW4sD3yBavG2KyTH5fKTP
	lvXhuPmhaAT7L7hUNGEDFHKmLwx5QORa3gnlG5EZnU/ANYI2jTv8axl3Eda/JqQ7bETpYCqj608
	8UVPuUGX1Aji+uJsRJaI8SDcSHG0Rm9+lSHwTVVmSGc47ap4e5fq+mZ+EFM9t3F9OrGoduOxjgw
	==
X-Received: by 2002:a05:600c:5247:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bd9e0ec4bamr87523335e9.32.1797596743151;
        Fri, 18 Dec 2026 04:25:43 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:42 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 13/51] ceph: don't wait for the inode of a long snapshot name
Date: Fri, 18 Dec 2026 13:24:47 +0100
Message-ID: <20261218122526.3429257-14-max.kellermann@ionos.com>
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

parse_longname() looks up the directory inode that a long snapshot name
refers to with ceph_find_inode(), which waits for I_NEW, or creates it
with ceph_get_inode() if it is not cached.  It is called by
ceph_mdsc_build_path() via ceph_encode_encrypted_dname() while
create_request_message() holds mdsc->mutex, but the thread that
instantiates the inode may need mdsc->mutex to finish.

Use ceph_find_inode_nowait() instead.  If the inode is not cached, e.g.
because it is an ancestor of the mount root, keep the raw name like
before: the new, unfilled inode that ceph_get_inode() returned had no
encryption key and was not marked encrypted.  The callers no longer
need to discard a new inode.

Fixes: dd66df0053ef ("ceph: add support for encrypted snapshot names")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/crypto.c | 39 ++++++++++++++++++++-------------------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/fs/ceph/crypto.c b/fs/ceph/crypto.c
index 2ee893e1d508..234275887f85 100644
--- a/fs/ceph/crypto.c
+++ b/fs/ceph/crypto.c
@@ -202,13 +202,13 @@ static struct inode *parse_longname(const struct inode *parent,
 	}
 
 	/* And finally the inode */
-	dir = ceph_find_inode(parent->i_sb, vino);
-	if (!dir) {
-		/* This can happen if we're not mounting cephfs on the root */
-		dir = ceph_get_inode(parent->i_sb, vino, NULL);
-		if (IS_ERR(dir))
-			doutc(cl, "can't find inode %s (_%s)\n", inode_number, str);
-	}
+	/*
+	 * No waiting for I_NEW, we may hold mdsc->mutex.  NULL if it is
+	 * not cached, e.g. an ancestor of the mount root.
+	 */
+	dir = ceph_find_inode_nowait(parent->i_sb, vino);
+	if (!dir)
+		doutc(cl, "can't find inode %s (_%s)\n", inode_number, str);
 	return dir;
 }
 
@@ -228,6 +228,9 @@ int ceph_encode_encrypted_dname(struct inode *parent, char *buf, int elen)
 		dir = parse_longname(parent, p, &name_len);
 		if (IS_ERR(dir))
 			return PTR_ERR(dir);
+		/* not cached: keep the raw name, as without the key */
+		if (!dir)
+			return elen;
 		p++; /* skip initial '_' */
 		prefix_len = 1;
 	}
@@ -306,12 +309,8 @@ int ceph_encode_encrypted_dname(struct inode *parent, char *buf, int elen)
 
 out:
 	kfree(cryptbuf);
-	if (dir != parent) {
-		if ((inode_state_read_once(dir) & I_NEW))
-			discard_new_inode(dir);
-		else
-			iput(dir);
-	}
+	if (dir != parent)
+		iput(dir);
 	return elen;
 }
 
@@ -359,6 +358,12 @@ int ceph_fname_to_usr(const struct ceph_fname *fname, unsigned char *tname,
 		dir = parse_longname(dir, name, &name_len);
 		if (IS_ERR(dir))
 			return PTR_ERR(dir);
+		/* not cached: the raw name, as if not encrypted */
+		if (!dir) {
+			oname->name = fname->name;
+			oname->len = fname->name_len;
+			return 0;
+		}
 		name++; /* skip initial '_' */
 	}
 
@@ -448,12 +453,8 @@ int ceph_fname_to_usr(const struct ceph_fname *fname, unsigned char *tname,
 out:
 	fscrypt_fname_free_buffer(&_tname);
 out_inode:
-	if (dir != fname->dir) {
-		if ((inode_state_read_once(dir) & I_NEW))
-			discard_new_inode(dir);
-		else
-			iput(dir);
-	}
+	if (dir != fname->dir)
+		iput(dir);
 	return ret;
 }
 
-- 
2.53.0


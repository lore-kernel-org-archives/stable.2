Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526815;
	b=Z+Xb/fZEN4QQGQ88IJJtfdPwdhBWi7O/mTUMPdlPt28ubegtyU4el/ShaFbyN13BA0KI
	 u9ma1PekclI5GZS/2CR2ILoi+EQL+XxWzyluLXFeGPGTZAAbLQtdW7hPKU8u2A1KPEfyh
	 kcGfcu4xfXnlBzlJBjuLqHqe+4GZhr5DdeSc1C68nnCcl5BlVkwvW5pVJSJOWIBoE8aff
	 nG+Uef/PN1AvrsQVp95JhMRrbeOG0BUfp7vFtr8kDrP1mjgYZeIRwRqddW8obU/l1Qa44
	 GD0ncyihhSbOr03t32RviIWlfJFQsq+s7PVyOxZnBQIlQXTxf60rWb7u30NT2NLSu3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DQ5uEGf2faC91lrtAjEa/Bm/aY6JNYUdQ0abZdrr3Sc=;
	b=L6omXg/R9ZXBv9er+q6OgRNOMNvCvq1KFTq7U2uOyoCStG2AYJhRA5iL51yw0CIdxFNF
	 kEMC7UhwkYIYY733DqZwG5+FbgTs1BPLSnrjGr5JTvNIPquDYj4JnRrlvbPnezXLnFiZp
	 gIquLXPWWZ/quxpmjOxEkZsu32DUJCdu1j7YMn15tbYJtgVE2+jqmNU2ymCEowXJqH0/x
	 VZAHUPCbDZAYDEDMvUvC4eZgNUzWNubba++UgVUxm1TTFPgrh/+8SXRyQDWGJU8s4BIHx
	 /QDD/61MmvZypZVmBVHyX6Q2DjtBF/gcdZy/cAR5WgHo6WFvroqRlLKGl4f1oxQE6gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=IWTIIhSy;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A0060A383B
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A0060A383B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=IWTIIhSy
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so765310f8f.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526812; x=1798131612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQ5uEGf2faC91lrtAjEa/Bm/aY6JNYUdQ0abZdrr3Sc=;
        b=IWTIIhSyhFHIBaFgNQD65+L0UtFW15cPxThzvHOsIdRcI2jcFzL0bX2+UrikVqZdV9
         BEGAmsw3UWXVZeKZCd9V3ktU6Cc1EZ3nCNgb9nUrcxpup6OSpWpfw/adudV5xsVc0WJ3
         ngIqyfmSHatwWz+ilq87biHgvRO2aZh7Ymy1dLi9ZJWal1xM4j8Rg8oQCmnbXR1NBN9Z
         SYGEvcxRFxJuibDaZqEy0cu7aCcnxoVnYQ+Px4pu0ku8Mlfv9GpFATpEwQGDPwUUdq+O
         SB/M4ATsPHf+9EHVX8R3LLeCShCRVriuHoB0yXV3zH4FRWqdFzdrZhJyQgMYdXszJp/w
         q1wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526812; x=1798131612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DQ5uEGf2faC91lrtAjEa/Bm/aY6JNYUdQ0abZdrr3Sc=;
        b=uPGd0OfKpah+Ff4/J2/5iQL1O6YL/Qh3RXIn4vW9SKf9064Z7Fc8k992FGN9iiYWy+
         6EMldo24jWu4AhvXyWxe/KOrSfVm1EURue38O/4vC7OmSHKr/CiKWiZ5t4AP91Yd15Jn
         Sb6ZuTKD0ipbvlD7KBFZUhZhxLSxKjla8Cr5QYPm5GzJ1IAUahBM0K6YlTyh0zvGfMct
         b7H8H9LahBNPnw3+u1bWAto37c4twlk+zBrj1hhbabNTKbh5x4vC/88fRhRZb4P4RHvP
         rls8JAMLcZ5yabIM93MCMkeQcQObnIb1wscFG/AuA8t1XDuqubR7RDvv4MwSymsQEwyT
         OT1w==
X-Forwarded-Encrypted: i=1; AL+hErEPkTx3X8Xqq8nly6VUvCV4uzd/BBOmvO0z4qOvftSZ6oXSp8qrN/WVCI1mHPRM8JEVzwR4ahI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMFYg6XtzV4EsCkTqyvv+oHCNHV1MpvPXwokzPzKAtMZITpJmE
	Qq7bxRxkzmAW1uvDPP3M2T1Oj7URUe5oNbOGvf2EGZsaGgYhLlO570UB05as/hEQXDo=
X-Gm-Gg: AZFdTZcAQHplIBrlPsdWA0x4jY5l9JVu/k6dHPrdRDtdOY889T0mSrzh/kxyxGAyPLp
	A1PcTslZ2ANysz5+LAWbo6sBN2EXrnN1qyQ7yJxcPkfP/d+RI0BnNsDe2CMpJ5ACYq+6nyxg5Nr
	mQRZ6LgYTuFojd0gOT9iJxLb9ZIGlRKMItA+fbTZUdQBZnOn6CWsIPJ7YsZ5rKxx0q7OaAkZAkn
	SFw7z4RaHrP9mt26R1WFFsbPHteL9UPy0/ITOvDtPFFPZ3Cr18HMnklgaaTsM1Th33UbXIBRba6
	lpWqP5JG2vFUFDPfgynokc2CxbyFSZxMzl8YSxxPcolZD8XV8Da2juDYQTh+F/03ywGh/T0Z2Vw
	znkClk/KKkz7MVFW829z5IekwKoAhnVSNJGc0cmEhaOqmkGhrTCEFK1Rsy/DlKFVeB6W5XU8WR3
	jv8F+a9Xj26crBvtHSntCmLeMc1YJaPzFWknjZMcdU6rji3DtZc8rqrl1uB0QxKSfGTQ0MY5SRP
	U9Xfg4tJXmEskmq+WaBFt06e6lFmbcAkePe7rHXE9/oWuHXMyU8RRaxgQttUWpdKUcEICXfyW8K
	PcdSYevRk46TnyFWaV5pPxBpOVyhfA04LE0pxEWmUIEumvwp3JDXX1OX15LwQJtiFzr2uSWk1IS
	7kxMmnDRnStuYvjLDK9OjXj+9uJP4oX9z6Sa6oouRC6wUmZl4jOVCNoMckU8sFJ5GASbodN9r
X-Received: by 2002:a05:6000:4b1a:b0:4aa:bcd2:c3ff with SMTP id ffacd0b85a97d-4ec1e610b33mr5183113f8f.31.1797526812553;
        Thu, 17 Dec 2026 09:00:12 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:12 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 11/43] ceph: don't wait for the inode of a long snapshot name
Date: Thu, 17 Dec 2026 17:59:23 +0100
Message-ID: <20261217165956.2732454-12-max.kellermann@ionos.com>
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


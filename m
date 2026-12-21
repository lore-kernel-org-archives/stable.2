Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839558;
	b=xtXERJLthcv9Q1pHuhZGw9xJblbAI2dJkUKOgr3BGkekFXviuqkYIuH5BvE4FkxZqUax
	 DrQYsiTaCHr9QQuB4otGacxp7tEsFzMiQQ4si3E1mTvGuUd/E4hxapIOfBMHgE3Tz7bZW
	 RYAazSVrK5uN8PGkGXiIq+ED5RwddJmmERI63zW6d14plXV16bLaPKSujrTfPnYGk5Bn8
	 yE1ApBi3un0raFtZhM6L3hyjs6w5hQnDBuimqawENQyiU7+SH20U00Qf1KHKGKLyiBHRB
	 ZUyWAWzXSjav69RELWnuQIvmfi6myl6D20wWZvFbeMAb6SI28nA+ODoT4oIOwX7KJ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=erzoePkBLA7UR95ifilODjOmSnXwGhj876F9LW5xaFo=;
	b=rY2HYVHM8iv4LXjG/dkvx5R24wtbmjtlWPILXQtnRi0MZskrz/dNuh+sladhINziFI48
	 01UL1vGi31EN29zBF9B+RMzVrY/1rR1ospwvly86YKEIWQXIDUEh8x5vxRfDRKddDiVL8
	 xYzqzAw9veFw9Sls67PTmv1R1dSfM1v2ETv2prXweeuxpDHUt9n5ujr5yPiVTUm/2vk4Q
	 33WTM8QU2FBvOxj2mVeDiuRErU+ElcZ7PyqAq6Xdql35Cy+yWr0DaYo4FsxBGEo5wruVM
	 mbzfeYyR2IZP1W+duAi1OJYiUDfKF5fW9SWjWtIABAHVDnC/HODjKPTXNU+d4EfDOpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LcxcyltV;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F8060A6F43
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F8060A6F43
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LcxcyltV
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efce145bd7so410927f8f.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839556; x=1798444356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=erzoePkBLA7UR95ifilODjOmSnXwGhj876F9LW5xaFo=;
        b=LcxcyltViJ8AQ8H+RI0IDLSB44rHX2YPTVJUTtq+W6qzdKk9HZz0NVJl7xRU46EnfY
         /yDy9sUD6BqMnjNofnwmc7szFfMVkUc4gzBtvMWZaMdNTI8LE85oBJxe9fDHb0UJ5u6w
         StsEgtW1rVCDA9sjM0ZyclgskWlZxQcjrVtmtaz7aKMxGHQwanT5KZ/A1HuJJgoSWFhf
         1vEx8SmYvQ+DqyKuJsCGdD/LCIxyMB1GgKawhQSVKkMU35PpESndtrgeYcwg0cduE7a6
         ggrtz5PwcSJnK5K6+dt1n1/VSFPwlRAzud5dbTgmJQ0cOfbKiBsJ5W2evl2hnvy6/ihL
         kkbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839556; x=1798444356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=erzoePkBLA7UR95ifilODjOmSnXwGhj876F9LW5xaFo=;
        b=gp+2xx1GPkB6YnLsakJGmUKr+V2VmoN9owd+xWsf1xcMrf+r/B0d89eDM9FIZzhbZI
         +ebdL8wfxSMx3G8qKpyyThfFYtoKTrRy0wW1/w2YQ5+sV/YfFv2WoRW2CSgmsrUr/n7Y
         c1e3Ceau4PfjgUGfJLOiE6Qab7NJg0PWrIOsvGbNJRAsvPiXYOmjUoclJO7CmM2qt44J
         z8wvKnniO4aziWc9VCg0XCQLL1YceZuUnjob8WDtMwvwnX6llSOR6OZ5u260gt0O4/zM
         +lTpwMGvGNlv+SGSWpIeRf9Tv/aKevlB9xXkP9vmgUNEY6cohU772LVwUuLhOuFu2hZe
         Bt9A==
X-Forwarded-Encrypted: i=1; AL+hErGrE6TQoxKa+IzY3je9ODx/AgODFadvj5XlCH8emapwuiv3MrQJuWwJ9htDepra9ItDjj4EQtY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHD2Rp5UOigQe8LmDXkNx+Dvc8msTWaH38X7ExlQidy0qk/ip3
	6GkLCS52h+q8MOqROeuMl5lGTaI7exHFwO+XBRBsQVx3PyZrLzboepIVLQYbl2zjzfjKon6YlWd
	Wzg4V/2k=
X-Gm-Gg: AZFdTZdp5lXP56eJkHAiMJzRfalAUmhM0tYqQVFvbtUvfeIgSMSjPcf5GRLGkenAzeR
	FcWCAElWC+7LVgwma9IK0CzvAKnsdFjYOZgxP+mbJEohCcRBMFKvM3a3i/rtS05yYhltc3/EVXo
	UYy4oirsi3xP1whQPE1C3c8Cy0kzFAknrTFoq9je5o6Nx4q8sFxRuG0hGeFyjT1csKwJZ152/s4
	M9Q3USxMrsDWX7h7H7Rs/PVb4EgrChmJi9up6qJPPXr7o9UkwkIi9sTe7UnlvgvMto9Ypfuhpyg
	pfJWng+pi+DtWJjwvtLZWoQgzWAJBhkvTBUNhWSDoGrRixJGZUE4fZDLBbc33RLE6PigTBkh3Dq
	aleltAIFkr893NjqQCpBmM2/Pu8kw+eZ98ef8jAhgpaDVUXQSHmQlacGKGewczHTNfyHzGj9ESc
	C+rWLWL5QgTOVuAZsg/cj+Sd5GPVEvV8PXyJRCKU5+vzAsiViD2mg1EjdMWQoNPUB1IHfBhtIrU
	TW7oabh6g9QyKgJIUfEzswFnloZsNq4UpKKGJPT3aaKQ5YAyNnbrMOjCObJ0CYEEfMH2mKkAFdd
	MJ0unIp89BSjAau+QQrQS/Km9RrWdpeQMImi7ITJcEAC9EO9rWAGnKmfe5szYAmBofWLmrnviNs
	XjmaCPMg61wxPb6qsIu1dIGcFh6d38tpQ98LQlDvboiL4Ilom7w==
X-Received: by 2002:a05:6000:22c9:b0:48c:67d6:a87a with SMTP id ffacd0b85a97d-4eee1cc604cmr10358025f8f.32.1797839555820;
        Sun, 20 Dec 2026 23:52:35 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:35 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 14/64] ceph: don't wait for the inode of a long snapshot name
Date: Mon, 21 Dec 2026 08:51:19 +0100
Message-ID: <20261221075220.308494-15-max.kellermann@ionos.com>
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

Reject reserved inode numbers before the lookup, as ceph_get_inode()
did; ceph_find_inode_nowait() returns NULL for them.

Fixes: dd66df0053ef ("ceph: add support for encrypted snapshot names")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- reject reserved inode numbers before the lookup
---
 fs/ceph/crypto.c | 41 ++++++++++++++++++++++-------------------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/fs/ceph/crypto.c b/fs/ceph/crypto.c
index 2ee893e1d508..12e3d7c99a8f 100644
--- a/fs/ceph/crypto.c
+++ b/fs/ceph/crypto.c
@@ -202,13 +202,15 @@ static struct inode *parse_longname(const struct inode *parent,
 	}
 
 	/* And finally the inode */
-	dir = ceph_find_inode(parent->i_sb, vino);
-	if (!dir) {
-		/* This can happen if we're not mounting cephfs on the root */
-		dir = ceph_get_inode(parent->i_sb, vino, NULL);
-		if (IS_ERR(dir))
-			doutc(cl, "can't find inode %s (_%s)\n", inode_number, str);
-	}
+	if (ceph_vino_is_reserved(vino))
+		return ERR_PTR(-EREMOTEIO);
+	/*
+	 * No waiting for I_NEW, we may hold mdsc->mutex.  NULL if it is
+	 * not cached, e.g. an ancestor of the mount root.
+	 */
+	dir = ceph_find_inode_nowait(parent->i_sb, vino);
+	if (!dir)
+		doutc(cl, "can't find inode %s (_%s)\n", inode_number, str);
 	return dir;
 }
 
@@ -228,6 +230,9 @@ int ceph_encode_encrypted_dname(struct inode *parent, char *buf, int elen)
 		dir = parse_longname(parent, p, &name_len);
 		if (IS_ERR(dir))
 			return PTR_ERR(dir);
+		/* not cached: keep the raw name, as without the key */
+		if (!dir)
+			return elen;
 		p++; /* skip initial '_' */
 		prefix_len = 1;
 	}
@@ -306,12 +311,8 @@ int ceph_encode_encrypted_dname(struct inode *parent, char *buf, int elen)
 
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
 
@@ -359,6 +360,12 @@ int ceph_fname_to_usr(const struct ceph_fname *fname, unsigned char *tname,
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
 
@@ -448,12 +455,8 @@ int ceph_fname_to_usr(const struct ceph_fname *fname, unsigned char *tname,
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


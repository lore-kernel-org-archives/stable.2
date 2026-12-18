Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596750;
	b=sFDoDOoVI5aTz9UR99wvSizoaJzifkb++Rbopq62lKDYsPQ9h0C2wE/jwOoKWhv/p/1m
	 A6mQN8eXRzR9mBGcjx09CPO0oVSExjzmWzCTCisZElv4sgOHhWR6R9zNvExXmj/newD35
	 ArnG7quM5qiU6BL74VGU0BUbZbIUqcGqdNlU9ktcqRpRU88nIOxzotEzZkW9aBMHDLSBa
	 OkRCU2hneGhOzRVH8D3ajX9hn98qnt+0Rlc7ot5FQl4/51edM70D3vjGuzyAuGlZP6U4b
	 Ik8PaPIoQtYyTT979IveYJb7E2OFnFmnsv00i3sM3ORqSl/eoQzS/zlVVFFccBIZ5ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JGIrh5bOtwOzFaxBIKuleDY11/yMibn44Vq19n2Laxk=;
	b=G323l51YeaWGj2pRWa5ZR72mGnCOZf2u4vqAlkq+bpffUqxiaex0/68AQIjk4gRX03cZ
	 FTPRCp5TZjd0MGMPtpVaMGZGF0rnpHWNr5J+h0iKW0uKMbI/ys41/uLcnh1bkLiWQ89GN
	 pVTlK3728KyVRNt5rTi4mDi8/IHKY2nZsbKKaTzUwuBvjLhgaXwvw0dpBlCSCk6ZYaqSC
	 fuZv8R/4QDE0UaqRNX7Iaq0BRmWTTq5cmyjQaWbtMuSl6JOeecGsnU32KDiphfH2K07pp
	 G1vcQlxIe0Q1uHzKOXHFuUDW6Bho5eYuBIzCuuoBqmM0f07kcb40vrHkExqjAB+7rjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bPgYVs91;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4280A606A685
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4280A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bPgYVs91
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so13627715e9.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596749; x=1798201549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JGIrh5bOtwOzFaxBIKuleDY11/yMibn44Vq19n2Laxk=;
        b=bPgYVs91OJagH7b+xFWvs6Cy1M/V21DObNDJ37K/WoAhv7j6Tv1pouyOHNiLOKgSsa
         7XC5u3O2hNaJd2HiLxyR+uuJiiQM+9axCAi6JdHUJEvlMgKLgKM7Lr7tqGgF3EBF7IWu
         Xv+pA7UbKTBG95q4WWWcbmiNz4mE9RAagrUw8YOcrOnWSCqi/55wrvkv7EKdhULBF0Ij
         MaX0T54tXSK8Erb5MamdtrY5dCyhEqm9hRvggJ/RfySWMsoKNGyapC+mNGNB9sSNuVoV
         EClwFqbeG2tcy4uZULCHYX2SvAWbju2ObwSW3zP3peHVhzxPX3jFU4nt0bmt4nCxuK++
         f9xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596749; x=1798201549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JGIrh5bOtwOzFaxBIKuleDY11/yMibn44Vq19n2Laxk=;
        b=rxWzYKYCHJ0LX1Ezm67n+EMNBtiio92P8/faCbqIMU2n1qAdUhEFF6MFkjF6elamK/
         AT1NjGWnS2dfk1reUqjotRncGcbV1Srm4HvIWyuuXWf2A17nmr4UOYyfHlKDtVplSA5k
         4JiUT48l0T4VlUexrtr/xipc7B+TECUT9QaSdOnoWtZyfAymP88q6+8K5Cb/Oy3jsqa4
         2n+MHjNS5uY3UJ8UAENxxWI01e1fUV0UYdUueBiZqSCEvIWkUyiVyK1HAUIup/qx1iOb
         jnGbUhVEcKknyGseRefkz3p6VGJSzu4qFibVJng/scwMcb09knGaeeZB2yWx46h/pAb2
         HSPQ==
X-Forwarded-Encrypted: i=1; AL+hErEqHP8AMGkjG7bxd8uYsOUclXLFT45RGMSIXh0Tq9eJGLmMG1aslgOGZDaR/8EnFRzFXpujRQk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWXePd0LtiSAbVt1iKuAexVHWHhwEFeQJdgMtaUuaqnErqXlha
	n/pb+GzzTaLF32qZYbVIlkFI/HkkKWIQCTa/X4GZOClfGDSwjfbwF+U6WifBFI76/U7widrwhk0
	TIxKmSCc=
X-Gm-Gg: AZFdTZfSEk8SEwQPbjnuh0Sw8N1pj1U+hlPcbtVOzYpILf3KnA1xJi++JjdXY87U+EL
	EHjpoALeul/vXzX4ojHDn4FQKarZfrN0/VMZLMxcBx+tqA5SIOEBBF4NeKyRewJDWCFwSqs6cQZ
	R2Nah5BHBDnJxkt0FJ6faHHqkaYHaJ32HNw2zlsqexnfAunDMri1IZh8C0/IWkjcv6C8y8nRNse
	zx8wlXWzdwTmjXLHw5b2lHgRQG9XGlEt9HL/TNM1XCX+aoOlrOsymzLZp1GV/Iiik80ZnwB4Nva
	9s1jrXRVDLEUGRk9hKdUtzQO2S7mXJpa/ZAL2w7f0KX08bQPs5baKDZLBeMlKlazlnQqlk/EUpG
	nD1AFEIkgFlaRfxmfcnia0GnDn0qQUvZah4KOc2+UrcyIisCwEeMGof7MsrH0LuNHiXSdGqaFbh
	mkheFcIn6Lt1NY+MIBt9NaOjr7QKeofYGgCbpe7vBUuBMcdW8dH7+dl7Xu9VwdYasIIGfkCkYcu
	SbyUrstRunA9GsAo07LnTsiad1rq4i+fAGOoEefLSLMtf/lD4BC1GXRz1bHNEj0ybLxAHoro1V3
	aSHVj7bXy4JOUpzibNOgJy6bRRJHBLq39RzSxt0NYfMdpuvm5msk5dlGu9lc3AtPNvpyF/9FrYE
	0jdt/jm0kQRYZmuabiDlmusBwiEuP9wKYBzAkQNPODQYdMYFDtl0=
X-Received: by 2002:a05:600c:4ecd:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bd9e0eeb4emr93237945e9.35.1797596748773;
        Fri, 18 Dec 2026 04:25:48 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:48 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 21/51] ceph: don't export caps when the client is fenced
Date: Fri, 18 Dec 2026 13:24:55 +0100
Message-ID: <20261218122526.3429257-22-max.kellermann@ionos.com>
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

handle_cap_export() looks up the export target session and only then
takes both session mutexes.  If the client gets fenced in between,
ceph_mdsc_close_sessions() may tear the target session down and remove
its caps, but the placeholder cap is added to it anyway, and the source
cap is removed.  The cap does not pin the session, which may be freed
while the cap still points to it.  If the client is already fenced,
opening the target session fails, which triggers a warning, and the
source cap is removed as well.

Give up if the client is fenced, both after taking the session mutexes
and if opening the target session fails: the teardown removes the caps.
Also give up after a forced unmount, which replaces
CEPH_MOUNT_FENCE_IO with CEPH_MOUNT_SHUTDOWN.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v5:
- move the helper to super.h for the reconnect checks
---
 fs/ceph/caps.c  |  8 ++++++++
 fs/ceph/super.h | 11 +++++++++++
 2 files changed, 19 insertions(+)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 2302cef28c70..7519fdf7e2a7 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -4592,7 +4592,15 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 			mutex_lock_nested(&session->s_mutex,
 					  SINGLE_DEPTH_NESTING);
 		}
+		if (ceph_sessions_torn_down(mdsc->fsc)) {
+			mutex_unlock(&session->s_mutex);
+			mutex_unlock(&tsession->s_mutex);
+			ceph_put_mds_session(tsession);
+			return;
+		}
 		new_cap = ceph_get_cap(mdsc, NULL);
+	} else if (ceph_sessions_torn_down(mdsc->fsc)) {
+		return;
 	} else {
 		WARN_ON(1);
 		tsession = NULL;
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index a7f8af3674cb..499197d5cbbe 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -1286,6 +1286,17 @@ static inline bool ceph_inode_is_shutdown(const struct inode *inode)
 	return (flags & CEPH_I_SHUTDOWN) || state >= CEPH_MOUNT_SHUTDOWN;
 }
 
+/*
+ * The client is fenced or force unmounted: the teardown of the sessions
+ * removes all caps.
+ */
+static inline bool ceph_sessions_torn_down(struct ceph_fs_client *fsc)
+{
+	int state = READ_ONCE(fsc->mount_state);
+
+	return state == CEPH_MOUNT_FENCE_IO || state == CEPH_MOUNT_SHUTDOWN;
+}
+
 /* xattr.c */
 int __ceph_setxattr(struct inode *, const char *, const void *, size_t, int);
 int ceph_do_getvxattr(struct inode *inode, const char *name, void *value, size_t size);
-- 
2.53.0


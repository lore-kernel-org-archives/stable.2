Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441159;
	b=hPYWQsvXNJea4SA63tbqd1drgRpKmYTsIgoILSrLspvpz6ap5bTMg4q6LMv7CfHfLg25
	 aPW9/4waajlv4YeF6MxAjqk4Xwu//wivBWBSmUEH2bMP3pg+i8qBdChpRxuFKQP4s4UX0
	 a80EH8VhwbS5tsXF3s6r8P+3YaCGCwtz0MSjaqhiTEcG3wTKMfzVb/aUhFKwLYnruFDeV
	 EQaHb0SACSB9WYq41iBwl55pOzXaBAJQ339hyOUPK14CcQRxMMg8qb/dixiJTi2GlmGBh
	 88Eo5g9ka+iwp5Vi54OIRAsCjgwyMPgC56Mx6Znk7fL4hzc2p5Py1GRcUWXwpPiCzbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oZH9seQYh9jA3SFZds90KdssuGlRtZ99IhsHb46xurE=;
	b=CCLgqXdkKJtK01VG8ch3Z1OkX1vH7gxaTthH/UQi2+vX9gR9AWIAamgQn1ovoZaAug9u
	 2Af4o4M6siWiYZEm9lSLojuDvNsK4aTKmEaGrydKq7AxuFj0WgQWVSNG+QOE73ywM/f+s
	 C6BMlEg6OoL+J1/r1LX/fZxERFJMaf53PsldDMPWwZvhJkYbRj/7pS016dHpkufaqo3Oq
	 VxcJ2Gm+Ps/QxMcBxO5oVcSodpgzdPCOLSNdvNWKIBjUwVe0y/VaTIN/tS17T1hf2/Rtr
	 +WH44dvl/jtFDsb0SGCcdvQG0dj+OdVy9RuHRltmfApvGTALu+eVHd901RP/TJxFjhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=cI1QvTGQ;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52AB2606A6BD
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52AB2606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=cI1QvTGQ
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so18367295e9.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441158; x=1798045958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oZH9seQYh9jA3SFZds90KdssuGlRtZ99IhsHb46xurE=;
        b=cI1QvTGQOl6CROkhemXBoKZV8uhR89V0enNkMOsJTAjGxtejmJflo9FGTXPa6UGy35
         qrp0WqvXaApTXN9PTzy1/o1nlhvZIm/nn9vfTipQO5S/dJ1W86JFR82FevIXoINCTxSl
         Uzct4/ML2LE+lrOoYh61yl86i3NGBhE7Q2aUBAvDYspbPB0oGCl2CP8Yt/Q4YSia7tf1
         36YYOLZpdj5kii07qibAdwc/0iRRKb4e7zEHdw8R9b83Gd2snNbcjX6Qmv4wwjsgpxFH
         llqrX5sOcm8p6bp0HlAXWPmgem0OwddmdvbNR9HMywRgS2Sg5Veitin2s5f2WumZQJBZ
         P4pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441158; x=1798045958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oZH9seQYh9jA3SFZds90KdssuGlRtZ99IhsHb46xurE=;
        b=vZycJOMxouN4YG+coHhELR2K7biQ4nh4rwToh9PY7rGiqY35EWDlc558b5dZH/3At6
         J4Q7RF2YBokiyfdT9I761QOKGkGIm7nNRwNBmEs4d4EMn1xAalQtPn8974cUGMz4NhD6
         AbVgg/Hqr5tIjumEIcVvagEx2Ex9EyopSCFEF73Pkn93BXAZXP+yKUYbsNQ7IzcA/p+F
         r7H45J+mh5bPBAuD/X5W0rhngLlV7jqBO4c1z0jltOfX+bWNVWNvaeI76XGHXDUt0rhZ
         MD+FYbW5p94dLVRGHNz4AEoEsoEf1CrMzKa/XbsAAIJ0ikO7L1fbyTsqv6uH86P6j0M9
         ftgg==
X-Forwarded-Encrypted: i=1; AL+hErH9smUZEukamHKMvoTIZ4bewb+tHCACS/RgkpB6lmK5MPZhCwH95EX0wwaln9dNxPgVDmKZdOg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCT6JIyTG4FjvhKAt+eTIoe4+QrP3yS3O7AKBOCiR957BQdmlA
	KgriGphgtUAGXfLz13jwRNWFbGbaLDE0GzRSjxxR7hOasOgTh1aRh9j0KaxvyrMarPM=
X-Gm-Gg: AZFdTZfC+x4TxBDHU8VLwu5TkqjW9GOzuWanU8mPI7h5pwnOntv71CtspP+WeGvo+PJ
	iOpqM1a/AxAWFmU87TLgaSdXBiNnOew1piVZVb1wInwGUpLS5QkKHpTxxnAPTmUPgsPvc/DYGbk
	YNf4YCC515MFranoUYBaB8oKtYCdKGRy6sKPBjNfi2xmhstdL69HNfN8lYD11Ragyl2y9nyacJH
	cGlY8IYGxD4xDGgKF/IMUr8TthXznzmRtFreaTqCF1kKYy3maBlCtBOhFuYz9cixKVowbOvHK5F
	KYQRzYRm6lz7GI+ttiM6hhT5DgQudFpasv5QYuM3uYQs+1kB0E3k+wCu5XRMOeOXt05aw6yy86y
	+UKCSchUtGb9ezzezFwPckhC7UGKqHR8Vyn+8F67pglnWVeSrIBuG+GVe8qXA1Vb3Kdf93sv/jq
	5O85Q/lFR2ZJCddiS9ncX3NqS+fwgsYvVK5mN2iq8XDO4inApwkqKuapXjdJn2hWsJP7ZvOeXsP
	BlOTtb+sNMIC+YTyVnBch7LC95FhKu0ziO3LDW7f75N9foo/fXCKyBv11AKMln4eQXWAQ+NNYvi
	dx9EvH4FV3tc+PZkgV5GW/JnVBOWTymKEFn3Vom6G2KzoEnm8A2RLCiFRSI6PIvIgujZebK8WiZ
	XcVSre2xHTtFyz2o4LL7spZx5yJzwpLbM+d3LqDQMyNxdKtTe35bTwsibNWZroWBXZrtL4Dc=
X-Received: by 2002:a05:600c:4687:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bd92e62863mr60880975e9.34.1797441157785;
        Wed, 16 Dec 2026 09:12:37 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:37 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 05/16] ceph: fail the new inode if an async create cannot be submitted
Date: Wed, 16 Dec 2026 18:12:13 +0100
Message-ID: <20261216171224.1546604-6-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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


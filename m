Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839564;
	b=uesrpqvKixNu0nxNghpqJgTf6a2DNOwWktaBfFymHrzWcUF1nkpxdAJ/H5Ncc3PDVPZM
	 cqpKP0iUKuLVWO2hbrT+uWcW5OftSACPFPfCKFEKkbFWJjXhBJTJobhSATT/i4UQ4g/aN
	 QSoylwFDxK5hjJzGy/2iSrGIEqhlVwrmh5Nk6l16IXqiMWQ64CSiF34gLdRK30VGbC4Ud
	 9oVlPXEW0ZZXElJc65AGh07HIYBXShCJ0g0YDzkd5YkJ+oYxvxXu5L2dmUTvMSuU/5Wkn
	 tw1ulOJWXbn4hu7cZKaE0atQh/UoYDJzOfSSTuWtpJe8Ga/ULeMpglcRvb07ZlZQdwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Px1M7S8Bsssd1UBdAbtx3bfb+prC2Bb9w7+PWsPDUjM=;
	b=3MtJoxrdhWJSguAwQz2U/W6p1Dt3MomKBLEm4B2G/hRev6t51DXjh1kgEsnTgEWlMoh+
	 Cc5bEnCiEYH+Jj5jtuIygCle53Um4P4Mv1kJz4mbAZPuMRtPi0Lahu8ownygfXERt4FWi
	 YBMeNTJoWJcqsRwuoS0uT+ghNxjEubpqcGdkDs/9BEjeMCPXb3rcxCCRLVT+gU8QqrPN0
	 fdKSey6b3fX7+X2CBS6BWxWiPHJMTKTs25EW15d00qcVBpvVrAJckubyy1riS0HqMeBSE
	 UUKNrJZqpbfMUiZgo6XIXaWuy4cXX6yxbIuUAoN6kAVoXNZ0h32I+UB7ZEiZeaJJjvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YxM3cNsk;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A33260A3806
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A33260A3806
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YxM3cNsk
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso1773536f8f.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839563; x=1798444363; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Px1M7S8Bsssd1UBdAbtx3bfb+prC2Bb9w7+PWsPDUjM=;
        b=YxM3cNskoVO+rK+j6Z/l5wCYZgbzEbP/0e5UefahJLEL6UUEfewDSh/LunRZaDQnmc
         D+yg3crk2nYLN7lTPFiqpK7kEg3nxiYpbdhG95EMleC7ZZozpiVmgrYSmvDzOIU4/koc
         HBnk1Iyw2FZH+P9pHfCp0kkLFYEhV3tNLdaVFTilru6lU3Xw9oaTicHWtw3bxyUMzLk5
         +YoJNf9m+gBTbHWdfsvK9iw3pSZtxRSJCL+k6DcrFyNOcQllyku1dJeBUI6m55WGCqEW
         eUSSUaeYZYjew8ZSqL2BnCUvO654H50WUme9AE/ENS7tVuc69fiHGJLmgXmDrdNWdH9e
         ilGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839563; x=1798444363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Px1M7S8Bsssd1UBdAbtx3bfb+prC2Bb9w7+PWsPDUjM=;
        b=ttclhTE/ZVo4dio0bCE9TL/v7wVpMc1txcr5VV6CQKSC8ue5djoi+wdq437z0wc5IF
         UDohiHN2RsnwkJRK4GulyJFWmHj7cD6NhYTmqALJPfF4luumR8BjlhzBIP0uAxMLT8aO
         /XXISYeTjJieGRWuJOoc+LSXAcRJqsaydaGDQUv+ffZLtDzBCCEF83mhbdNDlcycgQzU
         GzWifUnMSd2VreOSgyw98RRv2LFJcAiWPHTIxOtrkxTyAeowcpTYP6kKwB+JNLZ6LZer
         sW87mc+isKMiQlzFZRosLh4s3e1zDBF7TCSuaCmfg2QXzWvzrcCuC5lz7R7/EDm8qwaZ
         g0cw==
X-Forwarded-Encrypted: i=1; AL+hErHzEfSoiJhInElAgS//b2aB4o5q3T0QbyNSqxheXbJBsnzjwM8vrCfVoKYA33X6a8QH35Qn0Z0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGP4r3hXR0ysKYq0AZ5CsXQV2wFGSf0uPRgH7Xn+EpUypRZv/Cf
	42veWgzvGY58VQCN9KiPFxL40Q8S5k1xhgW7VrwhkHWJcII3+xIKEtKIiLlyc9C73NI=
X-Gm-Gg: AZFdTZf3fJTxpQTlYpczgfZ2ZaUAVA+FAA64GXXl5gNL0A0rrlLpf6oL55LrTNhd0lg
	N9Md+VnLqE5Axy+bTGrqQpqAxsMo5sjubOIgnVBFcW/2Xo3KYlb1v6SuLvtWEc+OXvtZocKJR66
	1RwfX2J7heuuOWcp4MM+pB217hIGHwv4f1Dwt2lH27m64TU10MZcjy6xDtuMDIUs0QFud7vyqGo
	mn4fQnv76kIrer/e3jU2FnkEX+WKur3WL+BshTsUW1rnwW5wfe/FVj5HgqoXrz2sXn0J6tN65wE
	xAoGv2nDA5QHw9UgVeN83GzNF3p7wYK4xH4HtPmIzVEpLTaVnRvocOSsNd6ImORB6znobSlERte
	OJsihGl/QNkhP3BRFUUMCAwwPcLWui/9Iw+DdOQHi0IgcrCW1uUuamtRtckpXEYofFMft2GqbIl
	6W6eabeNRU8aAmMeDdU31yNTdjgGNsrLmPz52bJDbWyqexKdC2+++y0K/pvahr6ISXLL1JHqvQb
	lwdjfWbV9+J7p/oTrYOGlFShdR//4SA+8ED9iJms5RPITlMWKkY35QenFDT+DJc6vzZ/7mYqDpj
	6s2q+FutdTk7aZjZBg6kb50RTN3bEsTnfjkmaEVR4W+iJmEPD1bFb3UWGKoAPjIFDTwBBwAdIEd
	nFkBEk3TLuUgmCYu25BrZ0dq0Z6xcCTbff3kQoELEJeD4q7ZzEKBqukfZuRUZGzRWxDGkP3A=
X-Received: by 2002:a05:6000:228a:b0:4eb:79c2:7d8c with SMTP id ffacd0b85a97d-4eef68e2481mr9855365f8f.22.1797839562858;
        Sun, 20 Dec 2026 23:52:42 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:42 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 24/64] ceph: don't export caps when the client is fenced
Date: Mon, 21 Dec 2026 08:51:29 +0100
Message-ID: <20261221075220.308494-25-max.kellermann@ionos.com>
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

handle_cap_export() takes both session mutexes only after looking up
the export target session.  If the client gets fenced in between,
ceph_mdsc_close_sessions() may remove the caps of the target session
first; the placeholder cap is then added anyway and keeps pointing to
the session after it is freed.  If the client is already fenced,
opening the target session fails, which triggers a warning and
removes the source cap.

Give up in both cases, and after a forced unmount (which replaces
CEPH_MOUNT_FENCE_IO with CEPH_MOUNT_SHUTDOWN): the teardown removes
the caps.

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
index 01ef9f778040..3fa785e567a4 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -1287,6 +1287,17 @@ static inline bool ceph_inode_is_shutdown(const struct inode *inode)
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


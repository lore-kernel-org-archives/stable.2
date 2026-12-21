Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839587;
	b=Ee+Vw8UWFxho0K89AWOi4IEgVbOMWG1tsGYYAkmHJflO9tlLFFVS14FrFZxUNccLFHtm
	 kSpAeXP8fro9NfGa9fqqyLXkqwjDUdNJrEDZNUr8X/CXWbulQTnFK8wr8vu5DqrAVAszr
	 XrkbRlhjq5v3RQpheQk275eXYdLSD/2wmCNQnbR6S7r3fOe0hIDWvv9i+j8HlZV4TEZMq
	 5sHwNxcN5hj1LJ12nuGmAEaVG7MSgF/23csxv26XiccEyEaPfX0UPGEGp5RjDNnnQ+wth
	 uwWjDRkhToubNPzm/Iu8W1/L/bSHsiwfCI2O3cXvKKDK9TD1MI6UVTIKIeGsLYP3Guw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1DIm0LEjZUNmgjKzNnkHnJrWv9cuB1QtlvOhbxeMTu0=;
	b=NpKkwbS2Nr2cEMEeojORSw724zsZL/kIm+KCMF93CILWgmjyFl2MDGmCCi381py7IxZY
	 Sn40IZsGo+uyoXMvvwjqhAmVq5TOqZHyCfJwYTA2jStixaevfFhTic9EH5TsM40BXORux
	 s7AyntsG9sLqFtx18tPb555BLzKROqZBIesxpC2mIHl55B/z80Xb95trTtr0mGIhLyjhs
	 2QUuClEwgAwd2yhZP2KAwrXnxCQ5JtqW0YHYt3ktcKfy0EwhRLoSRejo2BFBnEXKAZbxN
	 6wlo5f4/y/WzOLWAGjma6//Tq+7aVf1kOsNIq/VauCfI4u7h4cDyGohjvUtQiq79xfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YzL86chQ;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D530660752CA
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D530660752CA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YzL86chQ
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1707006f8f.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839585; x=1798444385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1DIm0LEjZUNmgjKzNnkHnJrWv9cuB1QtlvOhbxeMTu0=;
        b=YzL86chQfFxHePFIAyxC0BIBa5Shtq52+HMvVPqO2SAx8NUau/C0JiolmPPINc+zhM
         X3u4QYtTZF6bv8RqVtH/qSJkfCwe4sNAZIU1uL8QjfifFf5LOAJwlmc5CdbLOSjhCCXE
         Ik+B7S1mAoq3MAXBouhW4UYa9q/PucnegYL5abVa8ti66r/aZbof2mOokz+kNMpE1dYz
         BnejAfQm4zY7NZMNoynLLicyJrbPLLRCwpLzatLThC0G6WnvArXk1GVdYKAuLPSJVDO6
         G2ssgM8J74oB2QgUokZwqVGnjzV5aBlyvCLNdS8tBahd6ZZlhJgl0QveCTFJ/LYu96pa
         d2FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839585; x=1798444385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1DIm0LEjZUNmgjKzNnkHnJrWv9cuB1QtlvOhbxeMTu0=;
        b=D8jY6VrmDx7eXONZHWuEnof323zQrN2IDnP7mKxvQ3HHbZnKleOzTPmqYBC9MFrwxe
         j5MSCv3pM6VzAYaKt4t1LsRsysR9PT3r34G9tamoj9gd8ElTqRs4FHtLItdE4i2OVSBw
         thf1xgqWUAArjrWoWoXtOjqAZJ/lS/hbGdaO02vti3TKqLBS2Kt1nqDryTCQ52V0B0cd
         4xV/LBcL3kCug/5Zr4aTt51DuKtpTiE2n0muwGVC/MSO25OWIGvyvpvAuCt6g/cPl4hw
         KTrwg1OmvfIMnlXoVy7kmNXKEvInNMBjzJRXXZ1BrvyBmJ7DluKjiOCZCjCBkr9Tcq7p
         4JUg==
X-Forwarded-Encrypted: i=1; AL+hErG+pH/DXsdEUYQ+0maBcOgTzsnHVL1l/GRAqYGgmuJWk58JrWG+6cdDMvPkfo11oQF05SfIHFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOl5vIr+YKdHuAQoeGm3BC9EBxDlIUnw4iJjXi4w19SK/E6k1E
	0vtwlvdBozA42FmH05nlnC+N5sDHWJaa/G7Kx8ZppxdxpFvHBW/bbmist4SHzw+Qo/A=
X-Gm-Gg: AZFdTZeU6G3TsqMr6JeKQBAKuug/6C7tekMywJd0hjClFU/w7G1aommaTh/MRooqGP9
	JOXnfnALusXXdtENjnOvVhilvmsJJ1DnCqCbf30GtJgJcaATi2TUtOHlRdqChHSfWxvkZ08aeGt
	S6l876vvuDrAsGLR3BE0hEChXtgWJjxci4v/06DDKp9pO7vnRKsKoMd3D6z95oxGZenIaOh0qNi
	Od+HlCbYB34J7JFutNdazO4YrwHZGIWHn9fdKr3pIPrB9OA4G44w5NxGSsASDsWGam9WvTaRnNH
	g/vPV6xGJ5B+Rru7l5wz45X5aThyrcwkdKbUf/6mB6/33Am+4lrkZ5jW2L0KNiCxbAFBamDB6iV
	fSROxGXzJdIyK9GGq4s03mybbi3UwdrTLOKIEA9j/wRO1NLcD9IZn15HyjYUcFV0LR9u0cTOAcf
	lHRWXsAL++VTxbBaTKVUZKtV/+DP/HZRvWXIFN5wzvqEn1Yf0bmip5Ru/qLtvseWM1GORehqwnB
	ePghux9tjiHnqJiJd8WSrjxpa6AWXT/0Bna0/JHanMiX/MmS5U3P3Oyn0DCyOjLhJ7JLjIVKX0f
	lhzWk2NhPmmlMByFvT7HVIm5Kjn9nmL0Imn1yD6xmT0biAP8g9NDDxAAxIeIIBjSgjOAzHkUfrW
	ebOcUPzAgyD+r7W0+iifoTnaJXOEW3ZNhm1BLmxTc/CjjsVtmig==
X-Received: by 2002:a05:6000:144b:b0:4ed:781b:658a with SMTP id ffacd0b85a97d-4eee2670928mr9548917f8f.17.1797839585369;
        Sun, 20 Dec 2026 23:53:05 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:05 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 56/64] ceph: release the global snap realm pin only once
Date: Mon, 21 Dec 2026 08:52:01 +0100
Message-ID: <20261221075220.308494-57-max.kellermann@ionos.com>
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

The global snap realm is created with an extra reference that pins it
until unmount; ceph_cleanup_global_and_empty_realms() drops it.  But
ceph_mdsc_close_sessions(), which calls it, also runs whenever the
client is fenced, and again at unmount.  Each run drops another
reference, freeing the realm while inodes and child realms still point
to it.

Remember whether the pin is held, under snap_rwsem.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.h |  2 ++
 fs/ceph/snap.c       | 14 ++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 7f4f759a9ddc..af4690a197f1 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -542,6 +542,8 @@ struct ceph_mds_client {
 	struct rb_root          snap_realms;
 	struct list_head        snap_empty;
 	int			num_snap_realms;
+	/* the global snap realm holds its extra reference, under snap_rwsem */
+	bool			global_realm_pinned;
 	spinlock_t              snap_empty_lock;  /* protect snap_empty */
 
 	u64                    last_tid;      /* most recent mds request */
diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 5e406da276d3..36dd47ab6feb 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -123,10 +123,12 @@ static struct ceph_snap_realm *ceph_create_snap_realm(
 		return ERR_PTR(-ENOMEM);
 
 	/* Do not release the global dummy snaprealm until unmouting */
-	if (ino == CEPH_INO_GLOBAL_SNAPREALM)
+	if (ino == CEPH_INO_GLOBAL_SNAPREALM) {
 		atomic_set(&realm->nref, 2);
-	else
+		mdsc->global_realm_pinned = true;
+	} else {
 		atomic_set(&realm->nref, 1);
+	}
 	realm->ino = ino;
 	INIT_LIST_HEAD(&realm->children);
 	INIT_LIST_HEAD(&realm->child_item);
@@ -273,9 +275,13 @@ void ceph_cleanup_global_and_empty_realms(struct ceph_mds_client *mdsc)
 	struct ceph_snap_realm *global_realm;
 
 	down_write(&mdsc->snap_rwsem);
-	global_realm = __lookup_snap_realm(mdsc, CEPH_INO_GLOBAL_SNAPREALM);
-	if (global_realm)
+	/* ceph_mdsc_close_sessions() may run more than once */
+	if (mdsc->global_realm_pinned) {
+		mdsc->global_realm_pinned = false;
+		global_realm = __lookup_snap_realm(mdsc,
+						   CEPH_INO_GLOBAL_SNAPREALM);
 		ceph_put_snap_realm(mdsc, global_realm);
+	}
 	__cleanup_empty_realms(mdsc);
 	up_write(&mdsc->snap_rwsem);
 }
-- 
2.53.0


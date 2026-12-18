Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596740;
	b=y4FdDrjoTTAMARGByefORiWf7Yj3480GFtU0j7MN2oMp4ii8sNn5IrzrvKm3b/UYWBeh
	 jswxsCxwCjis8HIw0tmS4RawRqVFwYfxfEnz5Kiua9g8nfOv0u8X6DNYBsAwK3GkRsAG8
	 gcDi8qtPhaVS/YdnW0FkAav3H63ORFos1KHEjemBI8sQjkpzVybuy2LPkNme45+r1XT8F
	 x2KVZTSPVTL+9bXO4KuQAXn4dYimzMVifKEcEvIxefMJh4+BmbVsj2GB0NorJFIt8KXWY
	 ZFdlUr5cDLa6KE+jNoW7BUeofmnm5XgZ9/nrptK657Bd7p6Am846j6YC8ftaQPM2ZpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mmM50vX7V2B1yzvjzicWiyP/ZGmaojis/lESikrJ09Q=;
	b=WqFO99xTO6LaSWobNNipN5K24NPToMoFRJnfyVFp9DXtDALVmcppEvlypVYmQAkc+F2J
	 2z1/NOpptqHYy5782sfSelxcwh4hM9sFCGgUeSGnuzrjsnJl9gGottm0HR1GchfxwM4iI
	 Pkf3UWXAEzHW1k5rUj9Mzm1IJ5FUEQHrnIMzp/g4LchkyYf3uu97XHwv+DwxZpDez6VhE
	 hS+aYIIl7zNMDbdQo5dD4CAP3/AS1Apwwd6iQ/3inTBXB5mNCG2qWDqM+K6Ddr68dhlDM
	 O7Gc+JJZ2mtQvJHuNEe+NCvwPVJHVW5kBmgUfeGlb/Ff8f4OeMNQKXd0Yvhepj49TPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=FE31jGr4;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063F960A262A
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 063F960A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=FE31jGr4
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so16509975e9.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596738; x=1798201538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mmM50vX7V2B1yzvjzicWiyP/ZGmaojis/lESikrJ09Q=;
        b=FE31jGr4lqv1Gfnhr+igjBirQD0zapEuPPWG6tkEDVB7W2sAh+qwtWQA7nHIDIyahA
         7gRwyGP5QczqSXoNzvEmolHJx5buy4smM4Zae8q0lSG7hloT92WNZ2ubsEL4mbrW5zsx
         Adu8x5tuNqxY6ZqXxWmnA2Oktle/4GYAxMQcyQp2tImipWvnXloyh8gojcInMMBf4Cf+
         mhNHGSEmH/OFPKDvhwp+5l+YCZD4MZjvfu2UmAz8CpeBW5b/ZPfq6VaR9IfF5/OtaV8W
         MwF37QIXgT/L+Bkn0qY7WIkktQOchllg7gxnszrSMD6clsUk5qdB/cqmYB7r+t1zjoC5
         XN2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596738; x=1798201538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mmM50vX7V2B1yzvjzicWiyP/ZGmaojis/lESikrJ09Q=;
        b=CGhBH+yrP4ahx41RlSHmHuB/yITTawSWc0mJBepwEp8w+QsvXqxJVnE19ene6Z9Qva
         im0UwWfWnpYffwzlxYELkq1OvMYqMccem4T4Q1vaD9N1q1k+svdShX14uD5sQ+j0Sw3j
         GcjiFkMJ2EA4stLiNj9Lv1pClo0Ey9nRHVJSqN1nTNGOPx3HNYvb2BFAMlYTDrsvoG4F
         dCO8OQAnNSLfydHcwWw8Oy73+6kgc8GvtKP1E25TdFgPGshqThX/vErkqWKem8q8FkCn
         MWYs3VzMKhP5YKXyirbeoKGz49/T9nS7kb/a0wekW4DrbK+OosxEV4Pk7bN2OXvwGP2x
         ICXg==
X-Forwarded-Encrypted: i=1; AL+hErGpNg4YoA7s79Vae566Ozutdw8i6mTE8u1qnSNmFcp0jjEaVTF9A2pC6Izy7M87hd1a+7/9Jbo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG92djO3+gCkGQwucERvM0zQUsk7o6RysilvAmdrwnaJ34ICfER
	diL9vaGZPtdm+RYYK1CfMZ8Upz5PPXS7g8EJzsZxMzOyqmpUslaoGMG4QfI+kyirpck=
X-Gm-Gg: AZFdTZeOCR4kP46HNxZSh/QboXvVxROt/YRdgtbrnC0dxikBUWegp02BvmQ8c+VO29B
	DJtQxD8FfwLX8m6PEy6XTiXdNqVs7VZbxWCpeKMtRKriuoCFbSbZK3q4NBdp6HatDzxJw4O1HOx
	b/cz3aMpf/qO+qu5+9JhBTy2I3Xta/5XrJbpz/cFiAEkc/tavh85MOpgez2+MdSZvi7uXKNjOdz
	rcQOc0CEl7Re5u2lrqKXG5bMZWmw+zCb96O5HrckPt5fPWZ3LBEQjNmPUZBYc0ihGyjBiVak8nr
	MDIEF5119LIVLRUNDI2K0TyJ9MIi0xJ4hapZqLmyjl0o/ZaDSQJGbZbrBg41FrAQb/qOtZEfF23
	H/6JRZLPtuyRyWvv7+lXtdOyb9twYfF+y/4NMRjfGpJyveU1MLP90WRBKPNhJDrFAS3VsjCBYtn
	W3x2kSHxvrRDBORHXE1z1xhHGWoYjXWgO6aa8KnLOZvSQZhcjyrjxUEJgM3QgDP+BP74OZGBFUt
	F2TU35LlZ4fK74usQtz2qxmELjDzmxM+LofvvRZlMLFvfk+jeK+EygG14HPAJ+CqfoQBrUpufqs
	3/q4Cc0BdC5HlctEz/Qb2MVU5sxk/K8FHLFYgbtRSDxageDSMP2jI2lh8u0HsuRrMP9KBxA8ARl
	JfyO0+sfGZ7MJXHulGl7JYXUga0fyfM2TZS0mP2FDj1JxS0rv5nU=
X-Received: by 2002:a05:600d:1c:b0:4bd:7f34:689d with SMTP id 5b1f17b1804b1-4bd9e0c085cmr73162665e9.25.1797596738423;
        Fri, 18 Dec 2026 04:25:38 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:38 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 07/51] ceph: don't take over an existing inode for an async create
Date: Fri, 18 Dec 2026 13:24:41 +0100
Message-ID: <20261218122526.3429257-8-max.kellermann@ionos.com>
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

ceph_atomic_open() hashes the new inode of an asynchronous create under
the delegated inode number before submitting the request.  If that
number is already in use, e.g. because the MDS delegated it twice,
ceph_get_inode() returns the existing inode and only a warning is
printed: ceph_finish_async_create() fills that inode as if it were new,
and the error paths discard it like a new inode.

Fail the create instead, and don't return the number to the pool of
delegated inode numbers.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..c60e4d8a1908 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -929,7 +929,14 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 				new_inode = NULL;
 				goto out_req;
 			}
-			WARN_ON_ONCE(!(inode_state_read_once(new_inode) & I_NEW));
+			/* the number is in use? */
+			if (WARN_ON_ONCE(!(inode_state_read_once(new_inode) & I_NEW))) {
+				iput(new_inode);
+				new_inode = NULL;
+				err = -EIO;
+				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
+				goto out_req;
+			}
 
 			spin_lock(&dentry->d_lock);
 			di->flags |= CEPH_DENTRY_ASYNC_CREATE;
-- 
2.53.0


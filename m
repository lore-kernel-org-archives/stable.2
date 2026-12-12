Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072103;
	b=dTi+jODoZ2YMlEyuxYkuTB0C5YtOEXDyz+77kDTb5MXNLzyznZMSxc5nrPg8zu5b9Gyb
	 5OWcnyPx7MF52G5sMll1A3Ho12v7i1xL0tSlxrY8SrmKy0/Dj4LekcH/WO/+XJUYbOynx
	 r6edQaIfvRqZrcgUIor9mt3+Z6gmDmyVnkZ9xRbzpDAWGyQbOhwAMbeSxseCMw7w0/WSG
	 t0o5iQw7TJkM+PioZPhCy3WwBLmc8i3KJ6y3puECCGwUA/+kEp7fi2p/dKrWKjvgIkBl4
	 A+N5HKM7gz6qM9KOqPXm677JXqrBaFBmWS7K0XhGCsJYlKnBdz1P+X717tEVQrHgsWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VFmXGo5N07dhYpGio9kH/IU3uD4Vvo24s5xz5ogd1w4=;
	b=JLEmyc0mK3mdP7qqThbb21yWv+qrc9NT+hbHVcdD7iFgQU441Za1YiaxQQMv55At4V1r
	 UVz3HG/72h5NiF1nX9/tvBkh+srCYAkPuiMDx9vle5KyEpDTu8cC0ZJQ4RxKZsApCjEWl
	 t9hereBDI7MyjO3rs4/AAQd3vmWCqqBsZQMMBT5f2LlTiSs8mUGkVKAMFLXMiTdOc5fxI
	 FetAY5VCA+1S6KfxAlGVfyRJb4ekcFGVVBJ9GnZHqSMAuvwQin6TFNGR8GHDp/apYGSfu
	 xGa9HkLQa8+j3yKE59MJFw2QiUMi72v0djm9vgGqjiuRCMNJk53b8Co63OK3bHNHs9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nPyEe/Fv";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D7B606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4D7B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nPyEe/Fv
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1104014f8f.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 02:41:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072101; x=1797676901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VFmXGo5N07dhYpGio9kH/IU3uD4Vvo24s5xz5ogd1w4=;
        b=nPyEe/FvXR8L+J1DrPx0yAarIv7tNjB2sFJ6zD0sfJwkSvQeNxSUeWElwtCwcsOgC7
         oFQ0MJGsoUWpS83yyWXixbHJ/x3C5D8phQ6VMMNH3m/pd0Wls8vj9Kf8pyVQ8WkaEhPH
         A8gJFICiloqBIIq/WCVEbF9XhtR9bwjWPSr+eapHR+QCHFqvEP9YUplifGjnXa/e9V0U
         h9OQ/sYvUDMK2vHopTzYa8GsrzULl34DKZ+vQKJ/DiNL6iZWEisC8boJezkAdbXo+rjm
         fqfl/R5ysG+naqJlhZD+k+9H2DbOMlm7lwwLKYEjvFwFxKahKRtrEyibMrt8moj08EQ0
         CtlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072101; x=1797676901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VFmXGo5N07dhYpGio9kH/IU3uD4Vvo24s5xz5ogd1w4=;
        b=gn/07H5kASpK9kMLE4LHjrPVFV8bVulTkYIYeZk+xM+yACCkdHbhvP//Rgry73f1yv
         +AuKbE0hd7YEcD2yOql4rwPKdnC6TLybhPo1I2THgfZUuBQpdXCx5nfSJNZwVUFB0UOv
         VGQMXv8tB7CBb9A2LJnReV+in8TOKuRqz1pyMws+WwaBR5C2vArSGD/spSsakKoUBptI
         MZ3nWYjICPmw+4OUPS7dBwVCVWUrg5Lp/dDqrP2mEW/Ur4ELxmzEMIuMRjP2JPt8cII1
         KDfHsXvY8TY2m/M4R6P5yt1+sRTYp4pgLNtZ4chUytRZQ0wo7j6co1v5Tg6VYr7TOuln
         23Kg==
X-Forwarded-Encrypted: i=1; AL+hErHNfIRoAGuqkRjUJ8L5+fxNqk0xc/HOsH2qf6879tv9Ca6cOomvV/w5wsb+voa49+MmujQcVXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk0nOXWcwCqS+w9IXG+vL3toFjCA0OaSf2Xt9Okh7hzkHlXbi9
	t3FjkJdbCz8ajI1XUiSe9m2mRZG9on87Skw3HdPGJfyqQyBLcaiswOiQ
X-Gm-Gg: AZFdTZdoBVWA3A0pydxc25Sa1HCAjpLOgFhiaRxAY6SW/qvRZJ6MTKmsnjfLK2rTVs7
	qvzjqLp3B4jE4qM3XdU15bkzUfrcvvl0wgeA+RBxzJbxH7QRSj/2PP8/rWZpqxz4P81Yns7kVV4
	ro1+2/9UXN4x+MSxaVt56/HOylVKUd06prwTVyCseLa/AwOgsyTAlmY0G1QsU5gWaQUScLfpFgJ
	+sQPM92DBD0yMQ0VQBlLLAm8nvXCGG6dG31apnMR+H8b++y0bQgQS9BHHVt9pPnMw+VGWhqiI8W
	j0319xbqMBu4YPosmmY2VQWM+nRBfeMwK7gx8V95EIpraaDe2OKHKLzpt1Y2xgZZTeZWjkrQA+E
	yKHlKDiWk+kMp8mCEFRNo4PmNOqF+j8ocuARlphip4r8BRw0MWUjn4E1qtU4dp+fF9aRtNAPdd8
	cgTBecOVeJ/gszHFxUfOO00sdn3EnTru66qEOWUwjDfdh9HQI38vd0S5Pul7/lH7x4rMv7Tb9iV
	YjlPMYPOawPDVGVw/odP0nPYOBLzXhu5NDdOpaR/z9oeANEhUuAxmRQ0llEc6Pfikugn3cARuvW
	jc93qmFhdlfWgiOO2/RtqZt7bfmRIdeQXE5Gp4REvXezwn8iJg+uJySQbtci3mG35rjHVdWBid7
	rqt+rGgXo2AzB2cjYFn1FYaY6VtI3Y0axp5n9FnQ49MOu8MPhqPT3Yq7DXs9y9xE=
X-Received: by 2002:a5d:5d0c:0:b0:4df:487:a850 with SMTP id ffacd0b85a97d-4e55a8cecfamr1200259f8f.16.1797072101183;
        Sat, 12 Dec 2026 02:41:41 -0800 (PST)
Received: from localhost ([212.253.221.142])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243cae4sm13762057f8f.36.2026.12.12.02.41.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:41:40 -0800 (PST)
From: Ozgun Kultekin <ozgunkultekin@gmail.com>
To: slava@dubeyko.com,
	glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org,
	yangguikun19@qq.com,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kovalev@altlinux.org,
	brauner@kernel.org,
	cengiz.can@canonical.com,
	Ozgun Kultekin <ozgunkultekin@gmail.com>
Subject: [PATCH v6 0/4] hfs/hfsplus: pass the key buffer size to hfs_bnode_read_key()
Date: Sat, 12 Dec 2026 13:41:33 +0300
Message-ID: <20261212104137.78568-1-ozgunkultekin@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261127045416.1160-1-ozgunkultekin@gmail.com>
References: <20261127045416.1160-1-ozgunkultekin@gmail.com>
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

Changes in v6, following Viacheslav's review of v5:

- 4/4 makes hfs_bnode_read_key() return -EINVAL on an invalid length
  instead of zeroing the key and returning void. Every caller checks the
  result and hfs_brec_insert(), hfs_brec_remove(), and
  hfs_brec_update_parent() propagate it. The extents insertion path no
  longer discards the error either.

- The ineffective key_len < 1 check is removed. key_len includes the
  two-byte key_len field and is at least 2. Short keys are valid in
  index nodes, so this common helper cannot impose a catalog-key
  minimum.

- The original comments in struct hfs_find_data are restored and
  key_capacity has no comment, as requested.

The code in the first three patches is unchanged from v5. Their old
per-patch revision notes are omitted from this series.

Ozgun Kultekin (4):
  hfsplus: pass the key buffer size to hfs_bnode_read_key()
  hfs: pass the key buffer size to hfs_bnode_read_key()
  hfs/hfsplus: name the node descriptor size and the first record offset
  hfsplus: stop after rejecting an invalid B-tree key

 fs/hfs/bfind.c             | 15 ++++++-
 fs/hfs/bnode.c             |  9 ++--
 fs/hfs/brec.c              | 49 +++++++++++++--------
 fs/hfs/btree.c             |  9 ++--
 fs/hfs/btree.h             |  4 +-
 fs/hfsplus/bfind.c         | 11 ++++-
 fs/hfsplus/bnode.c         | 11 ++---
 fs/hfsplus/brec.c          | 89 ++++++++++++++++++++++++++------------
 fs/hfsplus/btree.c         |  9 ++--
 fs/hfsplus/extents.c       |  6 ++-
 fs/hfsplus/hfsplus_fs.h    | 12 ++---
 fs/hfsplus/xattr.c         |  8 ++--
 include/linux/hfs_common.h |  6 +++
 13 files changed, 158 insertions(+), 80 deletions(-)


base-commit: d536283b12c4597f8fc8cc65a034edb8753a9880
-- 
2.39.5


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839580;
	b=XeeK1/BmRVEyZbZWnNacCp0xiYqXK4PYMxhEBdb2xsiJq8AgivUKJfW22cp952Hqx5KZ
	 WNXeC6rezFjZGX2GyxzqruUP8KPKaJ4sMewHlUOkWgXOMwlHAOiRtsgbE2+/82AkZP+bP
	 bH/yV4ZK84bAxjRVClA/bklq3luzMCK8qzuhrBwmTD99/iQFXyo7Wx0A2SpxKPL1btZxn
	 EEjVJVjoLePOLB6JIX6rZagBF/cEbv2qq2F8DDGClNtsj/fr+3yp+nBO2kDe2pD3gg1fE
	 hsFXuzYxSu7CarASdWG/KAtq0Op9UTEdTipgj8EB8z+c5qQJw2F9vMdlBni6rWDaXAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5J5IFES5Dd/fQtlcJpZ/rK/MUuWLgRnkE8y1kXWIDWI=;
	b=sFXv7RifhATvew00Kilv6S9cfy7FjuNufm+KwKeAMJq33UiSSw4XOqkPfdxBE4PumSIE
	 1BQnbGdwJeKlkA+rcTO0l34OrNm9OJ+3qJzDuKWIAx/Qm7CCqEH2xv1ERE6H7oHavvuWk
	 HMnKm4SibOhLIsE6Z4IH5F0CjLOzHo6xVqH0eCr8gi3CcdGAHtU/y2RvHrYy13ry5ACsN
	 18NXGTFOKEU4LJhmaRY0urEgs7qzGaVj1J3o659h980oHmaYOlWgc4Xlpp5AM/Cghd6DE
	 3NKLRY7LKMRYT09c3nRMpvNbKzmkW8CbPJ8I0Y0pG7IVsZHxgByACMw2s/XyUyyFykw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TxjuMTQG;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A2C6072710
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5A2C6072710
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TxjuMTQG
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso608490f8f.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839578; x=1798444378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5J5IFES5Dd/fQtlcJpZ/rK/MUuWLgRnkE8y1kXWIDWI=;
        b=TxjuMTQGfVg7N1ONC6c5pk8FUeZOZNhaW0B30Vg5J80P3ldUMX9wD0tgGUbllWLAmo
         ZL+sh3CwlQOa/cxyHkwRRwWLsaH32+iAcVcUbsLDFzVwDdU5Rcf6ziWEsegPKBNPjCB/
         4SHlvOczBo9YuNoV8UEcn6/aClzdNVODtxvuXLEoRGg/5hcghXIbmcaDp78SQz3Vx7V7
         s7YaF/l+E2qdhn9iEztL5q5uC9etP9nPlnm1EVPT/bdHsBSTE0iS+Gttg/Fp0Mn7k3F5
         NDFjEyYmAriIjq6blzpkOP1WxHEfAPpSAj/YgboRNXEqjPfsgl0mvvErzScy6Ij6dRYq
         7Dsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839578; x=1798444378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5J5IFES5Dd/fQtlcJpZ/rK/MUuWLgRnkE8y1kXWIDWI=;
        b=moeIGc0Fyi80PfbpGuroE9NCPRHnuRRHFLrpecuw+IDz9GXzCn4xBA3YqfKmPj6oan
         VjVN9n1LKDN1Skq1wa+otFHYd4MLPxlDJR+vz+/f/q4kRPddSMmv1i3W4VPeD+P+URvG
         bmsf82IcC5ifHvTizGx0zCuIszGdd44d5FM+9wNJgytobb5DatG5EoKMeMreMzORofKZ
         27vfXIKr+Rq4wCNQeCMAS/zOQyWU29qzPwqda9c8aMbwRICd52NzgibqygERzls5KWao
         uoFqZwsKSOFqAQeQRLhPI0Tdk9xnbgbsktrCHE0LEWznFQLLJnldqgntJUyUYfFL+jIV
         0u9A==
X-Forwarded-Encrypted: i=1; AL+hErGjmQ62WBjFSMKh8t2zGwE24cJTQKvc0ZyWFtRaBKwhKgKyMNxoGqQEOrxjYg761XXuF3oz0yg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKH55r5ODvo5OjPKF+HnhKcS62w4YrdLD+emrYwBQGfaz80826
	2oz/iRmLVoeglZRfZQhQwQ1Fs9cBQ4jNJWviFENMkL7i6cHezfJLRI63xKmGDGk3FOc=
X-Gm-Gg: AZFdTZdz0MYYrShJESNKewSa6CA+nc21oiOEuPUTYuR7YdPkCUHgAF00Bzh3DRn1C9U
	+YjAX6Iw0hMRcODPGWUYQ80FaEP0RMbm9pj2cO95nPCcc57UbmcNo2wFC8aMVU5HyS+sed9lrND
	VoA16thjoLsrqPxsR52nPc4ZlwzlhRTgdQb+5KqWpWZ9FYEP8BNfl69HhKeJDffm91mfw9WKuD+
	GAyyos89oFRf8Jnrc9vKTmaEOmwB6BGIg+UhKB8advUnbzOOcgGxzy+eFYdhUfHEQ9Qs6jXoyc/
	lj9+pEh78ijmzORanETz7av0mh7knmAU+C1GJjxOklVnieJFIM+lpMPGePHpHQUHPo2HBUnpXxN
	Ov1A+QHB6yr3UyK4XI9V0m98ljo6UNRgm++vMuWHQl/wNYUpU7nwfl90Tl4FkF0J1YdBDHnBIR7
	lDfZz1C7BPUb//lZqmqAX3+YTjnzX1j1lwHb7RU4czile5Sk5r69olnzuo4JReZTwGkxztB5zB6
	cH6DgBjc8H/b6LAyLJsz3mDx9PDyLO+c99uD1j6E3L37g7IXr1/Kjbul3x4pHh3rvwKlU+bBD++
	KyXlGFLMlbw8tXB1fe3CktgOLIgVftxRn0yDaMOmvkCCnAfQ/6sIHAX4px54BZsxUue/ldzW7PV
	wB0d/9UNF8/sNzweX6p7kIMlk1BHXjVJaRiyAZpVdm/XM89nnoQ==
X-Received: by 2002:a05:6000:2485:b0:4ac:7595:6f68 with SMTP id ffacd0b85a97d-4eef6017d1amr8888948f8f.36.1797839578244;
        Sun, 20 Dec 2026 23:52:58 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:58 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 46/64] ceph: fail async creates that get -EJUKEBOX after the submission
Date: Mon, 21 Dec 2026 08:51:51 +0100
Message-ID: <20261221075220.308494-47-max.kellermann@ionos.com>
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

ceph_async_create_cb() skips a request that completed with -EJUKEBOX,
as ceph_atomic_open() resubmits it synchronously.  But __do_request()
also fails an async request with -EJUKEBOX if it is forwarded or
kicked to an MDS that is not active or whose session is not open.
Then nobody resubmits it, and the inode published by
ceph_finish_async_create() keeps CEPH_I_ASYNC_CREATE.

If the submission fails with -EJUKEBOX, release the directory caps in
ceph_atomic_open() instead of running the callback, and fail the
create in the callback otherwise.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 7448de1a0cb4..b41783f91b49 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -638,9 +638,9 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 	dinode = d_inode(dentry);
 	WARN_ON_ONCE(dinode && tinode && dinode != tinode);
 
-	/* MDS changed -- caller must resubmit */
+	/* failed after the submission, nobody resubmits */
 	if (result == -EJUKEBOX)
-		goto out;
+		result = -EIO;
 
 	mapping_set_error(req->r_parent->i_mapping, result);
 
@@ -679,7 +679,6 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 		pr_warn_client(cl, "no req->r_target_inode for 0x%llx\n",
 			       req->r_deleg_ino);
 	}
-out:
 	ceph_mdsc_release_dir_caps(req);
 }
 
@@ -1016,8 +1015,9 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							       &as_ctx, &lo);
 				new_inode = NULL;
 			} else if (err == -EJUKEBOX) {
-				if (ceph_async_create_published(req))
-					ceph_async_create_cb(mdsc, req);
+				/* resubmitted synchronously below */
+				ceph_async_create_published(req);
+				ceph_mdsc_release_dir_caps(req);
 				/* before its number may be reused */
 				iget_failed(new_inode);
 				restore_deleg_ino(dir, req->r_deleg_ino);
-- 
2.53.0


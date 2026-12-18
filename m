Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596758;
	b=SrT2j6+JmCUdjWxpbg1uClJTgn4eFZFhZoLdjHpNYJCRhjjrJ1rii3KYQlSb/E/5JS0y
	 4CgHDnT3kprzH886LKLKaXYZA/wUmpNGYcozvCEkk/Z2U/ThUjBh28nccbbLVutbO+lNe
	 y8sXVWpfUrZKYYi+WknIf8mSZQX9kUUOjhf4Dxt5OG/wfsTEYxAUXcnLhPqYxKrgsjfMm
	 jID3cx04ZUV+mSlgfk9CEn9AajQTT3erJdQlBPp6mBLgELEx3jj11ix6kA+0Fzf1Isty1
	 hBtfZhz11/j5+jMkBVyygKWoGzrx6BHi5yiTYxhomtaGNHuoYsI2DAFvuxC7/Nh/VcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TWCs8MdTUz+Z70j37uyUNAOgIpyAMzRd3PmoExU4KH8=;
	b=TNFxwWroDlpLaDN1OCNMPAxdrtCytP/IbrO0vHxlxq4z5ALa+GX+IQUSimHWZLND8KDk
	 S+E4bxKCpOkNgLUuaenSSI28UhjmsMU4TTj1yinClf8yD9Bg6hPldsZDeoP+BLtRCjTlv
	 rQtbG5GtXE7wf8QoDGrbcWeKTJNO0OzfnIf/A24wjDAXwLYm9DsWgsW3zXYFClLWpzE5k
	 ub0KZtOw1+7c0NkQzmU8x5ZfHOC0aX1Jqh/1FFTER2uP48eO8u5jnFu6Gx+Y6gJE+AJVl
	 PV1HWUCgsQt3i3zzkC70sBxNoKfyguEcCJISgloyJItIe75bD+wwOFNHOv8AIk0XS9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dom3zBD3;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6F1606EF10
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB6F1606EF10
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dom3zBD3
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso17569125e9.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596756; x=1798201556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TWCs8MdTUz+Z70j37uyUNAOgIpyAMzRd3PmoExU4KH8=;
        b=dom3zBD3bAsVpwdHcbnZi0DftgMqFaBsX4KzZ1H/X5tqFGL7nYBhP5eBkVakrxR6ZP
         i2oEmZuM8XvBrcXQGhsHTukXu8ONFPUzimFrehl/j70X7x3qoK1WhrfKquOWJxcTX89J
         p9p8V1xfdatwrddTd50GK9SV996Dje03gszmhjchpiURPODdYMRzy1QrKSnZqJ2o0iJh
         nI+pEYh2Lo7EshLa9JSFh9JBWcf8Y2S2X18yy1Lmgvk8S2r7/EZAMTsqsFc+mUo3SdIl
         LaeffWix7mgYa5TULqFW9/rFtZop/IMvbmGqu/uBWyqk2fO15RbCsCqUrkt7OJHhL5M+
         PSZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596756; x=1798201556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TWCs8MdTUz+Z70j37uyUNAOgIpyAMzRd3PmoExU4KH8=;
        b=Si9WyusTY9HnDfW/jCX+Uu4CaNGu3k8UiNhpR9IdCr4zWkph0RppFkFgQcQ9FZYu8Y
         fPkMah9X41UddjviVDtGK5kdDgyfWTm4ANWRGoNRRZIurhLgXQhvTSTznh2IapGaGRFt
         TUzH0hvGIqOIoXCaotaTVe5XBweprMoPEwRyHxK5oCaMoxlgo7BjI/wVl+Px51kPafKR
         EIU4XxhbB78ZPSCwnV88hM/J2Lsdfe9GtY/p19SZ891NXkllH1exDwn+mTVy11do87lm
         mZLgT5NaHEXtPt4M9PZ+NVYbimQTiOlCEp/4Pl55Eajas13EEPMJ/8KO0xxJTbGMPmKb
         qhyg==
X-Forwarded-Encrypted: i=1; AL+hErHmAj4hwdopgnVR+fCFvwA3K2j3DsUoIBAmY9hm9OAUn/9xVwnerO4pfXh78lv/wiNRTLIV1OQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8OHB6XvfM46wjGkLB7ohDbALRDwKZFI8Xg15nijd0pLduJLCL
	NC6JEfIG4hAfK0jVT4/kQ6IxKhBLRdivOI4xX/c9uS5EG4AHGa9ap/b7Nyrp2K4k/1MACaT0iey
	y+Bw/yGM=
X-Gm-Gg: AZFdTZfdqMKRCIVgQ1cCqIXZvNbQPlzW0sTXbIa7WshuvBziMV7dBCGoUl+nMXeW3Qb
	e6GKd95I/AFKjFfqeTQghqfGFgRsAETXY9Huy8jTrf5lTJCcw95Gcnln5pU2qSWlHOfjCHeSKts
	uKJYWbV2K8ASplXuDTsObREtojTA1MIH4COa/JMzyqwgAsNI5ezJE7ZpM4f6Cf8ur+VMCBXHBjl
	oLE50AQUxN1IfHR0xRQoPEV1V8EsB8CLf9UzePgGIL0A6EgaK10LFtbDaC4MXPCn5si3kxCiAUx
	wFbWFzhICj9pa4lAwNbzlDDunAGM94Rmcg/YhSxiQeBXs+b+s/PKpJR+NvdmlO8IR652SEEu3mf
	iyu5UaAiHMg5oU9QExN2wSkOp88zXA2VwzVQPa6Aeoxc8d3e0JvxuP2k8TiPc3X8qs8JJ7GBOti
	+jSpPQung4xeW9Bao/RsbgOSPCap1+hPrTz7I/f5LZCqtkI3uPEuKHMDOwoLP59NDHSuufy688Q
	YPJTf7CYERkv5c3v0CiWtwhQJW5DYbWdRCu8Sjg9SfI1Pf0F9c/44AZ8QpFJPcdPeRq+Oz3tSHO
	OEEWfY9c9boLvBjTpK+UPe+sH1Bp0bZnldr43edxjbQX52maRuKIUWLKo0uc+/xB0pv7IclAxBf
	dyq6Tmu0WumMRGXfBIyTlBnXmL1/iw6qRF8m3JZTkXVpaO0WXQX8=
X-Received: by 2002:a05:600c:4e54:b0:4bd:8a16:c794 with SMTP id 5b1f17b1804b1-4bda5f3fe98mr30669195e9.11.1797596756335;
        Fri, 18 Dec 2026 04:25:56 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:56 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 32/51] ceph: don't dereference a cleared snap realm in async creates
Date: Fri, 18 Dec 2026 13:25:06 +0100
Message-ID: <20261218122526.3429257-33-max.kellermann@ionos.com>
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

ceph_finish_async_create() reads the snap realm of the parent without
i_ceph_lock.  If the session of the parent's caps is torn down after
the request was submitted, removing the last cap clears i_snap_realm,
which is then dereferenced as NULL.

Read it under i_ceph_lock, and fail the creation if it is gone.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index f98350741059..a02f97f8f66c 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -688,6 +688,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	struct ceph_mds_client *mdsc = ceph_sb_to_mdsc(dir->i_sb);
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_mds_session *session;
+	struct ceph_snap_realm *realm;
 	struct ceph_vino vino = { .ino = req->r_deleg_ino,
 				  .snap = CEPH_NOSNAP };
 
@@ -712,7 +713,11 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	in.version = cpu_to_le64(1);	// ???
 	in.cap.caps = in.cap.wanted = cpu_to_le32(CEPH_CAP_ALL_FILE);
 	in.cap.cap_id = cpu_to_le64(1);
-	in.cap.realm = cpu_to_le64(ci->i_snap_realm->ino);
+	spin_lock(&ci->i_ceph_lock);
+	realm = ci->i_snap_realm;
+	if (realm)
+		in.cap.realm = cpu_to_le64(realm->ino);
+	spin_unlock(&ci->i_ceph_lock);
 	in.cap.flags = CEPH_CAP_FLAG_AUTH;
 	in.ctime = in.mtime = in.atime = iinfo.btime;
 	in.truncate_seq = cpu_to_le32(1);
@@ -752,8 +757,8 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ceph_get_mds_session(session);
 	mutex_unlock(&mdsc->mutex);
 
-	if (!session) {
-		/* the request failed meanwhile */
+	if (!session || !realm) {
+		/* the request failed or the parent lost its caps meanwhile */
 		ret = -EIO;
 	} else {
 		down_read(&mdsc->snap_rwsem);
-- 
2.53.0


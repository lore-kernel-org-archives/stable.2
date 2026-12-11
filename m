Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024403;
	b=OHDXFGDsXJIzRa5X9iWJgrQ7JEyvLYJUAfabcGJrTOt//Br5pU6dy0M6oXoI9H5X1NcZ
	 QjUyqmU2t5lvNICgkPaEfmR4fbOnIPUaAcON7FXP2OpzGq9YWutXuJp2qQZsCjpIBxH8p
	 0GwPVyxamxHJbZ/fwk6XfZUVOZt4xTfFa6dfW3A1NqwmdsyQPxZhNeQY3+klbPY/1wkSE
	 C6OPibCBe3PoriHZR9NKr7Pw4wnGHSJ2Go5ptZbNr5QrDZVVylDEb2wBAG1A6DN5Y0RQC
	 WBzKWeubpU5dGvt09Xr5hxQw9I8gVaFOxp3aFbQ2lB7HYfV4c41B8oRfAhSUpOwXweg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RKKnebbzNiwzjkQOutojYc91v3dFyGFafFmixHe7C60=;
	b=z6HbTR+lDF0Z00un6uenO5UMIVmyTElOkhfK1N565NTe6oKz7XPT2wyaVempQI8fqdHm
	 Kf3Asz2N/yrOw+oAaNXSbvJNWqEX9v3iUbwMoOKONy9X1QaihIRfuksZSjoPwI9BYGwig
	 ki2I35vu0XHp0u9XRoPun08axYCOvFhf1skYOU6br9Zs/DesWUi49JTVYWedtwddivb0C
	 iEejGA+VpgGa94aNLOvghIja9gdolSqTd2zzRCj8HOcMeZ0HAiapGy7BDZGODl74lIbDQ
	 DjlyLEwJoqXu6kU9PC255YwiHOGS9Q3FDLyyvP4VOfK/mG2tc2Q6i6ItM9brYhoDkHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=hHe0zhnA;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C31B606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 21:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C31B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=hHe0zhnA
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so536604b3a.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797024401; x=1797629201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RKKnebbzNiwzjkQOutojYc91v3dFyGFafFmixHe7C60=;
        b=hHe0zhnAAFJd41BjttgMwrPr1ZVfS3rahulS1cWbXD5WTBXDNTQa0xoJPq8emZuPQ+
         Rsyz+8mcmi/XFwQxmNP6JRscsDSwpsluo2gXZA8uZ0ikJ0UYmEX28OvIidw2D+P5cPAE
         VZsV9ykdqLIx7IxK6dgByaXZkftbdcMSSjWn5MPOuak6CCle4dqgNwGV1uIAVlu3slfZ
         PktBG5QOz0i8ZSq81/PKFk/r4Z0gh/+bCwGHKczo8/iXA4otznULkrXVKmF1l4amJ5nD
         tMbrnRU/+lGPsuTL/siFP5nd7GIi52XCtSmvDgNXod2UfBz17kXdGYehEUnD/3Dwr9G3
         RBAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797024401; x=1797629201;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RKKnebbzNiwzjkQOutojYc91v3dFyGFafFmixHe7C60=;
        b=eIvb/6iIHHn9jTSzv8+nGa5VIivJjo3Jbg5gGNLV3B3ujZdKNxvKBjA5eDDsZynqoi
         lcCTAgqgLTj3T4RK1iu5H31I7QqQzdOnOOTqaWHi3Chqfvk6HZnhAwJdCxwIuRoLokUk
         dNuMmY1FGKctPIlRVHvThf6cJYSeZ1YVxVNiD6xoSFsKCVLKoagq3u60+PcdiFIEO4Fg
         K6Jc0wrBGsCa2i0Uv1JTo7YyyMTQd3GleC4aXeN2fmZR/ebO4XI049t577teVDK+sj9G
         Ixq+4HXRdGkZ4kIO2flq8OkwnKLQCJpnn7f0CTt0RYBu5bEdx8AnNTEhiJPqlI7XyWZu
         Om9w==
X-Forwarded-Encrypted: i=1; AL+hErEu6W0diY60MBH/NV/taer5VX5o4QXpCDNQmXAf+JAqbuYjBg//wiYkrgOTXH96AqIgfwsFydY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+TMZogMxgQSpvX9WG5TITT3MhRct/aYsmeekvlwduN+DZr1Q3
	OOBRT+K6vfCibIfigHSzfzFAvh9nZS9FlW80RQw3szSh16S7vCWfGXoigyIYdaFpD9bhN999+0P
	qaw6CT1Box1dvYhXta6a/FQCwWl3c5/MLR6pa
X-Gm-Gg: AZFdTZcUnTqQlh1neNj/w+NQYW5IPk/pMylCGXt9mEKelks8xziDke05jnN5bbuWfho
	T+eJq87p6DfqAOZZLmz/SADjMI2B3MH2D9wwAxM2EG0E2Vywhz4Tq0eRHU6wXhDjDli1ue0I8W+
	BSb2dykC0XS/uLhd5Hk/lTLkNn0ABEUBqmuekaylk9fIAxCnbjhple4c2So1Zfu5Tp2F3Xd7Wpm
	ClvtlAXDqfo0H1/gkCdieLz82rcQw1L0by7gMHL8CgWhuFMtN5tn3GD3V4AIxYXj0ohWZ/EKajs
	K6/kbckDMj+wMmM+6YM72/EXUh/OloBOKXbp425nu8/4gukJnz+2YDYHM65rqQvH4mCIu7FmJZx
	DMZ7bsUtDBBFUQvlWt3w4otIdXkAmEtxOlKsz+TQ=
X-Received: by 2002:a17:90b:568d:b0:3b7:e613:3408 with SMTP id 98e67ed59e1d1-3b8ba1c73b5mr2751001a91.4.1797024401326;
        Fri, 11 Dec 2026 13:26:41 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bea51bd9sm1567787a91.0.2026.12.11.13.26.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:26:41 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 845373414C5;
	Fri, 11 Dec 2026 13:26:40 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Eric Badger <ebadger@everpuredata.com>,
	Jon Curley <jcurley@everpuredata.com>,
	Shiva Lingappa <slingappa@everpuredata.com>,
	Tim Menninger <tmenninger@everpuredata.com>,
	stable@vger.kernel.org
Subject: [PATCH] NFS: count write congestion in pages, not folios
Date: Fri, 11 Dec 2026 21:26:33 +0000
Message-ID: <20261211212633.859216-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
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

nfs_folio_set_writeback() and nfs_folio_end_writeback() account
writeback in folios, but the congestion thresholds are expressed in base
pages. Since the introduction of large folio support, this undercounts
the number of pages under writeback, delaying congestion control.

Account folio_nr_pages() instead of counting each folio as a single
page.

Fixes: 49b29a573da8 ("nfs: add support for large folios")
Cc: stable@vger.kernel.org
Signed-off-by: Tim Menninger <tmenninger@everpuredata.com>
---
 fs/nfs/write.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index 0b42d31f7a75..a8d5a657fab4 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -288,16 +288,18 @@ static void nfs_folio_set_writeback(struct folio *folio)
 	struct nfs_server *nfss = NFS_SERVER(folio->mapping->host);
 
 	folio_start_writeback(folio);
-	if (atomic_long_inc_return(&nfss->writeback) > NFS_CONGESTION_ON_THRESH)
+	if (atomic_long_add_return(folio_nr_pages(folio), &nfss->writeback) >
+	    NFS_CONGESTION_ON_THRESH)
 		nfss->write_congested = 1;
 }
 
 static void nfs_folio_end_writeback(struct folio *folio)
 {
 	struct nfs_server *nfss = NFS_SERVER(folio->mapping->host);
+	long nr_pages = folio_nr_pages(folio);
 
 	folio_end_writeback_no_dropbehind(folio);
-	if (atomic_long_dec_return(&nfss->writeback) <
+	if (atomic_long_sub_return(nr_pages, &nfss->writeback) <
 	    NFS_CONGESTION_OFF_THRESH) {
 		nfss->write_congested = 0;
 		wake_up_all(&nfss->write_congestion_wait);

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111757;
	b=1/bOyTdQSrn0Y9mYVMgR1EmCS1VtTFIAKEW1eTw1oEkhkV+BljFhxW8f1f9MF5pH0zGD
	 +GsIOsSQyYcrE2wyOxbzM35Pn0ecJ729Zjl36is3ok2x0x/9c8c3MmWngU055PGcAjxw1
	 dFBNGCSjyog5IW06YJ0K00F/xK5/SxtAZ1et/zV4HDWhWwkj2dujl8pQQwNNdTacLwjN8
	 1CdZATu2BChU3wZzWtjq1McnC40yI5/p+BWcr9XI3mQLFnajeObTvkYM3Fdc50XQnquU8
	 yvFjf56dEAqD9ztuuD1Um9ZtSd1uVXv/zZNzRY4M29xDBnz8NtU/oZUgOyLYucSlatQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YmGGf8n+gnNM8Ew5ZnBcjBj/e7IDiwJ5EdfpqwKK60o=;
	b=asOtCRfMrnZe+2sFImMyJbAPidKVZAXuqS14V6xsh9+ke+Aan3y/VNJhNcq6S/Aj4hjo
	 KPcIeii8Q4HxCj1LdQgho8YkKKiTz4aQmOU7rb9SPeyVOEabCQ2o1pMyz00LUiUpwwf7G
	 /FbeaOsa9IDqFjb+zrTp6Y5QxH7My8fhTKM2tIR01Du4WG6CZC8cx5RTcnElHhEh5uStS
	 /2dP9nAALpmzXhYzcYdEvgLIW1HjILtp+fxycdylRHjCZzUDsA+qZk6pIycf0Qt6Gu3JA
	 Sv+2wgyX7qsuYlzpJseBk1+nuQ2AEfqH8Uvksi7SyPN9GSvp5hl8BrB3ewC9ac9/hFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=alKp2rCF;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43EC7606A325
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 07:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43EC7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=alKp2rCF
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f052ae3c86so62432335ad.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 23:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796111756; x=1796716556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YmGGf8n+gnNM8Ew5ZnBcjBj/e7IDiwJ5EdfpqwKK60o=;
        b=alKp2rCFC7hdDXKcZYb7WoTYC9ONly6mODLd3hjqunvH+dadFdQ716f0E5SneteOQU
         qeP/8n+ZOWCJOn3v6pIVyIaente6xwTOX4jSY/rrfBbkvvGHr6y03/VQw1HhbAuKmB0Z
         /lSFY6ZloesYmNJ+5gGBKtapy2WgQMekQZJ+r7A6vJHoRcgUnDjMk1f1urEM4ale7BuV
         ui1PdiNqFHiMTJYLKMxyIT3eOzdoLgMkgHC2mnOuweyYI1OostTsXXv+b98T4JbDl1gV
         Q9AhluqEmmwkd0RFLBwBUB8n9/2DNQg0ot9wXUm7bNY4tOADFaRzbcXAheDs9/pyJPZ7
         AOwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796111756; x=1796716556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YmGGf8n+gnNM8Ew5ZnBcjBj/e7IDiwJ5EdfpqwKK60o=;
        b=npewxh+r78WPSm9zvVlujFvoWDzeqRHXbrBEnV3RnjkmFuSstZ1/vkrmMT3Np0afzT
         mV+VuIOXhBe2tkL8zMU1Q45EMnGEydh0hMxGj9OCwGZ5fkkhwgwOw3RSHTBHMqiLD7hj
         0XvSC1qG6rq16SM16/QEm8D2yyPchbyvVprl8bcge46X0/zEwaGU6caHeFXo7ENIdDzm
         iZY2dzTCHvZWAeby10G0yZNYIuPmFFGmmpI0XiOVdEkWSLTAo1KU02NPYjzv0VuSiSae
         Ofb8eyBwbG0TiKm0Fme7lGj9Dpwh85Ie+rL9FzwVuj+n/R0HLw2I6rbgGUqVH5cKmp7v
         1Eig==
X-Forwarded-Encrypted: i=1; AL+hErETEhbJxOEcSYmqWBv/6vKWazR4mc22Y0yO4u0HnRQ9mN1lzwiuqOnm4fskwmcC+Z3YJMzh0ww=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pr5qTjA2PsPU45a+lfhRdtgvl9Bw9gBitgdL/We54s++lqRg0
	VPW17b7nk5us/9ltExl7XAb4fcY+PGs0Dq22kCLTZwfQUyzjOaBf4MK4
X-Gm-Gg: AZFdTZcq5L6QMAhL6nQNiKxG/MCuyCZ+0QSqznqd9qmmPXjDjuoVOxLL+K8xoj9T3gU
	HGJlUItqvUPk7cheFO0N5yIHf9WFG28FpzXQoPANwTGObVkyB/TQynTGbNZq2nb2H8adIynR7rZ
	MYEjP5bl12/iDTMZx2stmsL4C0lC53n2pY+RzZhElfK1embBECTAkP1ccmwQR/PgG5qyJwnbyxI
	xP2aCyYOs/BWbBtQUOFFdprSZ6iArTDu5uQc4xYp0IVfNf82IiknKQzK1XOtQmxkJ823vq0CdC+
	Be8xbDvCI4GbhviVYpMfsktuSI37Cebd+gJ/h+NB1SFdtiGdX87AIc6R75V4gwVAYPDlzkeLmx5
	25E+61anEdtxGrU4MkZWO5EbwSgj2ssQuEAi4zU+tB0azQ+HErUvllHNSh1bTMTBCNvkvPPXk26
	h4T3TWMS63zNS0gbKyPVivRpXrYo4Xt1gG8nYENMhkKazaDDSVMldydmxTjZi9eEaeHTINurmbj
	TZ/sFlGh676+YQmKsGKrErQMDjb6oe8plaIq5ZxQ+ldp2VKalF9ow4BBD8wH4taeutQTXNKPpse
	bJ3EMgl9ouzSwF4FUBqy41u10m5b
X-Received: by 2002:a17:902:f609:b0:2e9:cd03:b432 with SMTP id d9443c01a7336-2f03f1feec7mr340537095ad.60.1796111756472;
        Mon, 30 Nov 2026 23:55:56 -0800 (PST)
Received: from Mac ([123.215.20.10])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm142228235ad.69.2026.11.30.23.55.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 23:55:56 -0800 (PST)
From: Jiwoong Wi <dwdnlzj@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org,
	stable@vger.kernel.org,
	bobtobabz@gmail.com,
	Jiwoong Wi <dwdnlzj@gmail.com>
Subject: [PATCH v2 2/2] nfsd: reject LAYOUTCOMMIT on non-regular files
Date: Tue,  1 Dec 2026 16:55:02 +0900
Message-ID: <20261201075502.22214-2-dwdnlzj@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201075502.22214-1-dwdnlzj@gmail.com>
References: <20261130070511.65684-1-dwdnlzj@gmail.com>
 <20261201075502.22214-1-dwdnlzj@gmail.com>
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

nfsd4_layoutcommit() passes type 0 to fh_verify(). An NFSv4.1 client
with a session and a writable directory filehandle on a pNFS-enabled
export can send a reclaim LAYOUTCOMMIT during the server's grace period.
The reclaim path skips layout stateid preprocessing, so a fabricated
stateid and no prior layout or directory delegation still reach the
layout provider. This is not a valid protocol reclaim.

For XFS block and SCSI layouts, an empty extent list and a last-write
offset in a mapped directory metadata block can inflate i_disk_size
beyond the 32 GiB directory data section. A leaf directory can reach
about 32 GiB, and a node directory can reach about 64 GiB. The bad size
survives remount; later growth of a leaf directory can trigger XFS
corruption detection and filesystem shutdown.

Check d_is_reg() after fh_verify() and before invoking the layout
provider. Return NFS4ERR_INVAL for non-regular files, an error permitted
for LAYOUTCOMMIT.

An arm64 QEMU server with Generic KASAN reproduced the directory size
change from 4096 to 34359742464 bytes. A clean remount retained the bad
size, and xfs_repair -n marked the root directory inode's size bad. A
subsequent CREATE workload triggered XFS shutdown. A node directory's
size also changed from 139264 to 68719480832 bytes. No KASAN report was
observed in these runs.

With this change on nfsd-testing 3c6328ce3297, the same LAYOUTCOMMIT
returned NFS4ERR_INVAL, the directory size stayed at 4096 bytes, and
48 subsequent CREATE/REMOVE pairs completed without a KASAN or Oops
report.

Fixes: 9cf514ccfacb ("nfsd: implement pNFS operations")
Fixes: e0963ce53b00 ("NFSD: Allow layoutcommit during grace period")
Link: https://lore.kernel.org/r/dded948f-dfdb-4919-aae1-bf84147bcd72@slotpi15m67/
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
---
 fs/nfsd/nfs4proc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index 92a92b3e6d..6c5656e148 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -3161,6 +3161,10 @@ nfsd4_layoutcommit(struct svc_rqst *rqstp,
 			   NFSD_MAY_WRITE | NFSD_MAY_OWNER_OVERRIDE);
 	if (nfserr)
 		goto out;
+	if (!d_is_reg(current_fh->fh_dentry)) {
+		nfserr = nfserr_inval;
+		goto out;
+	}
 
 	nfserr = nfserr_layoutunavailable;
 	ops = nfsd4_layout_verify(current_fh->fh_export, lcp->lc_layout_type);
-- 
2.50.1 (Apple Git-155)


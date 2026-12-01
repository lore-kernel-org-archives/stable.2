Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142814;
	b=bcoGRUWCSE1nxtyuUOz5UgE/QHqFkYx9PwcYchlKf/lFHmXdy8EwTqIKto01iaxKE8Yb
	 ESuFqQiXSXuJI94EtxcMKID19qpRZ4xlML3qkRdZA2D0UVvb41K6+3mOKhePFqGtwsmEg
	 M+dkA98GKDbeM1kXzePg1uyP12L3u2KTQndT5u4jJilNhxX+NzrKYK41xUB6OJ4C5squN
	 9uiv5giSZdT0OMRmkJOhanEkywerKJ0xkQppps67h2hCdB8qb/ErF7reVlIqtXkJtwhtC
	 9RyuLSeGC16MXk+PmhDo//2gXcJmPjUjwt4ug8/od62TQpf6mZheUeUMPMDpPZECmMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B7x4N3ghqMTfDQiF1dKfdQjQmh8M3e+PUXWcaFq739s=;
	b=26jm93zKsjcj1c6vsUT/K+t3qUVFvtfpA+2wBPTyV7fKxHYzJIhnpflrHgrE8HZenI5P
	 iTSSKDA9I2P+8gI8XIUumdfto9Z8lZZC+LPb0a4jS+JCNgaynKsYIN3IbEn4GlBmPuqFg
	 E4krOutBHeoD4MM8b4eiS9JCx4ba/ElEhdPkFHaBAXsyn20nlulMU+8gjodaUonvyE35p
	 rtPDAPYwV40k8UPhlhXaCs9njce7j2EJgENRcftZdkfVpYA2psZ8jwv0sY8DbVzY6UIaA
	 TN5dxFEI72nYz71TQkAnW79ZV8HpCw6HGvargHR1dXgFbMgjtcdyNNoaM2LCp+nBUJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z04sdnGg;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DBC606A32C
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 16:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94DBC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z04sdnGg
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso4901433a91.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 08:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142813; x=1796747613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B7x4N3ghqMTfDQiF1dKfdQjQmh8M3e+PUXWcaFq739s=;
        b=z04sdnGgbe9nBcn8DYH52Dh8P6wtnsBWWqjUs7YuD/rXs4JbOAOIhtafl/OxcSVQKY
         0Y87KtVWLsGr+ndcAwFe0Q76j37xGubs0oT8U9nZog4k+QctYnL+Lg77xGDy3dO9Hn1j
         onOxIGBNds+EQtuOHmal4tka4W5SzGGxRnf16jokryUQ4Z1hm9AzpOrTmlr+i8S/JfOU
         tTJ7fXtvDMTe97Zrwc2afKwiV/PLzfWKsnAmgro705gzJbckIJcKdoGIlIGEO8YIH4J8
         V5sPfl55excxKyifVvEaiDiLD/npYonqtHc0XoqosHNO4UN9Oh56f2U9GWHmRUXXoRjz
         21/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142813; x=1796747613;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B7x4N3ghqMTfDQiF1dKfdQjQmh8M3e+PUXWcaFq739s=;
        b=VmbDRf12oSXIt0WxavSfl89h6IY6V7wFRlucH0atPT9tm+WpbeMJ469mTh7u7g0OuD
         vaSJtZ+pjJW+OqUwmC80KTEvxfqTI4hzZ+ysRO860u7mKi2uGriGknN/gPq0I5uuHuh+
         7w0x/CPURTnx5jHW9W6mfrJkbLD8oXxj21mAdI7XAAVSkk/DCuuZr2Uae4nwBvYd2sje
         36LNBLQ/Np/T1WCj4Hogzu3SW4+Ya4LEmMvH6ptW2UY6uyYcxoTxa2ZDaKreJ4LBbrcZ
         e0FAl//W2tC7K/Onng8kHSx8cntBbjRxr8Mp3w1WHAQAk5zniAaFIDgPIKac7+4g0C+N
         WOdQ==
X-Forwarded-Encrypted: i=1; AL+hErG0EHWOyc00pGYzkqlThVRR85bXB0PN9o92W9L8zRWL+gJVatCVwNgGyfbBvxbDZeOlfl6mynw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FA9e2+l88yCA7LxaU0oNEOWKu+EsZkGHybsHgIkQEIXdhjSZ6
	NhEmYWH6YjIhXZcnfn+d15K/C1zq+ePee7WI5pHjZrSoJhxxMvAQGc3o
X-Gm-Gg: AZFdTZc+HpAAhBcu6egin8ycq3GehgMEpiZbYcgSCI127rAiLmX4NZOoEg6fOtsJVHj
	qw+VOZvFkO63G8oxTTmgfQbrIhAuhAWF1s87J+iFSOPPA3Cjmy9UqfSdNzUEMNJ3Nd97JVCqUDe
	fPW/Ckn/KJurgrGssoGmP9hqQo44g7okM4SMCCkLVzdP/DE8Y++/Dow3x7PiRGlDbf6HC3J6VUj
	w5NmYfLudKW2zuqkB6QYc0iwxq3dCiCl3xsYM9oWQc3X9+O1nfDVEecWBnoKFPYZLEVsYvSK7x/
	PKQsBKZXEVnPdxZMTRRUsEUUx4Rd4Ts8gsT5dc8q1bGIE71NvPiWze7nhAZecRmhyDcCFYsgtHn
	ggB0oK04w+4foRfU16fxhjQ5rSd595OI8wegxAt8QfPZmTfBOd1LZNdWfIsg3zUqZFq8ni04FrO
	CaOy29TJ2y12mlxApK80XyeGgAAPXSQbFS1kml2csHzqalUrwEVScUcY8T9rF+YJ0uX7+fRY7Wj
	q/XMjcEOQm6PWG05HJV54eQWpO+KLHmMQrWuSFZMIMSBCOLZPGrxGOhfukKr8CJXG7R5awoUD2q
	rSXIA3Flz+sqZ937fj7NFE2uG9PsMJqxhWnCcN0q+YXTGDNVyg==
X-Received: by 2002:a17:90b:2c84:b0:3a5:c08:4c41 with SMTP id 98e67ed59e1d1-3b41c98a138mr32111909a91.50.1796142812581;
        Tue, 01 Dec 2026 08:33:32 -0800 (PST)
Received: from Mac ([123.215.20.10])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d135e9sm61123762a91.4.2026.12.01.08.33.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 08:33:32 -0800 (PST)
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
Subject: [PATCH v3 2/2] nfsd: reject LAYOUTCOMMIT on non-regular files
Date: Wed,  2 Dec 2026 01:33:15 +0900
Message-ID: <20261201163315.15426-2-dwdnlzj@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201163315.15426-1-dwdnlzj@gmail.com>
References: <20261201075502.22214-1-dwdnlzj@gmail.com>
 <20261201163315.15426-1-dwdnlzj@gmail.com>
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

The vulnerability research and validation were conducted by members of
the Tobabz team as part of the Best of the Best 15th program.

Fixes: 9cf514ccfacb ("nfsd: implement pNFS operations")
Fixes: e0963ce53b00 ("NFSD: Allow layoutcommit during grace period")
Link: https://lore.kernel.org/r/dded948f-dfdb-4919-aae1-bf84147bcd72@slotpi15m67/
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
---
Changes since v2:
- Add the Tobabz team research and validation credit to the commit message.
- No code changes.

v2: https://lore.kernel.org/r/20261201075502.22214-2-dwdnlzj@gmail.com/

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


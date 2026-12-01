Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111729;
	b=kWn14D19LL/AEV5305wDb1JiUnlwodyoacqVSElmt4Ezaa3sUEjRjxciKXvcVT9YIFLl
	 swQWzZe/uwi5ivY1F5z0aTgP9iYPxoxCUBcbB6aIr0JpdZOB5nYfhZITch7V6pn6HRY6O
	 pEP6Qh0yfgYVapyjSVDW8zaNJLPqlgo7FF6JOcT537MkVrQn1XOIw8bE8gRXp50urONZK
	 1lbu9r4ODjow6fttYUVmv29+FSVrgD7VkFxtCCRnRcRKQkCSK0nEr76eQqBFS2g9COKK9
	 MQMYoRm1gG1F8vvLHY/84ApCwlNmTRW/0g2yPL1jSELIpbqyWWrKTOd3qACbOBlBW1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JW4E+WL2Z2aO33NqfBFQXiqcZbpB26k9Z3PGhTGWYKQ=;
	b=EvjNlhi9OcUOxRk0wWcLY6210sjFIBevPgMxCsw48WWV434pDpKv+FUJbVjz2QGIWeq+
	 NF4OevJ+9HeUIlXxJG+V2GaFSFA9Piw1gAiP4hFLKGStxVeqGVF4I9C49SgsFRCDgltMa
	 fJjqdh3l1HahD1t8dofHOXrfpb/EltgHocX69RMOyQZqy3m10gOToFq7aPNx/IVJxxZ7o
	 g3a1MfepUKYOx4lwGK76cRIh9MsxTJIKq9FUY3xTcWLabtb++zZFn7/0rxTcDqN5qqldr
	 uMxoWOLabzHCXzUaCLoYx0LFeUO/bpinS/9hiHVJXwFPm474WOYRxPPBsEGAlZWU3wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eoyaT/vy";
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC3A606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 07:55:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC3A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eoyaT/vy
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0481b35c9so66548035ad.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 23:55:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796111728; x=1796716528; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JW4E+WL2Z2aO33NqfBFQXiqcZbpB26k9Z3PGhTGWYKQ=;
        b=eoyaT/vyrxhcUDpPwG4QHNwVrJkk1aDlOxgmZXUbRur1m0sId5+Aosn20CSOnBDFuU
         pQffOPwx3SWRl8rrZ0/ugAfHHcG0vK+OkEHktusEuwihvGGyHC2Iq6sZ9kMN1CYVv6rG
         CFvOymsf108N/sjNRzd2sLQy7nYt8JRnlS02xfo3og2NjR36jlaZcNMg2JiYcWuJa5hK
         bi4WMPmf8UdhfFVSi+rxhmXjM8sZRKYGj3G2TDUCZHW+Y0Focfm9jP5OzlImSymHEA1S
         kkER0UPF/pGJ0MNv6cNqdi8ydoqtlPLPr3wbH8bFzZamLNbojv4lFoQqisDqyQUcCD14
         rzzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796111728; x=1796716528;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JW4E+WL2Z2aO33NqfBFQXiqcZbpB26k9Z3PGhTGWYKQ=;
        b=mtW08g1wsDomGBPxRckwzXf5kJKGlcjRvReh3Q1BOnvEsKVsjJfzMDr/9RXH9ZZp8l
         dTFDtqvJFiDKklBasxZSSg6L4+DFxl4NXeOT0Pd0LuvjBEOCpq78QyuDwc0EonPdkD97
         bvtQzcFSSiQRaBT9EzlF/aqejHMRUPF+vOrMfxwss+hrVm8HFybJ2g58xiHs+AZ1yq6k
         EQdknsMU9BSK3y1tKO9G2s9Uc7IChzPg4EpteqqtTnyioszAh0J8iov7F8O0CtmJHaSC
         DyvzVbBnvIREqJhSeUwwOnOLr4oA52TYoDEhoPzCSvzSP7vshQljJK/BdQnYiy701+hs
         EMzA==
X-Forwarded-Encrypted: i=1; AL+hErE+W8cfL+3KMPHfCSZ8/UPYBWxSrhxqroPzbhb2Skj1Ykea73WtcbZCZ86HezGzR4eHuKai3K4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AwMfTKiWMONlWvt2zbQn1EYC1m9btzQqd7PdykdtiLzUQBIx+
	jyN44z49qFVznTEwK54goL8e57LOQLFf3x/NuxSkI/xovzQqMPDYzveG
X-Gm-Gg: AZFdTZe498TRYe5sS1hMLv+tXhNnD9bsc5P2BB3bT7JdXZ0g7cmLjHOTyyfsAe3iO+W
	5wkSrJsSYUezQ6hTiHha4BKsdi5ifik+z86vccgWZqKm8v995qwFpLPqyPIs7TB+JZ/PhPY5TYT
	lQCBM7WifQBoqOlJ7gj/7/PrTz//3At/N6ycb3jJfJ+CrplAoJcQZU8ZpAxRCzHZDCR7BWdTS/H
	cyNqkAQjDrBrkHGbHLaDYDisOptw5KGs+hyiZTiGPiJ8PmwJVoWMF800UMntykDHyttwXELEm0j
	MRjZbvn8HRwndY9qF4H/DqXC3Cy/FpQWTcMkJxGZP21gsXfTjnGOk40z9vmev7qnCw1wbEPu/7Z
	3mcGNslznGm3pxI9Js8WopuTrUpL0QedU8CAiV3ShuA6jBQ8S7pqxjY6X7DhspJLozZR8Pr3Tsw
	KhmoSbEZTzOn3FZsvFTAbSMT9vYyUmVL76lrHvT3Wwg6wciFK5uFgdG2Alx1uEoMFL8rHtbIZmS
	TmLpwQdQrzb6RR7u9Px/L2niKoQrnmmUYyURelxiAKWpdsNypktbhsHXytpkV/rTuj92bJPr0cl
	5vzsLq3Icp2Y6Cbs2mBl0dItVzFg
X-Received: by 2002:a17:902:e847:b0:2ed:294c:2b9c with SMTP id d9443c01a7336-2f03f242559mr314149845ad.51.1796111727801;
        Mon, 30 Nov 2026 23:55:27 -0800 (PST)
Received: from Mac ([123.215.20.10])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm142228235ad.69.2026.11.30.23.55.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 23:55:27 -0800 (PST)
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
Subject: [PATCH v2 1/2] nfsd: reject LAYOUTGET on non-regular files
Date: Tue,  1 Dec 2026 16:55:01 +0900
Message-ID: <20261201075502.22214-1-dwdnlzj@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261130070511.65684-1-dwdnlzj@gmail.com>
References: <20261130070511.65684-1-dwdnlzj@gmail.com>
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

LAYOUTGET expects the current filehandle to identify a regular file, but
nfsd4_layoutget() passes a zero type to fh_verify(). A client can obtain
a directory delegation via GET_DIR_DELEGATION and use its stateid with
the matching directory filehandle. This passes the filehandle match in
nfsd4_preprocess_layout_stateid(), allowing an RW block layout for the
directory.

With a nonzero minimum length, the block layout provider asks the
filesystem to allocate the requested range. On XFS this can create
noncontiguous directory data blocks. A later CREATE can then index beyond
the leaf directory bests table and cause a two-byte heap out-of-bounds
write.

Check the dentry type after fh_verify() so its security and access checks
retain their existing order. Return NFS4ERR_WRONG_TYPE for non-regular
files before any layout provider or filesystem callback is invoked.

Validation used an arm64 kernel with 64 KiB pages, Generic KASAN, and
lockdep. The full kernel built with GCC 13.3 and CONFIG_WERROR=y; the
changed object also built with W=1.
The unpatched three-block directory layout trigger reproduced the
out-of-bounds write twice. With this change, directory and symlink
LAYOUTGET requests returned NFS4ERR_WRONG_TYPE, while a regular-file
LAYOUTGET succeeded. The CREATE following the directory request and
NFSv4.1 mount, write/readback, and unmount tests completed without a
KASAN, Oops, or panic report.

Fixes: 8b99f6a8c116 ("nfsd: wire up GET_DIR_DELEGATION handling")
Link: https://lore.kernel.org/r/dded948f-dfdb-4919-aae1-bf84147bcd72@slotpi15m67/
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
---
Changes since v1:
- Explain the GET_DIR_DELEGATION prerequisite.
- Correct the Fixes tag.
- Add a separate LAYOUTCOMMIT fix as patch 2/2.

v1: https://lore.kernel.org/r/20261130070511.65684-1-dwdnlzj@gmail.com/

 fs/nfsd/nfs4proc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index bb149a3e9a..92a92b3e6d 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -3082,6 +3082,10 @@ nfsd4_layoutget(struct svc_rqst *rqstp,
 	nfserr = fh_verify(rqstp, current_fh, 0, accmode);
 	if (nfserr)
 		goto out;
+	if (!d_is_reg(current_fh->fh_dentry)) {
+		nfserr = nfserr_wrong_type;
+		goto out;
+	}
 
 	nfserr = nfserr_layoutunavailable;
 	ops = nfsd4_layout_verify(current_fh->fh_export, lgp->lg_layout_type);

base-commit: 3c6328ce32970f15f882ff3c6ab1b1648723b000
-- 
2.50.1 (Apple Git-155)


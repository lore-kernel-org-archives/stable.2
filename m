Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099456;
	b=ZqrqqVvONNqqgcXxJROrYsLCkAQounez2gRFe8+ezulAVRPyWHIx8hcbVhWjbL3icIpB
	 bkfD/LX60AyhFPy1w8HCJbTOQeNiPWwaskUerJn8CH7Sa4o8yElowLPECTjiu7Um7R7ea
	 qvxsHxVDTxBV8mtnLymnr/rirIbLiaareP4okzJDWskqqIljfxi0+Tqad4M2SaOjGqb2p
	 ncC11KmTOLmaWgDlCNSnARCUr9A2idj0MEPZyZG5PHf1rnOEGxLokXj+WjCyLKidMEPgi
	 IckFPeXN9F8aorVPg7shZpnZCW7plyd/NDCCk66te44TXGizdchSzrPmrJwzlazLhAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=f9IG6pU1d3/Rk4O6W9ZQUbebgkxd6U0B9xDQTQRadgI=;
	b=5ATnT/Xq0ZIfPxMP/C9+Sg+UkSS7fdchsEoJ+4rcF0GBdTxFTDVcae2/x15phGo+wZAr
	 VFTGMw7hmqxOVAs3dWSr5zWwwlO7VjHguYvWxst4S+HPUti37vgOJngBqqnBmXOjeaZoY
	 vl30urI+5cmlQobogiBqrbnx2ReC6JB0ya+F7zxmZnLtXGxAa9CW1TF9zbWYnKn6txTVS
	 0vtbQLG718v2jySK1WSEM7xjeyc63YQ6xq5t0F6T4mFIJru7f/l8YTe0r5byU9m973GWe
	 fAtniAAJFeVoszK6xNbM9JcUvSoLbUBw7/91EdCA9esSglNTmeUEJu/6p1qxbZac4YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xgnsllka;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77999606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 18:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77999606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xgnsllka
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1253955a91.2
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099456; x=1797704256; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f9IG6pU1d3/Rk4O6W9ZQUbebgkxd6U0B9xDQTQRadgI=;
        b=xgnsllkavw2agMxUVpGzPXB26BWQW/tbxczv44zyT/oAr5A+AXWe6poR0oLYY4DSMv
         JosqyFUMS2WlZOohkZfgavCRxeI/OItsMEIcBLZ38DlzVdxluzz2w7OWXKZO0XFXHU/E
         hZJjtcSFSd+nfLFcFqa/ufxVzh0SrK+/QdGv2E3va3l3rG3w/btNCA3xgKVy+D+NP9Zv
         XTaOdI9nD9V/EfGHlvRXj0BC25Vr5r3ZUBMkmXS1JCLlnUXoCRgtjn3gKuC9pezpQ5Di
         pj7NPXS6fiOA8MGOEHl8qUYxVlQcicv5ACxfKtA9+MCoR8eD683OjiKsxcyfbuc4KRGW
         yvlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099456; x=1797704256;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f9IG6pU1d3/Rk4O6W9ZQUbebgkxd6U0B9xDQTQRadgI=;
        b=P6Q9jh4zKFh8IBxKKs2fns2fwK7Pm18DAtG++G8VFpyoUOINRxKN2C+13A0/p3Mjnd
         Rn+XiBqiSXfyO4wX8setA9Pak3JIwIj10mon+0D9PjMxXUxz81kVSEks6TQb3QuVsghg
         faPyAQVIdcRwCMirHMxUwVDuzB7FbxAfuREfp+w3JIjKJS4KE+dOYMzMAtotb0aaIUZq
         ljTUQgh+HuoekzoNJB1sP0ZPzGoFakfjRVjnfZu/r4p8CRkypPTim88AzE2K1PQaGIaU
         wH3ehc/BFSKA0/vnmGTFpOaOq8qYfiSVJEW5t5CHMLXxHV8kYsOiyWf5DtwED4tpUubN
         XH5w==
X-Gm-Message-State: AB4q+uHIK1aYuNY7k2gDGxIC4g+WnUOJBbortSWuTCnFHLpsgIw8bHpA
	bknzggAb2prjMgK+o+CZkkBwdMYnJkhcO66fYdx2rW3/3wzGsZj+STxSRmo2emSd
X-Gm-Gg: AZFdTZeliJN9vkDPHRMb9LSNTgcsLH66SamXIe/w4zN8BM0bvPyfF3JnwPZ9G24rK2/
	cJred00gpRqwQrlmbys7tFV7LOnOW6qnh8H+yo+YA/bs0l/bvW33O1cb6PokMJS/xHntwsJmMGK
	M/DfZm99C4tmbRC3RtL+2/x77x83ji13hIYDRdiAmtrCm2EfXRVTIFdZtiiCsADCNQMVuV5rGKw
	8RagtGvNnmQnQrxqJeuBr+IKwFBhydxVHr9ZsDXI05s+oO/rVwHB1ZvgnbbiJpegtbXGuOJGBGa
	e3Ia+8qr2AGCT/Z2YtKxBsSPkzDvoPPw1+KkNKmMkus2J/HsfEDBjcmmGxNZAKqyGAhVK25acCd
	7460RbpMSatPSMFxC3siG4Zw8oUx4+fQhY0zvlIev8BZMt1NToMQVobvA3iTpGwYWgu2ANZ83Oo
	ZEfmi5MUd8SkfODeTKWf5OOKYOVByT0krOzMgLDNKIh1bcp2Gw+zQl50ChDpFxNOGw5EwLDG4BC
	1Sar1Tt+Iey7ItsG8pWonZZszHhPKgg2fdLslXRqqt3KtWybqQKtBmztesF5m8sGg/btq1jYO7K
	O9Phkh4C7tLJkJJ7w0fhw2+Syi+WxctGKgwz+rdUyqFtJ2vSRxqR7lSQs7d055TV2pnU3I3kJCi
	gSLssOlnAKN+hrcN+noxd5rByjFcBJUXxm8zCAlwjOsv1haq9p6dte3Y=
X-Received: by 2002:a17:90b:4b05:b0:3ab:c80:9370 with SMTP id 98e67ed59e1d1-3b8e9fe1dffmr934459a91.20.1797099455652;
        Sat, 12 Dec 2026 10:17:35 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b556bsm6457005ad.36.2026.12.12.10.17.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:17:34 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: pc@manguebit.org,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	sorenson@redhat.com,
	Namjae Jeon <linkinjeon@kernel.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.6.y] smb: client: fix UAF and buffer leak in cifs_check_trans2() for malformed secondary T2
Date: Sun, 13 Dec 2026 01:17:23 +0700
Message-ID: <20261212181723.59132-1-ihopenre@gmail.com>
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

From: Frank Sorenson <sorenson@redhat.com>

commit 730d0bb19507b9e19c2fe5343109ac618e2fbce5 upstream.

When a valid primary TRANSACT2 response has been received (mid->resp_buf
set, mid->multiRsp true) and a subsequent secondary response causes
cifs_check_trans2() to return false -- either because the SMB header is
invalid (malformed != 0) or because check2ndT2() rejects the PDU --
handle_mid() overwrites mid->resp_buf with the new buffer (leaking the
primary buffer) and, because mid->multiRsp is set, skips the
server->smallbuf/bigbuf NULL-out.  When the user thread frees
mid->resp_buf, server->smallbuf or server->bigbuf is left dangling; the
demux thread reuses it for the next packet, resulting in a use-after-free.

Combine both early-exit conditions and, when mid->multiRsp is already
set, abort the pending transaction inline: set multiEnd, call
dequeue_mid() with malformed=true, and return true so handle_mid() exits
without touching mid->resp_buf or the server buffer pointers.

Fixes: 316cf94a910f ("CIFS: Move trans2 processing to ops struct")
Cc: stable@vger.kernel.org # cifs_check_trans2() is in smb1ops.c on kernels < 7.0
Signed-off-by: Frank Sorenson <sorenson@redhat.com>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ Backport: cifs_check_trans2() lives in smb1ops.c before the SMB1 split, and dequeue_mid() takes (mid, malformed). ]
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---

Notes:
    Build-tested only: make W=1 of the touched object (x86_64 defconfig + CIFS=m), no warnings. Not runtime tested; no reproducer was run on this branch.

 fs/smb/client/smb1ops.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/smb1ops.c b/fs/smb/client/smb1ops.c
index c43b75128e0..720dce6a532 100644
--- a/fs/smb/client/smb1ops.c
+++ b/fs/smb/client/smb1ops.c
@@ -405,10 +405,18 @@ static bool
 cifs_check_trans2(struct mid_q_entry *mid, struct TCP_Server_Info *server,
 		  char *buf, int malformed)
 {
-	if (malformed)
-		return false;
-	if (check2ndT2(buf) <= 0)
+	if (malformed || check2ndT2(buf) <= 0) {
+		/* mid->multiRsp blocks the server buf detach in handle_mid();
+		 * returning false here would leak resp_buf and leave a dangling
+		 * server->smallbuf/bigbuf after the user thread frees resp_buf.
+		 */
+		if (mid->multiRsp) {
+			mid->multiEnd = true;
+			dequeue_mid(mid, true);
+			return true;
+		}
 		return false;
+	}
 	mid->multiRsp = true;
 	if (mid->resp_buf) {
 		/* merge response - fix up 1st*/
-- 
2.53.0


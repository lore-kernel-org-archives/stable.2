Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098859;
	b=KMZcMPOm9mij4Ysgl61uaCgb5TSbywpjXnfC5krwuiRBA1e+1FmJ8T9S5hKiB3Vvjsz2
	 i+hkNjdJjIXmvQYwnSZKO9NuPqh/gRDjks4EdnViSyhdKiD4YWdikjGWWsJsS+woB+cYN
	 dowVk6XfHBEeCNzLPlISIRF1TN8a/tCB/DeahLNWwD5k4fULg7Su15u9mLiJb91hqPmt/
	 ZxoGffHJAmYjskWaFp3vHN2ZrvpVoZcJu+zOuhHe3DPBkh0nluWmXAj7pEQ2iRQQX+qjm
	 PGzkerlWeY2V6Zi5IJTdbce7N/Wr+QVjLCWbiazZ+d6UeGD1K9LzQ7AC8NUd/Hd/XjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=f9IG6pU1d3/Rk4O6W9ZQUbebgkxd6U0B9xDQTQRadgI=;
	b=NQ2ldCzjmMV72J1Zairen1tpvn6OOKmejc8hoxmNkY++lLeOHBDWqEIv8m4lKAQcKSsx
	 AgMCFAX1ki6J77AKtd0a7LCyV+C6bc1VZ/X2Am0xhl0L52SXwEJr5897kTzoZQjKKFHIP
	 qyzuAPospAnF++Yne0NcqEC+VkmeL09etu+e2Rvc5VTrZ56+gouBfATyd28bAoAm3anQY
	 Dkdj7fgD0iUA84WzEhVGn6bZbSBYsoEN+QGfziyexV3lzSfPTEVVxXtQtLtGrY5tG3KhX
	 3wbqK6cOkFc5gydPJwXUNz3GhhnKoLy0alV7vx4ib0sQ7SValOPwGyaUbcXkIfve4Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcrmEFlA;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E092D606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 18:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E092D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcrmEFlA
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1185703a91.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797098858; x=1797703658; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f9IG6pU1d3/Rk4O6W9ZQUbebgkxd6U0B9xDQTQRadgI=;
        b=dcrmEFlA02qhGNyEIaLFZd51cRM8haWRXkfXt12IBHVL37cmaWYDbydh8fZUmcwioa
         Fe94RrAzsXa4p+n0uXpKsCn5ZFQu5cHlowIogiy49Rh4HP8sRJCyimZR9ob6noo8pXDp
         5azPJxKoMTBiZPs1tNutj8SIGMGLLAqdDiwj0nApmtY+BDgqILluk2G2EC6wEA07tm9X
         /7KJWXFXv0sLd9bU93yke+3kOkOGVa/dORHchZiYjc3lPp6pN9ENxVqUAQvl3qZ6TrZ+
         7C8qwGTXNIrReTh8ONL+dG3gXdEFdlQaT5UpF/0zdDUVh5OvGanuRwRzfdpk0e4BTiD6
         DMEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098858; x=1797703658;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f9IG6pU1d3/Rk4O6W9ZQUbebgkxd6U0B9xDQTQRadgI=;
        b=kSjAggiCZoiEZk8pc7Y5BCm35AM6U/YIOJIbu2pEfTQ37VuLUgWzrRo0B94I1bKs+N
         UqftGoir6xIie8yJbZ6wQfGgGAmWFWXz8VNJHCLEou8ZBIkhWptB4oQp8OnOD57a9QIf
         prUgcdZhD+hqvufb1keyeO1icO1/ORdqqLp/UlPvTjlFf8oaCXF8WmI8yXbSjHkqz+SY
         NoXRrVFXyX7SUR3S15uCth2UnU0AECJYMHs79k8kkVd4+n+QgUpAc6h7xvCeF0W8lvFU
         LGiCx+xA/B9S+iIQucWnr46fT4UTbeaSbELtwgNegdXwhmf+VofXvcYc6geWn/PoDMwu
         EyEg==
X-Gm-Message-State: AB4q+uFEm048USYGenZKAMH9hzKEtgmJAUNFvpArcRJ9c1R4X5eqDGlj
	vKWVECKh4kuuNJyHV3qlJ2AvuQ7xWmDD0CUofEo4tCnYHT3vDepxHl9AWEQe4f55
X-Gm-Gg: AZFdTZf6H+FWtGzo6mTw88TpXFfQv9Di0mOMaFQEvCzPFufV2ONfsgD0/cOXX9vpIQB
	GtHkYGauIG8FvfPBv5k7ux+IwuHjR9zY+u81qlHuJdMGOG8LHBh5CuWlIYVsIVhF0nKyaAg72m9
	olptFnrg9p9l+dzx+4vb20WDD5ptsSa2dyvSrmQLcz72ZVrUAMzDrsxXpqHejKm6vGoRsz3TGhz
	ocnmPgXM++O0ItVjTFfHNbWGRtCZMEkomOfuk3NIjtO7B/7wpvhWWVRBkecVMY3+QW2zp8ILxZX
	zqlkbLjujlrobl9zWThbMNbNMxwrrgFQw4s2KpmE6cbkm8mbY7/6I792Bi5S7AvhoDgEtLxfBiI
	fHo9tFhkB6LZmArAgpVthMrD8UCaXSW1gdBJ88ywXaTHo9X9+sUqEpIZLTJBEDCj3uTenOpIgEk
	qttX1fmYI3ClTLiI2AAd58bvaElvcO5OkrCgxdz1dhcgKAOvO4nT7QHttVi+zlJHnMF2UUrpmCt
	4kwulvctZB0h+3sMk/TQ4JnCVnwfoDuibnvlz9Onh11Udc8WXIL9G9HYHm1q0YDytjqniIspHMz
	umYG0nnRNT3HLyAbIbhjmUS4jBk5ejlIgUsIaUeLY06ue4L8PumeRqv//rKTNsVOjonS8/MJROS
	EBtEDPw33dlMZg4XBKvBROk/5mLwdXPrxt9qcwnkr609wvIr8jaMi1l4=
X-Received: by 2002:a17:90b:3ece:b0:3b4:1997:3495 with SMTP id 98e67ed59e1d1-3b8e0723b06mr1858403a91.57.1797098858230;
        Sat, 12 Dec 2026 10:07:38 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf500fccsm9084028a91.12.2026.12.12.10.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:07:37 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: pc@manguebit.org,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	sorenson@redhat.com,
	Namjae Jeon <linkinjeon@kernel.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.6.y] smb: client: fix UAF and buffer leak in cifs_check_trans2() for malformed secondary T2
Date: Sun, 13 Dec 2026 01:06:23 +0700
Message-ID: <20261212180623.44264-1-ihopenre@gmail.com>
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


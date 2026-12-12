Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099444;
	b=gv1i5OZhbhtW4Sy6aXZI0ZRNm4UUWsXe71u8cBl7XSgsrVE7D/+SVqip6MUcBD0DAy6B
	 ljRjlZYT52/BcH9b/cIZbYeHY26Rh9XAOAzE8U2MJhazNT+ivaMfP8lRWSs0mK1eDGbGM
	 RCEfWZYgjrBrvlGUjVxjADf0uUlxW7QP6OQ9AvkPe/uY3JU2eSudQxOi20y8wF9kclxzm
	 mRiF4FG527YNp7LwOOzYBSWIf3Xg6Jxtxjkec3BQvN1SeMQ7F/g3AMIRjuBwpFiL4T2hE
	 x6fPHRjwrOOxSDc9y/dp8DsGWw0uoqsySC5eb85HyGmjlrzgUDGjtlsSrwreNTs6AXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FUPvAEZLk0xhAel1vb40jNVKLxFQBoMAI8kJbD9gng0=;
	b=F8vZqxsomSWceszRaa02zV4naT/LfpZvKQS/a4SQsalmtBBiUkHSBGe4ziC1CMcaoMB8
	 1dtEHNIc+gBn4Q/zu+WgvwpNr4U/EV2QBjbhl1C0OmfBFr7nsSn4ivDuacOoKFgud21eR
	 2jBVSllBvEYRvLeQs5z5JbuhEHyISLaAKvZAFQH3U8/y3in/VxLqqKXoQ12HLvyXhPBOM
	 86Ezw3c37i6+w9NBz+gTDKusXgLkNenhRD/dtjJCptcMGtGrBtKyXbateAvit3IRzN70+
	 nyTpnG4t/OqFjwoWOKN4dYD8JcxqWTVhd5am0bNzSCwaut4n5OF/z16KrXCVqRlgXtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZVVQ2YJR;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACEB606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 18:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZVVQ2YJR
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4975620eec.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099443; x=1797704243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FUPvAEZLk0xhAel1vb40jNVKLxFQBoMAI8kJbD9gng0=;
        b=ZVVQ2YJR0sMOy9kGS/1j+dv5S2f2R6GGDRehx8f7ewv2k0VhvYcg2Yi6q4QvedADHY
         +njn8zp+Sy2A1RImJAJXp78MEenv6DYEmyI/uE/8R8EBZEjQPgDKl/gg066cFZO6jY/9
         UNZlhiq6XbopNkptJIbIAadlOrD+Spwc5mfd2eoW0oA1CFXPtN37oBvPnNuVXZZ0D512
         RotKX9R5dMqZZXQVCdWkg/By3JtTaeTS9lXCQ2Bc7tZukCSNma4Pg/i1+bx8XP8BgkJR
         TMlyrmr9CccHyDvvm5qnbQafFyDoMKU24ze9VjVl8z/k6oi/GF/GbOE+vBX/1ov3MAF2
         b45Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099443; x=1797704243;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FUPvAEZLk0xhAel1vb40jNVKLxFQBoMAI8kJbD9gng0=;
        b=F3wXWkFtfQqfl7CnadGGo8+WC+ghUMz8js4TLALAjAmD69y3vCTzW1ldbldSseSfvf
         IrecI/jd4JzENMn3goDo8ICTxLFnkwKGgsGBl/mzo3M8cLeMYnIQho3QhOIjfi5kyV1n
         GxOQXFXptJiFaEe2/kK4TwDdpJOlI95zLUl41X/WwQ8fY/ET4R20J3BJgZ/i08xgqZGt
         A5JTRYJJBXvylIfyq3SWHXeO7/90ExcP8JrhmdIgXFillq0kwA3ao48q6dt9SnVj2s9C
         lSqTkWJWwz3brRoGrR3JGc0uSoj22tpxnQUbEyIL6CcqMZ3kC94aRZpN0ZcBfHWQ9ipx
         jEcA==
X-Gm-Message-State: APuU4Z97V+zNF2mD4iZgsWfBO8ox36QJtTRgUEd8ns0TTff8PupzOKTS
	S4itkACu9US4jbhyhKphaqa+Y/bK4OAxL3FTbHFHE6yHlW1BqsRveWeg4k51hxDw
X-Gm-Gg: AZFdTZe9TELU941rwjdOkXDHhc4/1mygUwLuvte22ZjKCudcj5WuoAqzCDNHBaNoYzs
	1fM1W89ZsalbN5rTW8aS/6vitg+31ObCSyfPg6S3SrmZfp1fu+AYJ5OBPPY4lH1x/cLcEotshCo
	2Sia45UPrCwZ3KaXrgDbTwYYlEMx1uUPQluWnYyma8vFcqQydAboisbHKW/k+fpfOqzKABp97Fk
	O6t6YaXVuaK1PWFaaiH19b00KpCpuUFUDogyo90aZTbtspxoOWNZRb2xJL0MEicbgZaE714t3VV
	cn/+EgExpfCf0ByZXRiFr4s/leWSe8iL+U/gkRmfuFNdyjY+m4WR/7tg0IAWgWCQAn3EK/AImil
	sdCqWqV9IlrwsdTiZj69mXpDd2JrgpapGxEg2GR8N7Lidh57j5NUGjagMDJWlycjfNS8vid7MWl
	1MyVVKBQ3wdtnp62yBzUrB8aIIU75/JNSFsjUDF8WTED0rnZiWMKOnv0Z+A/lG8uOMouPI4x2zM
	SU5qC4jqV7nd2TUPdxiyAlmdXefDTuWLopsL2KfAD+weIDEhTzxOoZIXTg+MY7F55zfsD0E1LmV
	u/GaSXiTmi5UvlTCAVeg9h03IyR5YLugaPjsG+cuuH/06sylJdYPUUAXfZmMT0I/kzAssV5Gxko
	KgqMrJH5WDxPZF4Z+Uv++o/+cY/LOJCOqH5W6jyhlwKOpWVhXgL9WMcs=
X-Received: by 2002:a05:7300:7c0d:b0:381:1eb7:938e with SMTP id 5a478bee46e88-389fc804f83mr1715424eec.4.1797099442855;
        Sat, 12 Dec 2026 10:17:22 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm11767017eec.19.2026.12.12.10.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:17:22 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: pc@manguebit.org,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	sorenson@redhat.com,
	Namjae Jeon <linkinjeon@kernel.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.12.y] smb: client: fix UAF and buffer leak in cifs_check_trans2() for malformed secondary T2
Date: Sun, 13 Dec 2026 01:17:12 +0700
Message-ID: <20261212181712.59062-1-ihopenre@gmail.com>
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
index 5556601abfe..721e2de06ad 100644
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


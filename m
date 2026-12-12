Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098784;
	b=s1ZZlX5O5QsWt0IZGI6+mRNzOTYnifDr7V0Cru8q0PZXHhrYAKhVQ91KY3S5baxvIa9+
	 ENNIOXGbD02B8Mr1pya7ItPdUh1uncvuGd5WlI/7rHxFbZLV49APFK9foMhWlAz3DLsE4
	 NGq5kZGvkRV3MCopwBOk+6GW6X8z+OcElOWgkQ4b04VMJurq/bd3N6rQFFJEqYJNdSSnI
	 vu64G8msmfH7P+uoS/G2n1g7fQ4k/VROji7uS++THFTmYccVTtfA2TCBsEssWU5lIYO+P
	 mH0dpYaPvaYYewjq0pSnPRFu8T6UqsAOJ4siW8RJjIyJe1PSC7sBdCj3bMahZmKiz+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FUPvAEZLk0xhAel1vb40jNVKLxFQBoMAI8kJbD9gng0=;
	b=VLr08pia6vg5lhXVzkrOAdAtcdbJHEEKw0YhbtY+EWTvGyAekqyuUtZOf68JIprLre9f
	 BQv171M8AA4bt87yLvwG4zFkw2H7NashK5+l88x4jDaLK1p5VJuxjfalgGL6BCjK8BuZ8
	 rZ1ZmZ1SU1G/OquackKnmao2lArPFpq9y+MOINZh/+ZFoKltqNN2UsWX5DxBi1EHKDlnR
	 z4ywf9sNlXGJ3bV+5sS2MGaYaWmRZwBfYrvpNCZgwmMEKF5uOyGyWbhCjC9dbPJKuwXQ+
	 o5wFmk738fGiOwlyXdkQ58Vly2CohRSk0M6Ro8LjhazZ4b3itA6sDw9eCCvsEPI1EDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lDkty/sG";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C900606A325
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 18:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C900606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDkty/sG
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so317141a12.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797098783; x=1797703583; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FUPvAEZLk0xhAel1vb40jNVKLxFQBoMAI8kJbD9gng0=;
        b=lDkty/sGw4TSAHYrQo66NoLM6sy78Y+wY82M7zoecDSCb0dDmnuCHXm83v5UP6eOX2
         b9JHfJiRx7D1T9nVSff6E8QBgZzzkRksCrcfqjSZ6AdSHQyiAqKFM+y93716hw8WQoG+
         NWchRlcIZG9I/f4HGRYEFzAdM0MT30R10utUjZanfBUaMQermSHObSYxyxI26mA+Ys7o
         hREFpFw4J9wYi3mCjwdb+Kq+IavMK8dhErcb+rIDOCoYErVBif0UhfpIvxQxYjkxVIHW
         JaDiFIKhLJg1PlR4IFWmS1f5zFCgszO9SjgObENbXi4KKfAp7sK0IJyqH8vIEmHVPhip
         qQjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098783; x=1797703583;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FUPvAEZLk0xhAel1vb40jNVKLxFQBoMAI8kJbD9gng0=;
        b=Xptq1jNgb+YEfyyQqT7cbo5HTHj/7VoU8/yQ84cPtjuVCBsdeKpcHLmEouP/xPfere
         eMDL0vORKyRM7CWGAPnZTXu3tQ7ZCm3qY0PeeFKwOAOUPte6D5Myy+zZbgr9+4c8IOM3
         Evq7vwuT6WC8Ps5ezzgLDiVOJheEa3tH9LknzDyGm2/15P4apWmZMxKFEcLAc9Cn3oR5
         nUZrclop/h5p8hnZXCL+yU/Mq5mxgNZucwTvcHkErzUCzjHKAXjWGX+uBlWRCeQVdqlk
         zitmS4erBaxc6Iwve32N4jcc8v6+UQ+x9A0ET7305nleNe0ON44ypYX0UzpDaCryiE8T
         gibQ==
X-Gm-Message-State: APuU4Z/AUO16sJm/WeCFzJLIa1XIGaod/mVjc3eGNs+Fg4geYoiLdHL8
	Yx41rlLifvU9CQhgNf2ODc6roEDDgvm8YTN/bzqdUBUbwGUrNs3t8/e4SGcfnEUb
X-Gm-Gg: AZFdTZcSa4QUqNHq/g3q3VnnTiUO2g4DMy9gjmT4gd23QGraRLnczhUma3/xzTO0I/v
	pnuAPfi3RaCCKYnown+TBejwj6RusRkOGiR9KNrp4UlkgC7rlrpnydjJsOwmboZFIh+3RwL7IkD
	yWh6JxjIiqu5ZwCSFPTvjKLZE9agrr5U0ROYMrPNIfxCnjrUCY6ssuBb35QN+xwPuimrCStJN2D
	eunTVhXz+zvM4lMKWO8CxVkx+Mx3A91fQ6+75DXmJ7jeop3965fppYdr3AxbUu7WE/1bcRP0KRa
	x6Dn97ophsWA/2Zk98PgJgBV2MUOjc6C3FDymbEbmHB2Y2r48qJx80TODu1RWV4TbuTCo4bKwhs
	cVrcQxID4ygfcYeYWgCMDnwn6lj6uWinXclrZ1Nq+L1UKsfhtVUOqAoHOLeNmBWgl8ifmVGS8Bw
	02fxODpm3SDk7rTtQ/p7vTKE2EzVImLmga14RntLxEx+hE1nYz2Tx7CNbF3FF+/lPXFgJeDkaxB
	nzZCEeejN2CiX9OacbqaDTg/ycfrSf4bsgIHYarAig+1lfmU7jdCkGe1Zz44uR/Xhft8b8bWWio
	UA4Wvuj/aYW7eQARwmZYTOnWN1vUpTJIZ2j9D+/zvBeK1ETGqN5puTuzpytCUGVph3EEl9MZ7oL
	Z88eOrp6w9FZpn8b4q18MHpp/b3v6QLdADgYu6EMM26VWUIBt4RG7VHA=
X-Received: by 2002:a05:6a20:244c:b0:3e8:b7fd:6288 with SMTP id adf61e73a8af0-422f4145be5mr1978306637.41.1797098783269;
        Sat, 12 Dec 2026 10:06:23 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce196b00706sm3680136a12.30.2026.12.12.10.06.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:06:22 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: pc@manguebit.org,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	sorenson@redhat.com,
	Namjae Jeon <linkinjeon@kernel.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.12.y] smb: client: fix UAF and buffer leak in cifs_check_trans2() for malformed secondary T2
Date: Sun, 13 Dec 2026 01:05:01 +0700
Message-ID: <20261212180501.42439-1-ihopenre@gmail.com>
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


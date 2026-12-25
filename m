Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798210064;
	b=XVtHiNgfbM5dtp97Tw55Cc3Xc1P+4bBQbX1hTzmkvqEu6rAd0qiRQ3jM4L8j2QgbSoOB
	 Z2L9exgOIiRfIpRTUDo87ftq9swrmlrVJcRjB2tR+fwfI5ca1MshrfuVmsOYjUzerVFRa
	 CDizNJd4HDWLulb2FkG80LlTwLg72nppaZVf+hxhZ1d1mm9eBVN7BJuHklbelQpflrPMB
	 xNHvptq7WYzHI6e6mAE7kKIkephT3x5OJ4DMQvdBSmGBOO39v2W1dJX7ACUichLplkoIr
	 5vUbJIE4pi/zHGnp3hl3q4vwZkeG5cKYz6CxgXHf8eOlTYa7dJKVYbr9tcCHZieiMYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798210064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JOHpgFOed1drUe7DxB5W1lE5NqSLQKNaVnONDjmMkMs=;
	b=2+CT/Syns5hfTGg2tXyj1a8V/GoOs3LvYIjna9PNceUbGp2HCTe3NjyisPEUsEFd6Pzz
	 deVEg3z+OIDlZxkbXoyMFu3FbQHgvR+MrmIffNfHtgatTKc6Z+TLP3tYv8uVAwciIIJ3i
	 U+YjZEqptCY9AwExFqC0rBl6E5/ycNgNHXytrEPXI0q5d8DzqFa7I0cW839yVMdbL0yp8
	 ylVl1/Xz8XPBK/DEbLxPNgz3wvJTZWSAZEaKj8k/SwLq83UKaIEEXSP1IlnScKfhGrOVf
	 L4RSwUodIGWNFN4+GpCJzHyCIsgxBTp4ev+Rx487DD2NqksgQBa/fuJ6/nwyrQdzGrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJDhfRXd;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C85E606A320
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 14:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C85E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJDhfRXd
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b90daf44d5so34221057b3.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 06:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798210063; x=1798814863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JOHpgFOed1drUe7DxB5W1lE5NqSLQKNaVnONDjmMkMs=;
        b=PJDhfRXdW33Gem6yFEgouttMGkrQHYqVE0I8z+H9ClcQssmUybGSN+F0O8De0YpFcf
         s8kzOru+vW18a99A1h1wUyBDJLcNhiG0FF0KCMm0Af5wQmPFpkeckHuYC4iCGaUzY3YJ
         l18kt2RVFUlxVtA2LlwsaepcO1BQbki3kNkF0t9mvtLoxpMqU4LbHZxNl21StlSviyuc
         imQNUkg0v713U7vIflnMXApAbu1wjW/DjUP+K7H8PTF3F4p5IsszMGiod05VrL+AOww4
         lgPTivdusfgVsFK8dFHxoTwTGsvq/QXVX7MrFKSx8Kr+I17YPwMI/x422YB34xTWZ8fz
         3Iqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798210063; x=1798814863;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JOHpgFOed1drUe7DxB5W1lE5NqSLQKNaVnONDjmMkMs=;
        b=qTFRLndCVKeVV47RuD0y69ojuN1hLgztFuJAMY9cCJXbexr8YC3618w1v0thO/kTgT
         qIgt4HRClqMifyiCa82i3KVn2Wfo7T/bOHAxg+I+n7QS8lTr8pKymSqIOgFzpQoK6cmW
         0oW4A7t0uq4GNc/wnr84+1W/HbFhnXSyYO9/uM3WtfWkYg+j1oIfLW/RT2OKdpSs/UII
         quPjwh6PavBYSy+C0yT/IpI/l1x9bNeRMpJHGxfDZKtQg6fKJLfuVoZp05N7o9qK6D6m
         6Gsx6PgqHCy5YRtYc144ndB7m74/fdv/s7yKhps6fKZPMFgSBzL3B6ob17wRF6ijT31S
         i3Vg==
X-Forwarded-Encrypted: i=1; AL+hErG5K0o6vUWkxXPyZKCncRmPk4o64LF5Ad6/LD7X/QSrkD4xwWDwazcaA/TuktYhdzflrzJBlb0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxVtY3DHqiozKbkxm952vxBLNkh2J3pKjIUtkIJrGC9Qy++kWg
	2M4ar1DuAfVT5Iwr9r07SrS0oxztwPfbVl6tMLKXbL4aJVp3sFd3tk1h
X-Gm-Gg: AZFdTZdfNiZ+Pj7cr4kxDStC3F9PhplDbdX1Ahj9nOjyMpLUJWBbneE4Z8DxOkYoXKL
	Q+h7mtAcKixmtfqHCSVrnPM7+HYeThNa6SS2q5r6KhkIcnjyhwG0aUGbvXgGpJpyR+FH/arG3ZR
	KxkT/hqWiIhhpf+77QNBE+cBLgnrQu6pRQ/7seeokKHXy4iALaqKD8OevwsXgp0qcPV6zeOoYsF
	gfxuqM5X0rEdrdzy9XKI03nWCU1/9kBGoGQRy+QgDnzlHUPCd5ziMHXlXIMiOHjOr4MH4LhwWnG
	reyoyt0VG2fJzeGlReZJmlC2B6JZVUQWNLrpshEB5VVpa/w61IU4+s0qVAMj7NP7cCWIYvXXLAt
	n65+D0mnQ6tCJY8N912Um4lzYCLJHOghNVakeNcFalXQklKPL2ucf7DfsX9DV9RU/v1tV1zeRcy
	fy+OIeauFEZD9Z3EZkoCir6dLA+0dhnCd0AWyZlMILHi6VQtrt0SAzgzOmOXqQoDAe4SK1Zpcpa
	cPEaDxjTZ8gV0D7x2LLaYnoN1eTEl2tn0dTJSMXdrMjUDrnrJG05z3B6OrY3B2hssnefLNwU/FO
	3fxig+9JOP4J/DjAoH9A3BXQQExlq688WIQICpaIQwbw75MgvF2I5S/T
X-Received: by 2002:a05:690c:e3ec:b0:8b3:8c44:26df with SMTP id 00721157ae682-8b9192629demr47583887b3.34.1798210063164;
        Fri, 25 Dec 2026 06:47:43 -0800 (PST)
Received: from jdoh-CompSec.. ([141.223.124.60])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ecff74sm91024367b3.25.2026.12.25.06.47.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:47:41 -0800 (PST)
From: Junwoong Doh <jdoh.kernel@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Junwoong Doh <jdoh.kernel@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ceph: fix early return in queue_realm_cap_snaps() if capsnap alloc fails
Date: Fri, 25 Dec 2026 23:47:06 +0900
Message-Id: <20261225144706.3042936-1-jdoh.kernel@gmail.com>
X-Mailer: git-send-email 2.34.1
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

queue_realm_cap_snaps() walks realm->inodes_with_caps. For each inode, it
takes a reference with igrab(), drops realm->inodes_with_caps_lock, and
calls ceph_queue_cap_snap().

Before commit 1ab36c9dfa01 ("ceph: allocate capsnap memory outside of
ceph_queue_cap_snap()"), the capsnap was allocated inside
ceph_queue_cap_snap(). An allocation failure affected only that inode, and
the loop went on to the next one. The commit moved the allocation into the
loop of queue_realm_cap_snaps() and made the function return on failure.
However, returning from inside the loop causes two problems.

First, the inode reference is leaked. The reference taken by igrab() is
kept in lastinode and dropped only on the next iteration or after the loop.
The early return skips both, so the inode stays pinned and can never be
evicted.

Second, a single allocation failure now affects every remaining inode in
the realm instead of one. ceph_queue_cap_snap() is not called for them, so
data written after the snapshot can show up in the snapshot.

Fix it by retaking the spinlock and continuing the loop instead of
returning. The reference is then dropped on the next iteration or after the
loop as usual, and only the inode with allocation failure is skipped, as
before the commit.

Cc: stable@vger.kernel.org
Fixes: 1ab36c9dfa01 ("ceph: allocate capsnap memory outside of ceph_queue_cap_snap()")
Suggested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Junwoong Doh <jdoh.kernel@gmail.com>
---
Changes in v2:
- Change the subject.
- v1 adds iput(lastinode) before return, but it only resolves the first
  problem, so remove it. Retake the lock and continue the loop instead of
  returning, in order to resolve both problems. (Xiubo Li)
- Link to v1: https://lore.kernel.org/all/20261222062729.1905662-1-jdoh.kernel@gmail.com/

 fs/ceph/snap.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 895968ab6a1f..bc7dd20fd738 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -749,7 +749,8 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
 				pr_err_client(cl,
 					"ENOMEM allocating ceph_cap_snap on %p\n",
 					inode);
-				return;
+				spin_lock(&realm->inodes_with_caps_lock);
+				continue;
 			}
 		}
 		capsnap->cap_flush.is_capsnap = true;
-- 
2.34.1


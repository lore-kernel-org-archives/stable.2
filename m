Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.50.60.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638907;
	b=VC/mvaTFVOsSHsMJQHXLFJ+UeWS2AjUTn47CCZNOsfcf8zkhnSEM+G7cHW+mselFa+Ld
	 UNNqTav70pPF5zdwKychDhNfjQcj1Inj86SJzJTok9z4gOBoXF3jL8M9asoClnAPY11lK
	 VgyLl1Rho+7j7/RtHLxL9glNg7B1CSEtiw3gWmWGZUOjLilBqqtpToU00uoAk9n7iE1Qf
	 3M1uKMvfsZHu2ji6lnHYyt2CTKDxbF9su4p4oGYRMFE+eofZwCOi8v7IpF8XGt+0LQqcp
	 UmbbDkfuKzogqe9cWAMCYRjXScrhZ3+n3PU7HCv6djg+4seeK919W6SyXmIm9roLY2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638907;
	h=DMARC-Filter:Received:Received:Received:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-MailControlDKIMCheck:
	 X-Forcepoint-DLP-Email:X-MailControl-OutInfo:X-Scanned-By:
	 X-Mailcontrol-Refers-To:DKIM-Signature;
	bh=PuV9VsS0ed6f9dh+hkRHQh/FQZJE6N/rmal+fjumlTg=;
	b=rM131Ds6oTBF8tam1r/UXHhOxmRmZixFwzMorf8WHeBC4sECSFdy4aV+MYMHbzsDDume
	 fjn4a5VWXCXwtTybO5G3cfAvuqonqoJN0c9mnttLgmNoh8qOeKXPCPQ54lEEYWfu+8VVX
	 Xdpfg+dxDTUseby4GU7jQEePn7kHBvs/o/u1RCuXuntMmyPSq8QxMz9xeh9LqwitfPMKx
	 hWEggS01Q1p8+R2bpKnnV9BTfs9YXaYEcq7GYlVGMLvr8Wk29Autok1v4Z+oNDdzWc7YN
	 sihywkG0R2GGC0t8WP1BDUtbz0Bq2p2ATvQO8WI73GFijN+aWSn3LAp2jcxZi4cUDXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linecorp.com;
	spf=pass smtp.mailfrom=lycorp.co.jp;
	dkim=pass header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=hZmZ3fyH;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=LXUlLOuG;
	arc=none smtp.remote-ip=116.50.60.190
Received: from cluster-r.mailcontrol.com (cluster-r.mailcontrol.com [116.50.60.190])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BAE606A336
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 10:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06BAE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linecorp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=hZmZ3fyH;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=LXUlLOuG
Received: (from mailcontrol@localhost)
	by rly05r.srv.mailcontrol.com (MailControl) with ESMTP id 6B7ALgCY3177903
	for stable@vger.kernel.org; Mon, 7 Dec 2026 10:21:42 GMT
Received: from rly05r.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B7ALY6c3176574
	(TLS bits=256 verify=OK)
	for stable@vger.kernel.org; Mon, 07 Dec 2026 10:21:42 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly05r.srv.mailcontrol.com (MailControl) id 6B7ALYqV3176571
	for stable@vger.kernel.org; Mon, 7 Dec 2026 10:21:34 GMT
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by [10.82.0.115] (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B7ALWb83176455
	(TLS bits=256 verify=OK)
	for stable@vger.kernel.org; Mon, 07 Dec 2026 10:21:34 +0000 (UTC)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38531c1a566so9201352eec.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 02:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linecorp.com; s=google; t=1796638892; x=1797243692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PuV9VsS0ed6f9dh+hkRHQh/FQZJE6N/rmal+fjumlTg=;
        b=hZmZ3fyHUxg+snGDNgtwaAVaMiodEw5hisiv8xrUbYrdgeehLUgOy/p0ZaZuLSKp7g
         NLC3u+zL9iMZEceXFZ0GdAfi6hN1Pw55tJGnRnLKQYKI+AtUtqCAC2KAy0KRGOi0ZVaT
         HCco8jXqQwlpJUuS5iOa1P8Llbk4sMQe5OP4Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638892; x=1797243692;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PuV9VsS0ed6f9dh+hkRHQh/FQZJE6N/rmal+fjumlTg=;
        b=xzH6WO6RNln/1+Xrlmeiqf1vFFrkhrg/J3wYEDaI38Kiq8cT1CwoRi4L0kSmifZmKc
         Wl5R8b9xtnQGOWUysbFcPoNmoOfubWfj4HYzfxIT+5CGhNy/85lEMz2zmicSBTVvC5Zi
         tR99+4coV+N0gDrurZH1qJuvY3SevRus5X3hCkxdJJ/qQwJCm5snrZfKRbBRArLGs4Aj
         TYt/wTUNb8bc6SJfim8QnfXsm2CEKk7+RSpLAQ9PNWegXVIXi/++32nyWIJmLtq9uowy
         iMyXVFKTCdgP6jpmLaLpXQw04X2oC15nOuJ56lbgBTZbae2Tn2Ct9lvN1IkNXmog6hZu
         xRLg==
X-Forwarded-Encrypted: i=1; AL+hErG2d6+7qn0oaG2UmvMa7/0JZn17h+3K+ciE78a17jExk0cY9Jk7NHijHI+mNAj/lA2wF1LsDDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsehT2wqvNlJPCfmDv4JhuO/yavDzVVG/5sjxEF6V4bKpqZDi5
	00k+aQ8GUYsoCvvTOFtgldzL4mTtl8JUkNjlyE75g5hQ04PcHVoDHcwMAPwNmmNXq/e4uCqIscI
	r5E2ow+aJittGEtTgAlgdm3ZEjKhzSBUqpLcuIzM2TlMzS8hnTRMR9PYBQMaX8mrf/l9OHjlBwt
	JxPgvmV4T7
X-Gm-Gg: AZFdTZfaQhVmcFghE3OYikWk52hB1GhG/U9mAVTTxKDI0XV0rM1TtsFeZ/ilcQwm7xp
	lpBfQZK/0gGPuE8dhyd/ocmRa6/mRWKDqg0x1ub3daQ/mO8CAoS3DDmFrRqjJJSqQdRIB7G9wag
	zyzu5fPxyan9IBj+yJ3DcYSFitmB2eMLrRQHWy1frmWQDP/wwDpa0oYSr+Nm3Zkv1oJiSDJLDVc
	Ld4s81ubPyLmAVZo8WTwS3ztZehKQA6EqikTPEeidvwJRuGwIMEs1aO7yIOgX7kC0E57RX0VGZv
	apHHNlqtUcavPrjiXrrZumwYM+MnKwU0ZiJBplG+XPrMkyb3tIDUlihNEIZsGcg9gJOYHpNZf8M
	0gh1afbadvygkWGBPDUT9kD5yLQoCWeLdfNSzFr15Dxo3kHiSiD/jkrHCABgggkQ=
X-Received: by 2002:a05:7301:a28:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38752126cb5mr10321222eec.19.1796638891880;
        Mon, 07 Dec 2026 02:21:31 -0800 (PST)
X-Received: by 2002:a05:7301:a28:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38752126cb5mr10321193eec.19.1796638891129;
        Mon, 07 Dec 2026 02:21:31 -0800 (PST)
Received: from [127.0.0.1] ([103.2.246.228])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm39036027eec.9.2026.12.07.02.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:21:30 -0800 (PST)
From: Kenta Akagi <kenta.akagi@linecorp.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
        gerencia@idkmanager.com, mlombard@arkamax.eu,
        Kenta Akagi <kenta.akagi@linecorp.com>, stable@vger.kernel.org
Subject: [PATCH v2 1/2] nvmet-tcp: fix stale comment on NVMET_TCP_MAXH2CDATA
Date: Mon,  7 Dec 2026 19:21:15 +0900
Message-ID: <20261207102116.70518-1-kenta.akagi@linecorp.com>
X-Mailer: git-send-email 2.51.2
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
X-MailControlDKIMCheck: cGFzcyBsaW5lY29ycC5jb20gW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjYzODkwMjpGUEtleTEucHJpdjqNgxtlaYgHb3vX7fCgAfM/2H2xMQdBiZbkcCyTHyFBGdHyZh418abDPr5RPF1BPRMh5wM/nUE1v4k7jG+SUShW7MUrPXPYttRo722ATXHZcptTMXnO7sQJfuqtL29jzajefspYwhyBA4KtpzXEZOW47OS5akM5l5GaktBScu4Rcm30+By+QW83K9n4a9XA/CaDhLVXVfjqzKHsMa5A0eoJqdQ12KwGTHtGIpnbfBocnX7hmyAcI4AaQjnY6lJd6bP4eSJXhaoizU34/OQlux03HDxxoODY5Mirmo00hD1dvLDBGtyfqNtEBMkxl7G4XBh1WW4QmZCnXawYhLqEIZ1E
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 74.125.82.197
X-Mailcontrol-Refers-To: 6B7ALY6c3176574
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=from:to:cc:subject:date:message-id:mime-version:content-transfer-encoding; s=fpkey82084-1; bh=PuV9VsS0ed6f9dh+hkRHQh/FQZJE6N/rmal+fjumlTg=; b=LXUlLOuGMLApRvmXMWX74Xxhu7aLEhXOBlAONn/FIR6K+OY6iJ7CmVCXo/LK7y6IGuWvLA2ocSB+yJaqFJfrm+uKvVbQ3ip5tqrOe8evrh9ak3ZCm0j+Q7vZvg3LfmdpPsW1svaqhrA28/yCsW38QiKBzI4HrEHhQO01lBvZ/cgoVSsoDKCbqdjqH13vCJDTEq1ns/R4FwlaDUhD+XVeLmRXa+UHbPzN8V3KK/x3oxmLbQ8c2yK1Bkqy9KgUKZoMTZxgMKIK6WfVaBVyxSPWTKOTy894TjnbJ2+v0aqYVafRASUjP5SRq3jzlM+/XISvbJTEJsG8wRpGBYy8er0meQ==

The constant is 0x400000, 4 MiB, but the comment next to it said 16M.
Use SZ_4M instead of a value and a comment that can drift out of sync
with each other.

The limit is unchanged at 4 MiB.

Cc: stable@vger.kernel.org
Link: http://patch.msgid.link/179013720383.9364.11263428288753603011@idkmanager.com
Suggested-by: Alfonso Kuen <gerencia@idkmanager.com>
Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
---
v1: https://lore.kernel.org/linux-nvme/CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com/
Changes from v1:
- Use SZ_4M based on review comments.
  - This is mostly a resend of Alfonso's work, except the include placement has
    been adjusted so it can be backported cleanly to v6.12 and earlier.
- Cc'ing stable for context on the subsequent commit.
---
 drivers/nvme/target/tcp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index 8a2e0e056131..b649eb61cb7b 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -5,6 +5,7 @@
  */
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 #include <linux/module.h>
+#include <linux/sizes.h>
 #include <linux/init.h>
 #include <linux/jiffies.h>
 #include <linux/slab.h>
@@ -24,7 +25,7 @@
 #include "nvmet.h"
 
 #define NVMET_TCP_DEF_INLINE_DATA_SIZE	(4 * PAGE_SIZE)
-#define NVMET_TCP_MAXH2CDATA		0x400000 /* 16M arbitrary limit */
+#define NVMET_TCP_MAXH2CDATA		SZ_4M
 #define NVMET_TCP_BACKLOG 128
 
 static int param_store_val(const char *str, int *val, int min, int max)
-- 
2.51.2



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.50.58.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748475;
	b=e2LgXYJ7E9OS1pC/gpALE7TGESshGjXKQAgzEaaLNPLDry5hqUM60lypdQU2muqPdD15
	 FT3KEni2/CiMgKzpgYAAhq0N7R5oRdTbKHQxZcQy9J3Xen4Dy7zAyHGd83pJLXcbnYlx+
	 aOY1NPssEIvn5YedvVzLag4E10QEjuJhcgzzP55mV9WM5x5gf+2g+wZ0T5lEHCE3Zh4RG
	 kaAyZHzTyqM+VI+bM3O86u4ibOaCmDAXn41CFOs14yZ4VC1ZW1WM5VaD0tOiz0E5VE39M
	 DXjpleIueAtHSFTpReLXHnQIUWdxIeF9Z+8UzFe9IzD9r8zneqZsgZuiq7RfAo8Ox7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748475;
	h=DMARC-Filter:Received:Received:Received:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-MailControlDKIMCheck:
	 X-Forcepoint-DLP-Email:X-MailControl-OutInfo:X-Scanned-By:
	 X-Mailcontrol-Refers-To:DKIM-Signature;
	bh=LpPB1S9l81dvDWwVeG8m58m8x1lJaj88ZPc3OKwsoFQ=;
	b=g9pwF8bsh/Mohfz0UixByAnZFbBbeMp6cuNucVUq7kmSWC8cV1URS9/GnyyjB/e3inrs
	 iiCbVpWggx7Ci4e/Gg+2R6fzQKSNaa4+47HMAqaSwktgjXPGMVoIMzsyT8x5TvqLSncIP
	 AKwpLGG7IfcGLsB2OsGodGEXfJpQi0xt3H0zRJ21pW6XIfOD1yi9SqnT4hHbpg0hy25Qq
	 dwHoOg5OepskjuBWeZIfW9PS964zfjAR44z26V7sb0V41WSgkTL4mIrIbzHQFyEzEo1Cj
	 gY39OQrU0eBVo1vvcLvkUhLRWIe1/S5QrRlRPcUDMGfQJOCe+v+seEHh4DY78VaWnxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linecorp.com;
	spf=pass smtp.mailfrom=lycorp.co.jp;
	dkim=pass header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=kqrWsU72;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=Q5B5T1BQ;
	arc=none smtp.remote-ip=116.50.58.190
Received: from cluster-m.mailcontrol.com (cluster-m.mailcontrol.com [116.50.58.190])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E9D6606A330
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E9D6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linecorp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=kqrWsU72;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=Q5B5T1BQ
Received: (from mailcontrol@localhost)
	by rly15m.srv.mailcontrol.com (MailControl) with ESMTP id 6B8Glgij3983963
	for stable@vger.kernel.org; Tue, 8 Dec 2026 16:47:42 GMT
Received: from rly15m.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8GlYDt3983586
	(TLS bits=256 verify=OK)
	for stable@vger.kernel.org; Tue, 08 Dec 2026 16:47:42 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly15m.srv.mailcontrol.com (MailControl) id 6B8GlY663983569
	for stable@vger.kernel.org; Tue, 8 Dec 2026 16:47:34 GMT
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by rly15m-eth0.srv.mailcontrol.com (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8GlPok3981441
	(TLS bits=256 verify=OK)
	for stable@vger.kernel.org; Tue, 08 Dec 2026 16:47:34 +0000 (UTC)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so7491927eec.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 08:47:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linecorp.com; s=google; t=1796748445; x=1797353245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LpPB1S9l81dvDWwVeG8m58m8x1lJaj88ZPc3OKwsoFQ=;
        b=kqrWsU72ipau9qmgt6HhFFhpn/qbU/uHjb/qO3EYRq0FyDUNYsPd8bV7cUCykXBJ7r
         LSSQMxe85tGVNSQ1EXvaAsQDQyiRL18IzwJ9+/w/csWD11ayO5gp2UTRLYP7gokSwlTV
         0WBC+kfjod3D40yCBn9I6mGSmM90AoZ2lnf+s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748445; x=1797353245;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LpPB1S9l81dvDWwVeG8m58m8x1lJaj88ZPc3OKwsoFQ=;
        b=asGo9xEgfdl2CiWr1CKuEr9q1D49rnfKFVYlqEAk+lNeP5IbUvaQVzrkd1wacRzzVv
         d3IqeQZpDdZy2xuJ3XoreD4kSNkpYKG4wjXRvaIq+bHLYkNljeNbqI4s9doFHITBJysd
         8QeATM9NGAd3UkXOJccKiADlGxk94RHSaqJPQPFEuaOHlvAlJaNhmxlKX2mROGnPnFVP
         EUs1TE14dcUIN8mm1nwfRc/b+98uGrs6z/mHZLYiYXscB2vWKnW+yLtefW94f9lrZkz0
         wj9xuvyPabhhdXtOEzJ54qNgMry0s6O/1ayue3dDVKTUNlLnETq+eZ8JWsXvbZ/0eQpK
         IRrA==
X-Forwarded-Encrypted: i=1; AL+hErH34jTBBhwXwGp/c21A74wDWvXPd84OlyBxAl55u3gAOfBCAfBvHMiq5Vqsx93Hx91G80rKjrc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jFCIeBcooqyZP5p5RfTOUU3x8jBZ5TJdXG/3XzjA3MYg4Lf3q
	Wbjj5pxZ/clfHa4094ydA65sGXuQnpDYTnP5QO5d5P6/KAEj4HJ5VXZYdXYSEaIuMU+s3ljAn0j
	YWHflnCL2k+1sUf9lg0EuKGP2XVKsWEyyaL1HabAugkIm+pvKWrCMbDltfiPh/7GlWBVOrvoxjy
	ROt/2yw4vk
X-Gm-Gg: AZFdTZdB1hvQqVPl6R+NO3yJ1j0z3HhWS54FpXlMpojYjKFhgf4uhdnloSjY+YVS9Y2
	+9P9fQTRwcZmBVPw/mDz0WJ8Wohr7v/zEoquqF42kyuNd0Zkp7LAH3emis3coD/SuK87wvCtFbi
	4tXliahQSMpa3fSs7IEmYmq7kgEddENTEyCTUD7VvAZU023BZ1bdgj6N3LeDol3WlUJgD64PXmu
	xZE2VLHx8Rbale8xbJOUsJ1cpwcZ5565u6Pohwj4O1f3gJHufSYlbOgBdeIKHB3Z8IqR7Qf1R+K
	FOshtS7wGrgDqZMhgMVpYtsmicdYozsLINDhZMRJf2kREvDWPxlYM0SiIVK/eOhd6hDc/pQ9zfP
	wLcuDCT+MmTAj9zMt4D4fWR9Su6pimvzJ5nTyWuUEbbXQswYSkGrc4yXITVw+6qY=
X-Received: by 2002:a05:701a:845a:20b0:189:d6bf:7eaa with SMTP id a92af1059eb24-1b5d70e16c8mr14562334c88.16.1796748444731;
        Tue, 08 Dec 2026 08:47:24 -0800 (PST)
X-Received: by 2002:a05:701a:845a:20b0:189:d6bf:7eaa with SMTP id a92af1059eb24-1b5d70e16c8mr14562299c88.16.1796748443878;
        Tue, 08 Dec 2026 08:47:23 -0800 (PST)
Received: from [127.0.0.1] ([103.2.246.231])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm43770170c88.15.2026.12.08.08.47.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:47:23 -0800 (PST)
From: Kenta Akagi <kenta.akagi@linecorp.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
        gerencia@idkmanager.com, mlombard@arkamax.eu,
        Kenta Akagi <kenta.akagi@linecorp.com>, stable@vger.kernel.org
Subject: [PATCH v3 1/2] nvmet-tcp: fix stale comment on NVMET_TCP_MAXH2CDATA
Date: Wed,  9 Dec 2026 01:47:12 +0900
Message-ID: <20261208164713.9536-1-kenta.akagi@linecorp.com>
X-Mailer: git-send-email 2.56.1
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
X-MailControl-OutInfo: MTc5Njc0ODQ2MjpGUEtleTEucHJpdjpEXLybARgrDDjsdcH4F+hFiRfKvI2hKGRHJEjhZkQVp8StrUfx8NaTJxg7ukzkCfFio3mUEesyzzAVfrS94PtqVrHognHy2+uqkYo6eGl8HPt0ZG1P9IHUWlAM3ToegVsBs6L0qC36gLEuPxRFHHjbQb5pqf2+9u0lo0uO4Ma9TMlAQ48GhEFOh1Kcw3FC5ZFFXRX6/KiGRX1vSgOSnN9/tQR6tONfhUN9ulJF/hjsjC1b8ct6uAS2g14SDkdnSVxstA3OeQe5e1N/Zn4ym3ERybA0HMHn8xlMORIwYroZ6OZghAA0OL24Zu7jCU1yzSd4iZheP+Il52+iqev5q9M4
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 74.125.82.198
X-Mailcontrol-Refers-To: 6B8GlYDt3983586
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=from:to:cc:subject:date:message-id:mime-version:content-transfer-encoding; s=fpkey82084-1; bh=LpPB1S9l81dvDWwVeG8m58m8x1lJaj88ZPc3OKwsoFQ=; b=Q5B5T1BQElHgpv4MShTF0GXVbdgmvvwURtXfZwja2IIfPFkwA+yUCdB8kv5kiAn75zfi/3tmQ9CMFR0lvVXzrw85w1KyAGAfBif33oBcicy2Xc2I8aEUM8wbxttwSEy3KyH/cFcmHhAB4vNAhRU9W0UCVU0d0pGUVt3BDciCwLUHPacrA+dSGpm1ZyIDT+d9BS+e/OPYiNJY4nhGdLZNlxOdnfeGglEc15h0dFkW0yMn/dvj0U5XeM2lkP/cYpMW94bcax1Zl/RzFR7wtAb3PM6344f8jjWDgrcIL37ejPKmPLfquCXM5EjldVh1D86oXcSH6oqlX5RhRPHLFbVkmQ==

The constant is 0x400000, 4 MiB, but the comment next to it said 16M.
Use SZ_4M instead of a value and a comment that can drift out of sync
with each other.

The limit is unchanged at 4 MiB.

Cc: stable@vger.kernel.org
Link: http://patch.msgid.link/179013720383.9364.11263428288753603011@idkmanager.com
Suggested-by: Alfonso Kuen <gerencia@idkmanager.com>
Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
Reviewed-by: Alfonso Kuen <gerencia@idkmanager.com>
---
v2: https://lore.kernel.org/linux-nvme/20261207102116.70518-1-kenta.akagi@linecorp.com/
Changes from v2:
- keep the "arbitrary limit" part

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
index 8a2e0e056131..3a6ac459c583 100644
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
+#define NVMET_TCP_MAXH2CDATA		SZ_4M /* arbitrary limit */
 #define NVMET_TCP_BACKLOG 128
 
 static int param_store_val(const char *str, int *val, int min, int max)
-- 
2.56.1



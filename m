Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379585;
	b=Dg+IWarQIKU5aQOm0HNs471hcYAFicOwQ3lcT6cl5nPGfh7YaTX5hXvasUYSmpXKIEUa
	 n0nIyKb7Z6BB+Zdn6IBRMmogU4C7Pom+4shXgnW6kn2W9zbe48SJ0aewMUdf9CyxlU6xN
	 OPdN3sklQQx+9qQLdWCKTznf4NMpxs4vxx3hKrJPF9UthqSq8J/An+n+R9+Gq90UcwCNF
	 xcJgikkSKSXPCkmiBfFqf/3uHKZZnjwEsl6NKtuhJAjSNR9cqUBqEjcLFPnie2c8M2pYb
	 pprQXppg99mYfkkBU7mZjx6iBzp7f+pw2/tu5zwGTdFo4tub+4o/bDKOi0ckWAR/K1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dPDWQyMOWnyng2zpGwFcDv+FNDEhiO+TtcEkuUQSW3U=;
	b=3lcshBcTF3Mibn9OESu4KzTCMHyOrYGjr8kDqoPTY9QapvjPaMHHnJkGz+2GhgdZYUEu
	 l0IDmDjfljZ+lNduTsS4LGN/IPdOQpvfHoIeBVk6j+yUjpM79UIbbGAmksJhcOUXABWcR
	 OTk9TwpTwsybBKKbp7ZkOEJCjOlZUu7DyQlfw4HKrnh6WsjHNiA7s4OVbJ1YlxDyJxgmM
	 Ju3V7/49MSr6+v3m2zkufaMWhMdNxCUzRR+GFUGXKN2xUMhEDgltzL+FBrPI/iC8iuuAX
	 9nY0VpaRuN1yQZzwUX9xz2KGjIwH8gDbiv4eEnG1Zjzsp4iUSaW+jpJm3Gb2AMDwJMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVJCXVHg;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14B8606A31F
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 13:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E14B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVJCXVHg
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bba839b6caso605568a91.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 05:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798379584; x=1798984384; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dPDWQyMOWnyng2zpGwFcDv+FNDEhiO+TtcEkuUQSW3U=;
        b=yVJCXVHgdNUG0SoSx0e1SmBsdaOoJTcX4onQMOzdM+oCRInSnttNEiYbedrFPJet4X
         i+gmeNs5N5V4esXE4U2OU6a2PrE9/faU89uIktzzKxDhnlA9L+qsFxdEFC50TevahS/p
         LDLS7iq8iEpiouQrHHJSojGjmFUezYJ9MPlqwIjRFHAflsHIj9UJWabwSgxJfo2kPDiK
         eKobOo63OoO42bScd2zbWLFEGpDTMTmTnZG0BlbpSVHq7ypmb3lm8DfmS73pCiivW+3T
         /qREU89WCsjMmhrajYmORUdswuG0gDbN4UdO2iCui49Xxz+oXoLLZGXhHK2e9lWbuSSw
         NKfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798379584; x=1798984384;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dPDWQyMOWnyng2zpGwFcDv+FNDEhiO+TtcEkuUQSW3U=;
        b=P9QII8B2+9LYNaUX+gSUzkjMTUE0IjQ+ZQvnilq30RYe5Ji5w91ppnR+tcreXZ4O++
         s2K9JGV2HklYQdfyFfgzX15rjnoBxtdLdTcAkJ9ZJncyenLDPqJNOTTLiz2hFUbZzSRQ
         JC8VDE9Y3STZE9cDhcKEQwE2dSocQBFuAoq0pzWmBNK2Zoy2sLr8YqNDm1cInnk0IDMq
         UpGKIdReHyUDrDTAV7cnVqZY5x7eob9cU3zYeOLcYVKmAbh3OU8IRcU5Od8NXp7uVEfG
         oPVpKSZl3+RFKNWIo0JuTg0TUAqYNM9RQqIznTHQ8dt2mrbK5mO/qVhkBLFO2V0SbuXG
         JDiw==
X-Forwarded-Encrypted: i=1; AL+hErG9Raias5bz+5II+AtAqOdF+ZVjVcSk4oggNf4II5s0Hvog65byNcM7b5hKi2Yz3/whEYgGc+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhObZ/IxAHgF0wwHnTS+zm8RArU28JljF3ExaUWJaUWFW3W1w+
	OI1nNHGVTv8uBohHYB/9b+NnXLnjXRGBn80DlYgGYXCHS4o+cpLY+s13
X-Gm-Gg: AZFdTZcVNvhMg7+wpQVsK0031hqZsTwah/qkm6YhiU0+dAdxkRjTmtcafVd+MhUM2zh
	eTs4U14GOxeDD/FoptASFomhdDn49BcpSNbs23sexTTmsuw5MZleu0z4F/yBz0fw19nzTbLmXAo
	ErjYkeHU2qFbsr/5CQSV8FDySpCjSdirEdzL19xWrwPHk6N7HLPZBJozcgbC297RIeoHVfCnfT7
	wENes+9+WJIPYdQZ27jUDG/GqPhrpR4QWxp4bcw8EzzXwcLfwbOLQVIqQPAiot3JHnP3qeVQQlb
	LGHilUUE4lzb16PmTuxu65hVYnqDI0B5zyzy5LIG7dfVZpBGIb4QZRwIUrdDPdlicGwp1FBU+Md
	1wqr152I9Wx2yk5FlQr7LPm/jtZgxK1MtK4xoTxoQ/Z1tkqMuQMv9RGHGlj1bXvywOBz6hOW6T3
	06R2IoyCfSud62Y8UCpea2c8MAZYF7IO7WiWjRisFNwEHoExltZ0uRgWhFzMypVNNNs/5f3UUuG
	H7bdTKYLaYRDqxSXuIxngJ3yC7xA4/t1uTa2ap2ojYx4u4zM97x+TdqaQ7pkfIRK3R6YCLKbzTe
	suF6T0MI0lQrOf/QToDZ9gBjpqDtjfvR6JhfQz8anV2PE1+o/RmERIXe5paVItYQ5K47qZ+kQ8i
	Wfg==
X-Received: by 2002:a17:90b:3c02:b0:3bb:7067:14ba with SMTP id 98e67ed59e1d1-3bbbadf4261mr23016861a91.0.1798379584127;
        Sun, 27 Dec 2026 05:53:04 -0800 (PST)
Received: from [10.142.229.87] ([101.82.142.16])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm36047043a91.15.2026.12.27.05.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:53:03 -0800 (PST)
From: Anfernee Cao <anferneemelokc5@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, syzbot+f18b93e4d877e6a4cae8@syzkaller.appspotmail.com
Subject: [PATCH] media: dvb-frontend: fix double put of dvb_device on failed open
Date: Sun, 27 Dec 2026 21:52:52 +0800
Message-ID: <179837957219.61024.16630601865365822876@gmail.com>
In-Reply-To: <6b309af9.cb0b2b3a.6cf20.006b.GAE@google.com>
References: <6b309af9.cb0b2b3a.6cf20.006b.GAE@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

When __dvb_frontend_open() fails after dvb_generic_open() succeeded, it
calls dvb_generic_release() to restore the readers, writers and users
counters. That helper also calls dvb_device_put(), but dvb_device_open()
already drops the reference it took when ->open() returns an error.

Each failed O_RDWR open therefore drops two references instead of one.
Repeated failed opens, for example when dvb_frontend_start() returns
-EINTR, can drive the refcount to zero and free the dvb_device while it
is still reachable through dvb_minors[] and fepriv->dvbdev, leading to a
use-after-free.

Restore the counters in the error path without calling
dvb_device_put(); leave dropping the reference to dvb_device_open().

Fixes: a2dd235df435 ("media: dvbdev: drop refcount on error path in dvb_device_open()")
Reported-by: syzbot+f18b93e4d877e6a4cae8@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f18b93e4d877e6a4cae8
Cc: stable@vger.kernel.org # v6.8+
Signed-off-by: Anfernee Cao <anferneemelokc5@gmail.com>
---
 drivers/media/dvb-core/dvb_frontend.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/media/dvb-core/dvb_frontend.c b/drivers/media/dvb-core/dvb_frontend.c
index 0286da57f382..427c52b825c7 100644
--- a/drivers/media/dvb-core/dvb_frontend.c
+++ b/drivers/media/dvb-core/dvb_frontend.c
@@ -2834,7 +2834,15 @@ static int __dvb_frontend_open(struct inode *inode, struct file *file)
 	mutex_unlock(&fe->dvb->mdev_lock);
 err2:
 #endif
-	dvb_generic_release(inode, file);
+	/*
+	 * Undo dvb_generic_open() without dropping the dvb_device reference;
+	 * dvb_device_open() drops it when open fails.
+	 */
+	if ((file->f_flags & O_ACCMODE) == O_RDONLY)
+		dvbdev->readers++;
+	else
+		dvbdev->writers++;
+	dvbdev->users++;
 err1:
 	if (dvbdev->users == -1 && fe->ops.ts_bus_ctrl)
 		fe->ops.ts_bus_ctrl(fe, 0);
-- 
2.34.1


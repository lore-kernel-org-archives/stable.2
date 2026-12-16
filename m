Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428688;
	b=IuA8ElmVOsMyi8Dy4Gtx4JQWEe4kZ9eDCWK06ZkLjTpwxsgQeXlST7Oz0L1SX6EUlRtZ
	 EIzICMkNZIWfrkdA0eXpxbZeouhAqQA7fZQCcHxXVwHc4bgOp2dknusOmltqD8kxZrbHF
	 s3POjPzkelNYd26UlLFptYBmMUkAsP7baFpAsOROEQYMVdTxftl9gB+SG9MLBx6MYVoTP
	 70RbbAKgzP5Es/4fo+nTMNXnkGwFFTYxAHI0xEGKFZ4wldkTGonAbmEtYxKEYVOJVnNpo
	 17imuMK8oIJn2u1FnM8STsTe6fZFEKzx54bJN68uliJhaMNhh6xG7LN8z2eOhxPQrcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KwQhLQajoGQE0MMcVRhOpIkbJpXOjEPVEuBZ+vJnwVY=;
	b=AoPIpZY2YejoLn/Mu8LgyaY6rdXEL+MXX0YEJHFAt30rTxfB0P07NqM52s+BnXx8x2QC
	 qNM56zlTqI129wNka7qCcHfMuuDaRtSX4+/Ggk3eSaqV1CF9smEviV/EB+FtBJ7dM+mDI
	 xV8BQJojnK5o335mLDhUQymGneu6qJEPGsqTif04nzMKueTXwL7MB/5Lj29oFi1tdh/bS
	 ozPycGt1QsRWAwrNp0ZccPAMutmIuOJdh5SPM7Hma/geTjy2CvyjNEKLzPjQWzbgfkpRy
	 lUhf2q0YFMZ7VU+6cgVWf6Sua/Y746mHtIHr/P9flT+8bwUEarmdAISy3flycA0ovaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmUvekFe;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BE6606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4BE6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmUvekFe
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so1108046b3a.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 05:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797428687; x=1798033487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KwQhLQajoGQE0MMcVRhOpIkbJpXOjEPVEuBZ+vJnwVY=;
        b=GmUvekFeLSNI/cJ5CtUmO4yR+sZw0+YJEwSIdVcUcpzuP4IdRSDO4w5IlQRrBUvcHc
         mDThNc3O/XV7Ojwz7Ze+8r5KOSBTMu3NthkIc/0igUFb7QP0S5bLvVsrqnzDVSrH2c65
         l3pP912Rtpy0PZNXMmHZgcO9sj7nUEG76FyJGdNmPclLkgP6XhQ5Xr9iC7iNvX4psuN9
         6k1tMnkuOejTpg8IIO4qcsXGnZOCl6LE72C2js171uMOve4l8CbjwE3OSgujx37BZ0fF
         8M9Y3NFvtHEPDxyIwcAnCp7k7Fk0MwiCTtjhSonJcLZydTNg5uqyQySnOOffJjVYH2s4
         xXlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428687; x=1798033487;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KwQhLQajoGQE0MMcVRhOpIkbJpXOjEPVEuBZ+vJnwVY=;
        b=zImSYXGVhDehCjjLBusXsMMQcCFKCedOC0QEDJSVZgjyMMv+P5WSRzHaip/0GtmcAB
         gJLmJQ21JgaWwFz3sSZBvBk3LDOJwk0sNDThzcNV7kiqvGZb1hMdlXZX0gyE6X7Ycr0t
         /HNjG7wbfDDv7m+gfVSUdV+iOLc/vXpDgbEx3l/rpx34nElJe/3XxYm1IsBsyTK++WxD
         ujytj8qMNQ+WLj3bJ+9KiJCCe0O3h5e8eJk1JHrKVRCYSh4T8gvRid+xAM4Egk0JYW7I
         FFWo058NPUfm7/JHjFo6obEUD7TvrClrLeAU15Q0geDodGwRS3mcjhhb5RyNqb1c5RxK
         uBPg==
X-Forwarded-Encrypted: i=1; AL+hErED7IJSpwCNUWKiif6vobPy5ztxp0b40hQRQhJPdDaCz43SCmfXlXGPyWytFXDrAELoGC2A/3c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiqkbcqsU7Z+4nU9zH3qOvIWBWZp1ff+IrJxg4ljWkGP6ZH16p
	XkLuViKQBUhaVzzpYlcSuHbwalAcikWm8KPMEXklBhCyNYirM9ufWkXB
X-Gm-Gg: AZFdTZf5sgHLRyzEVol6/zPTDlDrcHEd2XFtH+HOmsLgLdXFATXSDLLYzzjK1lwbifS
	MBwq1cUxkXDjPCMxC5ZdIz0Ha/T/Q2jD81QfxypZtJJrOFDXh16cynuiLen4kWOo6tYqjJz4pMU
	l0Uns/WU2vmOzXlva7eOvrXjOMz3Oh3vZidRvPisK/0f2WKBlDwyBbbRLwHfVVJgYT7parFF8hg
	3bE1zD2FvXKCkFvdmaed01t86YhEkjec3qIwYJoLI52Gg3tds/+D5idpmYwNKtS2/yfMC8d0Yqx
	djow8jj2qoiUkdfsQ3U38aYzw1MbRqajV/YY7/vDc1iWpItdtcYveAhYmtc3g9tPjHyjmQ2uoXL
	2Y8sCZm+Ughd41jy6s08tvE/mTwgpRGf3u4jljdfYZmzlDnkxCqPMdmjDxCl2ruXFgOltOR9zRl
	EpVJW3DtScwtnZ8rH8KfgqzGoJ0/6ObeGAyti6RklGaSmFmXOcAD/DqrpGG21OCPK5iZFP/LxT+
	R0of/YkBpFkX3fibHKfA25Fqgd7W74l9mK93B6ZunGCm2mi3qQ0TJCWdi7mtUKCPgydHMXCouVD
	rye7LEkYmHvthUxJLSCt7YbLVIIqXWFn
X-Received: by 2002:a05:6a00:400e:b0:8df:f053:7233 with SMTP id d2e1a72fcca58-8f0a2b66726mr1924933b3a.54.1797428686818;
        Wed, 16 Dec 2026 05:44:46 -0800 (PST)
Received: from localhost ([2001:67c:1562:8007::aac:4468])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab74110sm5178335b3a.57.2026.12.16.05.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:44:46 -0800 (PST)
From: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andrei Kuchynski <akuchynski@chromium.org>
Cc: Benson Leung <bleung@chromium.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>,
	Jacob Riff <jacob@riff.dk>,
	Johan Hovold <johan@kernel.org>,
	linux-usb@vger.kernel.org,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	stable@vger.kernel.org
Subject: [PATCH v5] usb: typec: ucsi: Fix deadlock between port unregistration and DP altmode work
Date: Wed, 16 Dec 2026 21:44:37 +0800
Message-ID: <20261216134437.2156407-1-acelan@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216045006.2076332-1-acelan@gmail.com>
References: <20261216045006.2076332-1-acelan@gmail.com>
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

From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>

Since commit 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and
ordering in port unregistration"), ucsi_unregister_port() holds
con->lock while it unregisters the partner and its alternate modes.
Unregistering the DisplayPort partner altmode ends in dp_altmode_remove(),
which does cancel_work_sync(&dp->work).

If dp->work is running at that point, it is waiting in
ucsi_displayport_enter() -> ucsi_con_mutex_lock(). That helper only gives
up when the connector reports disconnected. With a monitor still
attached the connector stays connected, so the work spins on
mutex_trylock()/msleep(20) forever and cancel_work_sync() never returns:

  INFO: task kworker/u98:3:351 blocked for more than 368 seconds.
  Workqueue: events_dfl_long ucsi_init_work [typec_ucsi]
   cancel_work_sync
   dp_altmode_remove
   device_release_driver
   device_del
   typec_unregister_altmode
   ucsi_unregister_altmodes
   ucsi_unregister_partner
   ucsi_unregister_port
   ucsi_init
   ucsi_init_work

The altmode work itself does not show up in the hung task report
because the trylock/msleep loop keeps scheduling.

This is hit when ucsi_init() fails after the ports were registered (for
example on a PPM command timeout) with a DP sink connected. The stuck
worker also holds the device lock, so a later poweroff hangs in
device_shutdown().

Clear the cached UCSI_CONSTAT_CONNECTED bit in ucsi_unregister_port()
before tearing down the partner, so ucsi_con_mutex_lock() sees the
connector as disconnected, the altmode work bails out and
cancel_work_sync() can complete. ucsi_con_mutex_lock() reads the bit
without holding con->lock, so use test_bit() there to pair with the
atomic clear_bit().

UCSI_DECLARE_BITFIELD() expands to an unparenthesized compound literal
whose initializer contains commas, so its .offset cannot be passed as
an argument to test_bit() or to clear_bit() on architectures where that
is a macro. Wrap the expansion in parentheses.

Fixes: 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and ordering in port unregistration")
Suggested-by: Andrei Kuchynski <akuchynski@chromium.org>
Cc: stable@vger.kernel.org
Reviewed-by: Andrei Kuchynski <akuchynski@chromium.org>
Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>
---
v5: Parenthesize the UCSI_DECLARE_BITFIELD() expansion; v4 failed to
    build because the compound literal's commas split the test_bit()
    and clear_bit() macro arguments (reported by Sashiko AI review).
    Kept the Reviewed-by tags from Andrei (v3) and Heikki (v4); the
    only change is this mechanical build fix.
v4: Use test_bit() instead of UCSI_CONSTAT() in ucsi_con_mutex_lock()
    to pair with the atomic clear_bit() and avoid a KCSAN data race,
    as suggested by Heikki Krogerus.
    Carried Andrei's Reviewed-by from v3; the change is limited to
    the reader side of the same approach.
v3: Removed the comment from the code, since the commit message is detailed enough.
v2: Drop the new 'unregistering' flag; clear the cached
    UCSI_CONSTAT_CONNECTED bit in ucsi_unregister_port() instead,
    as suggested by Andrei Kuchynski.
---
 drivers/usb/typec/ucsi/ucsi.c | 3 ++-
 drivers/usb/typec/ucsi/ucsi.h | 4 ++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index e117bd7a1e61..a5532ea87922 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2031,6 +2031,7 @@ static void ucsi_unregister_port(struct ucsi_connector *con)
 
 	if (con->wq) {
 		mutex_lock(&con->lock);
+		clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);
 		ucsi_unregister_partner(con);
 		/*
 		 * queue delayed items immediately so they can execute
@@ -2358,7 +2359,7 @@ bool ucsi_con_mutex_lock(struct ucsi_connector *con)
 
 	while (connected && !mutex_locked) {
 		mutex_locked = mutex_trylock(&con->lock) != 0;
-		connected = UCSI_CONSTAT(con, CONNECTED);
+		connected = test_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);
 		if (connected && !mutex_locked)
 			msleep(20);
 	}
diff --git a/drivers/usb/typec/ucsi/ucsi.h b/drivers/usb/typec/ucsi/ucsi.h
index 7dfebe17558b..15b5aea6edd3 100644
--- a/drivers/usb/typec/ucsi/ucsi.h
+++ b/drivers/usb/typec/ucsi/ucsi.h
@@ -414,11 +414,11 @@ struct ucsi_cable_property {
 	  UCSI_DECLARE_BITFIELD(UCSI_VERSION_3_0, (_offset_), (_size_))
 
 #define UCSI_DECLARE_BITFIELD(_ver_, _offset_, _size_)			\
-(struct ucsi_bitfield) {						\
+((struct ucsi_bitfield) {						\
 	.version = _ver_,						\
 	.offset = _offset_,						\
 	.size = _size_,							\
-}
+})
 
 struct ucsi_bitfield {
 	const u16 version;
-- 
2.53.0


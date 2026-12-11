Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985805;
	b=mhNEDdzaRlvvdwz9tIo0cX1oot1LbFIkH4F0i0LwFjq7SGhsU+M1pWk4+o/2Mtr5p/DJ
	 i9H5mPG+sEyvnz3EHfbSmquR0A4gmGlIGBUy4S3H5jw9/buf39NSj+XCA5lCGlo3JCybd
	 TYNZZpcL55RN8CYw97QvLywRwTZowqdZg3Y5PN4bV3KL+SHsM7zMkjz0akrN1SFO7cFdC
	 YNhrijgUGda4SBVga1QgzWvnLeYqmmK+s/JGbZys1OrbzrPMTL8lSfjgiq8mRgTvUMhqk
	 J32Rm7L2D9NJvHSO9bi7itbQ7St4J6LnlZZ89E5gvE5CTG80UDEIVYGMtHqaG/VREIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HtJg1NRmawlVIW7+0CT8FdoYiCOLegbPj0Wh7zSD1Ww=;
	b=WSzEBqaQ/FvMaO9SOvWO7aMcp2hbB5I1rEZEBpWG7NKqglPIlKuH55DdAbOmG6PQJORM
	 yd2vUC1k510vJ5qwnhAkul3Yuke0tu2TzO0ke5BU7aig0vXTGuapVn8LDLeSQPF3iF4eU
	 kxLtg3iOkeH6+4qshY6H+XNwCHXJtOeXg+mD954H9ZpststDCRt2DL9XewBk+4y/haeEa
	 GSUa9u54/nGET9G4YVlkCtQLE3EG0Q3zzEZuhbAHHx2M+VYsdln+cEyVoPmB11lwHuIyB
	 fZXBFV+B3eJAniga0sZS6lWnK5x12AWMW2HHgH6bHsgwAVQDgfwwGOkl84/dZ93ka7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1Qej1jN;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3338606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3338606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1Qej1jN
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so564564a12.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 02:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985804; x=1797590604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HtJg1NRmawlVIW7+0CT8FdoYiCOLegbPj0Wh7zSD1Ww=;
        b=s1Qej1jNRGzCCe9Xgf3xV4dtebPrljZe2QLeb3GFLsNX3ZkbQOHxmEWKYi2KGwM+nz
         6INBm4JqbGmgiVM73Kx9tGADvffnTeIWi/5NDMuMs0YACg8HypamcYrUN2NlBgnLvlJo
         jm2OZ2981n1jFoUqd8frlvhfVNSPjkCzguSlWyLHF4JuctLPCdnIA6glZvNR0O0ycsTg
         N4/S7zPkwEosmeNdpFKLmRXFtWy5U5OSCb7tA/nNgJv0TJ+FGyF+0uZyieCo9/1GxXWI
         Y2mG7oSD4qpxAuzmJB5yqNiwmnVykFR4ixzH40JW1UDrMFB79z8O04xhLSfIxf11Zt+w
         sxTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985804; x=1797590604;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HtJg1NRmawlVIW7+0CT8FdoYiCOLegbPj0Wh7zSD1Ww=;
        b=fT/Ef4ZtfrI8a9mYl7eSdYjSXxmBbhIniT1sKkY+g8GXbU8GAxiEeH+GA/bCrIo+Qu
         evF9KTNLULXfovYFqgSnO7o473c1hwWIXsmsDRRyGiqrN+esmUmYWNUDqUvL21mx0zXa
         bTDMrX2AEeZNg/pjJezO4i/cDWE2Qbbgeij9nkrktFKqmQAD72hbwo3b7J6WWcmSSN/v
         WekOpIXDkyq3rgeliih2pe5uyIdhwCcdCR/PLNGeNDVo9M7/Vh/eKXkW4UK+2/3YiYyj
         6acTxibWSC+0YAdiwr9f5m0MZjS8/M2sQr1sgxdLTt+pUrQiRCfVOO8g35oNnlzLAv68
         JorQ==
X-Forwarded-Encrypted: i=1; AL+hErGmxr7Gntbt465VUbThvySJSnyXTFley+pD9yZ1mxjaxw+My9084mnnavIjHA+u8FtRNBEs6Ko=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNnMNvr5ezOCX1K0gqtE7rhX/UV55vzmEypM9wr3FlrJ5GZJlZ
	oug47gqdE00OyqB8C9p8Xl/EdcjS3EZ7+IbC5hIb7B+8pjbPTyi8aCN4
X-Gm-Gg: AZFdTZdWlbpCJCf0N5eAawTGlSmlKblQQ4jFLKdrv+J0+uQpbRv64VDv/KqNaoppJM/
	DqO1WWfzHsf7WiK+XHuezUO8jO1OMkTU8dFqjnvbr8ohrxyT/Pd/ng3xqcp7V2DLLBFh74XgroV
	XoyzYtlDlkaB6zuKBsZkGNe8DKLt5A+Q9J+q1VE69vfMjEEL5IUVPq/fEp8ZzAzsu6EkwrWwLsx
	rcGieTmlYyCj+GtZxLbBqWmk/+i4Z4bfxePmgzjCaN07cF5/Qc7q9grPJTt/2SDF83Mp0P6RrPW
	ZbW3t/m80DfIf5tRzCb4Qy5tVRJdus50ybvwFRLrnIrq85TAgFn3mZu/gjtHTYK2j65g1G7uDmH
	iG7LEnV35sPpLXrxCWwcPYSz27V4gi249hp54HEF2LKKKlLqf0JGMyWmJdK5dmsJDXovKWstd2X
	p48pMAB3Rav8nDngoDzjss7xrhJ9nVT8v9jOJ+fOWW+heylE5rOVGZp7pVxDXWlSabehn5fpokk
	Ttz/+bCF7OY/hLEfL9jCUzdsVdTrfLWNtTZPb1FmKB8BWPZd0b62tBtBhRQ4ccvzGztsxJggNH/
	eoCvE5sTPPJBdx9VXt9ns6QTR+bUMgVXo9NhrVEEYpe6Xm9PovSn2KA=
X-Received: by 2002:a17:90a:c2c7:b0:3ac:a521:95e with SMTP id 98e67ed59e1d1-3b8ba834ef7mr2068050a91.47.1796985804226;
        Fri, 11 Dec 2026 02:43:24 -0800 (PST)
Received: from localhost (220-135-95-34.hinet-ip.hinet.net. [220.135.95.34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cf6f5sm1559176a91.2.2026.12.11.02.43.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:43:23 -0800 (PST)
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
Subject: [PATCH v2] usb: typec: ucsi: Fix deadlock between port unregistration and DP altmode work
Date: Fri, 11 Dec 2026 18:43:18 +0800
Message-ID: <20261211104318.898570-1-acelan@gmail.com>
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
cancel_work_sync() can complete.

Fixes: 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and ordering in port unregistration")
Suggested-by: Andrei Kuchynski <akuchynski@chromium.org>
Cc: stable@vger.kernel.org
Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>
---
v2: Drop the new 'unregistering' flag; clear the cached
    UCSI_CONSTAT_CONNECTED bit in ucsi_unregister_port() instead,
    as suggested by Andrei Kuchynski.
---
 drivers/usb/typec/ucsi/ucsi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index cf5d3d2fd17a..ae53c4b0345d 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2030,6 +2030,13 @@ static void ucsi_unregister_port(struct ucsi_connector *con)
 
 	if (con->wq) {
 		mutex_lock(&con->lock);
+		/*
+		 * Clear the cached connected state so that the
+		 * ucsi_con_mutex_lock() callers (e.g. the DP altmode work)
+		 * give up instead of spinning while the partner teardown
+		 * below waits for them in cancel_work_sync().
+		 */
+		clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);
 		ucsi_unregister_partner(con);
 		/*
 		 * queue delayed items immediately so they can execute
-- 
2.53.0


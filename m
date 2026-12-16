Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396616;
	b=ayiqQcxvCkjy/UvYGUk1zHws/SD1cXVATnJbx6qsaNChjmfCCPf2dhd5Xx30CkePR+x/
	 MWYNzaycMPsVpHIUj/ekRtjDvXOD1sWgE1L+UItLHMFPFRSu9gN3Zg8Tsllh9yX/DwztL
	 lWLqQZ1TXFdDOfPswLGMnEZoTde8nOAfzqk6+cXEFZx8h2Em+rqM8r6hH4PNOKfS6PkgR
	 scfEJ3qPdpVQ2lC/zRD4FBWujPa5rqsR+IMHPF6Eu+XUiaJ6CHJzmJWYhoG0d8Ds5CZQ1
	 lcdvGJ1Oztu2QDIxBv/UtBMXNzLMNJdeALT/15YurT7PLXPyv4WaHTanSG1GozBR2Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8LmOVTn0bH7zpiaAUJ6hcx7psu4g23zWY6F7L2ebQs8=;
	b=pMyWt4VCHEcF8fIj5SLSx23A7IQJnqr+eWNLXetdLDa3FoVqkn/pAKtkq1uQUzUmJtXB
	 H+eEIrjlIiZOfYjiRbHRK/SBByvNZEsdz1aVn8SIOw71OsLNpTtollwonG2Huv1m/AjqS
	 9l6NBi8kPnJDgwGG00crKIp2WbBUXf4RqX1RjiVBpRhICRZgze5KXE/24qAOgALrSmDjb
	 kfYNlRyh/nbdJ+U1KK50jLyoFx7C7FqxyL34OqAlj8TFuRU/VYlIADJCZYs1JkX+ZzJMc
	 u5Ssv9P2pN59l1S5tSLlhg3myMGL9+Fr+j4cBvqhyVnpy+2+zzvjJJsXVJ1DYrVMxdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0OQhXxz;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BBE606A324
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 04:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01BBE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0OQhXxz
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so706760b3a.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797396615; x=1798001415; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8LmOVTn0bH7zpiaAUJ6hcx7psu4g23zWY6F7L2ebQs8=;
        b=J0OQhXxzD9ilWnPFSeaRiHbsDo3cnbiElJmZm10fwh/vHKhjwehA0T2MbZeb6O+csA
         z7RvVwUMoMQjjl5VIIdJ4FEcjUi3ksWGYSFcv1WbnKS2/kHjwcyKsr8P5GyV4T+SzO2J
         0k63k2OSBvpKVeCvtfJ76ODtUVd3DdgtvSr2g8mG4YAVGrGJvFChbZRYFoiTd1Ys23fZ
         Wt8V8nk0l0pwrppsRPKAv2oQjY0NZFMADNOqPcKlVgSnz/SQwtW0oPFRKI1tHGP/Ujpx
         cf/UVwt1hfgQChtzWGMOAb8zd034n+Fptj0AUXZT20gJNHOMaa1U07piMgSkg3lGYxJb
         G9jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797396615; x=1798001415;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8LmOVTn0bH7zpiaAUJ6hcx7psu4g23zWY6F7L2ebQs8=;
        b=P4dl+QpgyY1aPtz/a/BgYDFCZnh2DGupaGIES0+GPkIHqpGO5zVKax9LgGzYrnTSzs
         9R4B9Ix+HC9T91IzVZZboQeVVMOn4lsL8zIxGfjsLmglqM47CEhlrCB5LBKcWBfNYccw
         +gNh+Qh+B9MXNgIGCOxPHdaPSeEEGvHWfcruq+gG9aeVG/k4iPRM8fSGKBOHk92vfLcw
         5fWn8EdEhsexjB+XZGTblKbz6s9pqsb0HU9SzfxAvxrHFm5BOLsMklC5nZQ+/cuImy+8
         6iCHlKqppIK8dV7NwmqmZNuyfzZUdEqOTpzdlZczIvR1NfKPsArzfNhBrsIwK95CGoxH
         5Rzw==
X-Forwarded-Encrypted: i=1; AL+hErHuuPRZjsCQicbA53vw/laXii/kd+gtEGYPXOYOtMEA9UONDOF1AJa0stBJHtr7DjmLxIG9LKw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGYbrFkRoY6WqUOMQyq/L6Ipz74VCYCX1FtYrOHplTdACKjYvO
	/YnoYgQfDsandLdFp3DEnthk49bTkfTg4V5DTRdSC2KLPmhLac4F60+r
X-Gm-Gg: AZFdTZctPTIQMVxLw+WtX56MDUW5sRuNaQ6maRNaPOKCB0f1louCe33tLdPR1RTgm1I
	HYdwSJ/wAQfFlAG7fTo2PNnF3nx0OJJt6CSPBDBarGfCl8JwiQgqf52jYcQa8RiXhhFfrqRvVOr
	tgxSas6v7BhCTJMCpS8lme3lpqmCk6e97KN0RCUmddHPWB1RmBU8+BVnxYScKu2IcFbBNAh52mj
	UR5GxiE9E9Zt3PNCcEi9CoadQC+VuumSIjeVzP3Cy1o7rRhE2Ct357bSr6GqgJAXACLMmXOIqDb
	Ll/LehtgaCCXsIfH+qKlv5U7qk/jq54twA/Orq5xjOJernZRP4Dt9XPrj92QRWmr+zHMmE5dI+x
	XsyoDsJwkCNSZm+gKKN45bExZhJI7RGiRGNWGElrLpD5sJRiPLis4sHWPAfSUAuu3LK+q1QAIEE
	9f1v57yNTDX8ZIRhzuGswaRDPi3l3rH2WXNlOUpHrH6Awrcb7KRs6HhTEDCneqHhKDDh8QtAhFG
	eayWphVLI85bjYCK0niIJKWs6e0mORbMPkR6XVU40H92WDFLIhcBG0fFviF1dhfUUnTF3olSks1
	hSUu0s+dez1LmPo5V+mSqTXGQGe5pH+M
X-Received: by 2002:a17:90b:3ecd:b0:3b8:a67d:914f with SMTP id 98e67ed59e1d1-3b94619f8cbmr1401280a91.43.1797396615196;
        Tue, 15 Dec 2026 20:50:15 -0800 (PST)
Received: from localhost ([2001:67c:1562:8007::aac:4468])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm7253856a91.17.2026.12.15.20.50.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:50:14 -0800 (PST)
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
Subject: [PATCH v4] usb: typec: ucsi: Fix deadlock between port unregistration and DP altmode work
Date: Wed, 16 Dec 2026 12:50:06 +0800
Message-ID: <20261216045006.2076332-1-acelan@gmail.com>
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
cancel_work_sync() can complete. ucsi_con_mutex_lock() reads the bit
without holding con->lock, so use test_bit() there to pair with the
atomic clear_bit().

Fixes: 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and ordering in port unregistration")
Suggested-by: Andrei Kuchynski <akuchynski@chromium.org>
Cc: stable@vger.kernel.org
Reviewed-by: Andrei Kuchynski <akuchynski@chromium.org>
Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>
---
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
 1 file changed, 2 insertions(+), 1 deletion(-)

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
-- 
2.53.0


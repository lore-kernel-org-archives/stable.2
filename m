Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661266;
	b=m9g3njqsvPPP/R7bvuhm5cCQUe8amClJx8/7bwBv6fe8K86O3OTAW8/8FeS6uObKoXhU
	 yFE86qgWj0TtJVgA0AotcEB5kevApMckzQfriduBDSqSGiYHc4Q+zVT6nUFE/YvSr26TO
	 JtHcDUpXGzwK9ZGq/u6cO3DfCFMp/5vr1QxJ5XcZoVf0quCt/DjMAnXXO17R7QRcmhxjn
	 T8fhgOBdZcS+55o98jbXQ9qUKopltSYA2ZJGsW6VhiavNZbVf8sWKfTreFxgjTaBp4bOe
	 87SYuWKqer6etVSWcuIqh/dnCfog+kaVtUnme7cfy8PO21hjK/Rfv2AvobM3MNrQG+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m109FG90C4ktLWnHrRx5u6dVJff9nA3hBNgqvA1R8h0=;
	b=X8lEPPoyMCjPIbPIR22aQUfTSdK5/GnCLjZ2gzesAJefXXFGFbA+7DcpwtMjJzqVl59+
	 b3Z9mckZX/CF3LwQjn6JN2Vv3XixcBl3pCOHOuyUc9AHUPuZQr4zIHh3yyirj/Z9M2B0B
	 wqx5ptO3T2JZWmyfWHpZGi/Z+Z+yKo5LQTXX1qk8Jd7oowRLHhmMcmzyyJA+2WWOfbm4H
	 Wb8InFh+Hlud6pJSdRsZHAU25LrTIKDZHfZ0foZJFj45sUPpnaf0PEIhCSoDRJaaxvug5
	 nqBCI6V0stjBpsODjXxd+r+8euFp+vsdfBL94TtmmlQxeWgDC5bzLvzawVK1tEQ3YVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZlkAkTf;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CD9606A32D
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 06:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13CD9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZlkAkTf
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso812611b3a.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 22:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797661265; x=1798266065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m109FG90C4ktLWnHrRx5u6dVJff9nA3hBNgqvA1R8h0=;
        b=YZlkAkTfh/t46JKM6NsDFN1ssPpSRwhc/E19wYx86v8B48nAwCPuF9/668gmxIeXdj
         I31yw/mYq1b/2pwT/iq3N8sRdMy5In/hhrzdiMK87as5iI56atspUAZq7tiUxYOwUuWW
         WEu+asCvfcECizeVwKUpL8LUKif1keSyVSeN6ymXN4Polw2cVu/sJrI4HyYkVd/R6zze
         GLFFcEVtSs1fAhlyZ998kD+jsaJIvfH3BqptUzAVIaPA4Nwxgi47qWX5Bv6j32rLmHP2
         ImA3zZZXmos72FydbJ+/mdRKMnN70VjU+Q5Arj4X87w+Da7uWjB5t4LrEqML3uoEbgF5
         U7IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661265; x=1798266065;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m109FG90C4ktLWnHrRx5u6dVJff9nA3hBNgqvA1R8h0=;
        b=tSGueVC7TiaFMijXKmhW5bMRGVA88VZFHa5h+1I1rn8RFuxnbU3QZTze0DBqmHZvUn
         b5oi8Vdmb72VUX2yYTlMYsTifdYfV0DAK9ucuoM8kU5RFGuy+JR0hwSlr1+SHabPLDLy
         ACGdZ9DvOVGsuyq2rEKml4yjGta/y8Ci2oaDMErbidV8XBeLBRScsmJuHlez2770SXtg
         9meZUeIV4+Wi3WuTgJwsPTwE0v/adFNUwJUe9iSEvYO9PXirDuR4eUd8Sbrh6vDqGbLl
         YNC2SSvcEzwSus3LODMfxiOfE00TjqbuxIO15QuOkBPx/pxGnXtyxxCwxbt4lFu8LTKI
         6dUA==
X-Forwarded-Encrypted: i=1; AL+hErEKinUPPWmmSoLuaIA+Rjrfi17mlz5wHMHXW58PZ5k2Vic23thLTjdd1kle++k3O2UlvJCvhzY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4inXNvonehFpFh9yyx/Sd7Iyzbs3Wh24+H6M9rLs/901HA3jT
	r/F0LAr1CNxnpiYEPV43lwe1Ku2WTxFZgXcyGoMyhjkVJMd3tq3XAY43
X-Gm-Gg: AZFdTZd3dlUsXU0GqaJKihgR8htTD9z5p2WMgU6+r98mYnmm7dfbpgUVMoYCYP6Mjjm
	v9zDmcofBfajMWwkkcKoFVKW8+qcDbMP1pofRz/1miOsrP93kkeSBn0qKo7Osy31n60Y29YupRW
	Fd9dpPDb/9/UYAKNeaJOwAhgFM0pyDrqFAVSBCudRlJ5HPwWUgFYd5Vh/gg5q+pHnKGazdU56z0
	RCCMHmQRHzEjtBdHfPJhtuWtlVuNWdaf4x4nAQnvyk23dBdxTDL+JeRhGlPcKBWuaPSe9YhGswx
	EF1wVR5ONhDWJ4qL6sukdUoH1GR0HQg7qW1ZmDXg6vP9TTQm46fWmrhMCuRCc3ilkFGOcBM3UYb
	ndD3Kw6VemEwEDOdC/T8hhYW0f3rqdJ5oA7Romc4B1y/xkjyxfKF4khIsXwIteBgFh9cREPjfl7
	4lUS0JaYMIWng0PFtTxgAuy3Rho4gmN51g5dx5AEKfiknV1Lb8/9u2+qVF2Hb/anTEO5mzjaES/
	oLJuKDkBlIOS9ofAb9zI8vYp2ci9fbkbEVO0bGRsVJMD8Wn2LyAr8qpJfph3+Ovqnz2WI/gF/qa
	F3Zegx0ETXQ2HAwyRsio9hDvD4w5YSNxXLKAgZ8lyhxFt1a/bR7qC9hTesgv6fhVCNi04juMMA0
	G
X-Received: by 2002:a05:6a00:9511:b0:8b7:6ffa:f201 with SMTP id d2e1a72fcca58-8f240b8e872mr1161205b3a.29.1797661265233;
        Fri, 18 Dec 2026 22:21:05 -0800 (PST)
Received: from localhost (220-135-95-34.hinet-ip.hinet.net. [220.135.95.34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm507426b3a.21.2026.12.18.22.21.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:21:04 -0800 (PST)
From: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Amber Kao <amber.kao@ite.com.tw>,
	Jeson Yang <jeson.yang@ite.com.tw>,
	Yaode Fang <Yaode.Fang@ite.com.tw>
Cc: Andrei Kuchynski <akuchynski@chromium.org>,
	Benson Leung <bleung@chromium.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>,
	Jacob Riff <jacob@riff.dk>,
	Johan Hovold <johan@kernel.org>,
	Pooja Katiyar <pooja.katiyar@intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-usb@vger.kernel.org,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 1/2] usb: typec: ucsi: stop connector change dispatch before unregistering ports
Date: Sat, 19 Dec 2026 14:20:50 +0800
Message-ID: <20261219062051.2858761-1-acelan@gmail.com>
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

ucsi_unregister() disables notifications with a fire-and-forget
async_control() and then, for each connector, cancels con->work,
unregisters the port (draining and destroying con->wq), and finally
frees ucsi->connector.  ucsi->ntfy keeps UCSI_ENABLE_NTFY_CONNECTOR_CHANGE
set throughout, so a connector change notification delivered before
the disable takes effect still makes ucsi_connector_change() queue
con->work.  If that happens after cancel_work_sync() for the target
connector, ucsi_handle_connector_change() runs against a port being
torn down and, once ucsi->connector is freed, takes con->lock in freed
memory:

  CPU0                              CPU1
  ucsi_unregister()
    async_control(disable ntfy)
    cancel_work_sync(&con->work)    <backend notification handler>
    ucsi_unregister_port(con)         ucsi_notify_common(cci)
                                        ucsi_connector_change()
                                          schedule_work(&con->work)
    kfree(ucsi->connector)
                                    ucsi_handle_connector_change()
                                      mutex_lock(&con->lock)  <-- UAF

Clear ucsi->ntfy before cancelling the connector work, so that
ucsi_connector_change() ignores the event like it already does before
the Connector Change notification is enabled.

Do it under ppm_lock.  Every command the UCSI core sends runs under
that lock, and ucsi_notify_common() dispatches a connector change before
it completes the command, so a connector change reported with the
completion of a command in flight is queued before the work is
cancelled below.  This also stops the disable command from overwriting
CONTROL in the middle of a running command.

Backend notification handlers do not take ppm_lock, so a handler that
already passed the check can still queue the work.  This patch only
narrows that window; closing it needs the backend to quiesce its
notification source before ucsi_unregister().

Clearing ucsi->ntfy also matters when the same ucsi is registered
again (ucsi_glink after a PD restart, ucsi_ccg after a firmware update):
until ucsi_init() enables the notifications again, an early connector
change is ignored instead of indexing the ucsi->connector array freed by
ucsi_unregister().

Fixes: 74ce3e412748 ("usb: typec: ucsi: Optimise ucsi_unregister()")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/linux-usb/sashiko-outbox-269739@kernel.org/
Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 863cd6f0fccd..fa8d5a2d6e1a 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -1583,8 +1583,8 @@ void ucsi_connector_change(struct ucsi *ucsi, u8 num)
 {
 	struct ucsi_connector *con;
 
-	if (!(ucsi->ntfy & UCSI_ENABLE_NTFY_CONNECTOR_CHANGE)) {
-		dev_dbg(ucsi->dev, "Early connector change event\n");
+	if (!(READ_ONCE(ucsi->ntfy) & UCSI_ENABLE_NTFY_CONNECTOR_CHANGE)) {
+		dev_dbg(ucsi->dev, "Early or late connector change event\n");
 		return;
 	}
 
@@ -2178,7 +2178,7 @@ static int ucsi_init(struct ucsi *ucsi)
 	if (ret < 0)
 		goto err_unregister;
 
-	ucsi->ntfy = ntfy;
+	WRITE_ONCE(ucsi->ntfy, ntfy);
 
 	mutex_lock(&ucsi->ppm_lock);
 	ret = ucsi->ops->read_cci(ucsi, &cci);
@@ -2467,8 +2467,11 @@ void ucsi_unregister(struct ucsi *ucsi)
 
 	ucsi_debugfs_unregister(ucsi);
 
-	/* Disable notifications */
+	/* Disable notifications and stop connector change dispatch */
+	mutex_lock(&ucsi->ppm_lock);
+	WRITE_ONCE(ucsi->ntfy, 0);
 	ucsi->ops->async_control(ucsi, cmd);
+	mutex_unlock(&ucsi->ppm_lock);
 
 	if (!ucsi->connector)
 		return;
-- 
2.53.0


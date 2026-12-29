Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798538959;
	b=VBahLzDdelKoAtQ7jsAElQncHPW3u/sJ3XPm6zqd8WEzvWKsBe6xL94rji7CTBrqc2Zp
	 n03DxlqS2C4vKRuXJXzn/mjKT1XuUAPlF6oB4hwgQx87DQqvxmHqmAd/NoRcoVv+7SfRJ
	 AYU9NcJG4uVvK2X+l3EY7SlDLZpvbfxiyw3bvYkwNnRA/d0GYLmbnWnM5Ey0BvqTTPNzG
	 CEDH9zpkP9dJ1DoP78sEqJ+z6nypJniaWNuzXRPx9XbfCOvmgLQPZc4+irQsv6E6M5vrI
	 p/u/aBe/3I+mjfJJqbQPT3KMbOLBh+zx23OCjAxSgzTXA0EI7eFOk/pk1JrG7uOgn6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798538959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ul3EG5RxAU33cc2CUXtyUPlu1rEk8xmUG9UursbpR1c=;
	b=cZsZWzrZgQvViwz2Shyz7UArTLyAT4sDkTWENx4DWGrci17H+aANmWdboJ0e+zcyUiP2
	 wL4AvERrBv0HO+f4fZFbDN746PNk0F6uuoUPgSn6ZslWPO44lhl79liTl8W3e3gzbbiZK
	 oKovCIreHBfOtujnzE4p5fHe0EgqANAFAB5tkJfeJvSWeLUPgfKXdUb8OFSoa3qKXHlD4
	 RmtWCBZX8rdKz8tQogom38vwJIvWLHDh+up4FMXJVBDMK728LlgCV2fPnAdtnE3TOu3kG
	 1nSkLji6su+rfg+k/It1lJuSVOU8gxoZ5Ma7Z3lhjXRHqEeM9eiqsGnSlYxU35RWrQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUfpPmT6;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23B8606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 10:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F23B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUfpPmT6
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso2511609a91.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 02:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798538958; x=1799143758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ul3EG5RxAU33cc2CUXtyUPlu1rEk8xmUG9UursbpR1c=;
        b=xUfpPmT64tRHEkYRidHvh/vYUWFp5SlxeEY9H8yBYqBRTZEIpTKoJRiA/tATtk0O5R
         IBbkpcrj7O5hPKCcd5TeAZSnccB5rHiceeJ2JYmIrJti8KhFcqJqtER18FIVeUQA4+st
         Qk76tlYiWnZExeAo648pJ0s0/Wm0fNCf55SXWzUQwaMW2LhBUUABUByDC8+0CtXES6WS
         PzQViyuEeZf7t6PaYx5ztl/N6Zx56x9dnNKanAVIkezoXXuznQwcrB5UF7E07Fh5frs2
         hRQIZxIs5MADvNaJAEeEjA5UHasyOs2zz6WV0Lwgw3zi5s72RMAoJb+eBLuPXUI4Zbbr
         FIAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798538958; x=1799143758;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ul3EG5RxAU33cc2CUXtyUPlu1rEk8xmUG9UursbpR1c=;
        b=K1sYEQ+2xB8XVU4xF5Xte+18Mpsirj+o28zOlWTnaQzcyftjzrrRIRCy7xkq+m3If8
         WpkCaf3JC6nDgvRwNoa4ywJbCxheQI1ewTgVavF4GRoHxLM1/NQhPmEYdy3verRDlYq0
         e+G27HmQ/6beL7/P6kBE4Nj3QfOKWgs063scRQ40vcSZM8YxoRc/ZpcYHj2hHJ+E/PGP
         uiNKPLHvpvHe0ABr93FcyQ8hNnTJJeYOx/k+b8X9cyLR1MDJzOWGU8q9zVMwB4ZGEcPV
         1u6MnhQMUdFEa23G48umx5EWxDt2PN+MQ/oOfOI2Na3OpWx7CCHfbdDQ9MfjVdECY5Eh
         xfIw==
X-Forwarded-Encrypted: i=1; AL+hErECkfBWdYgsmrE6VNV/riGfirxEtL2ziE92ZR562mcgsq2n5RXuTwdqLQ66886aoV7+cyFSHlo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2Zg5ATK13ZXBPXffkW+F0y5o1JPmOd07Io9FuVTC3RV6Vn1I+
	NAUwsFRURgl+anlfs5DciFrCZtS4xFKgkUrvEbS3CnW7Jpkvi7sxJQBFySkibd/ktd4=
X-Gm-Gg: AZFdTZfdgwIDuC491JE4Rcg/BtW5HgB3d4VXYQviVjm7q+u5Csnc29vQu7a6LlUXNCU
	AMn60jBCOJwJ/BSAZjZicn83b+RqXyy5EqdndKLoNNq1vx1iGFxCHAkopOI5o1VPluV3Gm1QKzo
	sWMbtLuLDmszuZSDgtn9x2Pc9+fTAz+H9xdm3Bb1A4D1sdFu8cp8lH2skxXFSlVGmUhJND9gP0Q
	La/YApALZFmPQT2m5jiUVjjL9Ku0G6XyQy0FtHOalwoOYx3FkYUGVWJ1V8py4CbauZuw/ua4mf4
	NL34mvlO1eelqv8UyB4IGsNiXecjmiKbg19FsQ11jjHlM+9e59fGVWxcJ7kBj0l5JsUmY1we+pk
	4aLsqOKV/ofpuui4sPbHLHM7jgeKz7JMn36FK4a8+3XOvxqlwSsBF/3smahXU8m3jgvLLNVbCDS
	asuFyOB0Jb9MLE7yZVFuGSeMP5UWUozR6ZVwqVkVPAOIznnYOXzk4E5yj4rK3W2NSATNZegbfRy
	RD9zzv9W2ijRCwlLxzcg+ZFqhofhl0NuKdr+8oJEEE80DmjulHYfn9PrvNgW2NyMcyijw9GpZQy
	doULDdJRaqPLROxyeULt9mzMaFd23i6xOkJGAdbRtxP7lTj4kn5H3oFsxPUhVfS5
X-Received: by 2002:a17:90b:4cc4:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3bbbb8e29c7mr18017164a91.56.1798538958089;
        Tue, 29 Dec 2026 02:09:18 -0800 (PST)
Received: from dell (n220246052102.netvigator.com. [220.246.52.102])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm47756567a91.5.2026.12.29.02.09.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:09:17 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] usb: xhci: dbc: remove sysfs groups before stopping DbC
Date: Tue, 29 Dec 2026 18:09:07 +0800
Message-ID: <20261229100907.2935134-1-0xbeac@gmail.com>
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

xhci_dbc_remove() stops DbC and drops dbc->enable_mutex before removing
the sysfs attribute groups.  A concurrent write to the "dbc" sysfs file
can acquire enable_mutex and call xhci_dbc_start() before
sysfs_remove_groups() runs, re-enabling hardware and re-queuing
dbc->event_work right before kfree(dbc).

In addition, dbc_poll_interval_ms_store() modifies dbc->poll_interval and
unconditionally schedules dbc->event_work without holding enable_mutex or
checking dbc->state.  When DbC is already in DS_DISABLED, xhci_dbc_stop()
returns early without cancelling event_work, leaving the work item active
across kfree(dbc).

Remove dbc_dev_groups before acquiring enable_mutex and calling
xhci_dbc_stop() in xhci_dbc_remove(), and serialize
dbc_poll_interval_ms_store() with enable_mutex so it only schedules
event_work while DbC is enabled.

Fixes: 534675942e90 ("xhci: dbc: refactor xhci_dbc_init()")
Fixes: de3edd47a18f ("xhci: dbc: Allow users to modify DbC poll interval via sysfs")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Found by code review; compile-tested with W=1 (not tested on physical xHCI DbC hardware).

 drivers/usb/host/xhci-dbgcap.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/host/xhci-dbgcap.c b/drivers/usb/host/xhci-dbgcap.c
index 60ab1cb..a54aedb 100644
--- a/drivers/usb/host/xhci-dbgcap.c
+++ b/drivers/usb/host/xhci-dbgcap.c
@@ -1484,9 +1484,11 @@ static ssize_t dbc_poll_interval_ms_store(struct device *dev,
 	xhci = hcd_to_xhci(dev_get_drvdata(dev));
 	dbc = xhci->dbc;
 
+	mutex_lock(&dbc->enable_mutex);
 	dbc->poll_interval = value;
-
-	mod_delayed_work(system_percpu_wq, &dbc->event_work, 0);
+	if (dbc->state != DS_DISABLED)
+		mod_delayed_work(system_percpu_wq, &dbc->event_work, 0);
+	mutex_unlock(&dbc->enable_mutex);
 
 	return size;
 }
@@ -1559,12 +1561,12 @@ void xhci_dbc_remove(struct xhci_dbc *dbc)
 {
 	if (!dbc)
 		return;
+	/* remove sysfs files before stopping so callbacks cannot restart DbC */
+	sysfs_remove_groups(&dbc->dev->kobj, dbc_dev_groups);
 	/* stop hw, stop wq and call dbc->ops->stop() */
 	mutex_lock(&dbc->enable_mutex);
 	xhci_dbc_stop(dbc);
 	mutex_unlock(&dbc->enable_mutex);
-	/* remove sysfs files */
-	sysfs_remove_groups(&dbc->dev->kobj, dbc_dev_groups);
 
 	kfree(dbc);
 }

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749062;
	b=mcsHsd9U+2L7zp+pdced1/Yj7zsbhg4y02Vl8azmNX2/g/3bPSaULcdGLESuhvBLpIM+
	 E5txacfPqCSHJCg0+KvbpQij451v2M0mDABa4a5AHKWs6un0BccTyXlMte0McFQPfP4Al
	 hdA9/y3ibZm/ODYmtFytU0hrHHyTtNopLtdZu4ZfP9KoBkodbSKgs8DVad5ETl8rGwYwQ
	 p5aLEaGiGaEDq6TRIOIEVWVwMq3uZ1iCQ137PkuwH4+AIMilCIEgLrPF041PFBM1WjonI
	 bGs8rJiC3meiY9lOojz9x4o4JX/kaEiaTvR8dYCfaLDyiHpASlSWFfkFu61LlZZDb1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xZYu95b/fcsA9XOEPgiC/jgaaQLSozVhCNi+HVZFoPc=;
	b=NA8z+eEEh6GbOAfCkmRF8P09vTIbLjbZls1DH1FJuY7KBsuTnBT99eKkISnXrKH2fuTu
	 XhH2laqm6Z0gbJqji8TIT34teYEl9vdEVhAvYoQH7mbGmo424IPxFYe3HcKxxcJoWxPZL
	 mLs5X/emhAGcxpyuT5jp06V2Dv1OXhmgPaZSfz9fT+XnG5NQbcC1yaTtAlYclleQx2Mi8
	 S7LQI2uaxcshljg8OxRu9vPdOTe/w3hSILCaC+OZOpjmlhNCqcnijYbrIrvOBAbY6G4Qr
	 fJkFjpkKFg6Z4B+CNgm0WlTkyzo+CyL62xtxDYH7ZZ5GgvF3yE/aOAOKmEFJdFoISLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSn09IWV;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 185DE606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 185DE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSn09IWV
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38ab8092b33so12578592eec.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:31:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749061; x=1799353861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xZYu95b/fcsA9XOEPgiC/jgaaQLSozVhCNi+HVZFoPc=;
        b=oSn09IWVYlQYsqJmIeEKTgNrl7SlYhkOjawm7bO3BCqCOWPACc+b14S68t/2OqfGMN
         3t5bhjSjNpoE3y3hHbX7XQGM7wi02GPodFmbucDoiStR46cIgYxE2BcYup56lgp7blpE
         e+D1A0fhJ3N+8CzZbwjNbZeVvIu+4XN7l4W56P6BU/En8FcQ8UNR/gZi4uO0L+o2NFtj
         8520noNbzs1A2BatUIyAs7cr0a4I65seWar0NW73zfAowqa1t/1e7hu/4SOuef7YxCku
         HlhrmBSyljQLiUkidm5OqZitMrpbDfsDTXozPx8xIEIzEicYwjU8TGLpCrMY+38SeLoo
         OU7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749061; x=1799353861;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZYu95b/fcsA9XOEPgiC/jgaaQLSozVhCNi+HVZFoPc=;
        b=13dk+Ugui6NND6AN+4Py/nTyfL4rqm5qR3iFAKU3PQenhc6O7VAT5EMcmksn1VblT0
         EEMJrr/vBdsOrwyFoubwg85jyFtL6scZucL6wzpe+2Du+qm+4VPwpisTGGyV4lGVnfmr
         bGvr48aybgAduYaKSPSrQOEDjxJYcwwpdJE8Gec2qLaN4xkB5zQswWCUSTp32oGFbF0v
         KZi6zHxynyR8zmz5AZP7r4x4CSH0NuQID5+ZPW7NbjxxDxqdleVv0JkdbUzQ29i33ASE
         QQPa6DQZDi0glXZNQf8LSmQdo98IdmnDKeacLsLLRUHcBZSWWXAlJxXRk/Olbz+IYMNf
         vp0g==
X-Forwarded-Encrypted: i=1; AL+hErH2vKGAlJ8WMzi0yB5ai0Ht7AtSMpbiFtIG4FAB9rGVAu8SPmsEB25mMRvJNhR71iaMfK5RkAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOVTDoFitDdQdfDId4LBsAGVb6ExHlC2/WMBcboK+8lC7BqqES
	VH5XPCDt0MQTJniPHuXYReYnxYigsnlchvzv+msOu2QdoIjZ5N+ugB1g
X-Gm-Gg: AZFdTZdHktQCFwYqgA5WaENwsgyyiJs3LcKD6qMZtw2AvTe5QOFmwx86m9aa/uqYlRH
	BHISnCKhOWNSWBJbGDJjBPIYbA/PlUvsTq+Y2Df7HxB6TxZ2YK09ylhFt6RV8gL0e6GSmlCQOZD
	rkKKiPDbKnbWXOYUpRmA2gAa7+dNXyCslzSWQ+Eh7OKDsYqftU3x+Ac/NJzQpBks0lOKSS9Tt+h
	HyQ18AQ9Y3E1pPjMexFqYvjCRLan0+Q8mfg7bT3nnsubObv+dG5CrHbFUynwPG/TNeB3Pr6drUI
	Yjk3M90qSOeOjpc8qpTdhayVoi+hyOWGlbJDOg7mX1ffUAoSGRY6QvrX24nHAKdpVNYY3uqB0Jg
	bH3Zzu6B8lp3lEuG8UGqv2Oq9HR/eBqs2vfyXYbbwIPKjIQ1DHcmbVrQyZMgOJ94G0I40lFfxrm
	LUus4gmCbpMCV2+ceoySOytsspt5MKpq4G1y/9urPIDHwubRSSRX2YSWTSbzI+xb1DatxqGtnzc
	g0St6+pbV/ve8DuJga4nCvKxjHgIMVpOKXE6qJyjWRue951bgynJnHYN4y9kFr0SdDOGe86iL/5
	8+CQ9Car2TWLVbTR/sLunTPNn0c3+ngizoY=
X-Received: by 2002:a05:7300:6ca8:b0:38a:5954:46c0 with SMTP id 5a478bee46e88-38b2787c109mr43571160eec.8.1798749061098;
        Thu, 31 Dec 2026 12:31:01 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm113261647c88.5.2026.12.31.12.30.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:00 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] usb: common: usb-conn-gpio: free IRQs before cancelling work
Date: Fri,  1 Jan 2027 04:30:56 +0800
Message-ID: <20261231203056.3227920-1-0xbeac@gmail.com>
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

usb_conn_remove() cancels dw_det but leaves the GPIO IRQs registered
until devres teardown.  The IRQ handler can requeue dw_det after the
cancel, so the delayed work runs after the containing usb_conn_info has
been freed.

Free both GPIO IRQs before cancelling the delayed work.

Fixes: 4602f3bff266 ("usb: common: add USB GPIO based connection detection driver")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/usb/common/usb-conn-gpio.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/common/usb-conn-gpio.c b/drivers/usb/common/usb-conn-gpio.c
index bacbd8d..040d904 100644
--- a/drivers/usb/common/usb-conn-gpio.c
+++ b/drivers/usb/common/usb-conn-gpio.c
@@ -299,6 +299,10 @@ static void usb_conn_remove(struct platform_device *pdev)
 {
 	struct usb_conn_info *info = platform_get_drvdata(pdev);
 
+	if (info->id_gpiod)
+		devm_free_irq(&pdev->dev, info->id_irq, info);
+	if (info->vbus_gpiod)
+		devm_free_irq(&pdev->dev, info->vbus_irq, info);
 	cancel_delayed_work_sync(&info->dw_det);
 
 	if (info->last_role == USB_ROLE_HOST && info->vbus)
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0


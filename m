Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341619;
	b=oxU+2Ooh+uIH68LTJsU/J267Jnx8LrSP1bEv5p+QzBDYEpXph/xitqsxhS6+m9olQdlO
	 85x6aonP2qasfe8xP+HekAaP8IIfqViVqv6OGSFb1jERwFEimfoGZS/d6ZcG935oUr4w1
	 1pqINDuZkzzeLx0XNvTmhOaoLD9IlsZ6EN55TOPEBsfWlNLP+ijbVw8IQRnHNDVaX68Kq
	 OYeX2rDj5V4SuuAE/r6nkw1o6EKaeWrpDUX0IInJy8beQ54cLz1mxQK3J1bJs4o7s0/vS
	 tnsHB6m+M93Qn+W3SBNfZX194VOlVegG4e3mZHYVyTFEMQYV/tbA7aw81M3FG9hSXXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=apVCHBFxIIYkcpkkVAfpJIPUbnswquXHpQAJaWvon0E=;
	b=Z8FqW9LhweAolUPaSQjI7AUnq1c3Fp0GmJisYT2Aa2fzxlAhWJBSIaJAtTsyMGH6OKIA
	 31W5RMWSwnLCybkkVmZsLt15ROIXlK0WdudJm+oBf0/ZAQ/VheJzaHtgIYElajVlYEvJ/
	 e6CUVmz0EIczzKTP5N5tPFgUpTE3pXdDjQi53yo/f0EaJC1P3c/zKhMVtewJuHrX3zyot
	 t4eS8z0p6jRpZL+RZjnLcGqRyfPkDRq+ZD35SIA1wrDiUCtBiU0VM+UR3qi3HvSyEzEwa
	 CcLdSAcuAwWda7EDz0SRQ3MMA1fA0r6rLjEei4xEQdjqIc8HcfgPPqJ15GzouFHik+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkfyKOvu;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D624606A327
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D624606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkfyKOvu
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4e8d74d9b51so61491f8f.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 05:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797341617; x=1797946417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=apVCHBFxIIYkcpkkVAfpJIPUbnswquXHpQAJaWvon0E=;
        b=TkfyKOvuW5jKxABjl/SVQAbXNIn4VXmhX+LYiIQudn8HcK7FtfGRRopm1fJcMmKdFO
         cGniFmWQhYymEPHTyQOMpci/BRdwEZcKWNWVU4RQPSiyYuaAsgCx0TyHr3NG3j3eL/MR
         hV+pY0nhRB8iWDD3LuZhjphDrtITP2ioU+/Ja3d5rx6PfcW7SxMyDoF+IDhCGKFzQJ+1
         LWqjD/XKp+V1f2Jj/VJoDacTCSYO6pfrASiPl6nbJtV+XyVzlffk0iR2Cq/IOcdEYlOr
         fhhlm+QY7V6Sq7fMFDKCPnwOFo1kNta8uxHIeNzcK1wI3SOJBSzmTezwzPCuMBaXIq5r
         SvDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341617; x=1797946417;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=apVCHBFxIIYkcpkkVAfpJIPUbnswquXHpQAJaWvon0E=;
        b=TCrbYbDH5oefiMau2rzoz6sRGy0IatklypSwMdEc8P+mDJ/WRq4mjHtWAxTy0iCj+p
         pmIfcsTgSkaxcfz7ongZ0e/1ZajvFEJpaJSynDcBh1AvwsECHPk2Gl3llnkdrQ9HZEwg
         MZaIFtYGla7TCu7fU7UP4T+KVuQz0kzVrSzIrq6y/IFT3zhgHIylIrxvPq87GaGizKof
         eqraJQ4NVsC5c8sueG1egZFelJ+OOsS0t30bo1totU074Znq2nngSOLx0HtslTpOJAxZ
         7p7bv2UfUOtkeurGLbUOMusxZInnGNVgviKBwfHZcepXp0aT/QyBiuE5V9m9lM2608SK
         brNw==
X-Forwarded-Encrypted: i=1; AL+hErHE5udQv4NkyRbzt74nWUo+W3Yd1URdyQgu3RAZW/kTx1LODgun1vAL2Q0lFj/tnRzk4l7m2Xo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyQpPV3aSRjEiGCcY+y3E9DwHSBWeSirtHynUXUNZtvEeAbUHp
	Zw3IZybSeb7U1shnaJ634pbG8cKw05pZcVadWciqzBcTqAUJYanRqJfi
X-Gm-Gg: AZFdTZeZZHzTSdgZn/OOiu+Fr59BfVLi1Zt0UbzVgTYi11dTBcd+GTSKdfQqUX2uYtR
	3lpVln0X+/BkLWa2ox0HPbF79VkImJ+3tHUwSHUNN8UBMkyrEnGQgUKibR4Bde5fPss0cMobDvJ
	IEbHXYmPT0AnSkSw4BhilZ25InCnuwPbZnRv2Vdeme2SvS9uBRZXxAh5/yZNta/XEskgseKBq/D
	hP5IQc7+tEtoCBdYgWlKq79+sZVxxUUIAJDjq7KuXQg+nK2GhGJ5DbQJxXSQ49gyX2mttc2S/Fc
	e6YucQODnoe4wH02QbwTxsVDxUEdIOXblffQaXdcAhFuVIBby3mB2TvSBRN9iIS24E6e3nhxOmr
	QyZlHlPs2zvaPFPBhgn3WYK3No+Il9tBEuWg+gXx4m1beRzvmuBWgAtu3lRXZguJG5eh4kI6GVi
	mcXitEZwvZESlRvJ1g7tvRPFKKY6FRuWhuyWf11bbXAxvW4hgnh8rK+5eDBJhNTFGZtSh2MvtEc
	7kAYBxIgIFHUWDPpO+xJtRuCOakxYYOSQ8dLBzU620SI+VBkYx/qATvCFVtXW4jU4fIyZRXlxyd
	fTmkMeciuh6tjEsYYWodmXltjgBY2lFSqGy4s/pvuNc05difERT50X8eshN09MPlMtmGijXHBeg
	qOAg=
X-Received: by 2002:a05:600c:2d81:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bc2e5c2de0mr162167205e9.1.1797341617375;
        Tue, 15 Dec 2026 05:33:37 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:389a:990e:90c6:ae0e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd030cesm56272175e9.0.2026.12.15.05.33.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 05:33:37 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: Sean Young <sean@mess.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] media: lirc: drop the lirc_dev reference in lirc_unregister()
Date: Tue, 15 Dec 2026 16:33:33 +0300
Message-ID: <20261215133333.66860-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lirc_register() initializes dev->lirc_dev and takes a reference on
dev->dev, which is dropped by lirc_release_device(). However,
lirc_unregister() calls cdev_device_del() without dropping the
reference from device_initialize().

This prevents both lirc_release_device() and rc_dev_release() from
being called, leaking the rc_dev structure, raw event state, device
names and the raw event thread's task_struct.

Restore the put_device() after cdev_device_del(). It was removed by
commit 7e45d660e4d4 ("media: lirc: allow lirc device to be opened more
than once"). Open files keep the lirc device alive through the cdev,
and lirc_open() holds a separate reference on dev->dev, so the device
is not released prematurely.

I found the leak with kmemleak during repeated unbind/bind cycles of an
RTL2832U USB stick (dvb_usb_rtl28xxu), using tests scripted with the
help of Claude Code.

Tested on media-next with KASAN, kmemleak and kprobes. Before the
fix, five unbind/bind cycles resulted in five calls to
lirc_unregister() and rc_free_device(), but no calls to
lirc_release_device(), rc_dev_release() or ir_raw_event_free().
With the fix, all three release functions were called five times.

Also tested unbinding with /dev/lirc0 held open and ir-ctl blocked
in read(). The reader was woken with ENODEV, subsequent read() and
ioctl() calls on the stale fd returned ENODEV, and the release
occurred on close. No KASAN reports were observed.

Fixes: 7e45d660e4d4 ("media: lirc: allow lirc device to be opened more than once")
Cc: stable@vger.kernel.org
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
v2: use the full commit description style for 7e45d660e4d4 (Media CI)
v1: https://lore.kernel.org/linux-media/20261215120845.56327-1-ahmetbilalyazicioglu@gmail.com/

 drivers/media/rc/lirc_dev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/rc/lirc_dev.c b/drivers/media/rc/lirc_dev.c
index f7b8f1f66d9b..34f0dfec2ae1 100644
--- a/drivers/media/rc/lirc_dev.c
+++ b/drivers/media/rc/lirc_dev.c
@@ -790,6 +790,7 @@ void lirc_unregister(struct rc_dev *dev)
 
 	cdev_device_del(&dev->lirc_cdev, &dev->lirc_dev);
 	ida_free(&lirc_ida, MINOR(dev->lirc_dev.devt));
+	put_device(&dev->lirc_dev);
 }
 
 int __init lirc_dev_init(void)
-- 
2.56.0


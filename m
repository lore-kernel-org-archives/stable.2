Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726142;
	b=puGxyJnTue+dBjSMVBcTXtbXvjk5Tg1XYRBx+lvToULTi1JMB2tgXcW7Xt5ang4YN6uh
	 s63R32PZDCLfxSnO03mfTlXJ5x/i/I8zU2f0yaRc0PfhTKtqP63tLHcau8VJXxfKOC+Vf
	 EGOp6ZAxD5ZhFD8/Q/pR66FSrIEvfzv/ZBB49QI76RklS4UTwq1Ogiq5nBSE76dj56snW
	 1dU9IB9hxjFCvO3aRoMjoISBgMFbq29p5nvJkt2hr1PRqhP6V6nT7nrIkhHC8lM6xet/p
	 z1vMEmkvH5rFpbq9z+dmPmTDpAEwOS3J+DC9aG7zCaGUQXoqgY9V0DjKVirGjiW0MXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lNlDC4ijNrX3DGy7JNfhkQ1ZCGeibgFUg8Ox28cEjd0=;
	b=jSk/VuxrmYawFUBB9eMHxuTp3vC/ngupAFMl237tWfurngpg/lzCDOxCRQhLb4ZI4+2V
	 PjA6dDfhB2lAkNss3+E4nxyU9HRgtA15SfxLaXW47CUjome30omyalSTZrD2L9ZkK9Yxh
	 u21UvnKux2iZLqrzWu3XGLAW+mC5OL0CjX6esLpdgUmtVkEqHhrNAaOEvifCb7IpxAmMa
	 UiQukxgDRYVaZnXRSSozOEBlZ6KR+bH4ydcZ1+/LFIGVPC3Dy3ZTrqe4Ze95Hd0k4hq0Z
	 6Yum8S5YubT8LKdlbcemSondHqVUczQmJoSghp44HPTJVZyenAS0LUCas/G9ZVoeBXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ah3xLpz1;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897CC606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 10:35:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 897CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ah3xLpz1
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso41546945e9.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 02:35:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726141; x=1797330941; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lNlDC4ijNrX3DGy7JNfhkQ1ZCGeibgFUg8Ox28cEjd0=;
        b=ah3xLpz1NC3W7GhPP9kVeFSt32YjsAE0a4MSNWmnhcqIZ/ZUKd0Svhysoz/NXV51Ud
         oHjXAh9YxPFT1yU/GYRHwhYYAq2CONJbyrHrcH6Q2QmziCTcGoYR71EIya2hUZDSlBLU
         F5m+L9CSVtJlnMZcM9RI+XH0CyTkTzwBEGMHUOgpiOvmMMCTMWV8AEQNh54XMzC4nqQo
         e4kYurbygTAH938dmlTRBgLLR98C+qLyMdbUrDq4JSkLwF0forVnzSkcl5WjRKX7cs2Y
         wSLCfcmkrYnHD3QdpNKrjX1ug0eCxhmizAXS8hgYn4Oss+DnLJl+P/oMsCn1uNUjBzve
         TgcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726141; x=1797330941;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lNlDC4ijNrX3DGy7JNfhkQ1ZCGeibgFUg8Ox28cEjd0=;
        b=vS5QnvMrAJIbQa3KhUGanHOr+A4CDt1qeGRDfDo5RCm4c0DUNqakdr10urDwIly/im
         sCcH2P7pORDvMFRrdBOanKkUYpoVKOHJ4raIGc8OrzLxR8XXRCiiN9tsh/J3s3pC6yhe
         HLo2eqE2Szbxl+BiJ0hqUHMsvlSpWrZLATiJMol+n5e+xOpKB2NS0IAZDXUZ0CYfPA7g
         X5f2OnjQmNisbOCSSADAqNmahwmPIBjjX2dxO87ghgzGyTJZPphEUXzTDvqvI808fLtH
         xX453snQpyk+GWTQmOdJKUAQwsTfVOlGzuDCMortSn9riJjSqUXDes0tV/iuiRiUuKxx
         EzwQ==
X-Gm-Message-State: APuU4Z/iB5HlA6cErZo7FPg05BCQc+jqVwdXxfEQv4YAc1OmuOCoS0ta
	rzO9ThJMi4IlvJUUSbYXmkS+C7MtgqiAWQglK09BzVFzMGdJwtnnXCbydhJjfm8vdBbYCg==
X-Gm-Gg: AZFdTZeKp0aXIIITpsALglbK+XX9iFCSmttv4GwF/wWTrKq635yTZZUN6WPp91QE2Po
	d6wXchBdoSn4NtRjEB8VAR5arGu4NeCW1/tEivgn0WHrzR5x0gkpqFQ4MvUNZRCBBEb9gbvh8i9
	IGkHEcUbFuW9i2RETUNPZHvHvuV+V8pMpAOIt1PZOGK9WubPMCSCr4J0NYTNmqfHWDBMTr00Adj
	khOGgje+UOUDtjcHMZxdRFsPH6DXgsDMG+avLZLmXKLzW66v+ahokIosqv+KzLpjOCXSflQeeft
	bwjpLcCvBTO800l/fPS+PMYPYi+cVDs1LbSrxmQgb+q3qvZLdPhmxZtQfc5t+tpNI1jlUAKbNQX
	eAq7cvcJDwCQVR4pUXqTQNmPW0X7D7BxS5q3PLzHC8ZuVxWMMsVi+T0zuJUcmvIauAmEGLKXhW9
	yg/KoKzSSBuvRCVfc9Xjrhq4HTNvJT8Qa70VHeaSEEtqPpMBi1at8l8dwqKhSM79dPT0c4JE3oy
	P7xajPP6l4FQT/8TWG+rPmmqpg54swuplYIH3glDrKJQ+YXz9L4d9+vxZNwpJVtbjkoBTjIZn2M
	4TeTocUmu6U6LMMXfpXagJXV
X-Received: by 2002:a05:600c:3b91:b0:4b5:d95c:2378 with SMTP id 5b1f17b1804b1-4bbeb8c93fbmr295096185e9.34.1796726140803;
        Tue, 08 Dec 2026 02:35:40 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm28994317f8f.28.2026.12.08.02.35.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:35:40 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH 6.1.y] Input: elan_i2c - release firmware on the too-small error path
Date: Tue,  8 Dec 2026 11:35:24 +0100
Message-ID: <20261208103526.781787-3-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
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

The 6.1.y backport of upstream 76b0d0baa9ae, commit 331d49b4e1c9
("Input: elan_i2c - validate firmware size before use"), returns
-EBADF when the firmware file is too small. Upstream that is fine: fw
is declared with __free(firmware), so it is released on every exit.
On 6.1.y fw is a plain pointer, released only at out_release_fw, so
each write to update_fw with a too-small firmware file leaks the
struct firmware and its data buffer:

  __kmem_cache_alloc_node+0x367/0x5e0
  kmalloc_trace+0x36/0xa0
  _request_firmware+0x2ad/0xa90
  request_firmware+0x41/0x70
  elan_sysfs_update_fw.cold+0x35/0xbf8 [elan_i2c]
  dev_attr_store+0x42/0x90
  sysfs_kf_write+0x114/0x180
  kernfs_fop_write_iter+0x337/0x530
  vfs_write+0x54e/0xbe0
  ksys_write+0x116/0x270
  do_syscall_64+0x88/0x160
  entry_SYSCALL_64_after_hwframe+0x6e/0xd8

Go to out_release_fw, like the other error paths after
request_firmware().

Fixes: 331d49b4e1c9 ("Input: elan_i2c - validate firmware size before use")
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Stable-only: mainline and 6.18.y+ use __free(firmware) and are not
affected. The same fix goes separately to each of 5.10.y, 5.15.y,
6.1.y, 6.6.y and 6.12.y.

Reproduced on a 6.1.123 kernel with elan_i2c built with 331d49b4e1c9
applied (elan_sysfs_update_fw() then matches v6.1.194), a fake
SMBus adapter answering the elan_i2c probe, a 100-byte
elan_i2c_8.0.bin and kmemleak. Before: 20 writes, 14 objects
reported, all with the trace above. After: 170 writes, none.

 drivers/input/mouse/elan_i2c_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/input/mouse/elan_i2c_core.c b/drivers/input/mouse/elan_i2c_core.c
--- a/drivers/input/mouse/elan_i2c_core.c
+++ b/drivers/input/mouse/elan_i2c_core.c
@@ -665,7 +665,8 @@ static ssize_t elan_sysfs_update_fw(struct device *dev,
 
 	if (fw->size < data->fw_signature_address + sizeof(signature)) {
 		dev_err(dev, "firmware file too small\n");
-		return -EBADF;
+		error = -EBADF;
+		goto out_release_fw;
 	}
 
 	/* Firmware file must match signature data */

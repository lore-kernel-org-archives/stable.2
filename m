Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726144;
	b=pHWCiHG1yoCTYeYdD/a6kIRpB+0GJEx49KOyZ4kpSQ7axHoSAGgB3hPP/3NAlNguo48j
	 kvUEtEI/D9AQc5nhJRT4nxyEAhKwbMVV75E3J2pmQ1dKqBsJh1nBaOS2TkQQkWkB9kdAW
	 XLBtJtd303/oiAo+k4yVfLh/9zmNv9H6mEbhN/l70YF/ojO9sxlFGP3tzBKx8jdSMmpEu
	 mRgsrC3ksLAd8iDPKUEU8YjlL8t7xykVx4MFEpJj7QCL1dwyKcJuHUGgCr2by4J3N+GGw
	 k4oyDu5SppD81kDGZKupcaf+Skke7xiVHIk6fk4L4KI2Z4yPjll9BLggWmNyMzOLZNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Uscsd1NY1soSV+YICs+E/WQKu3d2rQNOJK8gZXuB55w=;
	b=n2hxgqeVOIX2MwDsA7dxntjjLpNFaO8DoZYoRB4+G4kM0SYa2d9NXxEMOZhMjduSutEl
	 athindquz2NxEsmxXIT7eV2M1XECAtmn5ZMP3ZMpFC2jXTXr/s47hNV5qwZ1J3anV8rWH
	 pzsgy9m1C25yIpCE1My7P3lmWtHVYPkPrPlbkUHCPt6DRquFN/PgWUFFGTj7bnAKeMvoP
	 +k8x98EUWX7eo/V8Ysl/e9Cn8Jp20wOO9X0ru9E0v6HhB+kUwWad16qTslsSkajyxsS2o
	 dbtc/ZbCIjj3oqDjMq1if2d6Hz45MnQJivBlyXV/4a/lyIR7rkkVhhT1LoAkCq806oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=duL6vVSV;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC25606A335
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 10:35:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC25606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=duL6vVSV
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so3465706f8f.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 02:35:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726142; x=1797330942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uscsd1NY1soSV+YICs+E/WQKu3d2rQNOJK8gZXuB55w=;
        b=duL6vVSVoMWdZkKswjclitSN0UAVFSRaYQoPRCtAHpt/HoEbhIaFaJY4dVyU8TZDMB
         vDMFfoCDPUiZllg3DHFKwzpc6CENAPuDCXeJmGmLZBZCa2wk0jiZzo+94JQVtytZOmia
         +xyknm9yE8hqDjMbMzAeuEVWbP+OCatehWQXRSZDLcjpAe9/2BAvrgOFGXi6IuiyzlQH
         fREvVS5rPXdv5Wknpnk33umY0huLejQFDOoJLPwo5y3pEuJwy6AS2ZD4/LvGxGraettf
         NlPENX1h2RnVsNxX1iY8X//kFTl+YpNKYXvx6GbXv5WgagEJl+bjNeoBfDZrNFBozhiK
         3Sww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726142; x=1797330942;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uscsd1NY1soSV+YICs+E/WQKu3d2rQNOJK8gZXuB55w=;
        b=QbSgBOxjwU8LV70gRJTEy44fkh4pYv7gpC3sfNovkviXeSaMgO+zyl/f/Ii95ub7ti
         bDk4XMYnufEtfFQz91AKs1pYPqBu3q2RzlzvvokSxVGD/osOuTNDqHOr8FFnKAJn/pm4
         74fbpDMR2frLUVw2+R5J4cISaG0VSIw5G9Lb05r/FaEhsGX+xr4V2Yl4SO1a6jJ1Ev79
         LHg9RK5cBFFCI4wPUOTE6d3RQwKq/8ZKVedvS63SA+GWjCpkG8PHAZjrVuV373NYd8F3
         lzPyk8DQD2VyPlghTMWvZMVosHzaGbaFEyRguM9oXoF3jl2ngnnYwZjXP1hxtR8gIYRb
         6Kfg==
X-Gm-Message-State: AB4q+uGAalubkvYLWUH2dvWQF6TZ/xCSLGg1Y3+zVIq7KbS92LdjU2SB
	noIJv7PFNKW7BR0oAk/oA2NDpWmqWqf2EEfZEC+nIgvE0B3w4E+pcqw64i4vSxn+qy8z4w==
X-Gm-Gg: AZFdTZd9kGOzNNtzrwv3nYFxET4nddek2dKVRgy/5uHWIo6tjvymCW3qeI1L/8c/lyW
	JnrOYu/welF6MqIC9G4JZaIM++9BtWKt7MOe6bx/r8urk2lU510wvuPZMQ2YwqSEd43/rqk91hc
	1enqCB1NiMsyIdYVx+4R+OKvqGw65JF+NRajZkheK4+h3f+yL4N/kccdJwQopYcYnA8O2Bx9FWQ
	gdUHrFQHPWe9HqCwm7GvnHUzzCY069WaNp65Hl+XJOpPHD7NhxJG/KlSnHmkCZkksjFp1Mjzb3G
	eJwBW1bul95w4or6eL1cGbBlmar5vjn74L6yGpv8omobNftAvGTBbiU7NsCzU6Aicdp94zQAy4O
	YvQFzusH3nHNvfzrqLmhZvKJ/yHP3oCrE9R/UE3AByF2AWCu/auW/5ChkQnAYDoUDXiHBVP2vxs
	ZfU6xVPB7F0FB3cvP36KSZchIJUEI+vW1UnfnmV5R19BD7eeYDKvlIs3szQAbLHaMRlNclU35ZJ
	Qy50gEyV6Ia9ipzl2DbhHAbtsyX3iUTZOsvJVuid84Yrm8mXsk78iWBSVHxfa7m3L9dcl9BhcWp
	XJwPJEdLxiQxBuJCvaqigDGt
X-Received: by 2002:a05:6000:98c:b0:4a6:4862:28fc with SMTP id ffacd0b85a97d-4d1e291c4camr25613667f8f.7.1796726142159;
        Tue, 08 Dec 2026 02:35:42 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm28994317f8f.28.2026.12.08.02.35.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:35:41 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH 6.6.y] Input: elan_i2c - release firmware on the too-small error path
Date: Tue,  8 Dec 2026 11:35:25 +0100
Message-ID: <20261208103526.781787-4-andrey.misyrov@gmail.com>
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

The 6.6.y backport of upstream 76b0d0baa9ae, commit 48b0aa9c08a3
("Input: elan_i2c - validate firmware size before use"), returns
-EBADF when the firmware file is too small. Upstream that is fine: fw
is declared with __free(firmware), so it is released on every exit.
On 6.6.y fw is a plain pointer, released only at out_release_fw, so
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

Fixes: 48b0aa9c08a3 ("Input: elan_i2c - validate firmware size before use")
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Stable-only: mainline and 6.18.y+ use __free(firmware) and are not
affected. The same fix goes separately to each of 5.10.y, 5.15.y,
6.1.y, 6.6.y and 6.12.y.

Same code as 6.1.y, where it was reproduced with kmemleak (20 writes,
14 objects reported before; 170 writes, none after); the trace above
is from there. Not tested on this branch: the hunk and the out_release_fw
path are the same as on 6.1.y.

 drivers/input/mouse/elan_i2c_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/input/mouse/elan_i2c_core.c b/drivers/input/mouse/elan_i2c_core.c
--- a/drivers/input/mouse/elan_i2c_core.c
+++ b/drivers/input/mouse/elan_i2c_core.c
@@ -664,7 +664,8 @@ static ssize_t elan_sysfs_update_fw(struct device *dev,
 
 	if (fw->size < data->fw_signature_address + sizeof(signature)) {
 		dev_err(dev, "firmware file too small\n");
-		return -EBADF;
+		error = -EBADF;
+		goto out_release_fw;
 	}
 
 	/* Firmware file must match signature data */

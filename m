Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894653;
	b=Z0L7fU8p1h96n1MiNsDkPEc3vmSs+MKrPHijnpI64+GcR1Wo2s5IZB6pAtdnr0XkH3KG
	 SRI3dlbdogRTmI/+qYwcyUnlTefBii3nyyMUJM3kx8wBUgyYKqueHfh/Ppx6/AFG0ScaS
	 6AEXm2btizQGVnhSkPDw9YASJYoXNtelky23Zo3RdBmal2EvmGYQv+PHUvwJQhJ/FR4Yi
	 O6SfZWL4OxDA0WsZjw+52smxLvsvDhvwYWWO4DbISS+vUlTkpjfxWfvbXRAZwS4Znfegz
	 TBn/d5JwxEOIDg2uSNQlBLXgBvSDSFE++5NX5WkuLjaEq2VoaaQwu7Fe0rJ9gTK6Okg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Cc:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Q6x8Gm1x8HEzYHPUyPAmhzN8hA8xMiywK6ZimX4paP4=;
	b=jFVtmdjFkwUEOOnff3fvcJmi6QB/YLlhzVPurAgSLxUJrp7/dqwB1zy77Sz7xh5biJ/D
	 LcPHOm7L+gTgfkeFZfjrf2YDH8tWNajOkSHp7jV0ko7YVJa2diekb0mqcTui/G0k2Hc0w
	 Cfod9zkWfo30jJgp2a3N/wylnkk+0gvhBzZjGZEsj0uh7leC1e4r9t7sngysDcnxcxgOn
	 p1Wma8gyH+JJmDFTASdK0SIE4JAwnQuM55XPvigIipn+58WYZr/vKIc8UzcxsFPl9+UT9
	 rBM8dyZPAhQ0YiuRJ1RRExZw2FyJo3IidL0UVb+trdqzNFDzGdNssPDM6BuRFtXaJFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kiJC9TU4;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16006606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 23:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16006606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kiJC9TU4
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3bec6810a57so2634141fa.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797894651; x=1798499451; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :cc:subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q6x8Gm1x8HEzYHPUyPAmhzN8hA8xMiywK6ZimX4paP4=;
        b=kiJC9TU4U8l5X12PPh9xgu8Lw28NA/aNo1UUh5XoXgqTo8Jcb8ZORylUMhrbcBYEIw
         GzKdbTSJxqqpeLemGSzemYkfpBlviKx0hHwLeU00JTlIozhNEZ9pqHLFD6NXasue1we5
         /R4qKNWCnfx94RKaVZNgIdT64phdzkOdqlJkjh9kwgUYNjEpdMupKyxwfZBNyqNjR4YB
         F8ewgi4Y0A9r5jZPMaYoONmNiTWUNXhB2KeSgAd/1cKXP1CKGJLWQQEeuUKuFO0XdwrR
         yafHfA6jdB5gk48ojHyls1E+CeKRbL2xBmMEX97kMnsB9RgbPbkpOQI8p5G0Ad8MkqWS
         6/yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894651; x=1798499451;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :cc:subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q6x8Gm1x8HEzYHPUyPAmhzN8hA8xMiywK6ZimX4paP4=;
        b=XPF9WLaR/+BVmNJZ4dbXIe53LGO0WpBrgZfBlfCnzmK4Ud4st3b/V8Z3NrCknvuU5o
         Tit6u+V+qLhXX2tl+3NBUO7tzkRb+pAHqa2DX9pu2unxADvo2Mz+HqXL9TLY6uJxxxpO
         cDTl36qUEksCwXvMn70NX9BWths9AmseHl4SxlWt7HegybMf/qB9I42b2e3R3iOaCD/I
         eey4S7XqxbqEsazAKJFAVZG+5OH5Hupe7U3gfleV3+qDAyR6WskLKS9HCkBIODO4qKAK
         r6BA+U53MrS7l849ZtctX1hsDtYR5thW1+7DyZY78JJqaqFOSqKIpqfHAdLjuk8SGJ6S
         K5JA==
X-Forwarded-Encrypted: i=1; AL+hErGriE3CI3IxoLokMCBqQDDWd+yhGtkWewIojvHiXVYfH52F/8d/Vjg0nd2945G2X8FqHKwgIos=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcE5iIqvDEHUUotxAUrbTaAtmbqi/9S62XUvnAR2iAKQph1hgh
	vfK1ns1pgnm4PvzNw3LVYOK1SEDE6KLFqSCE0NuUKF6wMDL8Q+jWjq7i
X-Gm-Gg: AZFdTZekm/wNd50mEK8aY7BvayS/8HiRiQCwnKOc1vr6NlV813onpYm05uXZ908qt3w
	7gfhtCxmH+2+X7ldEgOyeLLvhESIm++fRKMT8FCG1eVJPybPEGzJopQznzQ+EU0lanQ1RrwCDpk
	IQNLq1Hdz8WcI/OAgiX1KddymL0ww+rJq2UX0fBybcoXC91vgtpXYVBdPwD/g/Ra/6X0EpnEqNW
	MZfAuPaZtNFlLh4S8t45a4YyZWSaV/zM9J1nxIYgIkrhboEWekt3lIUrtlEU3Rvp5OJozYqjQYm
	n2zfH12H2WfqN66dY/LTD9v3oOIVWkghlq4p+fNZZdu34EPod4OvJ0gfeEsqpIrtc7r2EBn8/uW
	TmkVBaHYcyzhEuC9I+BDcCaS0QVywU/8j9KFFkqepIZIiWXS4s6/ETyegomgCVIvQTBWRNtm8T3
	8GaMvkEAF0I7ICgiyVC2EmdgkVSp9EEAnOT/1Uu0w74/+jWHmcy3xqW2VTvQzPXnQkhIMgGk7eo
	bM4haIN3Jl3Bp5mgrDKkEUMdfXHcf8rr/VNNhTsBE5JYypugvvc80ZpacZ/YLAFytd8YEfqvDTg
	alppg+YVRdeHEL1WQAPYuJjKxsicylI4JJZ67R6sFk+uuc7c9v6iulmnl4jFM1DlwXRp2IKH1aJ
	6OJhQSA==
X-Received: by 2002:a05:651c:a110:20b0:3a9:db75:823b with SMTP id 38308e7fff4ca-3c253f37c68mr348901fa.17.1797894650935;
        Mon, 21 Dec 2026 15:10:50 -0800 (PST)
Received: from [127.0.1.1] (177-35-53-37.pool.ukrtel.net. [37.53.35.177])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258bcsm20547371fa.2.2026.12.21.15.10.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:10:50 -0800 (PST)
From: Oleksii Voronov <alex0plays007@gmail.com>
To: rafael@kernel.org
Subject: [PATCH] PM: sleep: Fix deadlock on devices added after dpm_prepare()
Cc: lenb@kernel.org, pavel@kernel.org, gregkh@linuxfoundation.org, dakr@kernel.org, johan@kernel.org, xujiakai24@mails.ucas.ac.cn, sashal@kernel.org, mdawid@gmail.com, flo@geekplace.eu, matthew.leach@collabora.com, linux-pm@vger.kernel.org, driver-core@lists.linux.dev, regressions@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Tue, 22 Dec 2026 01:10:22 +0200
Message-ID: <179789462207.15228.13611865095687990943@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hibernation hangs hard if a USB device is connected while the image
memory is being preallocated. The last messages on the console are:

  PM: hibernation: Preallocating image memory
  usb 1-2: new full-speed USB device number 5 using xhci_hcd
  usb 1-2: PM: parent usb1 should not be sleeping
  PM: hibernation: Allocated 4799091 pages for snapshot
  Freezing remaining freezable tasks completed (elapsed 0.001 seconds)
  printk: Suspending console(s) (use no_console_suspend to debug)

Nothing is reported afterwards, because the hung task detector is
disabled during hibernation.

Commit 3855941f1e40 ("PM: sleep: Use complete() in
device_pm_sleep_init()") made the initial state of power.completion
satisfy only one waiter, on the grounds that dpm_clear_async_state()
reinitializes it before every transition. This is not the case for
devices added after dpm_prepare(). They are put on dpm_list, while the
suspend phases only walk the lists of devices that have been prepared, so
their completion is neither reinitialized nor completed. The parent waits
for all of its children in each phase: it consumes the only token in
dpm_suspend() and then blocks forever in dpm_suspend_late().

This used to be hard to hit, but since commit 783c81098445 ("PM:
hibernate: call preallocate_image() after freeze prepare") and commit
41112a787f91 ("PM: hibernate: Freeze kernel threads after image
preallocation") the image memory is preallocated after dpm_prepare() and
with kernel threads still running. That takes about 3 seconds on the
affected machine, during which the USB hub workqueue can add devices.

Call complete_all() from device_pm_add(), so that nobody blocks on a
device which is not handled by the transition in progress. The next
transition reinitializes the completion as usual. Unlike
device_pm_sleep_init(), device_pm_add() acquires a mutex, so it is never
called from atomic context, and the issue addressed by commit
3855941f1e40 does not come back.

The root cause analysis, the fix and this changelog were produced with
the help of an AI assistant (Claude Code). The reproduction and the
testing were done by hand on real hardware.

Fixes: 3855941f1e40 ("PM: sleep: Use complete() in device_pm_sleep_init()")
Link: https://lore.kernel.org/all/20260829094750.574649-1-mdawid@gmail.com/
Cc: stable@vger.kernel.org # 6.18+
Signed-off-by: Oleksii Voronov <alex0plays007@gmail.com>
---
How to reproduce: write "test_resume" to /sys/power/disk, start hibernation
and replug any USB device while "Preallocating image memory" is the last
message (visible with netconsole). Test results, counting only the attempts
in which the device was disconnected and connected again in that window:

  v7.4                                                  1 of 1 hung
  v7.3.9 (1 vanilla, 4 with the CachyOS patches)        5 of 5 hung
  v7.4 + this patch                                     0 of 6 hung
  v7.3.9 (distribution build), /sys/power/pm_async = 0  0 of 3 hung
  v7.3.9, 41112a787f91 and 783c81098445 reverted        0 of 9 hung
  v6.18.68 (distribution build)                         0 of 6 hung

Two of the v7.3.9 hangs were not provoked: a USB UPS (0665:5161) dropped off
the bus and came back by itself while the machine was hibernating.

I could not get a stack trace of the blocked task, so the place where it
blocks is derived from the code and from the effect of the patch.

The link above is a report of the same commit breaking s2idle on 6.12.y. It
was reverted from 6.12.y and older, but 6.18 and newer still have it.

 drivers/base/power/main.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/base/power/main.c b/drivers/base/power/main.c
index 88a31e09e..5d6ce0d0f 100644
--- a/drivers/base/power/main.c
+++ b/drivers/base/power/main.c
@@ -153,6 +153,11 @@ void device_pm_add(struct device *dev)
 	pr_debug("Adding info for %s:%s\n",
 		 dev->bus ? dev->bus->name : "No Bus", dev_name(dev));
 	device_pm_check_callbacks(dev);
+	/*
+	 * A device added after dpm_prepare() is not handled by the transition
+	 * in progress, but its parent may still wait for it in every phase.
+	 */
+	complete_all(&dev->power.completion);
 	mutex_lock(&dpm_list_mtx);
 	if (dev->parent && dev->parent->power.is_prepared)
 		dev_warn(dev, "parent %s should not be sleeping\n",

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.1


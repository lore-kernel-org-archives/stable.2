Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014370;
	b=saBcbqGLp2bbBgYOheYgfK752vcoLz/A/UjH6aZvrLwON2Ui5MmAFx/gqChLwgw7aX/B
	 cja64zj3XjZT2blCfHKbH6b6IW1+m8a9UDXgz06P98+V+NJm66Weq44i6EgmZVHSXwVyZ
	 5uArz3UaE61kn7kZp8OxUx4fL69UzdqlmrPBJukn5O/o0mjTm2SHoC705Ysbq7n9Rutzl
	 vbBr0lkkNADadTqA2+wS/quDdTGp9hDysKhZENQcE8AlSVkoiJ1BIZn+oYcudMSwzx3FK
	 NwaSkqeGyB5Z9acF6jL69K1PEeUv7K8PSAwFcrBzxskIQ89xBTPtEphE1oLWZicHljg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1BJasgAUs/tJ3SNra8kp1qN7FAzeXHFi6obk7uA5YBg=;
	b=KBzoYajU8F+8uQu+7HQNOaIfLcDsk/u1s+w+Sx/hg1jxt7YoB1wgEivfAs0lcygrBwjS
	 vL4BgG+h1FQ+9tKB5Yi/sbz2L+z3o6xawKSQEslMJIJxvGnyqfgvsTW7aPdatHvEjahAh
	 bon4Jh7pAzYKvNI1xI7+73Niq+rhHD1Hh60nlFoXHkSxZ4BJSdfcxwOX4w91iK+YsqklR
	 WysK+1Ysz3tE/8hCafenLtSO03+lJ5laaVyhQ6KJkarpK2xRNBafL7rALvhXrJAf3Q6Yn
	 y66gf6GosIBYDNhG3kpFaJAltMBb2uMj3t0UmKOmc++vRuLIsyds1U0FD+PSD0ZOipg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=iaBy8SBD;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F7C606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 08:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15F7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=iaBy8SBD
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a2a394335so2156934eec.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 00:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798014368; x=1798619168; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1BJasgAUs/tJ3SNra8kp1qN7FAzeXHFi6obk7uA5YBg=;
        b=iaBy8SBDMVLY3Ca2wCvjufUvk3m5QxpPdiM7OkF48ncr29FB6x2G9W91uY2U5fskX4
         abxL3pcyyoq1qzZbh24YZyLOhnpFjoZtc7HQdG4kylwtK9aeDmr7kQuhWiSPE+Znfm15
         sKBbAtnuIh5CljOLGQQuK99dbXpsQ4g1Vm2Zlavgvk1vb/TCgk5uwJJFwUykw5I2J9NV
         a9JopaL4M+qbMxqUBSpZ/FrHbMmkXxYiilCLRSkjcGAtAm6/I8MAz9zON0aK5V/w6wbL
         AX+EbJcvcNTkF5zDETN/tMq+pyUcgNqL8P8xSv30Oq54ZgDOrROzKtXRTceMb2jUmuYJ
         wp7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014368; x=1798619168;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1BJasgAUs/tJ3SNra8kp1qN7FAzeXHFi6obk7uA5YBg=;
        b=HTqK9rnGWtsLKHjjd7TGfVsBQJW1V/8NlK3MGOWhAiZHy6yFzGZQj7B0LtqSKtZ1jZ
         jPHogCYOztDVXKcFQtmgujNftDE9F4Vv8ihnFYzIbc5BFozJ7Lq4OI9esIs1srOaJdni
         9yvE88qIEv9V5DNsbI8oGc/+0nGSbevazBptkDTGJrEOUTNxZg8FUn3U1ljlHDFjSGpt
         0V2EUr+MnFPvr9b49FLMsE2JzyNdM4UOCb15hTGQDpkKKEDHgYF/GKd8ReEG/2ROF9wi
         HLmYl2xMpDP2ADfJdr9+ZyTnSAxSphU8ekZhakG+K9+/xyU3dQsXJ1xVAe/MZ77cV8KW
         egqQ==
X-Forwarded-Encrypted: i=1; AL+hErE3Mplcov8AE/ktWmjILKGlAphg4M2GdyfF1qCS8a4k93xxMPQ+69gzQ9U3F+H9VAYrgUXvBGQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSO77Y1s8H7EkIA1+IaiRc+uc4ZO4GkF9wihy1Hat70DXLchBY
	4ED/r2w9n29yZkggY3H7dG9ojP96YUzV/Xmrjfv2b4Mka7rqMIPQWMKZPJGwfrJHaNm2620L8QF
	4GNGdRBLgAg==
X-Gm-Gg: AZFdTZfgl1IRfVApkVmJC4bDSjATywXf5Sc9wgZuP2V+Y8LQ+P49LwhzUte5ON2X/JW
	GmcmAt0sQA8gZBLLqj+d9Hl01lLLvVJwvphg7D7pmV00KlQvMBZn9oUNwf2Ucr883amdvraa+Vn
	dEHCdLneGVr2phkIYOwjoz+52rnEE3/nCO2Yns35rNi6wgikNKCRnPdqh+sA8L836XQaRdsNHAq
	AXYWUCh0+2a7w4TdcarWgFGPgslKjrinP5vED3m9Scy0ue5IMKIPAQJlT/W0asGwfKCQS8ZQuUx
	ExM3u27UOHrlpoSrvkcLrfQLxsZw1xjPDrJcHeGUMmsjxmZxyFcGOzHDf4HyJLqtZwFhtxs1ard
	ItBLU5Mipz9Lk4oSJ2gDhmgCcMpS4Tvu5MuYJ/o72/18hluqO/4vXTMHR35B81bacu5m4iqoAmc
	B9GMz1/8WJzEtanxRGHTYpDvuTeXl9ti2Vkl04sHJ6QEvWdP07re6VJ0JhO9XxSsjtY3o59fdZA
	2p8mwq/ILpL/j90C3F4QYvEUjWtEtcMOqpfgzTMJTczmHWizDh9911a4RuGwcut+uVkNt22tPh6
	CFBAXA0XDEQ2uOAK+LL4+JTojwIiVGxMC0QxF3by/rxteavAGzMYGtAIwhVg1bNFZRaeKyCvyn9
	BVbgNhIkPHjU1qzhAdGXh10SGjYnFn0ZQBNeH6ZlE++x2NrzqEEsgEWf8qbO0lQTWrxsqQTfK52
	CVd9if431uxIkQ
X-Received: by 2002:a05:7300:372c:b0:38d:74:dbb6 with SMTP id 5a478bee46e88-38d0074de74mr5490203eec.20.1798014367786;
        Wed, 23 Dec 2026 00:26:07 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-d2d-2239-8c34-6647.sta.dodo.net.au. [2403:4800:34cf:9200:d2d:2239:8c34:6647])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm42800310eec.13.2026.12.23.00.26.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 00:26:07 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>,
	stable@vger.kernel.org
Subject: [PATCH] driver core: Don't reorder deferred devices while probing is blocked
Date: Wed, 23 Dec 2026 19:25:58 +1100
Message-ID: <20261223082558.39991-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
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

deferred_probe_work_func() moves every device it retries to the end of
dpm_list with device_pm_move_to_tail(), together with its children and
consumers, before it calls the probe. During a system sleep transition
probing is blocked, so the probe only returns -EPROBE_DEFER again, but
the move has been done by then.

At that point the devices are not on dpm_list: the PM core has them on
dpm_prepared_list, dpm_suspended_list, dpm_late_early_list or
dpm_noirq_list, depending on how far the transition has got.
device_pm_move_last() takes them off that list. The resume phases and
dpm_complete() walk those lists, so the moved devices get neither their
resume callbacks nor ->complete(), stay marked as prepared and
suspended, and keep the runtime PM reference taken in device_prepare().
Nothing reports it.

The work can run in the middle of a transition because
deferred_probe_timeout_work_func() triggers it from a timer. With
CONFIG_MODULES the default is for it to expire 10 seconds after the
last driver was registered.

With v7.4 in QEMU (powernv9, where the six PCI root ports stay on the
deferred list waiting for a supplier), suspending the devices about 9
seconds after boot with pm_test set to "devices", a pm_test_delay of 15
and initcall_debug:

  PM: suspend entry (s2idle)
  PM: suspend debug: Waiting for 15 second(s).
  probe of 0000:00:00.0 with driver shpchp returned -517 after 17 usecs
  [and the other five]
  pci 0000:00:00.0: deferred probe pending: (reason unknown)
  [and the other five]
  PM: suspend exit

15 devices are then not resumed: the root ports, the NVMe controller,
the network card and the xHCI controller behind them, and the USB and
SCSI devices below that. With deferred_probe_timeout=1, which makes the
timer expire before the suspend, all of them are. Afterwards the NVMe
driver has no interrupts requested, reads from the NVMe and USB disks
hang, the network card does not answer, and a power-off hangs in the
shutdown of the NVMe controller. With this patch all 15 are resumed and
work.

I found this with hibernation, in out-of-tree work for PowerNV: there
the timer expired between the restore of the image and
dpm_resume_noirq(), and 53 of the 378 devices on dpm_noirq_list were
gone from it.

Stop processing the list while probing is blocked. The devices stay on
deferred_probe_active_list, and device_unblock_probing() triggers the
work again once the transition is over. device_block_probing() waits
for the work with wait_for_device_probe() after setting
defer_all_probes, which is what really_probe() already relies on when
it tests the flag.

If the timer expires during a transition, the "deferred probe pending"
warnings are no longer printed at all: the timer work moves every
deferred device to the active list before it prints them, they now stay
there until the transition is over, and the timer does not run again.
The rest of that work, fw_devlink_drivers_done() and
fw_devlink_probing_done(), still runs in the middle of the transition
as before. Keeping that work out of a transition altogether would be a
separate change.

device_link_add() and device_move() can reorder dpm_list too. They are
not reached from a blocked probe and are not changed here.

The reordering was added by the commit below. The flag tested here came
later, with commit 013c074f8642 ("PM / sleep: prohibit devices probing
during suspend/hibernation").

Fixes: 8153584e3fdf ("driver core: Move deferred devices to the end of dpm_list before probing")
Cc: stable@vger.kernel.org
Signed-off-by: Trung Lê <8@tle.id.au>
---
 drivers/base/dd.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 52123251965d..868fb663a997 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -98,6 +98,18 @@ static void deferred_probe_work_func(struct work_struct *work)
 	 */
 	mutex_lock(&deferred_probe_mutex);
 	while (!list_empty(&deferred_probe_active_list)) {
+		/*
+		 * While probing is blocked for a system sleep transition, a
+		 * probe would only be deferred again, and moving the device to
+		 * the end of dpm_list would take it, its children and its
+		 * consumers off the list the PM core has them on at that
+		 * point, so that they would not be resumed. Leave the devices
+		 * on the active list: device_unblock_probing() triggers this
+		 * work again.
+		 */
+		if (defer_all_probes)
+			break;
+
 		private = list_first_entry(&deferred_probe_active_list,
 					typeof(*dev->p), deferred_probe);
 		dev = private->device;

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.1


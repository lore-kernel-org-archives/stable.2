Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970994;
	b=EvR8bI5hfE3oMsrYySASNmX42C3gd2k3p7OBKSZPHaut9ccbGmZXXzCtf+vdmFPfrW4v
	 Wxnzw/hHd+VhlospthXzHF07fhonTTANjBFAgaDhBdLsGyli90RXbW1bJS5ypFW7y7cjp
	 vGQrPCX+2qbuzfmZ2r5582nyDWjZ9Jhj6RJni2iKNPiVw2e3thqcbukSOupToNDxMOjdO
	 N4buY/ffCZWD7Gno8GFMYcrVrjIshoagmvc4XOyqWD6Q6CG++9gJ7NGsHdTgwMwGyt9lP
	 WhXjH2s6w/fBl7jpLZF0mZnNjT8xn4rWtGEmtNevzHKjCo7NllW3oq3800CuMRgDo1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2gQceGpa2kQVNSajICiHMjZt2zEHTYdUxNFfjaP2dBs=;
	b=onFWfIhodfO5Vfqd8aNUlDwmgRx4pMfVmvgxWwL3PU72ghjRhH6W7Jawj+CUzy35B1yT
	 6Hqbvk4PM6QOnZTD2p7W/vSqfJcHi/hEqBwMEsjqvWsDawKjm7JIdM+/28jRCZ7Q78Hpt
	 nGn82vUjhDFTr6xW4BRLD3+LtMAeIoZaKoIlC/z5Hzhbwh2kA9yux+4w1kh/vVjrEokvv
	 jizdst6OMVhFvNpFGMszJAX7hWv3cHPwOetb+CxviDcZnOHOSrydMaJhJnuMuaa7DtJPN
	 f4kowLkG7H45I6hhEcloEYmtTw/AXK60nyDUL9XWXGam0lw1LyP/rND3Nt/fEdItjEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuJH68dI;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B747B606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B747B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuJH68dI
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so9089185e9.2
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:23:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970992; x=1798575792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2gQceGpa2kQVNSajICiHMjZt2zEHTYdUxNFfjaP2dBs=;
        b=SuJH68dIuARM/C8Weh9e5bIR96jutuQddhhzmnPnJVLhciT0wNb7VHFi0L4tOeqKz+
         iPFiBsR5S136GFV94FCG4k90bijHqyz9OXwJ3kMIee2BvvQ7Iy9+kEd8yrdYBySCO0kM
         NrNFibE2DPLT7Og9oQXjKX1J0/NnwOuBWJNICHMBdYnh9EK77tB9uaOGEuTO5BztN3xC
         3eVp3mjBEWmxsC1UqdVztumOhBlB1+hmc6/fVxXGyaCGlyvpQfMF/ywHdQ4qRCOUOgy7
         Wmln8190MRsmDxB/k6ost+/vGhL/vICnRcGf2Zrfj7TOhlgTTBpkM2NyaAl7utL2qUat
         cQsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970992; x=1798575792;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2gQceGpa2kQVNSajICiHMjZt2zEHTYdUxNFfjaP2dBs=;
        b=hiqCzi+RDm3/WExkhgxfu3Hmnl9Ms35Jq/KJLZlGdnz2sVs8fBRvW4/7yzzDfmE3CT
         03BTQ+antNK+0GdxxwBjITzaj8bgRYLt+L6sD3CUOoLYCC0t62DCJGTcbKqC9Uckz493
         QP+ewh0kvo3DifUWj7ZN4Mnt0GWOuzOvPtR1IjsKTsJ/GpQUQyRd71hTtyv81hAnAQPd
         2WfnpjPYpGt+kMSnSEWIEepM2JZ6zU5/yntW6c4Itcg6OCzG0Vnsbei5d+UbfYIoSMUv
         vlN3nVEe9rC2DHviJMsNR5mX8ngPSFyS0H8oDaNiygOeySfF6e2fyrvksFQiA/En8uCM
         xkUQ==
X-Forwarded-Encrypted: i=1; AL+hErEIOYCOxW/z0MNyXUW9Lmb+DJMYmhrn85VraEan+K/KH+spYM0VCH/uEbzI86i2VodlTmnT+uM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3nU4GAwlkSZOqgqiOaLu1aOyKYqm5rDSXSy3UN4cEnVGcGm6T
	7Q2f+FbDCeqbkSaiZLDoaGhsfY8wr6L4lefrFKHOD9CESMWEmDFvKBN3RUMKZFn1
X-Gm-Gg: AZFdTZepNBC3lXEfol0bJE7H6gi/1VSU+t0fthGlEZM2m9DnFLwST57UPRpMKR6liog
	lXlXAY46fEi3+ZSwNFFtHzlN687Ujy0G2YqHUVLN/mxGDO3R77/bW3i62tU2taK6criy4I9zVjH
	F7nk8NwBYSy5zinO271vawXeB+v2MNiSWLDAkmctlFLKkkpIVdEsjhwldYHxOonO0YO+tca5iYW
	VtBbyAYOX5sbadl9EgkFSSArTEYpwDsDpnXmchNzdXiAmMFIVCJQr+L/ODblePDRYxesL+H1Qhz
	koq1kas8QNiWAGUsyrsKOVqBo6md1PMJ1m3Z4R8+RdJa3DrOwKSfkM0WaAkHklWvqwIrhgQ6gfx
	87VWKAeshlFjQzjP0M4vYRWe/qkLqpyHOgAou/d6lzdz6KslmjV7IIyj4phpxkV87Gc4pfz05Hr
	Il9Uun5t7EzI3aX1PIBORkcYRxxe7w6iUH31msR2WUPfBHsxaAMsKxuHqF5XFjSb4MaZuftB3Ee
	e8bE2tkIUBQ/Km1FIyLM0Dev1rupXBTnWBXiVawEW5ssOPLXnewAOzb5ZcISd9Oh6Mg9XclDXjQ
	v9rE/qwRvBkUwSlDlJZp7rMG7MY8B8bojswzKY4LBC4iLoU/ztXkGghDpSEfq++stUuhc1HtTVJ
	etyEJQtQkXREY4U7mpB75Q7/68XqdK35MIKdmouWP0bUSqDgr2RNacH2lM+CSuI/ABSwXwFKQsa
	Q9kGEGZrGaBGob0qzzKDYrc3fmh7Z2HwlAq/FPlqExzMeaBMlSeem8pcMoJLbGJU+5YbY=
X-Received: by 2002:a05:600c:c107:b0:4bd:c114:f278 with SMTP id 5b1f17b1804b1-4bdcf8a16f6mr50279035e9.17.1797970992009;
        Tue, 22 Dec 2026 12:23:12 -0800 (PST)
Received: from localhost.localdomain (90-154-202-172.ip.btc-net.bg. [90.154.202.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0d5ec9fsm299438495e9.0.2026.12.22.12.23.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:23:11 -0800 (PST)
From: Georgi Valkov <gvalkov@gmail.com>
To: briannorris@chromium.org
Cc: francesco@dolcini.it,
	kees+treewide@kernel.org,
	flynnnchen@tencent.com,
	linux-wireless@vger.kernel.org,
	stable@vger.kernel.org,
	gvalkov@gmail.com
Subject: [PATCH] wifi: mwifiex: sdio: add extra delay for firmware ready on SD8887
Date: Tue, 22 Dec 2026 22:20:33 +0200
Message-ID: <20261222202033.89553-1-gvalkov@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Commit 1c5d463c0770 ("wifi: mwifiex: add extra delay for firmware
ready") added a 100 ms delay after the firmware reports ready, to work
around the firmware returning ready before it has completed its
initialization. It was enabled only for the IW416 (SD8978).

The same problem is seen on the 88W8887 (SD8887). On a Linksys
WRT3200ACM (Armada 385, 88W8887 on SDIO), the Bluetooth driver
(btmrvl_sdio) downloads the combined firmware image first, so mwifiex
finds the firmware already running and skips the download. The first
command sent to the firmware after that, FUNC_INIT, then sometimes
never gets a response:

  mwifiex_sdio mmc0:0001:1: WLAN FW already running! Skip FW dnld
  mwifiex_sdio mmc0:0001:1: WLAN FW is active
  mwifiex_sdio mmc0:0001:1: mwifiex_cmd_timeout_func: Timeout
    cmd id = 0xa9, act = 0x0
  mwifiex_sdio mmc0:0001:1: info: _mwifiex_fw_dpc: unregister device

The driver is then unloaded and the radio stays unavailable until the
next reboot. Both warm and cold boots are affected.

Instrumenting mwifiex_check_fw_status() showed that the firmware
status is already FIRMWARE_READY_SDIO on the first poll, so the extra
delay is the only thing the flag changes.

Without the delay, 2 out of 3 boots hit the timeout. With the delay
enabled, none of 7 boots (warm and cold) did.

Enable fw_ready_extra_delay for SD8887.

Cc: stable@vger.kernel.org
Signed-off-by: Georgi Valkov <gvalkov@gmail.com>
---
 drivers/net/wireless/marvell/mwifiex/sdio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Usually the timeout during init is followed by kernel panic, which is
addressed separately in another PR:
wifi: mwifiex: sdio: fix NULL dereference and deadlock in mwifiex_sdio_work()

I used a custom build of OpenWrt main for WRT3200ACM,
during development and testing.

timeout:
mwifiex_sdio mmc0:0001:1: ++ mwifiex_check_fw_status  delay 0  tries 0/1  ret 0
mwifiex_sdio mmc0:0001:1: WLAN FW already running! Skip FW dnld
mwifiex_sdio mmc0:0001:1: WLAN FW is active
10.4 seconds later:
mwifiex_sdio mmc0:0001:1: mwifiex_cmd_timeout_func: Timeout cmd id = 0xa9, act = 0x0
mwifiex_sdio mmc0:0001:1: num_data_h2c_failure = 0
mwifiex_sdio mmc0:0001:1: num_cmd_h2c_failure = 0
mwifiex_sdio mmc0:0001:1: is_cmd_timedout = 1
mwifiex_sdio mmc0:0001:1: num_tx_timeout = 0
mwifiex_sdio mmc0:0001:1: last_cmd_index = 1
mwifiex_sdio mmc0:0001:1: last_cmd_id: 00 00 a9 00 00 00 00 00 00 00
mwifiex_sdio mmc0:0001:1: last_cmd_act: 00 00 00 00 00 00 00 00 00 00
mwifiex_sdio mmc0:0001:1: last_cmd_resp_index = 0
mwifiex_sdio mmc0:0001:1: last_cmd_resp_id: 00 00 00 00 00 00 00 00 00 00
mwifiex_sdio mmc0:0001:1: last_event_index = 0
mwifiex_sdio mmc0:0001:1: last_event: 00 00 00 00 00 00 00 00 00 00
mwifiex_sdio mmc0:0001:1: data_sent=1 cmd_sent=1
mwifiex_sdio mmc0:0001:1: ps_mode=0 ps_state=0
mwifiex_sdio mmc0:0001:1: ===mwifiex driverinfo dump start===
mwifiex_sdio mmc0:0001:1: info: MWIFIEX VERSION: mwifiex 1.0 (0.0.0.p0)
mwifiex_sdio mmc0:0001:1: SDIO register dump start
mwifiex_sdio mmc0:0001:1: info: _mwifiex_fw_dpc: unregister device
mwifiex_sdio mmc0:0001:1: SDIO Func0 (0x0-0x9): 43 03 04 04 05 00 00 02 03 00
mwifiex_sdio mmc0:0001:1: SDIO Func1 (0x10-0x17): 00 00 00 00 ff ff 00 00
mwifiex_sdio mmc0:0001:1: SDIO Func1: (0x8) 00 (0x58) 00 (0x5c) 08 (0x5d) 00 (0x60) 07 (0x61) 0c (0x62) 00 (0x64) 00 (0x65) 0a (0x66) 00 (0x68) 00 (0x69) 00 (0x6a) 00
mwifiex_sdio mmc0:0001:1: SDIO Func1 (0x90-0x9a): dc fe 1e 00 1d 00 00 00 00 00 00
mwifiex_sdio mmc0:0001:1: SDIO Func1 (0x90-0x9a): dc fe 1e 00 1d 00 00 00 00 00 00
mwifiex_sdio mmc0:0001:1: SDIO register dump end
mwifiex_sdio mmc0:0001:1: ===mwifiex driverinfo dump end===
mwifiex_sdio mmc0:0001:1: == mwifiex dump information to /sys/class/devcoredump start
mwifiex_sdio mmc0:0001:1: == mwifiex dump information to /sys/class/devcoredump end
usually continues with kernel panic:
Unable to handle kernel NULL pointer dereference at virtual address 00000068 when read

diff --git a/drivers/net/wireless/marvell/mwifiex/sdio.c b/drivers/net/wireless/marvell/mwifiex/sdio.c
index 417dc2649b99..ff23bc1ee218 100644
--- a/drivers/net/wireless/marvell/mwifiex/sdio.c
+++ b/drivers/net/wireless/marvell/mwifiex/sdio.c
@@ -454,7 +454,7 @@ static const struct mwifiex_sdio_device mwifiex_sdio_sd8887 = {
 	.can_dump_fw = false,
 	.can_auto_tdls = true,
 	.can_ext_scan = true,
-	.fw_ready_extra_delay = false,
+	.fw_ready_extra_delay = true,
 	.host_mlme = false,
 };
 
-- 
2.56.1


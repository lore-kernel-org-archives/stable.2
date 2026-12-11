Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003077;
	b=aUJezDfoqrbFqa0GTBBfNhwYZxCR6En6TvIpQxNBFaMpIHzWBo2NWqmxd4h22d/mDSRu
	 2Y5HvuOsj6sI2SBKoOWtwltE68ZoW/Hy+WyNTIa5id5Zz8ZKoCa8+ifykNuc00yVxIm3r
	 rN1j39UUMzPkQI9uGaBcOEfP0pecrxg99e3i3MKLzuemtO/UA2fap84P9cJR65g433w9q
	 /onSnx/6vo/ntpomiVQaiSxMu9m+GtTMSJ/HymWS5Wzoif5mN11e+ZLHUPO5mTNoDV+IM
	 kgrozaip16tK+n+eT7qFSW8v1M399gK1LN/AWEOnE+Dcbw5h8mvhQrddnwGGgvwzgmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003077;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=k+Fx17eW5opxg9RdmwxY/QLsyaNczAsHtkYXAebh3IQ=;
	b=4l+iWpwyqFHI/XFRumSDzEh0YwX5N2Yj1XGdpLTMx/CzyPIPRCsfpuPSDbEYMr4B8TFi
	 xr8MLpr/cMLoXiZ57okgcbR3ieqMCB6p1JspqjNL4yV7cSpDA6a54WKw2C7s/2WdFk3GV
	 7EoJP8DT5daRNvsqYsswzGkffOsM4V8vSeXZ53LLliskGKCH/MYe3O51ZbdMIkVd3ivf7
	 j4G9dL5w5C/HhBR9lgh1YHTWSgNnXFz3THjjKFSKrweEpSg7btlWniYOUYolNIx9PqLnz
	 Mu2dK1WSM5wtH216xCu2uhHsRJTLHocKK7B91nF328i8b4sE4EBNrGOZm9GmjGVWa1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MMnPcMLB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B409F606A335;
	Fri, 11 Dec 2026 15:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MMnPcMLB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797003077;
	b=ypNwjS+QLWokmraXUZWOz7rbonD4BcVLQo72Te9dQT9zeoYclBQ9pcZW0A/Sctx9bdOO
	 vBPF46BhOfTyTl+47TXv82yqemBGGfOl/RGfavf75w4kUxl+OeJtU8CKf8tVlXvIZ3ypW
	 qAE/PSkQO5vF92Z92img6s1ZrWLX79lRBc9exKTpZ4zOzVG6U4llQEC5WVDQey+WUhyxK
	 GilVe5JnhtdHDnvKDycbDltGJGZgOZFa36yNLoWMxfcrDKASryt4Xwb257ndGGT9x7uoZ
	 9MgbTDWjKTINvhcplJOxIjNSdeCPgL1kuSspMdcAT24vn051SFbtDQ86y1418YpmlIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797003077;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=k+Fx17eW5opxg9RdmwxY/QLsyaNczAsHtkYXAebh3IQ=;
	b=covSRHEesL+PzEP8Q0Cz8kjZQniv0zHpN+Du6dwdTkZSRwjewKK39kuwWSry6MMa6cMN
	 JQbZwh9HwNkcDwbKfJbygGTw38vt84J+lM/V8/v1ktNCaa+7s+LncrNIfWEPwpCWdnNge
	 ZgaRX8inNmzs7UDtBkLvcB4W3+3Z2CZvRqUVX8RuW2tvlf7MYulh8X/Q56KmmVW3OsCvn
	 YaXWOnFcDxM8ZXdGoeVaLjizRA8tILHNfwi2oaf1Etdv6ENEnCnszfNhFX6S7fGG/IOJR
	 Cak/B1XvVw0U6tFlEp2JTaBaD8Yl18b7k5Ys5uEK0A3RStdL10YyvGRsqgRnXgw9tsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A3BE71F01562;
	Fri, 11 Dec 2026 15:31:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003077;
	bh=k+Fx17eW5opxg9RdmwxY/QLsyaNczAsHtkYXAebh3IQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=MMnPcMLBy12vewSUSf00GZP7QK74LTeAts7WAmFh+S01Jip9sX0IzZEJcpcSLNI7D
	 m+i1MHHjyts2Pqcpw9Aq/+IltBfdK22udvYFFDoLQrezqHLLo16zZdDJ32OVAokexW
	 jAm8xsk3lOteLxAgjjY1lAI5CJPaXULHBz2fFb0TcyHA95HFdWQ+/OTKgmuvf884gH
	 dIUYleDSos04ahJecayT1Jmm/wn4HOqTOyEKXlS+s+Qvf3HvaMsjKXuNfxZoB+MWn9
	 P+7mwgvPYkVJ+BxaNctY5K2BmWUlmPI7OHZNZVNZCM80S9OVF2jK9ypYGHy9UNqel0
	 Mu9c1oBuOA+xg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F1EEE4D86D;
	Fri, 11 Dec 2026 15:31:13 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Subject: [PATCH v10 00/15] can: peak_usb: fixes and input validation
 hardening
Date: Fri, 11 Dec 2026 16:30:41 +0100
Message-Id: <20261211-canfd_check_channel_idx-v10-0-dae38e6429e4@peak-system.fr>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43S20oDMRAG4FcpuXYl50m88j1ESg4Tu7Zuy6YuL
 aXvblIRF8xKLydMvj/M5EIyjj1m8rS6kBGnPvf7oRSMPqxI2LjhDbs+lgPCKdeMUuiCG1Jchw2
 G7bp2DLhb9/HUORnBMccQIZJy+zBi6k83+uX1u86f/h3DsXK1Y9Pn434837InVvt+UsxiysQ62
 lEnvDc8SaT2+YBu2+VzPuLHYxpJjZr4HLPLGC9YAg/ALbdgWRMTM4zTZUwUDGRkEJRT1mITk3d
 ismA++YiGJeOdb2LqTkwVzGnuhfJGQ6JNTM8xvozpgjELQCUXTKn2zGCGiX9eBnUBQTqRXBIup
 CZmfrGiLWOmYBKN54E6Y6huYnaGcb2M2Tozj+X7WC+VUX+w6/X6BXbyuMA+AwAA
X-Change-ID: 20261007-canfd_check_channel_idx-a4d7a1a1ee7d
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>, 
 Dan Carpenter <error27@gmail.com>, Lukas Magel <lukas.magel@posteo.net>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Tristan Madani <tristmd@gmail.com>, 
 Tristan Madani <tristan@talencesecurity.com>, 
 =?utf-8?q?Stefan_G=C3=BCnther?= <stefangun@pm.me>, 
 Joas Antonio dos Santos <joasantonio108@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797003072; l=20860;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=iFfh7FJQGbipI5tiBojk6g7We6uTHGGfNujn/zWdn14=;
 b=LJKbig256iUC6PtkbQPcJHT5vc2BV8V1PwRodD8lDrJbCcrsde+W0UuJuS34yxI3/oxQbeMfr
 EaBUKda3UDLCyduTXKFjDs7eHfAwFUr+iNsl1zN7isUrWC5bc35xc+Y
X-Developer-Key: i=s.grosjean@peak-system.fr; a=ed25519;
 pk=bP7QV2zvvAKAfConZlUOGKGEcXL64SNUpVUm++Ai+/c=
X-Endpoint-Received: by B4 Relay for s.grosjean@peak-system.fr/20261020
 with auth_id=1250
X-Original-From: =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>
Reply-To: s.grosjean@peak-system.fr

This series contains bug fixes and input validation improvements for
the PEAK-System USB CAN drivers.

Patch 1, by Tristan Madani, fixes a use-after-free of the restart timer
on PCAN-USB disconnect. It was applied together with v9, and Marc asked
to carry it in this series.

Patch 2 fixes CAN error frame generation, where CAN_ERR_CNT overwrote
previously set CAN error flags.

Patch 3 adds bounds checks to the PCAN-USB RX parser, so that
truncated or malformed records are rejected instead of being read
beyond the received data.

Patch 4 replaces the open-coded bitmask operations on the device state
flags with bitops, which makes their updates atomic. Patches 5 and 8
rely on it.

Patch 5 validates the channel numbers received from PCAN-USB FD
devices, rejects records for channels that are not set up, and stops
RX on all channels before they are released, on disconnect as well as
on probe failure.

Patch 6 fixes the RX parsing of self-received RTR frames with SRR set,
which left the RX cursor one byte behind.

Patches 7 and 8 fix related issues found while reviewing the above:
the same channel slot check in the PCAN-USB Pro driver, and the netdevs
being registered before their channels are initialized. Patch 8 also
makes the decoders ignore the records of a channel that is not started.

Patches 9 and 10 add the missing validation of the data received from
PCAN-USB Pro devices: the data length of the CAN frames, and the record
count of the messages, which could make the decoders read past the
received data.

Patch 11 stops dumping stale RX buffer bytes on decode errors, dumps an
undecodable URB only once, and rate limits the decode error messages.

Patches 12 and 13 fix uninitialized data that could be returned to
userspace as the CAN channel ID of the PCAN-USB and of the PCAN-USB
Pro. Patches 14 and 15 stop sending uninitialized stack and heap bytes
to the devices, in the PCAN-USB commands and in the restart commands of
all the adapters.

An LLM-based coding assistant was used for most patches of this series:
to analyse the review reports and the driver code, to draft parts of the
fixes and of the commit messages, and to review the patches before
posting. I reviewed, built and tested all the changes on the hardware
and take full responsibility for them. Up to v8, this was recorded with
Assisted-by: tags, which this version drops after commit 1e035297ffda
("docs: remove Assisted-by references").

---
Changes in v10:
- Rebase on linux-can-next-for-7.5-20261210. Marc took the v9 patches
  out of the linux-can-next pull request until the issues found by
  Sashiko are fixed, and asked for this v10:
  https://lore.kernel.org/r/20261207-innocent-tuatara-of-fury-873439-mkl@pengutronix.de
  https://lore.kernel.org/r/20261207-curious-laughing-grasshopper-9834ab-mkl@pengutronix.de
- New patch 1: Tristan Madani's "can: peak_usb: fix use-after-free on
  PCAN-USB disconnect" (v3), applied together with v9, unchanged, with
  my Reviewed-by given on the list:
  https://lore.kernel.org/r/20261030112039.422849-1-tristmd@gmail.com
  The v9 patches are renumbered: v9 patches 1 to 14 are now 2 to 15.
- Patch 7 (was 6): commit message only: add Marc's paragraphs on the
  window between this patch and patch 8, written from my answer to the
  Sashiko review of the pull request.
- Patch 8 (was 7): squash "can: peak_usb: ignore the records of a
  channel that is not started", as Marc asked, instead of a separate
  fix on top of the pull request:
  https://lore.kernel.org/r/20261207-peak_usb_not_started-v1-1-ba95ea384ee9@peak-system.fr
  Changes since that v1, after its Sashiko review:
  https://lore.kernel.org/r/sashiko-outbox-254537@kernel.org
  - drop the bypass that let the RX callback decode the URBs of a
    channel that is not started when its siblings were open: it let a
    timestamp record be decoded before or during the time reference
    initialization of the channel being opened (High and first Medium
    issues);
  - wait for the readers with synchronize_net() instead of
    synchronize_rcu(), since ndo_stop() runs under RTNL (Medium);
  - set the STARTED bit after smp_mb__before_atomic() and read it with
    test_bit_acquire(), so that a decoder that sees the channel started
    also sees what dev_start() did (Medium);
  - kill the RX URBs of the channel right after clearing the bit, so
    that the records of its siblings carried by these URBs are not
    lost for a whole grace period (v1 lost about 3 frames of a sibling
    per close; now at the level of the code without the fix).
  The cover letter of that v1 also corrected my reply to the Sashiko
  review of 17/24: the records for a channel that is not started were
  not seen on hardware, the race was found by review only.
- Not changed: the netdev_err() calls of the command helpers before
  register_candev(), reported by Sashiko on v9 07/14 and answered on
  2026-11-26: cosmetic, for a separate linux-can-next patch.
- Patches 2 to 6 and 9 to 15: no change, apart from the rebase.
- Tested with the whole series built against v7.0 (same peak_usb code
  as v9 plus the squashed fix), on a PCAN-USB X6 (three modules), a
  PCAN-USB FD and a PCAN-USB Pro FD, with a PCAN-USB Pro as sender:
  frames received by each channel 0 while its sibling channel 1 is
  opened and closed 30 times (4 runs, 480 closes: 27 frames lost, 18
  without the fix); 150 first opens of a device under traffic; CAN and
  CAN FD data on all channels; module removal with the interfaces up.
  No BUG/WARN. The races fixed in patch 8 were not reproduced.
- Link to v9: https://lore.kernel.org/r/20261126-canfd_check_channel_idx-v9-0-abe0099b4585@peak-system.fr

Changes in v9:
- Rebase on linux-can/main (aa40afa831eb), which now contains
  "can: peak_usb: pcan_usb_fd_decode_buf(): accept short uCAN
  end-of-list records". No conflict and no code change: v8 received no
  review.
- Patch 4: change the Fixes: tag to 0a25e1f4f185, which introduced the
  unchecked usb_if->dev[] indexing; a6921dd524fe only added the range
  check. Patch 4 covers the NULL pointer dereference fixed by Joas
  Antonio dos Santos' patch, which uses the same Fixes: tag:
  https://lore.kernel.org/r/20261110-pcan-usb-fd-nodev-v1-1-fc11effbfafa@gmail.com
- Drop the Assisted-by: LLM tags, after commit 1e035297ffda ("docs:
  remove Assisted-by references"), and describe the tool use in the
  cover letter instead.
- Tested again on the new base, with PCAN-USB Pro FD, PCAN-USB FD,
  PCAN-USB Pro and PCAN-USB on the same bus, the driver built against
  v7.0 and checked with usbmon: probe; CAN channel ID read and write on
  both PCAN-USB Pro channels; about 300 bus-off/auto-restart cycles on
  five channels, then 85 on all six; hot unplug and re-plug of each
  adapter during traffic; module removal with all the interfaces up
  while bus-offs were occurring. An auto-restart that fired while the
  last interface was being unbound failed with -ENOENT and was logged:
  this is pre-existing and part of the restart issues left for a
  separate series. In a second setup, a PCAN-USB X6 (three modules, six
  channels) was tested with the same driver: probe; about 300
  bus-off/auto-restart cycles on each of its channels; hot unplug and
  re-plug during traffic; module removal with all the interfaces up.
  CAN FD data was also checked at 500 kbit/s and 2 Mbit/s with bitrate
  switch between the six X6 channels and those of a PCAN-USB FD and a
  PCAN-USB Pro FD, each channel sending in turn, then all of them at
  once: about 486000 received frames, none lost or corrupted.
- Link to v8: https://lore.kernel.org/r/20261103-canfd_check_channel_idx-v8-0-4e8b2c0a8806@peak-system.fr

Changes in v8:
- Drop v7 patches 2 ("can: peak_usb: add missing includes", by Marc)
  and 3 ("can: peak_usb: sort ctrlmode_supported flags"), which are
  cleanups, so that this series only carries fixes. None of the fixes
  depends on them. I'll send them to linux-can-next once net-next
  reopens, unless Marc prefers to apply his patch directly. The
  remaining patches are renumbered: v7 patches 4 to 13 are now 2 to 11.
- Patch 3 (was 5): kept in this series, since patches 4 and 7 rely on
  the atomic state flag updates.
- Patch 7 (was 9): commit message only: name the multi-channel
  adapters that share the interface resources (PCAN-USB Pro FD and
  PCAN-USB X6) instead of the single-channel PCAN-USB FD, and say that
  the command buffer released on failure belongs to all the CAN FD
  adapters.
- Patch 10 (was 12): drop the trailing colon of the PCAN-USB Pro "got
  unsupported rec in usb msg" message, since this message and the dump
  of the URB are rate limited separately, and say so in the commit
  message.
  Found by Sashiko AI review on v7:
  https://lore.kernel.org/r/179349933002.3127.4498885660427450789@kernel.org
- New patch 12: pass the dev_num argument of the PCAN-USB Pro GETDEVID
  record, which pcan_msg_add_rec() read with va_arg() without the
  caller passing it, and which could be returned as the CAN channel ID.
  Found by Sashiko AI review on v7:
  https://lore.kernel.org/r/179349933109.3127.16204326690893554658@kernel.org
- New patch 13: don't send uninitialized stack bytes to PCAN-USB
  devices when setting the bitrate or the CAN channel ID. Pre-existing
  issue found by Sashiko AI review on v7, same report as above.
- New patch 14: allocate the buffer of the asynchronous restart
  commands with kzalloc(), since none of the adapters fills the whole
  part of it that is sent to the device. Pre-existing issue, found
  while checking the other adapters for the issue fixed by patch 13.
- Not changed, after review of v7:
  - patch 4 (was 6): on probe failure, peak_usb_stop_rx() clears
    CONNECTED before the failing channel is unregistered, so that its
    ndo_stop() neither sends bus off nor turns off the calibration
    messages. This path is only reached when sending bus off to this
    channel has just failed, so these commands would most likely fail
    as well, and patch 7 removes this call;
  - asynchronous restart URBs not killed before free_candev():
    pre-existing, left for the separate series announced in v6;
  - pcan_usb_wait_rsp() checks neither the length nor the function of
    the response: pre-existing, left for a later hardening series.
- Tested on PCAN-USB Pro, PCAN-USB Pro FD, PCAN-USB FD and PCAN-USB on
  the same bus, with the driver of this series built against v7.0,
  checked with usbmon: probe; bitrate changes (250k/500k) and CAN
  channel ID writes on PCAN-USB, which also re-enumerates the device;
  CAN channel ID read and write with ethtool -e/-E on both PCAN-USB Pro
  channels; about 40 bus-off/auto-restart cycles on all six channels;
  hot unplug and re-plug of each adapter during TX/RX traffic with its
  interfaces up; module removal with all the interfaces up. The new
  error paths of the decoders were not exercised.
- Link to v7: https://lore.kernel.org/r/20261030-canfd_check_channel_idx-v7-0-fc4a3faf3acf@peak-system.fr

Changes in v7:
- Patch 3: also sort the flags added to ctrlmode_supported at runtime
  in pcan_usb_init().
  Found by Sashiko AI review on v6:
  https://lore.kernel.org/r/179281433115.3130.15136732593858786026@kernel.org
- Patch 6: on probe failure, also stop RX on the channel being probed,
  which may already be open at this point of the series, and not only on
  its previous siblings, as the comment of peak_usb_stop_rx() says. The
  remaining use-after-free on this path is pre-existing and fixed by
  patch 9.
  Found by Sashiko AI review on v6:
  https://lore.kernel.org/r/179281433224.3130.6010222623227756144@kernel.org
- Patch 9: don't log "can%d removed" for channels that were created but
  never registered, when probing fails. Commit message: the RX of the
  channels already registered is still stopped if registering a later
  one fails.
  Found by Sashiko AI review on v6:
  https://lore.kernel.org/r/179281433446.3130.6290059781976829176@kernel.org
- Patch 11: commit message only: describe what the old
  pcan_usb_pro_wait_rsp() code could actually do (accept a truncated
  response and return stale request bytes as the channel id), instead of
  walking past the command buffer, which the current callers prevent.
  Found by Sashiko AI review on v6:
  https://lore.kernel.org/r/179281433565.3130.14307625292135673040@kernel.org
- Patch 3: add the Assisted-by: tag.
- Not changed, after review of v6:
  - PCAN-USB restart timer not stopped before free_candev() (reported
    on patch 9): this is fixed by Tristan Madani's patch, which is
    independent of this series and applies on top of it:
    https://lore.kernel.org/r/20261025210256.629830-1-tristan@talencesecurity.com
  - patch 8: the pre-existing NULL usb_if dereference and use-after-free
    on the probe error path are fixed by patch 9; a record for an unset
    channel still stops the decoding of the URB, and can no longer
    happen once patch 9 is applied, while patch 12 rate limits the dump;
  - patches 6 and 9: bus-off not sent to a still attached device when
    CONNECTED is cleared before unregister_candev() (probe failure with
    an opened channel, unbind): pre-existing, left for the separate
    series announced in v6, together with the netdev_err() messages of
    the command helpers during probe.
- Tested on PCAN-USB Pro FD, PCAN-USB Pro and PCAN-USB plugged on the
  same hub, with the driver of this series built against v7.0: probe,
  hot unplug and re-plug of the PCAN-USB Pro FD and of the PCAN-USB
  with their interfaces up (one "removed" message per registered
  channel), module removal with all the interfaces up. The probe error
  path that skips the message for unregistered netdevs was not
  exercised.
- Link to v6: https://lore.kernel.org/r/20261022-canfd_check_channel_idx-v6-0-197704231551@peak-system.fr

Changes in v6:
- Patch 6: clear CONNECTED under RTNL in peak_usb_stop_rx(), so that it
  is serialized with peak_usb_ndo_open(): no RX URB can be anchored but
  not yet submitted when the RX anchors are poisoned, which made
  usb_poison_anchored_urbs() busy-wait.
  Found by Sashiko AI review on v5:
  https://sashiko.dev/#/patchset/20261020-canfd_check_channel_idx-v5-0-a62b35b867f0@peak-system.fr?part=6
- Patch 7: update rx_bytes together with rx_packets, once the SRR byte
  has been checked, so that a frame dropped because this byte is
  missing is not counted.
  Found by Sashiko AI review on v5:
  https://sashiko.dev/#/patchset/20261020-canfd_check_channel_idx-v5-0-a62b35b867f0@peak-system.fr?part=7
- Patch 4: add Cc: stable, since patch 7, which is tagged for stable,
  relies on the bounds check it adds.
  Found by Sashiko AI review on v3:
  https://lore.kernel.org/r/179262353124.3131.13235647451945152794@kernel.org
- New patches 10 and 11: validate the data length of PCAN-USB Pro CAN
  records, and don't read past the received message in the PCAN-USB Pro
  decoders. Pre-existing issues found by Sashiko AI review on v3 to v5:
  https://lore.kernel.org/r/179264019905.3131.17443314322038603114@kernel.org
- Patch 12 (was 10): also remove the dumps done by the PCAN-USB Pro and
  FD decoders, which dumped the same URB a second time without any rate
  limit, and rate limit the decode error messages. New subject.
  Found by Sashiko AI review on v3 to v5:
  https://lore.kernel.org/r/179264020123.3131.12155600294986434879@kernel.org
- New patch 13: don't return an uninitialized PCAN-USB CAN channel ID.
  Pre-existing issue found by Sashiko AI review on v5:
  https://lore.kernel.org/r/179264020017.3131.2617691177294766125@kernel.org
- Patches 6 to 13: add the Assisted-by: tag, as required by
  Documentation/process/coding-assistants.rst.
- Not changed, after review:
  - patch 8: a record for an unset channel still stops the decoding of
    the URB, as the other malformed records do, and as in patch 6. This
    can no longer happen once patch 9 is applied;
  - PCAN-USB with CC_LEN8_DLC (reported on v3): checked on hardware
    (firmware 8.6.1), the device puts DLC data bytes in the records with
    a DLC of 9 to 15, so advancing the RX cursor by the DLC is correct;
  - the other pre-existing issues reported on v5 (asynchronous restart
    URBs and PCAN-USB restart timer not drained on disconnect, bus-off
    not sent on unbind, driver-loaded state not cleared on probe
    failure) will be addressed in a separate series;
  - patch 9: the "can%d removed" message logged on probe failure, and
    the netdev_err() messages of the command helpers during probe, are
    left as they are: they are cosmetic, and will be dealt with in that
    separate series.
- Tested on PCAN-USB, PCAN-USB Pro and PCAN-USB Pro FD on the same bus:
  probe, ethtool -e, reception of Classical CAN data and RTR frames of
  all lengths, of len8_dlc frames, and of back-to-back bursts, module
  removal with all the interfaces up, hot unplug of the PCAN-USB Pro and
  of the PCAN-USB Pro FD during RX and TX traffic. The new error paths
  of patches 10 to 13 were not exercised, since they need a malformed
  device.
- Link to v5: https://lore.kernel.org/r/20261020-canfd_check_channel_idx-v5-0-a62b35b867f0@peak-system.fr

Changes in v5:
- Register the netdevs only once all the channels of the interface are
  initialized, since they share resources during the init of a sibling
  (patch 9).
- Link to v4: https://lore.kernel.org/r/20261020-canfd_check_channel_idx-v4-0-bfbde81f8bab@peak-system.fr

Changes in v4:
- Register the netdev only once the channel is initialized, instead of
  only reordering unregister_candev() and dev_free() on probe failure
  (patch 9).
- Link to v3: https://lore.kernel.org/r/20261020-canfd_check_channel_idx-v3-0-74d17c5a599e@peak-system.fr

Changes in v3:
- Fix out-of-bounds read of the error counters in PCAN-USB bus events.
- Harden channel handling in PCAN-USB FD: publish/read channel slots
  with smp_store_release()/READ_ONCE(), clear them on teardown, stop RX
  on all channels on disconnect and on the siblings on probe failure,
  and reject ndo_open() once disconnected.
- Fix RX cursor desync for self-received RTR frames with SRR.
- Replace open-coded bitmask operations with bitops.
- Add channel slot checks to PCAN-USB Pro.
- Unregister the netdev before dev_free() on probe failure.
- Only dump received bytes, rate limited, on decode error.
- Link to v2: https://patch.msgid.link/20261009-canfd_check_channel_idx-v2-0-f7b772929791@peak-system.fr

Changes in v2:
- Kill all pending RX URBs before unregistering sibling netdevs.
- Reject records targeting unavailable channels during device
  initialization in rare corner cases involving malformed device
  input.
- Link to v1: https://patch.msgid.link/20261008-canfd_check_channel_idx-v1-0-0a3bb82f4e09@peak-system.fr

---
Stefan Günther (1):
      can: peak_usb: fix missing CAN_ERR_FLAG when reporting error counters

Stéphane Grosjean (13):
      can: peak_usb: harden PCAN-USB message validation
      can: peak_usb: replace open-coded bitmask operations with bitops
      can: peak_usb: harden channel handling in PCAN-USB FD
      can: peak_usb: fix RX cursor desync for self-received RTR frames with SRR
      can: peak_usb: reject records for unset channels in PCAN-USB Pro
      can: peak_usb: register the netdevs only once all channels are set up
      can: peak_usb: validate the data length of PCAN-USB Pro CAN records
      can: peak_usb: don't read past the message in PCAN-USB Pro decoders
      can: peak_usb: dump undecodable URBs once and rate limit decode errors
      can: peak_usb: don't return an uninitialized PCAN-USB CAN channel ID
      can: peak_usb: pass the dev_num argument of PCAN-USB Pro GETDEVID
      can: peak_usb: don't send uninitialized stack bytes to PCAN-USB devices
      can: peak_usb: don't send uninitialized heap bytes in restart commands

Tristan Madani (1):
      can: peak_usb: fix use-after-free on PCAN-USB disconnect

 drivers/net/can/usb/peak_usb/pcan_usb.c      |  75 ++++++++++-----
 drivers/net/can/usb/peak_usb/pcan_usb_core.c | 135 +++++++++++++++++++++------
 drivers/net/can/usb/peak_usb/pcan_usb_core.h |  10 +-
 drivers/net/can/usb/peak_usb/pcan_usb_fd.c   | 115 +++++++++++++++++------
 drivers/net/can/usb/peak_usb/pcan_usb_pro.c  |  97 +++++++++++++------
 5 files changed, 319 insertions(+), 113 deletions(-)
---
base-commit: 06462e38bdea32192e8d1404421b5db1e62ef07a
change-id: 20261007-canfd_check_channel_idx-a4d7a1a1ee7d

Best regards,
-- 
Stéphane Grosjean <s.grosjean@peak-system.fr>



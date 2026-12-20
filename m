Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756492;
	b=ZGHHNHMaNQJXl4Dp4bSKYucD3B1OIb9m7t7CAABgZKhQEJhFsjeOPBR12JqIF4mfrJiB
	 9hIw+zTUEAOAgJ1EhJTvz70RvSeVVf9HHSpVH86FbcGUiHI/BYirWSb62Mnqw4ZW9plJp
	 UV+6WENnUxEqZk/xmQBFZQFZVbfZQzo8eRPr9/C3EBUdd1rmlsEDdbtC/rM/9P3JG2fxT
	 7GOBIV2cwJCphunu/ulSIe4eXvLwwGSeNZduhnOGaj5QktGTRezwsNmlVS0Cdqq3bWkh8
	 W/RXpDe+S9uE7XWSlE5krwG/RNLiqD885uNVgfzZRxymS8xPEIgsW574HudzzWPWkCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+3qxHVuJ8m2okWrdXEMLFB8gVgHVCxjJyQzMp1Ay0SU=;
	b=2SyZggmu7hpbBoYQBk/XpvvVWsitEKFWIRP40TE6lS1DPj2f0O5QZhsPNp2aOMNh2wN9
	 9p0t3N+9wlnM7jL9xgUomEPosoXmh4k9wdcrXAHQnj6DNTE7G/tsMozF7PhT+3K//Roa/
	 00l4mVAYj2nPcFMFUeWT0Sq0Jrlrb8VQZ2BIUwxiyVAKj2PkcTgPTa7wrxQHtlDT1BP5O
	 aiAfOKT3cCScqA7/qs0XKtvpMih+D4jT0VtkjRGrGYDCWIomeHKENkJvT8npkLj74xMf2
	 fBjebzXOPr38noxcmkFRFUlpc84HsPs+dHVWUXLZOZFIIfilM4qwvRhDuZPv1frr7dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cbeoYIlQ;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89D2606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 08:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E89D2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cbeoYIlQ
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab58f2d41so400310eec.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 00:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797756491; x=1798361291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+3qxHVuJ8m2okWrdXEMLFB8gVgHVCxjJyQzMp1Ay0SU=;
        b=cbeoYIlQd2TqnIq21aucHaypQwZaOqivySKRLmDwIAPHsF4/EzxjATKVTpDn8YigHk
         cEInsYFVxlDqTvi565e0nUBCRWhp6IwP7RrVQczlpU/ArH3EVrOnrQUiRG5HN2NREtsB
         6bJ6KYd1bMlwGxPxt7RImfemMdpibtkucP/WegvxqVNrg0Ked3k1DNHYSylNF4Rqq6gY
         oaMi8BzwCHh3DbHAaqtZ3jvr8nuGxEU8jIQCcv7Y6HLKofSjKzgeQqwfcIajb5vVGAtg
         szYj31D+QONfCt0wdkSFeye7Yo7Zh1HEJ7JCbp617UC9u7IN5jQjfSjIQMAfErGo50yu
         QkPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797756491; x=1798361291;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3qxHVuJ8m2okWrdXEMLFB8gVgHVCxjJyQzMp1Ay0SU=;
        b=VhBDBbG/sRHTykmR0CSWk1blC6R5ibLl6uX4fmnjb8b7aBe8pI47Cjce4jkBdlw58s
         eNpjJo0csEza6DSNqArky8oJo/VklFk2KtnVXIMwDybpNKRf5s10rdLjwwtQC7Kmsrib
         o2m/kaghZbEAIavOpaVhd7UeVw/wky9jwfyy5QETDJehG4Eg+PEGSRsfogPyhiL4FXbA
         4iFNBM4QAYy1h0OScGVcXmADXkcNPyM/u6UIBRXoJl2BOnr1uPUQ64fDNRQ71HUiSbZg
         M+bLg+TV3nEDPWDTeIzdZR5N2n9A6RU98HtjvxJe8lhxfF6ljwZOjNWQqWJLpY5Qj6y1
         3GQQ==
X-Forwarded-Encrypted: i=1; AL+hErEr4hX6ABLthqMu8h+4uqKV8niMLa5DTBj60CO+c5r/QU6qxSs0FCAZIhY3jPy4z7WWxSfJpUI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh5G+iAzIE2qwn5h4ftXYmGWCSwwn1wMe8mYBMXZ5wXj5+Dlge
	c6A4dV3qsITp+qTTZB/sak0EFAoskEYQmT+sOfSfNnCtwFsZg9sNJIgD
X-Gm-Gg: AZFdTZf+LjDYWVsj5XfNma4oYlre4C8ZQDkp5QXzhLhU2NJ1RIY6kXot8AQ80hMlkkq
	H71lG6X+NW5+OJYfw2oUC4IqweCrzY2rwJV6aLBWXjTr7xCPqRcoe8FdBd+w3T1AhFBlXWecCYl
	kjLX/J1tnh2oXcvkJ+U/XToNlhdpL3nuh+LZUp8yVrUlWylgwGfmpu9tBL3DdbqnlEGB9HLYj08
	sHgn0YxtG2SFvSQP5zroRBGUINibWDVF+6Sp4osnRH6XOep6YyweVbhWsg/llViyAxG33AEkgzC
	ty63F1hUyCzYyu6cgu8Z+YMTokYNy04hNp9SndVI84fiRBDVEi3cdpsOd9XSSDWCwD6L5G8TS38
	bL7HsG2cXaiTkXsd3p0zD5CJLLaiseL3pkrHIdAWpr2ACvsX0VpQOnd9r3sMj+Y3wotxvIbAHMO
	gntRn7ZZ1zw1kPc62dZqj+Tvo3/a8aHeSriyt/0Aglg9H+d8ROlhEPvlzq/qyIg01rKCqBFJWiG
	VoIgddTJvhmayI84W7DFA1o18dbNXqJIpYR27KVFgvppUGMm/Cb0dhrTgPyNqoC7FCyiv8amhtp
	L8ryqZxcyrPp4Gz0xYKxXPYou1aFNLtqnOZI6YwhfXKDhM6msj2iE0lRRO4yho8t+d3fKmKyjdj
	3HfI=
X-Received: by 2002:a05:7300:6d08:b0:38a:b962:e631 with SMTP id 5a478bee46e88-38ab962e82bmr257650eec.28.1797756490964;
        Sun, 20 Dec 2026 00:48:10 -0800 (PST)
Received: from DESKTOP-0MCCH07.localdomain ([103.250.137.32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fe9dfesm12778306eec.2.2026.12.20.00.48.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:48:10 -0800 (PST)
From: Prachoday Sutar <prachodaysutar7@gmail.com>
To: shawn.lin@rock-chips.com,
	jh80.chung@samsung.com,
	ulfh@kernel.org
Cc: linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] mmc: dw_mmc: Always prepare a stop/abort command for data commands
Date: Sun, 20 Dec 2026 14:17:53 +0530
Message-Id: <20261220084753.5727-1-prachodaysutar7@gmail.com>
X-Mailer: git-send-email 2.25.1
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

dw_mci_prep_stop_abort() prepares a stop/abort command only for block
read/write, tuning, GEN_CMD and SDIO CMD53 transfers. For any other data
command, such as CMD8 (SEND_EXT_CSD), SD CMD6 (SWITCH_FUNC), ACMD13
(SD_STATUS) or ACMD51 (SEND_SCR), it zeroes host->stop_abort and returns
0.

send_stop_abort() still sends host->stop_abort with host->stop_cmdr as
the command register value. That writes CMD = START with opcode 0, so
the controller sends CMD0 (GO_IDLE_STATE) to the card, without the
stop/abort flag and without waiting for the data transfer. The card
drops back to the idle state and loses its RCA, bus width and timing,
and every following command fails until the card is re-initialized.

This happens on a data error in one of these commands, for example a
data CRC error while reading EXT_CSD, and on a command error such as a
response timeout. A single failed EXT_CSD read during initialization
thus turns into a card reset in the middle of the init sequence.

The stop command sent after a data error is a controller workaround
rather than something the protocol requires: the controller may not
raise DTO while data is left in the FIFO, and a command with
SDMMC_CMD_STOP set flushes the data path. That is why single-block
reads and writes, tuning and GEN_CMD already get CMD12. Do the same for
every data command other than SDIO CMD53, which keeps its CCCR abort.
host->stop_cmdr is then never 0 for a data command, and the error
handling in dw_mci_work_func() stays as it is.

If the card has already gone back to the transfer state, it may reject
CMD12, as it already may after a failed single-block read. The response
error is ignored there, as before.

Fixes: 90c2143a8f6d ("mmc: dw_mmc: guarantee stop-abort cmd in data errors")
Cc: stable@vger.kernel.org
Suggested-by: Shawn Lin <shawn.lin@rock-chips.com>
Signed-off-by: Prachoday Sutar <prachodaysutar7@gmail.com>
---
Changes in v2:
- Use the approach suggested by Shawn Lin: make CMD12 the default stop
  command in dw_mci_prep_stop_abort() instead of skipping the stop
  command, so the error handling in dw_mci_work_func() is unchanged and
  the data path is still flushed after a data error.
- New subject, since the fix is now different.
- Link to v1: https://lore.kernel.org/r/20261219092008.18685-1-prachodaysutar7@gmail.com

Found on a board with a vendor DesignWare MMC controller running a vendor
4.9 kernel: a data CRC error on the EXT_CSD read sent CMD0 and reset the
eMMC. The same code is still in mainline. This patch is build-tested only
(x86_64 COMPILE_TEST, W=1); I don't have a mainline-supported dw_mmc board
to test it on.

 drivers/mmc/host/dw_mmc.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/mmc/host/dw_mmc.c b/drivers/mmc/host/dw_mmc.c
index 24caae7e830..319761c946e 100644
--- a/drivers/mmc/host/dw_mmc.c
+++ b/drivers/mmc/host/dw_mmc.c
@@ -453,22 +453,23 @@ static u32 dw_mci_prep_stop_abort(struct dw_mci *host, struct mmc_command *cmd)
 	cmdr = cmd->opcode;
 	memset(stop, 0, sizeof(struct mmc_command));
 
-	if (cmdr == MMC_READ_SINGLE_BLOCK ||
-	    cmdr == MMC_READ_MULTIPLE_BLOCK ||
-	    cmdr == MMC_WRITE_BLOCK ||
-	    cmdr == MMC_WRITE_MULTIPLE_BLOCK ||
-	    mmc_op_tuning(cmdr) ||
-	    cmdr == MMC_GEN_CMD) {
-		stop->opcode = MMC_STOP_TRANSMISSION;
-		stop->arg = 0;
-		stop->flags = MMC_RSP_R1B | MMC_CMD_AC;
-	} else if (cmdr == SD_IO_RW_EXTENDED) {
+	/*
+	 * Send a stop/abort command for every data command, not only for
+	 * those that strictly need one. After a data error the controller
+	 * may not raise DTO while data is left in the FIFO; a command with
+	 * SDMMC_CMD_STOP set flushes the data path. It also keeps the command
+	 * register value non-zero: a zero value would send CMD0 and reset
+	 * the card.
+	 */
+	if (cmdr == SD_IO_RW_EXTENDED) {
 		stop->opcode = SD_IO_RW_DIRECT;
 		stop->arg |= (1 << 31) | (0 << 28) | (SDIO_CCCR_ABORT << 9) |
 			     ((cmd->arg >> 28) & 0x7);
 		stop->flags = MMC_RSP_SPI_R5 | MMC_RSP_R5 | MMC_CMD_AC;
 	} else {
-		return 0;
+		stop->opcode = MMC_STOP_TRANSMISSION;
+		stop->arg = 0;
+		stop->flags = MMC_RSP_R1B | MMC_CMD_AC;
 	}
 
 	cmdr = stop->opcode | SDMMC_CMD_STOP |

base-commit: 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3
-- 
2.25.1


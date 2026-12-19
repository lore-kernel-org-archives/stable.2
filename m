Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672030;
	b=iTHOoSkyU+GOn1qtpNGLCaxLLzi8ATNn3J/ygMVJql/wBildmFI8EtfTGAPo2/v3CT1W
	 hWAyuy4MAaj8FUQSK6aebD0ce7FXt++5lIIQufrH0pjWTCgBsGV2HzbWBkyiG6mNkPGZM
	 RN9LQSPMjq4qgg2/mnm6A0ZRPlKqP6TwM8kn+sANNraGuI6D4p/LQo2FLbT3Y4Me4ONU1
	 hv4N/Bl07L0wGnHqRdzp+cB4LrKK8dd1Xbeo0F2OJXHm5D8cpD9lEWtgn+YD7xFOQ3RgU
	 r8X0WST+aGRhQMKyAlKq81C0Gr7OFYqBSd4icyW7CDjUppyUzXTViN+YTwO7di1AszA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+3jz4rs/wKhl3DQOXd03bsj1mo4pIZJxHKL2Adjrs0E=;
	b=kqRLAuEur7ngij7ZfNg9y6SAsS+j9tOpASlWhiAFK+/W8T5UDAuO/OFlH+cZA2toVovC
	 aRLm0p8RG5S2ntAoc6f1qNYuu+Zp7BIL3vd0rbGl6nQ2tLMWeEKzR1yQhE0TVBEYUVMF/
	 TriTDRq9JD6EmaM5sg7YQRUGjk74LLkNBYii6u3UbRy2TrG3nKeuB9RKtaK4QSLF3ciB9
	 BnqgdDyycN9n1laNpm2dsBJFlVsSMOi2yHX5yzaQPpNIDDUPwPAeXJ1uz+h21Rok5FnId
	 t9iMcFwt4JgCuigih7KYCjC0d1t3fBUEZma3jOJ32b8ncyPDxfZm4JPL8xeFswcJMfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GAAvE2sY;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5524606A331
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 09:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5524606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GAAvE2sY
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1c00498b961so1895382c88.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 01:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797672029; x=1798276829; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+3jz4rs/wKhl3DQOXd03bsj1mo4pIZJxHKL2Adjrs0E=;
        b=GAAvE2sYoI6xvf7r42AfJ+cmH0ieioHg4elLMXWrdAibrSfqxNBLY/IWAS9vStrqLV
         4T/n4v42HLnfe4tyZNByhzghI/cYIjXDxMkVgXp7h0bacYfl1JnLRmGMgyWFdSMasVlZ
         HJ3aXC25aYRV/qOXzkD2LcTFoel25CldNTd1zI/+HwOzkVEZ2vPmAYe5sjUTnoZXfHuS
         3n508jrnQ8PLJFxhFHEA3zlDN0xaSsaQb6lIy3BDvqkaaFUEHnvGq32tSHfUbkp6FGGW
         NVTPvc/YEudQlS8G6B0o65I1x3qqByUPa5+fCu8zsziJI2AFTj3P3NziQI+0vQB2TNee
         u/Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672029; x=1798276829;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3jz4rs/wKhl3DQOXd03bsj1mo4pIZJxHKL2Adjrs0E=;
        b=vnleVGzlIHdh7ebtVmuxfscplOF+H5tRtHnU9x28mkp/KPtJjfQuttfxM8S01THnpm
         PVNmCDbx334JYIwuE7tYG6bUNViXQZ2xfsz/P3Op+RvVMV0e697PwKtFdgbJ81ctYpET
         IyJP1j19nsVDtV2j5o+CjlUvw4QE2oK7tlGCPRPZB/AoXCgg82HJkkGqUvUOlgrF+kgV
         fUTfkE/VCQkSDl2mBhTTkqp5Iqw7MjqjBCLK290jUDeOPh6iETQWVMvNgNgjISeVN07e
         c4eGcXHE+wGsQg89XWjIJLGhEaaVcUVDWLQS7y5xE6ibfp3RLQKgjOESEZg1Z6dAPsfB
         mdpA==
X-Forwarded-Encrypted: i=1; AL+hErFQy7fO6+R+guIYl0CIDG5h1c2BjTivjuLg6SjW3qA4kunBq/UNzLug7ZpeN7QdFOoWij5tPg4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9oOOmg/BCnU35rkctRjh7bx5fN9lX0k99qecYigpdtzhKdGaX
	JMeTBwL6yjdHxnobit+ytGIMd8SdGXesO+/kSGD4bXZo3awF15Wu0VRs
X-Gm-Gg: AZFdTZcUo57/Cqs95Y1T0JLN2BH7URY65qG3f+RA+9H2e8Cgk1XvxzZa90EUtmf2ppb
	SJ0wITDTm5EfHI4bOAkN87WhIUZvz7/uaWUV+I3NLqeiCccEPibF9A2Swumj3Ku69+dPC767M4/
	Yv6GaExIJJ7Dd6hrNJHt0/C8Qkv2ccV/8JwQOeNFh3mYMZzYdAxEaglIqW6n9aWLtDAQLP0kUbs
	597MduRfDGa+u8immudjhGQbhjiPFkDbtL6WLsc6kEubJXBC5B1DjjHdM4k8WDkHzIrZlmSxnJW
	cP9IlWIMPKGcl2qa18shOahTlXgOEMBP+I6PAcid44V2GW4oTcn8s7C1hXjbli+xdRg9Ldjas92
	/kDUCkDBL+ZNYQoaNAd/h7XnMqJuuKBpQLQoaxzOq/e2Iju0iAgyPPfaC3HmPy7jUMVIWVZOYk/
	luquJtEH3DC/O0fA5OgbafW5phY2fqZOfHsJuyBbSK77VMBMDMyR7pCnVOuOcfTVZIMIsAKO/dB
	lbBgIbCDQPkFq4dw+g0GONHonzOOKFnRculGEaYdIIGFaAn+E26hgjxHA6YZwtGbQ9HrRJjP+dx
	WEHOMtcpTkqjX3OmQtcDYPZ8LN7k4Okk9FecKtOuyKAeRrM6pUuYhrpGvXc8tUnquCtylBBJhbM
	PZbU=
X-Received: by 2002:a05:701b:450e:20b0:1b5:a9e0:7f with SMTP id a92af1059eb24-1c1c1a1645cmr905665c88.6.1797672028533;
        Sat, 19 Dec 2026 01:20:28 -0800 (PST)
Received: from DESKTOP-0MCCH07.localdomain ([103.250.137.32])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm4596038c88.1.2026.12.19.01.20.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:20:28 -0800 (PST)
From: Prachoday Sutar <prachodaysutar7@gmail.com>
To: jh80.chung@samsung.com,
	shawn.lin@rock-chips.com,
	ulfh@kernel.org
Cc: linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prachoday Sutar <prachodaysutar7@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] mmc: dw_mmc: don't send CMD0 when no stop/abort command is prepared
Date: Sat, 19 Dec 2026 14:50:08 +0530
Message-Id: <20261219092008.18685-1-prachodaysutar7@gmail.com>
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

Send nothing when no stop/abort command was prepared. These commands
transfer a single block, after which the card returns to the transfer
state on its own, so there is nothing to abort.

In the data error paths nothing else is needed: with no command
complete pending, STATE_DATA_BUSY already ends the request once
dw_mci_data_complete() has reset the controller. In the command error
path the state machine would move to STATE_SENDING_STOP and wait for a
command complete that never comes, so do the cleanup that
STATE_SENDING_STOP would do and end the request right away.

Fixes: 90c2143a8f6d ("mmc: dw_mmc: guarantee stop-abort cmd in data errors")
Cc: stable@vger.kernel.org
Signed-off-by: Prachoday Sutar <prachodaysutar7@gmail.com>
---
Found on a board with a vendor DesignWare MMC controller running a vendor
4.9 kernel: a data CRC error on the EXT_CSD read sent CMD0 and reset the
eMMC. The same code is still in mainline. This patch is build-tested only
(x86_64 COMPILE_TEST, W=1); I don't have a mainline-supported dw_mmc board
to test it on.

 drivers/mmc/host/dw_mmc.c | 34 ++++++++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/mmc/host/dw_mmc.c b/drivers/mmc/host/dw_mmc.c
index 24caae7e830..aef460f537e 100644
--- a/drivers/mmc/host/dw_mmc.c
+++ b/drivers/mmc/host/dw_mmc.c
@@ -536,11 +536,23 @@ static void dw_mci_start_command(struct dw_mci *host,
 		dw_mci_set_cto(host);
 }
 
-static inline void send_stop_abort(struct dw_mci *host, struct mmc_data *data)
+/*
+ * Returns true if a stop/abort command was sent.
+ *
+ * dw_mci_prep_stop_abort() leaves host->stop_cmdr at 0 for data commands
+ * that have no stop/abort command, e.g. CMD8 (SEND_EXT_CSD), SD CMD6 or
+ * ACMD51. host->stop_abort is all zeroes then, so sending it would issue
+ * CMD0 (GO_IDLE_STATE) and reset the card.
+ */
+static inline bool send_stop_abort(struct dw_mci *host, struct mmc_data *data)
 {
 	struct mmc_command *stop = &host->stop_abort;
 
+	if (!host->stop_cmdr)
+		return false;
+
 	dw_mci_start_command(host, stop, host->stop_cmdr);
+	return true;
 }
 
 /* DMA interface functions */
@@ -2101,10 +2113,24 @@ static void dw_mci_work_func(struct work_struct *t)
 					continue;
 				}
 
-				send_stop_abort(host, data);
+				if (send_stop_abort(host, data)) {
+					dw_mci_stop_dma(host);
+					state = STATE_SENDING_STOP;
+					break;
+				}
+
+				/*
+				 * No stop/abort command was sent, so no command
+				 * complete will follow. Do the cleanup that
+				 * STATE_SENDING_STOP would do and end the
+				 * request here.
+				 */
 				dw_mci_stop_dma(host);
-				state = STATE_SENDING_STOP;
-				break;
+				dw_mci_reset(host);
+				dw_mci_stop_fault_timer(host);
+				host->data = NULL;
+				dw_mci_request_end(host, mrq);
+				goto unlock;
 			}
 
 			if (!cmd->data || err) {

base-commit: 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3
-- 
2.25.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788223;
	b=lucHoibIDhblRNWBBlmT6pp/6VWqY7HCu8ur0ah0WF1fjh7E9diLvaCwyEv7G3Mp3lv1
	 Ep61XqvhOw8c/oncQaXAVOZ7BKfpCUhWQ+OTs+x515wVHvce095Mx3h1tgkjfPQ1x1T9g
	 2O5qnh1HvRynml4ny9NV5014IhnuDI2n+U23j9kpddpiLahe6b/3Tah4BMpFqBq6D51Tb
	 7ljWH9A2NmyrxWy4k2gmb4T/eIdOdaT7BnQOFKxYfkrVicSZlGSkC7zm4qipPlaS2eCZH
	 u8vmd7VVpOFvO2ivahmdmkD/vym6yDy2EH6YzuHceckSRcxfEsbXcSJz/c88+CdFk0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WiNRLhT1K6fkRojgpRKzxCZDL23VMNUJUf87r6SMRq4=;
	b=E7fvKiCJlCeJO214vk03Mmm+e62rOF+aVbUc0eLLVR7129RqGzyieyCN43DpgFYPYFSa
	 q4eUT8LFtg5Ra+GnAFi5+q6NXXHYM8XdTA1DgNIskpeto90woo59q3myajNwzULLQxthK
	 XShN9+AoKHY157uTkPdrPlxKvqrTrYNvmMNxCG5jXl+DdLRG1CIha3DDMwXJ14+coinio
	 WitrSsdeHsdbjuVvh5OCckXMK9GnA/UtnfwSpY95XTVSTf5gcsbbCavvldvIp5DeUejFN
	 gCrE566ytC/SMg1h1R68QeXzA1L8F0Zr+CS5O/fcb407RZSdq5t84gHluOqSMmD0M+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6ZiAvBM;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19841606A320
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 03:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19841606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6ZiAvBM
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so480428b3a.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 19:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796788222; x=1797393022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WiNRLhT1K6fkRojgpRKzxCZDL23VMNUJUf87r6SMRq4=;
        b=d6ZiAvBMG8uAstKMXfpFKRTdNLItu2rvMkCdpPajoVIkN53zx++zcdJSkeWZ7faeoi
         0ZahoNJKaAxqDas7ot3rZyS64AKs1tPiy+hIBg6Yqu1fWypLcChKPETWfUgjFpG1qw0B
         PDgXO7UmbrjgKI/uYd0XdW1i6GbsGoJMDFLh4Z4mNDjfUMXexqm6cSe/Jdkt5m5YKUan
         AQZe+PHq3cqxtSyHMxI1EeExzaXYrHgvqdkYHLdxZbSZzcGqd9AcebSb7oYjU06IyZ72
         mqOWgaVJ802O6TQbOA3m07xsYyfkmdG0s5JaTjzgxtXPGL2WlexoQ2jyUtdO0Z1HuB5i
         /A4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788222; x=1797393022;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WiNRLhT1K6fkRojgpRKzxCZDL23VMNUJUf87r6SMRq4=;
        b=JVuS6jfGN0Zsw694HIavuxC5rEjs5Mgpub6WAA0EKur8txIqc7qFhIlj1E9qa1fnwE
         aWtp4ry2qqp7HplkZBWrY5ztfDqzN99gTI7PCOyGihcPPZNxVx1B6hIRaRyBWiExLZmk
         kAFO5BiyyJWSmnARpug0Q4A8nmXb0nydAqOqOLVDijIfsEMtvJF9/VTJwd8THEmYvxUR
         q+Az8GXvevu/mHc8yNOC9L/U+xZywD8F++/z3K0ieMijDoVPMHSLjZV3fX0FgTNvbj39
         ba5ADvPiU6cmt5VtvZ43QcTbAH+CxwugpJ03040zkEH6pckqAMOt2qZ6GkXpPHxcEYko
         FRBw==
X-Forwarded-Encrypted: i=1; AL+hErE5LAGicGDewgyDANIzYNUntDfIUHKV/9OfWK8bS1VtyyKWyP/bianC1JhQs1QuaBueHm6Stvc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEurK/v7d1pKZ9r3Mg6c/aPftm/nioqZ00wGgPBsG+xQLgIjs8J
	Lqq7nxqSenqgQTqypiGwIdJny+W2tKTav9hQyTKXzYrLM8ZyjhtT4RT+
X-Gm-Gg: AZFdTZdhX6+iGQ5JYzDh4tqC2zBKyqwWGeTpPbyzLH+gi9qkso8t/4IJ1TXl3BEkR3g
	nv9HGvLKB6eYpQG/gbXLeZIeMxtd3m0Cac4lhRrQzUIRm9GIOfCknIXnV7gM11R56HmiTxgb/m7
	S+aWls6wy2WZoFpFW2VF1EjyOWee8/AJ4bbpbXeiHgraSq139kZY4/x964cq9CRx8NOCwV0CVQi
	vEEV+jUrqzIAwNYgdt3Fis2rw/39sqt0P1JB2TD0aeKTfMj8KTGodKwtocHCw3iDCcaSISk26nh
	UNs9+bfhqUoVmZC6esrrz0VQ4aM0kRAeyb0xD7MGKhnnlh/W17KW23LPX7fqkJ7zxyEtnw4ScRw
	3gjGtiuMgdW4ZUfsP/hS9/ioh8UtOL0WuTGiLctt1yp+HSOxSnHY0kxoOQJiHVJfa2PxGeT8P8B
	6H1jjcAOKCOYaghd2SqjRP07YpyHfn/5a3CEOkGUBBaZeVuKIF//8zSq62hAMi+Dp7qwiklXmyG
	ycRO+ydr4FnD+mSDoez/gKCV/12ONqI2PC+dlPt28+h0BU1bQXIguLAKl0pfzj2aP2D1v3fdfpw
	6dufHNKB1WBgg/6FmDri7u4VeCYvqOMUKILj6KTIn1RURIFwMWiqdSqfRg==
X-Received: by 2002:a17:90b:2f0f:b0:3ad:5c64:c7a0 with SMTP id 98e67ed59e1d1-3b86f359c4dmr1867339a91.38.1796788222376;
        Tue, 08 Dec 2026 19:50:22 -0800 (PST)
Received: from localhost (211-75-139-220.hinet-ip.hinet.net. [211.75.139.220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b594c4sm52990a91.8.2026.12.08.19.50.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:50:21 -0800 (PST)
From: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andrei Kuchynski <akuchynski@chromium.org>,
	Benson Leung <bleung@chromium.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>,
	Jacob Riff <jacob@riff.dk>,
	Johan Hovold <johan@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	linux-usb@vger.kernel.org,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	stable@vger.kernel.org
Subject: [PATCH v4] usb: typec: ucsi: recover from silent PPM completion in sync_control
Date: Wed,  9 Dec 2026 11:50:17 +0800
Message-ID: <20261209035017.382050-1-acelan@gmail.com>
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

From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>

Some firmware completes UCSI commands and sets COMMAND_COMPLETE (or
ACK_COMPLETE for ACK_CC_CI) in CCI but never fires the ACPI notify that
would wake ucsi_sync_control_common().  The driver then times out after
5 seconds and returns -ETIMEDOUT, even though the EC finished the command
successfully.

Fix this by polling CCI once via poll_cci() on timeout.  If the relevant
completion bit is already set, the EC finished silently; fall through to
out_clear_bit so the normal read_cci()/read_message_in() path retrieves
the data and ucsi_run_command() issues ACK_CC_CI as usual.  Only return
-ETIMEDOUT when the EC has genuinely not completed the command.

Guard the poll_cci() call with a NULL check: if a backend does not
provide the op, skip the poll and keep reporting -ETIMEDOUT rather than
dereferencing a NULL function pointer.

Fixes: 584e8df58942 ("usb: typec: ucsi: extract common code for command handling")
Cc: <stable@vger.kernel.org> # 6.14+
Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>

---
v3 -> v4:
- rebased onto usb-next (applies cleanly, no functional changes)
v2 -> v3:
- rebase and resolve conflicts against v7.2
- Invert the post-timeout completion check so the empty "silent
  completion" branch falls straight through to out_clear_bit instead
  of being an empty if {} with the real logic in the else, as pointed
  out in Greg's review.
v1 -> v2:
- Add Cc: <stable@vger.kernel.org> # 6.14+ as flagged by Greg's patch bot:
  the Fixes: tag targets a commit already in released kernels, so the fix
  must be nominated for stable.  Scoped to 6.14+ because poll_cci only
  exists from that release (absent in 6.11-6.13).
- Guard the poll_cci() call with a NULL check to avoid dereferencing a
  NULL function pointer when a backend does not provide the op.
---
 drivers/usb/typec/ucsi/ucsi.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 78c3d8105522..cf5d3d2fd17a 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -92,8 +92,28 @@ int ucsi_sync_control_common(struct ucsi *ucsi, u64 command, u32 *cci,
 		goto out_clear_bit;
 
 	if (!wait_for_completion_timeout(&ucsi->complete,
-					 msecs_to_jiffies(UCSI_TIMEOUT_MS)))
-		ret = -ETIMEDOUT;
+					 msecs_to_jiffies(UCSI_TIMEOUT_MS))) {
+		u32 polled_cci = 0;
+
+		/*
+		 * Notification from EC did not arrive.  Poll once to check
+		 * whether the PPM actually finished without firing a notify.
+		 * If poll_cci() is missing or fails, polled_cci stays 0 and we
+		 * correctly report -ETIMEDOUT below.
+		 */
+		if (ucsi->ops->poll_cci)
+			ucsi->ops->poll_cci(ucsi, &polled_cci);
+
+		/*
+		 * If the relevant completion bit is not set, the EC has not
+		 * completed the command; report the timeout.  Otherwise fall
+		 * through to out_clear_bit, which reads CCI+data normally,
+		 * and ucsi_run_command() will issue ACK_CC_CI as usual.
+		 */
+		if (!((ack && (polled_cci & UCSI_CCI_ACK_COMPLETE)) ||
+		      (!ack && (polled_cci & UCSI_CCI_COMMAND_COMPLETE))))
+			ret = -ETIMEDOUT;
+	}
 
 out_clear_bit:
 	if (ack)
-- 
2.53.0


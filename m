Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796274135;
	b=o9mftf8fw0ZehuyHPI10vBbV3TXv9zFvrM5d9Eepdn06jymy1g4vPR1JACRjQ6A9TBzJ
	 6oxllXdn/SXQbfi3AW2Bqvar3IsfQgMJhv6OQ1x9HJJ1MiZlXlSR4dgtC6zjqltjM6dWI
	 KVs9We97gvH9fvEjOFkj40+PiOKMdlq4tKZEq0Qw+grvlJDh4W5efcQlCIXAYhNtT+u+H
	 pGEDKmQPhXGN6r209QdXXWoBYNbwO7u5GXZc3Secm++fhk/iXHOfCWVtI2Z2KOB8/ZVay
	 dOimRSVtk5rKBFG+WQsaoZFDyNF+hPZsHa9mEnwmQod8nZtPHM76BRBOQSRpP+XpvGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+iB3ykVdsd1a5ZbtES7SfH+DmRD7LqHI5+Jlvuxjbik=;
	b=PKw8Cm1yYJ3gPp+PheGVXnv0MPIqlJ89p/Jy5WlPeCMqBSGbj+vxMgi6nPaYChmVIlV3
	 eqZgfHGBqtBlvWeUXBVbreSm8yjg+HLYHDUO192s6ULvB2PLhXWcDrvmNQH5+uMwnsuY9
	 UsyDksUpFaWCBvrJLzPa8vmqjNR8mey0fY1o0FwztDhAlRlDdtPv17+EAv1sAlSbTJFO6
	 6oGR+HBh+y9a7vPmwsn/JGmzIbeRT0k/LaZIcLV32Bmbs77sARIPu3k/2Ddd8XXz76jsK
	 bb4tHxBwk6z58hT8n6HyQ1IM6tYYuUn8E+2RK0FSiIIpyXNAFMEtGaIjilkyFHITB/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Au5qJlJv;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4254C606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 05:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4254C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Au5qJlJv
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso6093690a12.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 21:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796274134; x=1796878934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+iB3ykVdsd1a5ZbtES7SfH+DmRD7LqHI5+Jlvuxjbik=;
        b=Au5qJlJv34L9d3axA43lFmTlMxXu7c+4pRqG1aO5Njtm3w4llL5KzFS56r/g9bm7Gs
         TuCSXxZHeP/8UGUKMpf05bBohLvMPadSn+z7KFRS1rJwROQyCfFD0at32qSzngFdoiFe
         Wd65POs/VSf6gn7+07JhUmcosThphGQWfjshMZc5/vB1/9tLU4Ota6CX5xWFCLhYwXjC
         D/1AOfV9sR3+Bmwl+sDMKQHaup89w7i3gGJsf98Z7LUKiCqMrVjvOxkWyyGsD9G5A57V
         YCl6kMxxSEyL+4yNdX8QjaN588NCdEJ7al/uL31Rns9c86JiNOvlOLstR0tEqqY6qME4
         Xb5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796274134; x=1796878934;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+iB3ykVdsd1a5ZbtES7SfH+DmRD7LqHI5+Jlvuxjbik=;
        b=LZNGFJmYEAQW1yCjq4EcuOqmuERLB8Bap12YcYleY4LExwK/AE8HNJk+kRfJEE6lPu
         a9FndZgfpRUyGrPzfyRKVj/xlKOz3vFkrofeiKKS20pJGCFaTsrSdUgDn7SKCP6+Mv6e
         C8HEINpD7S757PvwhbQ6uFG2H2sNPo7DbSHYwttWG0XWZD12nXemY4sHYwVwdn5gJ3AB
         qVKqLcdjneLvzSjVHkpozh5HWGpsE/5SjRPhEWq1G/rStCOPKxj3GPy3Q5kXEvqcwTaB
         TmWg7JxtoH4VaJQgMWy+/KRBHscexLHnslIj4+J/YoOZi6LnWuUqSafXcEUR8CoOVd7P
         CS2g==
X-Forwarded-Encrypted: i=1; AL+hErEl3sW+ij4tvvPTbgQcP/V88C8s41AIpq/q3FWvYlBpmz31xOpA23bO/8ixbjvIOeuOR0GXtHY=@vger.kernel.org
X-Gm-Message-State: APuU4Z80SNbJYxBa2McaqPsd2thGICSrORhtyaQk2ivKfgU8jTRyd6Mf
	OLcRT9aIYm35rObpSYqZd5PblP8F22salhym8h6Z57DtqkgvNHE0poke
X-Gm-Gg: AZFdTZcVPW49a+UDj5M+t6RY2ooJOOPzyWW8tuSKtEoyxAbsFyHj1bgQLgbSY86GZWz
	9f33gwtzF2fnqaQyXK8jVMQ2RdO7kL5StTbRrPodkVHryMjdZj2TpaywTxDn4dkRTcjpKoSivj+
	Jn7QKBXJh9/+PGfTvivMWqTp357uw9R6NLZYUo7DSkbR8sPGzaOi4gGV/P8lCTr3L57rv48qB4Y
	C68UgyJVd2J4/WEb5KKzTg/38ck0jHH+etOtvG8SpXzR1hfErMM9EdQob3sXmRlflPlqR0VMD9D
	yWCm7HOuZyEgBqdMRBE8+TzosXOrOgBNsLYJF1ETAP3+HmL6m8VqUtyXI02FXMHoqoUDo+6Vi62
	J/r/TJTExAivdcdTIPXO3pmeUW4cfXPY7VFygvyKnkP1IADu/OWV0XdXBebQauuDiaqreWwVXar
	j9vSwNPDHOmD5/nlhVM1nTWsq5I+FP6TpE86mWLzV7FPPmu14kn14tHWiaGy5tIqYCo/uPusYsB
	SBNruZbG/0Iaj8316cmQgJP/7NWLDsUEJvd7Dlm3vwOGSqs9H8Y20tIZwziUOSH2crJgPAZPod8
	BsvQz94YNoHr8ysvBCVianrTDVOMmdFTJYIdYkoPnvD5VFHRc43jYCWlYUbveXr8gIbmPg==
X-Received: by 2002:a17:90b:1646:b0:3b5:35eb:5ea2 with SMTP id 98e67ed59e1d1-3b535eb6010mr20105754a91.0.1796274134373;
        Wed, 02 Dec 2026 21:02:14 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c78561fesm2356200a91.8.2026.12.02.21.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:02:13 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Corey Minyard <corey@minyard.net>
Cc: openipmi-developer@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ipmi: ssif_bmc: keep received bytes inside the part buffer
Date: Thu,  3 Dec 2026 13:01:34 +0800
Message-ID: <20261203050134.3568574-1-ericyunlinchiang@gmail.com>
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

The handle_write_received() stores every byte after the length byte
into part_buf.payload[] for as long as msg_idx is at most
MAX_TRANSACTION (36). msg_idx is 1 on the length byte, so up to 35
bytes go into the 32-byte payload: the 33rd lands in the pec field,
the 34th in part_buf.index itself, and the next one at payload[index],
where index is now the value the SMBus master just sent. A master that
writes a few bytes more than the protocol allows can therefore place a
byte up to 255 bytes past the payload, in the response and request
buffers that follow part_buf in struct ssif_bmc_ctx.

A valid 32-byte part with a PEC relies on the same layout: the PEC is
stored in payload[32], which is the pec field, and
validate_request_part() reads it back from there.

Give the PEC its own slot in payload[]. Stop storing once the buffer
is full but keep counting, so a part longer than its length byte still
fails validation. Reject a length larger than
MAX_PAYLOAD_PER_TRANSACTION before the payload is used, since the
count alone no longer catches it.

Fixes: dd2bc5cc9e25 ("ipmi: ssif_bmc: Add SSIF BMC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
Notes (not for the changelog):

- Testing: KUnit on UML with KASAN (CONFIG_SSIF_IPMI_BMC_KUNIT_TEST),
  with three new cases that are kept out of this patch and are
  available to the maintainers on request:
  - a 32-byte part followed by four more bytes: before, the bytes after
    part_buf change and part_buf.index ends at 49; after, unchanged;
  - a length byte of 34 followed by 34 bytes: before, rejected only
    because the index had been overwritten; with the storage change
    alone it is accepted and copied out of a 33-byte buffer; with the
    length check, rejected;
  - a full 32-byte part with a valid PEC: accepted before and after.
  The nine existing cases pass. KASAN reports nothing before or after,
  since every write stays inside struct ssif_bmc_ctx.
  Built for ARM (aspeed_g5_defconfig plus SSIF_IPMI_BMC) with W=1, no
  new warnings. Not run on hardware.
- Tool use: found, and this change and its test drafted, with the help
  of an AI coding assistant (Claude).

 drivers/char/ipmi/ssif_bmc.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/char/ipmi/ssif_bmc.c b/drivers/char/ipmi/ssif_bmc.c
index 545c9cb78..b21a09b5e 100644
--- a/drivers/char/ipmi/ssif_bmc.c
+++ b/drivers/char/ipmi/ssif_bmc.c
@@ -53,7 +53,8 @@ struct ssif_part_buffer {
 	u8 address;
 	u8 smbus_cmd;
 	u8 length;
-	u8 payload[MAX_PAYLOAD_PER_TRANSACTION];
+	/* room for the PEC byte that follows a full part */
+	u8 payload[MAX_PAYLOAD_PER_TRANSACTION + 1];
 	u8 pec;
 	u8 index;
 };
@@ -500,7 +501,12 @@ static void handle_write_received(struct ssif_bmc_ctx *ssif_bmc, u8 *val)
 		ssif_bmc->part_buf.length = *val;
 		ssif_bmc->part_buf.index = 0;
 	} else {
-		ssif_bmc->part_buf.payload[ssif_bmc->part_buf.index++] = *val;
+		struct ssif_part_buffer *part = &ssif_bmc->part_buf;
+
+		/* Keep counting past the buffer so validation sees the length mismatch. */
+		if (part->index < sizeof(part->payload))
+			part->payload[part->index] = *val;
+		part->index++;
 	}
 
 	ssif_bmc->msg_idx++;
@@ -513,6 +519,11 @@ static bool validate_request_part(struct ssif_bmc_ctx *ssif_bmc)
 	u8 cpec;
 	u8 addr;
 
+	if (part->length > MAX_PAYLOAD_PER_TRANSACTION) {
+		ret = false;
+		goto exit;
+	}
+
 	if (part->index == part->length) {
 		/* PEC is not included */
 		ssif_bmc->pec_support = false;
-- 
2.53.0


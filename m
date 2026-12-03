Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342192;
	b=GnqDWkQV6bwsAFmYM0BMVXdybnuukIy7ohrczvfhBco+WfDidi02RVlfGXuELgz6Jlef
	 YQkH6Fxt5quj0FtjhRgigYRI4B9Nb28y9J0i+ekL4oAKRZV1MrNy66fCCu2xIezRCqjrR
	 PRXjpr2p7cBKTnNb41KpmEY6pVSewjB6uoEFSv/mI87BcN7+LLTCOXNjuAEElgBvxC7TX
	 7zJ5dLf1gGDmDT/OSPDJCB9drYQjm5XbZm+jWNAPbnOM8a8aGmOIO5O2G/A18Ps7uMAvq
	 5dBqoh/L8eMyZqNnRHdUPJR1nJ1yqnKgNJn14vuzxrAMms3RrIjL8kne7ZIPQt8Rqog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ntvlhbkCn9RgelTcNnIs0rvnT4wTtraTPdofqbwRYmk=;
	b=mcHJTzd61TVsTR4i6NxnAp3KNAw05aX4uv9fZTnmsVkhcnC5bsE0KRpBUpbqcLbkS/DE
	 j49ZtAZ8Kg2q4fL0LpHCyElXCJAX7/L2X8M1Z5dX8fsgVHdJeADIkoOKhlPCcYMw2GV1q
	 WJuHkBZ+YMgFEvWv4VNmbVYKB/dGQs9foHcwNxeSsVOXC2JZv6CjU5WG9RWMAbwIz+G+N
	 7+pAKNSLcUlO2XBhNF8tWY/ll7NcVosrS1yXjqtn/EfvKw8YJHBlCmrvnPVJ+aV2Hem2i
	 v6bqfAdcYWQpPC+ikZckQ9iDLVZ8n2PEkgSBRh+eYDWNExb8Jbogfy0qBvtT4oSGWDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZy+rvlB;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F6A606A32F
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 23:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F6A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZy+rvlB
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0621eec70so1070815ad.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 15:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342192; x=1796946992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ntvlhbkCn9RgelTcNnIs0rvnT4wTtraTPdofqbwRYmk=;
        b=eZy+rvlBS6+NdljBzQ03Wkza/Q/srR81mJOwuywUWrqcAjvG9ySJBcgzjv3X90YKDr
         TqvElK9oEO5YUsSmUb+cAsryIr8Ax0sFyxqydAjyZT0FEZjI/W/BQHL5R34PXUFL1etE
         UnxuVy1fcZbkk6TEQPQV2O7a1Kq9Fzm/qnwgdOJSlb4cq+A/Jo71tXlT5kz1DYYNwWwX
         YARsGd4ZKpcvenbiTUtAkYcNsbLPQYmuekXzv9MWQaXWrHBe3h21TBfuqWjrEKr9XEXW
         6mmxYPRm4KrnylbQymRhb4qRZbbk+W4Nf68as0rWGIKDn+sWqALqbYBFMIbwV/nPSne5
         m08Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342192; x=1796946992;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ntvlhbkCn9RgelTcNnIs0rvnT4wTtraTPdofqbwRYmk=;
        b=mrT9myOGYee8G46P2yVmQRHCgwyu6o1GupEdliv/FXy0UNFbISdCjqPVS37ZRzUfaC
         /moC6cOABa9S++jnpwJuiIqMFacADWg2X4o6I4Jd4/r7iulKyv7OcllPPZ5j+jtXZmmu
         m1MvhMFy/D4ZE/qTFMNLyKKNd6lJR88D5SogWc+KV5vJAIztlaxIhS6cyOjK0mjXvRdE
         lBu0nRZXZ3m+B8AnOQP+VMzeTVahpeCakQ/253YkExrMhWel4j1S/Uzn7r8539LcmtZs
         5niSUK3Y+pnwzZDXesHzMrCM5kqo2KSuA1K5+5sil05ZSeZrys4evcF59l6FMUDY1MmU
         A2EA==
X-Forwarded-Encrypted: i=1; AL+hErFD6BW1ktPKc/2d6mMdDTACeSAV5nLipRcloQ3eo8yP5pZSMzwYWY+KnjFSy8ppKIdugzR0/U4=@vger.kernel.org
X-Gm-Message-State: APuU4Z81WN9Dbh513jq/vpGwKX/sY0vaInlov66lcGJzJ0fGYp2Rua7u
	B6kAySIHgB3x2iqYnpZA6lxEWTeb5XoXQbrLF8WRJjEXiu0xh8jBlPua
X-Gm-Gg: AZFdTZe5SElNyqY7l8rK1dEG4D9MQwRfLPIdt1+lXUbkgQCvEZlFf1pijufqu+J2UfN
	6qwcQ34druAVlCRv8KUpbjnbyekbma9/RIAZ7bnE+jpIVHa5knZutzWuz7ReIC61Qh1WCT8XwFg
	BOEpPLcdLltz048ufR5DkauVN1A4DSPm7gbTxe6WgnTYX8VxKo6fUrx0jHNm1lVLpS9nDjY9441
	/MhVcIk2to1cnVzuKHu/hhExQ+/AfZEKKlkMOgBdFm2cCfMxNa7my8tcF3W+Ge/puSDpQqIw72u
	OmskXA5n8Se45/uASGG8PQifDDIevmjVFPMRHUr2NFzmdL/RZi7bW2RYSSgEeY0a1e8CDgi3mOa
	9XLRCk+KZWLHB6Vj86Fn4kucKjNAVcukQqIKU/I8lCsYr0CjFsDTeaWud+gD3Gc8CfgWCLvZ0xh
	3du+NgVQ9fiy0cUXTAagnTB2e6eFXcUhNZObKNv0+PHjY92JinYtnhlq1kEGfgxIvCOfNosKzEU
	iF0hGRfECbPEGcnNY6RQe74SLAICWlPQssVnAtNL3x3jlxboHfff3jUKFaqOl9CuffGq6ze1Uzg
	AVdzaX8/2ArJ/RtHtlH6vmiDoQU6kGrgMACrN8++rdXRM2YeG+ZkWOV3huSOAqjWwOjTqd2fJ8K
	fg2ZeVq40IXtG5bVcxTX1J1qrdJPP9Au1l6TP+ncfxqTd8qMXi/sLn+GxmRGyaaaVezRoj847VJ
	uj8yOBZ/ZWyruW/AfqeWkE757ViJkXyLZ6vq4fSNoDrxLLSlsQHit6fq5J9Ep9oOhcgeC/FtSXN
	H4jPjZmmqazMKA=
X-Received: by 2002:a17:903:22c3:b0:2f0:340d:ddb1 with SMTP id d9443c01a7336-2f1ba13584amr1674055ad.13.1796342191570;
        Thu, 03 Dec 2026 15:56:31 -0800 (PST)
Received: from josephctchan-96c-1t.c.googlers.com.com (95.100.125.34.bc.googleusercontent.com. [34.125.100.95])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7967a2bsm1660345ad.68.2026.12.03.15.56.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:56:31 -0800 (PST)
From: Joseph CT Chan <jctchan@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Joseph CT Chan <josephctchan@google.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/5] spi: spi-mux: release mux when parent setup fails
Date: Thu,  3 Dec 2026 23:56:21 +0000
Message-ID: <20261203235626.1437609-2-jctchan@gmail.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203235626.1437609-1-jctchan@gmail.com>
References: <20261203235626.1437609-1-jctchan@gmail.com>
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

From: Joseph CT Chan <josephctchan@google.com>

When spi_mux_select() switches to a different child, it locks the mux
with mux_control_select(), copies the child's settings into the spi-mux
device and calls spi_setup() on the parent controller. If spi_setup()
fails, spi_mux_select() returns the error without calling
mux_control_deselect(), so the mux stays locked. The next message on
any child of this mux then blocks forever in mux_control_select(), and
so does every other user of the same mux control.

spi_mux_select() also records the new chip select in current_cs before
spi_setup() runs. After a failure, the next message for the same child
skips the copy and spi_setup(), and is sent with a parent that was
never set up for it.

On spi_setup() failure, set current_cs to SPI_MUX_NO_CS, so the next
message sets up the parent again, and release the mux. Record the new
chip select only after spi_setup() succeeds. Resetting current_cs to
SPI_MUX_NO_CS on failure is also needed because priv->spi was already
overwritten with the failing child's settings: leaving current_cs at
the previous child would skip re-copying the previous child's settings
on the next transfer to it.

Tested with KUnit (spi_mux: spi_mux_error_test, added later in this
series) on ARCH=um and x86_64; that case also needs "spi: spi-mux:
finalize message when forwarding fails" to see the error status. Builds
with W=1 on ARCH=um and x86_64. Not tested on hardware.

Developed with help from the Claude and Gemini AI assistants.

Fixes: 5a5fc308418a ("spi: spi-mux: Fix coverity issue, unchecked return value")
Cc: stable@vger.kernel.org
Signed-off-by: Joseph CT Chan <josephctchan@google.com>
---
v3: Rebased on spi/for-7.5; clarified why current_cs is reset to
    SPI_MUX_NO_CS on failure.

 drivers/spi/spi-mux.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-mux.c b/drivers/spi/spi-mux.c
index 08fe1fa32dea..28d7718138a5 100644
--- a/drivers/spi/spi-mux.c
+++ b/drivers/spi/spi-mux.c
@@ -66,9 +66,16 @@ static int spi_mux_select(struct spi_device *spi)
 	priv->spi->mode = spi->mode;
 	priv->spi->bits_per_word = spi->bits_per_word;
 
+	ret = spi_setup(priv->spi);
+	if (ret) {
+		priv->current_cs = SPI_MUX_NO_CS;
+		mux_control_deselect(priv->mux);
+		return ret;
+	}
+
 	priv->current_cs = spi_get_chipselect(spi, 0);
 
-	return spi_setup(priv->spi);
+	return 0;
 }
 
 static int spi_mux_setup(struct spi_device *spi)
-- 
2.56.1.915.g69d5ec7298-goog


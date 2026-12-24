Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122924;
	b=5Ni/krFVsH9FYkkki4Sa0PPuXFa7Ksj7rkHZktugOL5iPvBI79zonvAafJGb3JWzMr/U
	 AGf41a4SRfGbW6hSF2RRVTu89TQmP6KIt2mxEY5FbBDa5R2wFfmgh2n7F27UUV1sXVn/0
	 fmcVr/arYFsW2O9shRXq65k263nYLTeTbzvNCZx7xjvp88OsEc4dAFisbnf+wilk6IHOA
	 cyYInCAXd5o5Wc63m9jQNkUjeA6WN1v+otVzgBzZmxKz2NaJMh6LdvKPCEkmbWWOYbfxk
	 vS9xjJgQYj7zP+kWTP/N8wAin7S3YDC9hsluIORbrT2vD8CfK+TiY5fM/CTABSHWOzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YHUMxzyw+zQzC12atgLpBqs+G7H2qRs5n9evgZ5uLtI=;
	b=MuFesBqjuwiPu/vnVIQwkEfXMztrncoOoEo6LG3gymsrFYrEc3h3T5yBech9PAD0xDY5
	 79/RivBmtqaWulDmQw+0w7ajked+8jwWigJ5gzR8B7OXkr1UyAV7rbb9B99GshybkfhoV
	 uMEEz4C19MG4xurXc9R8eUAqT3eQACBuJ9uys/djp0vc52LVJf/wxkGIXobyTsmLSuRGB
	 y6DM8uGpPMEGXN+JCB1s2Azp/Mw23Jv5A1NEA/g2AUTd1XCmlmHMDDxX7CyqpQso1Ox75
	 /J1AkN/NfD5+BQUVnpSspunzhJ6VAauR/M8QJwEUVoRfwHMTwcfKVQBbg8HW4uGgGaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=SPTafXRi;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A140606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 14:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A140606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=SPTafXRi
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso2357172f8f.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 06:35:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798122923; x=1798727723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YHUMxzyw+zQzC12atgLpBqs+G7H2qRs5n9evgZ5uLtI=;
        b=SPTafXRiGZMBNv99I6j65e8QDNG5rXkfG6H2izSFXMiw2x+E4F0iPcMzTfIE1bjLNF
         MsfhXZABfEwUYrh3QeMfdsW1dUYhEe77SEmh1r1L8+F5MmwbImkPPcWTvI/G1m2E9ALf
         FAE4V8VurZclqixqkR8+Fh3/5bIB1P6+QMZrCrnO9RgYFKSwoL4rzA7s+mAdontUmjwt
         +FlqJkjxfXsUCyjgC6a/dq250lcPDFkuvrXGUvXkfyr3Iwjwwxq4zxkI6vJhAZbQOQJ+
         4Qt2GHLUdaKpK1gJ26OHZjVRqdF8lp7yTySoyPSsj5d8wHWoqNdLNoCdJ7QQbgUx9uKy
         NKxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122923; x=1798727723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YHUMxzyw+zQzC12atgLpBqs+G7H2qRs5n9evgZ5uLtI=;
        b=XQplk86VJtZJKzcBV+5rfSSyBZwfrLyDFqa5eDPmxfrzyeJxu/O/rCN0CAhbkDeE2v
         K9ROyuu+wJt8FH0hBscv8fDIaOdCrjV+cit/V8OUTkuXvtwyZp/EFmM2SL6AUkS7AI2W
         ZkyuWQw+ameQJT8Ig/+gIfAax/DVNEm43rNuqSlDYaOXexV/R1WocKxQeHtq2zpxpIdx
         M4ViQTEf92UXUh/E/hnnIdabfuksnGSiBpHXoZnxscXOOtRH0QIfN8ypHQYyJPrV2hlP
         z0YhBrm9H4ya1YrX+Ubw5SzvPrsPknci7LgCQccpr/jWl6CpV3vEEVlMVtscJPmZuVJX
         qJWQ==
X-Forwarded-Encrypted: i=1; AL+hErFVU+rxWGWbSGtB5NoGrNxLSgKVLLRfubChsQn3zkUuRZQzfh4FsjQRcDMuMIsLfRqs4B6D7ow=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKPTxbLHsk8+ME6PaABDqASEfl3bCuG0PeBIxdfQISOKbZ/k23
	bt9ONa/I+rF65exJqOuI428PimxbPTnATLC936IaY9vokjKTGu6ecrDUQ6TSNqrKSu8=
X-Gm-Gg: AZFdTZeiOzFQ/vInJVghstGSGb/ib1pYi6JcWzPUIbBwZryA9sMH0NcWX/RAK1oAYfH
	tGIImsCDfl+pqB67b1+q5WdwiREeOlBjP0I5XJwlza8w7FylrP9/E4tKJvKttm38VQl03a+qng3
	Ul2DFmk1g49uQJ2TRRVsx8aobZWNckusYXFIofHbDEou5p1YQBe0yFJtfkDLvXGjys6M8R4beZp
	iy9bgLqZubdZ/zg9PrvJlLFdQLlwc8EuwBgSo0tP0/VvTby1bO0jb3JCGU8vlFhOeRDQnUkGv9n
	boZ45oS6vOmYAKi/dv+28VdF8IVGPYancLgdz8PwASe4uz2YuGZG/Q2lSGQcjcYRB8rsnVehec3
	7FWte7isD1lrJKusgUZ2VB58ShcUC3vjglc9rN0AHb3M0hg9rgTrhU6l5TEwpycXiqkfw90gBYF
	BPmC9aHxcevgHE/D2OtBSQ3WPcXUB8UgVKJHkvHnMxS0pOcu8iRTtobuFeyJnylhw49fI7k/+By
	PjlOkE7P+RaypeGJA8m/8X9iCjAjujgYaurrTWL1GaHY+vF3BNVHGLAoHv69DQcokfdQv1bF1oI
	/Fy1Y29sdPSCfYyQHWlo90eyitC+30YopXp6d4TQnDYbu/8Bf7cHhOIm7VZ0Y7cIFfXvic0/GbE
	9tTQnSPeDvvq9EF72Fk6T0JjctAIkeVMixR7jBy+D5cKxWJcd
X-Received: by 2002:a05:6000:4b07:b0:4ed:3542:562c with SMTP id ffacd0b85a97d-4effb7a702fmr17877724f8f.3.1798122922710;
        Thu, 24 Dec 2026 06:35:22 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm20929326f8f.54.2026.12.24.06.35.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:35:22 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: biju.das.jz@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	tony.tang.ks@renesas.com,
	kuninori.morimoto.gx@renesas.com,
	claudiu.beznea.uj@bp.renesas.com
Cc: claudiu.beznea@tuxon.dev,
	linux-sound@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 6/6] ASoC: renesas: rz-ssi: Do not use read-modify-write to clear status flags
Date: Thu, 24 Dec 2026 16:34:47 +0200
Message-ID: <20261224143447.519469-7-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224143447.519469-1-claudiu.beznea@kernel.org>
References: <20261224143447.519469-1-claudiu.beznea@kernel.org>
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

The SSISR error flags (TOIRQ, TUIRQ, ROIRQ, RUIRQ) and the SSIFSR TDE/RDF
flags should be cleared by writing 0 to them; writing 1 has no effect.
The rest of the SSISR and SSIFSR bits are read only.

The driver currently clears these bits with rz_ssi_reg_mask_setl(), which
performs a read-modify-write. If the hardware sets another flag in the same
register between the read and the write, that bit is written back as 0 and
the event is lost.

This is easily hit in full-duplex operation, where TDE and RDF share
SSIFSR: clearing TDE from the playback path may clear a freshly set RDF,
causing the capture stream to miss data and overrun.

Clear the flags by writing the inverted mask directly, so that only the
intended bits are written as 0 and all other flags are left untouched.

Fixes: 03e786bd4341 ("ASoC: sh: Add RZ/G2L SSIF-2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 sound/soc/renesas/rz-ssi.c | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/sound/soc/renesas/rz-ssi.c b/sound/soc/renesas/rz-ssi.c
index 5afeeef49170..6544a5d601c3 100644
--- a/sound/soc/renesas/rz-ssi.c
+++ b/sound/soc/renesas/rz-ssi.c
@@ -293,9 +293,8 @@ static void rz_ssi_set_idle(struct rz_ssi_priv *ssi)
 	rz_ssi_reg_mask_setl(ssi, SSIFCR, SSIFCR_TIE | SSIFCR_RIE, 0);
 
 	/* Clear all error flags */
-	rz_ssi_reg_mask_setl(ssi, SSISR,
-			     (SSISR_TOIRQ | SSISR_TUIRQ | SSISR_ROIRQ |
-			      SSISR_RUIRQ), 0);
+	rz_ssi_reg_writel(ssi, SSISR, ~(u32)(SSISR_TOIRQ | SSISR_TUIRQ |
+					     SSISR_ROIRQ | SSISR_RUIRQ));
 
 	/* Wait for idle */
 	ret = readl_poll_timeout_atomic(ssi->base + SSISR, tmp, (tmp & SSISR_IIRQ),
@@ -368,9 +367,8 @@ static int rz_ssi_start(struct rz_ssi_priv *ssi, struct rz_ssi_stream *strm)
 	}
 
 	/* Clear all error flags */
-	rz_ssi_reg_mask_setl(ssi, SSISR,
-			     (SSISR_TOIRQ | SSISR_TUIRQ | SSISR_ROIRQ |
-			      SSISR_RUIRQ), 0);
+	rz_ssi_reg_writel(ssi, SSISR, ~(u32)(SSISR_TOIRQ | SSISR_TUIRQ |
+					     SSISR_ROIRQ | SSISR_RUIRQ));
 
 	strm->running = 1;
 	if (is_full_duplex)
@@ -488,7 +486,7 @@ static int rz_ssi_pio_recv(struct rz_ssi_priv *ssi, struct rz_ssi_stream *strm)
 				*buf++ = rz_ssi_reg_readl(ssi, SSIFRDR);
 		}
 
-		rz_ssi_reg_mask_setl(ssi, SSIFSR, SSIFSR_RDF, 0);
+		rz_ssi_reg_writel(ssi, SSIFSR, ~(u32)SSIFSR_RDF);
 		rz_ssi_pointer_update(strm, samples / runtime->channels);
 	} while (!frames_left && fifo_samples >= runtime->channels);
 
@@ -547,7 +545,7 @@ static int rz_ssi_pio_send(struct rz_ssi_priv *ssi, struct rz_ssi_stream *strm)
 			rz_ssi_reg_writel(ssi, SSIFTDR, *buf++);
 	}
 
-	rz_ssi_reg_mask_setl(ssi, SSIFSR, SSIFSR_TDE, 0);
+	rz_ssi_reg_writel(ssi, SSIFSR, ~(u32)SSIFSR_TDE);
 	rz_ssi_pointer_update(strm, samples / runtime->channels);
 
 	return 0;
@@ -605,8 +603,8 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 		}
 
 		/* Clear all flags */
-		rz_ssi_reg_mask_setl(ssi, SSISR, SSISR_TOIRQ | SSISR_TUIRQ |
-				     SSISR_ROIRQ | SSISR_RUIRQ, 0);
+		rz_ssi_reg_writel(ssi, SSISR, ~(u32)(SSISR_TOIRQ | SSISR_TUIRQ |
+						     SSISR_ROIRQ | SSISR_RUIRQ));
 
 		/* Add/remove more data */
 		if (strm_capture && is_stopped) {
@@ -645,7 +643,7 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 	/* rx data full */
 	if (irq == ssi->irq_rx && rz_ssi_is_stream_running(strm_capture)) {
 		strm_capture->transfer(ssi, &ssi->capture);
-		rz_ssi_reg_mask_setl(ssi, SSIFSR, SSIFSR_RDF, 0);
+		rz_ssi_reg_writel(ssi, SSIFSR, ~(u32)SSIFSR_RDF);
 	}
 
 	if (irq == ssi->irq_rt) {
@@ -653,7 +651,7 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
 			strm_playback->transfer(ssi, &ssi->playback);
 		} else {
 			strm_capture->transfer(ssi, &ssi->capture);
-			rz_ssi_reg_mask_setl(ssi, SSIFSR, SSIFSR_RDF, 0);
+			rz_ssi_reg_writel(ssi, SSIFSR, ~(u32)SSIFSR_RDF);
 		}
 	}
 
-- 
2.43.0


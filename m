Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911595;
	b=e5dzrsrIKqg0vfPUqPN8FTHPdZMVqpkIhzDVZfkqMMC4kMhyin2tb0lGSNGkjAlYCiOo
	 GFQKBZwgEciHvs2Ck0SaOZSlnmDRk55YgPCn0cjZElPfMwHlEfdX5vyLXBwZALljdSs7T
	 aftp+3MwMkVBKOdzv2Z64AvUhugTqe7vT2euaBdjkaFXQM+URYBUO3dit8dn9O0+6KP3R
	 mVQvS8PTTTXRu1Ud5xb5FM1cy2dUd0+aeUOqoekLhrEANZTIi3Oe95AZJXcpdB6sDE8vm
	 HYgYEuxzK7cK7nqmBasc78MH5QNM7z3NFjLFWK98r+Iok+vTv7HSJO8fEChxWqEnJSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vIb7PFB3Vvjd6NGUSGKN/0y9UR+WvhRQmjMK15YPacQ=;
	b=BxrE3OTzRXzhjSBoZejjORISOOARyq+9+raMuLTEqkFZbBO1lXglpf04mDvk5thkZ1nT
	 LKO1SfFco6/EaxnC+v2P4b8hWEEwsNmeF006ZBTzMKZkJZWKYZtlpy3xkQX6iax3TPDot
	 fRkYKlXVUL8oJnV1G9q0K4/Q0/apeRX6Cix8nTyh28LHVZX+4lkhK5lk9M4wXbLp1vbW/
	 UqEckH9EgrSWBrRbdYseRP1Z41dqGzVP/3WKZFRdWXrEu7Mrm+YuzQwZxPX0HSadZ+I0I
	 elH7R8mfDIzOXKlm6rXQAS1KCX2KXYEBq1mvbCmTWFJ4UcKg3NOOPjcl9YLCY+JmPxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N6RyA/En";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86865606A329
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 00:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86865606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N6RyA/En
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so89760335e9.3
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 16:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911594; x=1796516394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vIb7PFB3Vvjd6NGUSGKN/0y9UR+WvhRQmjMK15YPacQ=;
        b=N6RyA/EnaIjGIKOru2P4iCqv5Bj4SRZKXU5Z7Wo6LgQzSaFF+7NFrm8dXOFTI7DBeb
         PHBZTH+5SMKPD28o4m+nMpb4Sv33AkGgcTZ78HfnwETa/Jwj6YTbY6TUcoP/VyOgt9V6
         vXvJdsABi1Mk4Ae/CHJ8URQL3fgxz5s3iz49wuxImp7Y54hDnq/rpwCJSBlt23UQJ2kS
         fvp1iYZUNCyR4YZkqzEtSrYv6wAM0pcwi9CvODlhSuCimuvCFhvxugboTCoT6YzDqyci
         6PHgRgQ5OpSMEV4fRJcfvawWA1/XeYDi9jPxX6X5CAq5wDhYyxEd1bZXugnZAFVOLAw0
         S45w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911594; x=1796516394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vIb7PFB3Vvjd6NGUSGKN/0y9UR+WvhRQmjMK15YPacQ=;
        b=1uHrC5bzvtQoWWdXeRBRoHP5O2qnGh7XbZ3jrXH5rUUSfadtW8KZiK/6VuZOQOB2qX
         xT+fGIEjFr/0lQTogm8SLCjjtw6JJ4HOuipN9B8QtmkTQ1n56Uf5VCAjqFbyxPGlFCbe
         3ewcbJv/vJN/EdBSQX9S8Po5tmGh4XRf8HXDq3clORIABLx22C509QqIOlFQkMPPQAeY
         rdSI3iF7FjUUOVLPN6Gwzedv8nRTWGtiGTIcGWFqMnSHdfBJc36N8ZgBSIpm+v52K2GI
         7Fmp5NWlvwn18TS4XOWItDZ4bw30wCbNeVX2fVPCv+bvRRPy5BNtwc7t6QvAVr7JOG/m
         6kPQ==
X-Forwarded-Encrypted: i=1; AL+hErE/cntt+ijUp1vmI2Z1cGz0Si3OiqGyA7QhCbRFu+BlBDLNY6FiqXu1b7G991EBqpsnJmYIcCk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8J3z7OcpDLkWUNNxrud4h8qRFUvP7xglwmiLriSf91bEp1gbTY
	tEMKhESztRyZNc17R+wgAyb5HJAZ9M7UcCtyA7vbuuOKke7N8PP1oaiy
X-Gm-Gg: AZFdTZdv0ra5tpJgNrX8KBEAUdRoy35N+Psm65S4jefyUxW22SPdTlm9g8WvIb2oezH
	0hdc7Tx2VQlP2yD4OZq2BLayO27WIsuH48zrUXNKuL2f7HW65QxAyDK4JG8A9/92bflqoM0d8+F
	jYEI7vzuOwFvJW7xPmPmSBUvEUOpnIiJ27SmOjzlbkBN8X/9D4i1RYvSskBvKJfQYsKYFOjNJTN
	kqHHLj7CpxKwUzG1e0BLnNy9MkpGhqTUDoivnvYmOw7U9Buk6BdptHS4KQ4T+hKi5dS0xYUVxTf
	33pMw9iBnkDHcE95DgDvWQLo/zta3B+VDwUVEUtETkS/lRCikvqLfm1j8VV/kMSjDotw61pZm+1
	xaKNBkctNGVOD4wvQ9ZWzS9Cowd9Ln/RyyLeSMhD8vxqqINxcwSnKV1v4BHwxRo//s+RQGFQu0I
	K5iL/OQqNXh5TaH+D0QjwyCRcnHYWeWvyDYUG20V0LV3Lbt6EFDs72g20t6QQ04tHjMmHn/SzIG
	p6jiWqIU4a8V1rf0CliCQNTMWC+OVtNEXjaH+HOCHbeLz3Ni3v2fIVIszNnFe0GwuNrTsl6nEqC
	5/2OTQywlt/rOcjSDgxYxss6nldPfh3bzESuuggmKTi0Vs3Z3XnAsjsu/DKqz04A7FL5jC6dhKA
	=
X-Received: by 2002:a05:600c:c168:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bb889238f1mr572775485e9.20.1795911594049;
        Sat, 28 Nov 2026 16:19:54 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8526cbd0sm1090245385e9.0.2026.11.28.16.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:19:53 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] ASoC: qcom: q6asm: don't advance dsp_buf on failed write or read
Date: Sun, 29 Nov 2026 03:19:50 +0300
Message-ID: <20261129001951.991080-2-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129001951.991080-1-vlwwwwww@gmail.com>
References: <20261129001951.991080-1-vlwwwwww@gmail.com>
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

Both q6asm_write_async() and q6asm_read() increment port->dsp_buf and
release ac->lock before calling apr_send_pkt(). If apr_send_pkt() fails
(for instance with -EAGAIN when the SMD FIFO is full), port->dsp_buf
has already advanced past the unsent period, leaving subsequent retries
permanently off by one period in the ring buffer.

apr_send_pkt() is already atomic-safe (it only takes the leaf
adev->svc.lock around rpmsg_trysend()). Keep ac->lock held across
apr_send_pkt() and advance port->dsp_buf only when the packet is
successfully queued.

Fixes: 68fd8480bb7b ("ASoC: qdsp6: q6asm: Add support to audio stream apis")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 sound/soc/qcom/qdsp6/q6asm.c | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm.c b/sound/soc/qcom/qdsp6/q6asm.c
index ee1930e41..d4c1cff3f 100644
--- a/sound/soc/qcom/qdsp6/q6asm.c
+++ b/sound/soc/qcom/qdsp6/q6asm.c
@@ -1552,17 +1552,17 @@ int q6asm_read(struct audio_client *ac, uint32_t stream_id)
 	read->seq_id = port->dsp_buf;
 	pkt->hdr.token = port->dsp_buf;
 
-	port->dsp_buf++;
-
-	if (port->dsp_buf >= port->num_periods)
-		port->dsp_buf = 0;
-
-	spin_unlock_irqrestore(&ac->lock, flags);
 	rc = apr_send_pkt(ac->adev, pkt);
-	if (rc == pkt_size)
+	if (rc == pkt_size) {
 		rc = 0;
-	else
+		port->dsp_buf++;
+		if (port->dsp_buf >= port->num_periods)
+			port->dsp_buf = 0;
+	} else {
 		pr_err("read op[0x%x]rc[%d]\n", pkt->hdr.opcode, rc);
+	}
+
+	spin_unlock_irqrestore(&ac->lock, flags);
 
 	return rc;
 }
@@ -1673,15 +1673,15 @@ int q6asm_write_async(struct audio_client *ac, uint32_t stream_id, uint32_t len,
 
 	write->flags = wflags;
 
-	port->dsp_buf++;
-
-	if (port->dsp_buf >= port->num_periods)
-		port->dsp_buf = 0;
-
-	spin_unlock_irqrestore(&ac->lock, flags);
 	rc = apr_send_pkt(ac->adev, pkt);
-	if (rc == pkt_size)
+	if (rc == pkt_size) {
 		rc = 0;
+		port->dsp_buf++;
+		if (port->dsp_buf >= port->num_periods)
+			port->dsp_buf = 0;
+	}
+
+	spin_unlock_irqrestore(&ac->lock, flags);
 
 	return rc;
 }
-- 
2.43.0


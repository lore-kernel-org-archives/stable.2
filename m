Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795915088;
	b=UZxHDGf06PhNWY+ZCXuWMkrJN0fyii9FkKbo0p6y9gfN5aHFE881rq5NfJ6EWoWiSJkt
	 cWOQ9KuXeKBhGaA9NcDQpExi7qmGUawCJoteMv/6GU3I93zDIp0rJ2x4on8pWY8tJ6RPa
	 a0wDXmtFw3P9GVtLO3hjH3uQxXnFMvEsJGto9VXTBDnqOmBHK3uoO20RY4Cbygeu9CZob
	 i+sFpFBTsudSmtIJxpY0nfdGLQ/gF3kh3mabJOzf22cdMS6lF7xJXrmjvGzuqdHNZnkhK
	 DJhCoi3mlSiJ7mWjtlcxC0bQ28EVfsZ9LU+eWeMrUcpdMbm3CY1tZKuQIk59xcA91Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795915088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sKxlh4EckLo26ofxX7h0Dihaa5iIBpMMf0//2MDtIDA=;
	b=RDCRn83F7ZrnrHBss1ZNe4bTU3KK/RPcI6SjE3hVyzwH7iYS/N4tgvExfFnKQ2QXji8k
	 XhJgiQiV1OkL0y1xmD4yWrKKaJKCs96TmEG/cFQDZ78usrjbDPP5qyUaclKX+Xv/e7FMz
	 s8JZjSooC7DthBCfjaJ+vQqixz5sgBtVt96u1IwjOBXnEhYsZD6ofOHUX69u4oQrsfVdg
	 2pcYg93TEQbJkwfgG9IkRos2OZQWcE6AJoa3pjJ8cPiRzKbNTD4dj/boCIGWQkJPaMtLk
	 drxuaTD6fLQIZrThJHyU6uEQ45NZzY6tw57zoWWblEY/kS7hlHQKBLwBHc7jAqK/Z8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aU4PFXuw;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81F62606A332
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 01:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81F62606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aU4PFXuw
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so8421470f8f.1
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 17:18:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795915087; x=1796519887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sKxlh4EckLo26ofxX7h0Dihaa5iIBpMMf0//2MDtIDA=;
        b=aU4PFXuwal0STOreirJjDRrvLmlBcLxo134sHCQgzC3ZuRT9yIkz6K6IHu3usaqkTo
         IRNofO7twcHSHIwssrg7mzVSxcbrm+FpjPogNqMxP+tHebNy1l3nMm8PpYjuxjoGUi/z
         Y5YaBnRTjqhQRJu+MYtzIwuhCo6KwNFA1+ubbgmhFaxwtldJ6U4FtFC7VPDP8XDM8mwF
         XC9INTurEM8tsCaTuNToZUTxVwZEqCz1dtsRIorlEGMLzObRgr5Op5XjaXBlfi6Qn8Ol
         bH0bUfuZebMom/0kX64tmATI3IjHuq8qiQ3NZsGuVOTHDdr0dUk362Seuj0PcWQDJ8Uy
         BmoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795915087; x=1796519887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sKxlh4EckLo26ofxX7h0Dihaa5iIBpMMf0//2MDtIDA=;
        b=Dse0UzTx0g0TVrndYa2hrpNemwMooJGy7muD32HWmRglGuB2ZQPRqsQG5UzU6LdstQ
         NTw8fashJkiwoko2iyuJaQ27e0uuqM7fVb93vxjhHOSXKOzjDzVRj9qTppV80OwK5OUF
         zaI+uL7cSDOcy70j1Hlj6dUVL73uHh90GaCuUGiHQWdMZMjZfs+UxYPcI5DudgXndv5K
         ctvU23NDhK+bKSXb4r0F360TplUp1D6gPVEIzho1XI7KhFA8uel5QnTpVBaiCRfZfhqb
         vT5AKEokob3EroxzP2Af7ejQOymki6/I9do3WSUZH/A6VJOjfkczZYKl5y9RsK8E09jO
         vyUw==
X-Forwarded-Encrypted: i=1; AL+hErHitmmeSf3FHvqtZwqbbT4/VAlU8AAlIq29X9grgdnMQzsuaKN+bmK0AEa5c/mE3nDqeTQUVc8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+C5OCveOSzrwrZd4rF/Y3u+pYTjRtj+7FK3duuxMw15FZtVvts
	nrVFkVe0ERFdJI0Go98PZsxyPZq6uIoRdH/5QqkKUmnAf7ie7SWysQ9m
X-Gm-Gg: AZFdTZejMujeFJeBdnk0aGqfv3UgMvt5fQnfSG66ZNXhrNgAS0DJt1GwlkO6cFDu3bO
	BuFocqOKPPbm6po+OysRKx6FMxZh6tJRNqdZIm7DndBUgmEaoUXNjm2ED/vzE1s3Ta2XvNPbHd6
	4kqR/oKn5LJaL3EuR3qjtw7oupXeo9ZeKpa2ObL/ZbX5zJcwIm9Pc5RoZ6Ep5D00U06oh1vvale
	rgLUFbzMqZCOis0oFBLUOq3m2Iq3OGv2oKYIIOVsEYd6ekyCZNYfW3gsA1oOAMuH3BvGRWmIeAX
	JbeG/6/z3P2wy2NI/HaFFgVq8ElRuKx2entbSfwo3dpNKJkoi/CYErFHf9+d+GPuuQZEf9emock
	m0YIInhZ6cSSxyZNoZQi6sTOm5mGayfo3DWYNfuAc0HgJyChNLplGJxDQu8NSZEM08N8pFZQL6M
	+m9tMux88siNqO3qV8aydn57BD4ROPYJbLc3dFgFoHDitTAH7XEVKvX1spPankYaY1dCgbZ1nSt
	6LVOOsxaySVzNmeM/LF1IlICToeOBpl14R/wiOUqOYoem6cU4v94sHFD76VdlbEZ3Ktm9RGHIkG
	PaTZ4f+4n+q/hCYvVYTXwcgTE2qCUFvPPcu9wQ82SC7y346iTFVHuO3DpOEBpJ8Vppnvh3D37Q4
	=
X-Received: by 2002:a5d:5d0c:0:b0:4c4:64b0:9378 with SMTP id ffacd0b85a97d-4c464b094aemr850486f8f.56.1795915086792;
        Sat, 28 Nov 2026 17:18:06 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm56066062f8f.42.2026.11.28.17.18.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:18:06 -0800 (PST)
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
Subject: [PATCH v2 1/2] ASoC: qcom: q6asm: don't advance dsp_buf on failed write or read
Date: Sun, 29 Nov 2026 04:18:01 +0300
Message-ID: <20261129011802.1025539-2-vlwwwwww@gmail.com>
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

q6asm_write_async() and q6asm_read() increment port->dsp_buf under
ac->lock and release the lock before calling apr_send_pkt().  If
apr_send_pkt() fails (for example with -EAGAIN when the SMD FIFO is full
during a playback write burst on MSM8916), dsp_buf has already moved on
even though the DSP never received that buffer.  Subsequent writes then
send out-of-sequence period addresses and tokens, and any retry skips the
failed period.

Hold ac->lock across apr_send_pkt() (which is atomic and non-blocking via
rpmsg_trysend()) and only advance port->dsp_buf when the packet was
actually accepted.  Also clear port->buf and port->dsp_buf under ac->lock
in q6asm_audio_client_free_buf() (freeing the saved pointer after unlock)
and reject q6asm_write_async()/q6asm_read() with -EINVAL when !port->buf
or !port->num_periods, preventing races with concurrent unmap.

Fixes: 68fd8480bb7b ("ASoC: qdsp6: q6asm: Add q6asm driver")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
Changes in v2:
- Clear port->buf and port->dsp_buf under ac->lock in
  q6asm_audio_client_free_buf() (freeing the saved pointer after unlock)
  and reject q6asm_write_async()/q6asm_read() when !port->buf or
  !port->num_periods.

 sound/soc/qcom/qdsp6/q6asm.c | 44 ++++++++++++++++++++++--------------
 1 file changed, 27 insertions(+), 17 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm.c b/sound/soc/qcom/qdsp6/q6asm.c
index ee1930e41..54408fd64 100644
--- a/sound/soc/qcom/qdsp6/q6asm.c
+++ b/sound/soc/qcom/qdsp6/q6asm.c
@@ -427,13 +427,16 @@ static int __q6asm_memory_unmap(struct audio_client *ac,
 static void q6asm_audio_client_free_buf(struct audio_client *ac,
 					struct audio_port_data *port)
 {
+	struct audio_buffer *buf;
 	unsigned long flags;
 
 	spin_lock_irqsave(&ac->lock, flags);
 	port->num_periods = 0;
-	spin_unlock_irqrestore(&ac->lock, flags);
-	kfree(port->buf);
+	port->dsp_buf = 0;
+	buf = port->buf;
 	port->buf = NULL;
+	spin_unlock_irqrestore(&ac->lock, flags);
+	kfree(buf);
 }
 
 /**
@@ -1541,6 +1544,10 @@ int q6asm_read(struct audio_client *ac, uint32_t stream_id)
 
 	spin_lock_irqsave(&ac->lock, flags);
 	port = &ac->port[SNDRV_PCM_STREAM_CAPTURE];
+	if (!port->buf || !port->num_periods) {
+		spin_unlock_irqrestore(&ac->lock, flags);
+		return -EINVAL;
+	}
 	q6asm_add_hdr(ac, &pkt->hdr, pkt_size, false, stream_id);
 	ab = &port->buf[port->dsp_buf];
 	pkt->hdr.opcode = ASM_DATA_CMD_READ_V2;
@@ -1552,16 +1559,16 @@ int q6asm_read(struct audio_client *ac, uint32_t stream_id)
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
+	}
+	spin_unlock_irqrestore(&ac->lock, flags);
+
+	if (rc)
 		pr_err("read op[0x%x]rc[%d]\n", pkt->hdr.opcode, rc);
 
 	return rc;
@@ -1657,6 +1664,10 @@ int q6asm_write_async(struct audio_client *ac, uint32_t stream_id, uint32_t len,
 
 	spin_lock_irqsave(&ac->lock, flags);
 	port = &ac->port[SNDRV_PCM_STREAM_PLAYBACK];
+	if (!port->buf || !port->num_periods) {
+		spin_unlock_irqrestore(&ac->lock, flags);
+		return -EINVAL;
+	}
 	q6asm_add_hdr(ac, &pkt->hdr, pkt_size, false, stream_id);
 
 	ab = &port->buf[port->dsp_buf];
@@ -1673,15 +1684,14 @@ int q6asm_write_async(struct audio_client *ac, uint32_t stream_id, uint32_t len,
 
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
+	spin_unlock_irqrestore(&ac->lock, flags);
 
 	return rc;
 }
-- 
2.43.0


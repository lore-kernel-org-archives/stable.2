Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726141;
	b=iPSttdRFwk4RYskoqE0OsNMbdjLJbUuAvQ3qW89ROrpf4e3jbNN3h1pe8l95tRpwl86o
	 uQVQEfZq6hxp+0rUfm5EJDwXy4w9BJB0qzaIANNO5zCLWFGkQGJYvWL097Yw0UaDjw2SE
	 guX8NboZs9XyyivhaDVfvTlBTaF6ZPcKS/VacEl8oEES6sWoQbfgEsARkf7pURcDKBVbm
	 eeveXtEDH+NYa9vP15a9vgqn3wduvdVXATIbI46yWpvKqeFGtQ59K2j43ydg6Knl+FYBM
	 Nhaar69LJ3gXle+bVWC93Z0Ce4Hqr9CboOC25ynT72yObF13LXYx7bSYb8S92prmK0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IJc1mvRcVciEF8h8WkxVPngn2A2rDEMWqA8Za3/MJic=;
	b=luWplf+Q2zF6nWdZsm5U+bMx21UWJjrLbU+g/oh9hcReONMokN/y8XKa0lUZAISpN+k1
	 WUk/nqXIzpiayyy5ihyItc/+qapMVdGMHaaydY1PyP67oSHC7Rxmp4z201z9VIvtRLRuA
	 RIwA8I+hCtbAaT+QOlyxK0IUM4+bArRdlzOrrBGLQ8lq2xF3xoVEqWgXyDav/JbNDf4E2
	 J9zdv7KlUOlq7OtvfvjLHgStxyayqAM804SmBjbufyAhJOsFGC/ve0nI68/HgkFMxkEIa
	 U6+r0o3OG+U/Wiaf7i+zt0jFwmpxi/5HLu522C1f4VgkwybdrNDD1/y0vQjpdSwAsIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwoelEve;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74BF606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 10:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B74BF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwoelEve
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2897694f8f.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 02:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726139; x=1797330939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IJc1mvRcVciEF8h8WkxVPngn2A2rDEMWqA8Za3/MJic=;
        b=vwoelEvenY5fEBWj+umE1KeG0J75Lhi9oLOKN/n1lsJrpTVuIOshaIRUdoLOLzK6/W
         GpBO6cIJ3aMDjnjHxyHvBp0EXpERgmWbzU7Ne6XqVHzTTV6ggeWdrk9CaYmoGiwD/1LC
         iEiIdx6wVXxGztKdIN3I8DwTk90k9J/nAuaTgrrHM9UEihee4Gx9Y6kTuHxodXDbS2ub
         nHVwAK6J2tJ6jfxQ33/32MuUiQkpPuRlGAdoNkTVyq5Jc5j1tLSUhOjv9DLZT8bSIBhj
         CYRF8IWE8D1tAJPqRbVBrTxWYnZ7NMKNr0Dd6Nfz9gFjvEu0CqSflxtikNHXYpLnjTSx
         LE0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726139; x=1797330939;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJc1mvRcVciEF8h8WkxVPngn2A2rDEMWqA8Za3/MJic=;
        b=cL+7mm/WKGA1Xj4o8P76UldbEe+GE+BilXeoQOYOcJAgDbdw/K/6Ue7RlY8tJBzLcg
         iGuIVgC7A0sYiIX6zubUceEIoHsSElSsphE3ZKCYuYbWw2gXheoNJ3SMeR6LcEoqdcKr
         n0AQOJEadnhe9ogaqUes4Re1N3a/ij9Z+SVO/n3eP9cot9Wo0jsHPBT5Iax5AagPXCbt
         Q/oVApwDNX2dxBcimw6RcbyZX8KJqGztsbXtc1OEZyAGsz8DUfm3QZOC0GJwfMSN7tiT
         cdFOard6ce9JdDBNWgdWkxbkcgM5IDK6ETDbiYyMRpoYUm9hNEOcce2zQy+lme6NufBJ
         wsnA==
X-Gm-Message-State: AB4q+uGKu5RwnZ21nBQYFdBV0GYNo1Wr0DYN7wYhQxskBDH38WLs+Mzb
	Jjf8r5cfigo1LP0ADIvVgU9k3K6X80fRBVa4woHXuhfRCaVHHd6RzZkX8DxmzW8qOrtSdw==
X-Gm-Gg: AZFdTZcFQQ5WyouXrzlAcSGsrpkRe1n/sMfszMeCWcaLZzlmBPmVvaBJy59nSTaTMzN
	SBigSWJKkHBtZQpYeWc1PQz8w8xyTsgy+V22hJMBNuN6OzHPrq5GQOoiZqDutznBy2i7DutkJ6O
	S5k2781hAKpzDbWiwmfV+xYiuJtR09+tHNgS+U/6FamtHyJjK7IMtxEelEYt8GZo2QWmLLvRSR2
	sTUD01s3wkNOarSU/LkLZK+ZjD+ParA8vHdhUDZAlRbQATD/H/Lwdlap+4theTEflRWBxkaXmGx
	B9cO0Gm2jBOSkkDCVwSMqxIItYVu83SuIFmCDQPAw8DyivWybRwHJYAEf+MgY0HbaSPLOYpbhMe
	R0rHWUxun7J7PWaRKPgwbQK1CAm3RC4xiTpsVW/liDVc1pxFelr+EgGNAE3BOreqFnD3NlHxv8j
	BjXM5+GHTX46oXM7/77Zq5Ue10uE4y6U7TYXo0gzanghJK1yaREKq/A7wdaBJQjMQtC6lCotJkZ
	+Rr/AZs8metM45Zxm4L9vlPTtItXlQwSiCBNSdmHuX8QUQaCLgSe7fcKQ67lMJ8BvFxhpWERKur
	U9cVdhHyA8jWZ6CV7JD5Nr+i
X-Received: by 2002:a05:6000:2282:b0:4a6:8012:197 with SMTP id ffacd0b85a97d-4d1e291ed97mr27682020f8f.2.1796726138894;
        Tue, 08 Dec 2026 02:35:38 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm28994317f8f.28.2026.12.08.02.35.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:35:38 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH 5.15.y] Input: elan_i2c - release firmware on the too-small error path
Date: Tue,  8 Dec 2026 11:35:23 +0100
Message-ID: <20261208103526.781787-2-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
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

The 5.15.y backport of upstream 76b0d0baa9ae, commit c2c3b33b3c0b
("Input: elan_i2c - validate firmware size before use"), returns
-EBADF when the firmware file is too small. Upstream that is fine: fw
is declared with __free(firmware), so it is released on every exit.
On 5.15.y fw is a plain pointer, released only at out_release_fw, so
each write to update_fw with a too-small firmware file leaks the
struct firmware and its data buffer:

  __kmem_cache_alloc_node+0x367/0x5e0
  kmalloc_trace+0x36/0xa0
  _request_firmware+0x2ad/0xa90
  request_firmware+0x41/0x70
  elan_sysfs_update_fw.cold+0x35/0xbf8 [elan_i2c]
  dev_attr_store+0x42/0x90
  sysfs_kf_write+0x114/0x180
  kernfs_fop_write_iter+0x337/0x530
  vfs_write+0x54e/0xbe0
  ksys_write+0x116/0x270
  do_syscall_64+0x88/0x160
  entry_SYSCALL_64_after_hwframe+0x6e/0xd8

Go to out_release_fw, like the other error paths after
request_firmware().

Fixes: c2c3b33b3c0b ("Input: elan_i2c - validate firmware size before use")
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Stable-only: mainline and 6.18.y+ use __free(firmware) and are not
affected. The same fix goes separately to each of 5.10.y, 5.15.y,
6.1.y, 6.6.y and 6.12.y.

Same code as 6.1.y, where it was reproduced with kmemleak (20 writes,
14 objects reported before; 170 writes, none after); the trace above
is from there. Not tested on this branch: the hunk and the out_release_fw
path are the same as on 6.1.y.

 drivers/input/mouse/elan_i2c_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/input/mouse/elan_i2c_core.c b/drivers/input/mouse/elan_i2c_core.c
--- a/drivers/input/mouse/elan_i2c_core.c
+++ b/drivers/input/mouse/elan_i2c_core.c
@@ -665,7 +665,8 @@ static ssize_t elan_sysfs_update_fw(struct device *dev,
 
 	if (fw->size < data->fw_signature_address + sizeof(signature)) {
 		dev_err(dev, "firmware file too small\n");
-		return -EBADF;
+		error = -EBADF;
+		goto out_release_fw;
 	}
 
 	/* Firmware file must match signature data */

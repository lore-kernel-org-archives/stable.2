Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568427;
	b=KON9ms932RcKrAMOOTCLAeOg07x4GnIjVN3cZLdQFedp4Kn5FeY009lpe5TADHYejZG4
	 3lw5WoLnSbn3KV1qr7sTndbHM5svLbTGDLPXdc6Ldnx8vgiDZI+UEH0qlpb6ZlUazQU5G
	 +R37AeL1Yz9zxRlSPiz3QOMOUltIX615tfIXd92++ZaSlr6VRNwn+lI6PfDDHENvrF6f/
	 XJUMTMH58I4Qvwbu0bpw33VKipC4MqehYHYyvFZ8GMfGjLWk9GwVcbAnLc4mreAEcWrWT
	 JFog7WXQIH4PMwXNkv1BB9Nm6oSI59cLzOK1939KyYWNhOVsCAYXG1gw4k9mzWcRkHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f1SS4eEZr2X/c+DX7PFSWIU94tWODCTxvUJqEoCcM2c=;
	b=h8/X1uiZwa0duNXwmGdvg3/YxRO+tW3AzhR41wIuV6YD6xARTMXvmOn672FD8wXH0gpE
	 Sg+TYiWf0lHOPn+hnHDIRcZo3c8mulfCe/GxrTRrshJn/i+opXlonMewCwGTHQHowBe6g
	 diT/VuphvBxvVqbAevWepkK61N8TFvZ/kizirL0lqw3dS/NUKYz+GXPUrUi+HjL3kCCLh
	 6YNNykT0RNt9li0WJoyPAP4c/Duy49t2tGMmIu+oUF3fgVdGqP3yjL8yTWRapBQartPvw
	 +ej+pZJhaaIjFlmiRzJdG8ep9bGGz96RulSIDZFu8l6zL7K3VwboNJkCF2Vs3bAv+sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bnu4n7hv;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A20E606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A20E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bnu4n7hv
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so86113f8f.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 20:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797568424; x=1798173224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f1SS4eEZr2X/c+DX7PFSWIU94tWODCTxvUJqEoCcM2c=;
        b=bnu4n7hvjISMHueF2JB0eKsyoI0V0vME7LRDDGmfp6d6f8eu1/OjZqvkLKb4YBfdIv
         xrzkPk9M9HZXlFr3jyI3jjiXTUKF6GVCVDluaqbgT6o/onKVkhJ5hM17949Po9i0Sotq
         07Go9fvgpm+nAtnyyPvRmmFQ3nUfprePnZO4nIiXu8Mv7Pdaxc4K/7ow8W3A5t2nkA+D
         XMclTAQUBO9tc0/vUHttqgYvqu92Hr4DyMk8V9HagXozmUz1xRqBX41U5TuzleDOtYoH
         QI43zotZ6Gs+tgad6Ahv/N9ZxEo3b4lk9/yn04IrAHKyyXgNThCfJVRPfn18mO+7JNvD
         psdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568424; x=1798173224;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f1SS4eEZr2X/c+DX7PFSWIU94tWODCTxvUJqEoCcM2c=;
        b=y3OIMZLscKwcXoBpLXIqmQGSwpt8uFFYslEyEWZtb0I6U/qA5HZQiGAt/40O95u4DU
         zt8/BoOKdfV4VVN0HFlJhRmckkOGVf784R23gTgSJwR6NxZYRmryP0lujAiVLK9w6vYf
         oW6nceHFri/Dzzwlo0sWFFRA1hXKEQBql6H/j6EOCbhh7zFEWRDVa7OjSIbu8OzPuN2V
         u2R4XTQ0jAETqbLZVznHzmLxaP0ty/Ue4bg2K8EfIuiSuWrYcC647Q2b2OB1qEdl5QBp
         TIDzzLsb96KwBmc6NnvLLFwEKunu0jtbzqyz61+UMKiY4Rql1f9xYncxaxcpBHVToB/P
         lkBA==
X-Forwarded-Encrypted: i=1; AL+hErF45vcHF7W7V9zzEi4qBr/ZPJsvd4Pn/43HDbqylNQYhHMRjOxdjP0nN3wYhOmcXsbA6pcmFNY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPoC2pZfhVuf5c0KzZfKQPcjnkozQsxOJWJnOsSnqKumBkVgE0
	shhiBe0saNfw8lRFSXzOKwyc9Qtt2xn2qUldhBp+dFBXlcNm5GjT0D95
X-Gm-Gg: AZFdTZcCxEfEW/VMY0pkUhjXD0ErufSnL7T3V07bsJXqeY0u15L/K2I9Chi2ptj/STL
	mkDatWAu/ZD3nQhBHTx9kokP3U42WibOjCmuJrp5rmQmQwjPU34uMYSg8u/5KCKz+x6neH7bwgq
	cj0JWiHJAK4POC1KuF89joFm/WX4KZuRLK0EmYTK2V3uFtaM0sNtmywEicCa4RKoRCa96gvgWJQ
	fIt1mPHUSPpq3/trwi5iS5Fvsjv4UnSlFVXFbGl8TDhxkHhMh/e0ZNuS+gbtPczm74zrpmRe3/M
	dIq4dCjnpJ0EddICkCGeFjlcmaUC1a3Vz8sliYYF3vxRwpjf8W+TycuCngqaDQ91QTY6u2FRYrD
	uEX6OvTH9b3GcTnxwN8o89K7bFWNgwntnIBcwFpDLzyghjMv8zCDyiBR3zZG15xiVvPw16txuHg
	jJjx9uTQhJAqFWEGGEwSoRdq87IXTH2D755XQthdlR7XsRP1Zcqy5Jko7eVM6HGQE/SU+Eglgfs
	H7qPRACeRDp+Ma1TtyEXENEOqz6jM7WBjTdxXhHXAGxIr1ItDIzWfXm4IZP24F2KWtNVoJVtsrL
	hrI4/7zVwtMtbciGQ2mNg2QEnz1a1KhtCI/0kPUz252yGJUIRuYTBmhDJTMvuARaKvE2lEk36Vv
	u+VivUZLIIwQNsdE9sncY1Va4N7WntGIa6VY+yV2QAL4D/eRQyw6WaldNzXmoJ1yKyjqkGIRypi
	V25+BgGzVW59WM2OjSYfCamRUjSIxwQ8ZchseykJJSC9KPgqkQbvAxWAyPkyin1PMIwiaPW3PfP
	IVD+HwKWhYHlrMNwIwQy65Ss8Yaofw=
X-Received: by 2002:a05:600c:4e15:b0:4bd:8449:790b with SMTP id 5b1f17b1804b1-4bd9e0efb50mr63432875e9.5.1797568424512;
        Thu, 17 Dec 2026 20:33:44 -0800 (PST)
Received: from fedora.tail7e968b.ts.net (host-79-0-11-79.business.telecomitalia.it. [79.0.11.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm250701045e9.1.2026.12.17.20.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:33:44 -0800 (PST)
From: Luis Di Vittorio <divittorioluis@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: emux: Fix dangling SoundFont zone on GUS load failure
Date: Fri, 18 Dec 2026 05:33:43 +0100
Message-ID: <20261218043343.53670-1-divittorioluis@gmail.com>
X-Mailer: git-send-email 2.56.1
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

load_guspatch() links the new zone into sf->zones in sf_zone_new(), then
calls the sample_new callback.  If sample_new() fails, the error path calls
sf_sample_delete() and kfree(zone) without unlinking the zone, so sf->zones
retains a dangling pointer.  A later SNDRV_EMUX_IOCTL_RESET_SAMPLES or
soundfont clear traverses the list and frees the zone again.

Unlink the zone from sf->zones before freeing it on the error path.

The failure was reproduced with a QEMU kernel harness using an EMUX test
device whose sample_new callback returns -EIO; slub_debug reports an
object already free in snd_sf_clear() after RESET_SAMPLES.

This deterministic load-error path is distinct from commit 34e3e04b8a17
("ALSA: emux: Fix UAF of soundfont zones at note-on") and CVE-2026-99990
("ALSA: emux: Stop voices before freeing zones in all cases"); it still
reproduces on 7.3.9.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Luis Di Vittorio <divittorioluis@gmail.com>
---
Testing notes (not part of the commit message):
- Reproduced on a QEMU x86_64 7.3.9 kernel with an out-of-tree EMUX test
  device; no physical EMUX hardware was available.
- Before the patch, SNDRV_EMUX_IOCTL_RESET_SAMPLES triggers slub_debug's
  "Object already free" in snd_sf_clear().  After the patch LOAD_PATCH
  returns -EIO, RESET_SAMPLES returns 0, and no warning is produced.
- Trimmed raw log excerpt (logs/soundfont-before-fix.log):
  [    0.645474] BUG kmalloc-part-06-192 (Tainted: G           OE      ): Object already free
  [    0.645476] Allocated in sf_zone_new+0x4b/0x110 [snd_emux_synth] age=1 cpu=1 pid=148
  [    0.645512] Freed in load_guspatch+0x7f1/0x870 [snd_emux_synth] age=1 cpu=1 pid=148
  [    0.678888]  snd_sf_clear+0x4f/0xc0 [snd_emux_synth]
 sound/synth/emux/soundfont.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/sound/synth/emux/soundfont.c b/sound/synth/emux/soundfont.c
index 42d1f33..7ce4167 100644
--- a/sound/synth/emux/soundfont.c
+++ b/sound/synth/emux/soundfont.c
@@ -321,6 +321,19 @@ sf_zone_new(struct snd_sf_list *sflist, struct snd_soundfont *sf)
 	return zp;
 }
 
+static void
+sf_zone_delete(struct snd_soundfont *sf, struct snd_sf_zone *zp)
+{
+	struct snd_sf_zone **pp;
+
+	for (pp = &sf->zones; *pp; pp = &(*pp)->next) {
+		if (*pp == zp) {
+			*pp = zp->next;
+			break;
+		}
+	}
+	kfree(zp);
+}
 
 /*
  * increment sample counter
@@ -1028,7 +1041,7 @@ load_guspatch(struct snd_card *card,
 			 data, count);
 		if (rc < 0) {
 			sf_sample_delete(sflist, sf, smp);
-			kfree(zone);
+			sf_zone_delete(sf, zone);
 			return rc;
 		}
 		/* memory offset is updated after */
-- 
2.56.1


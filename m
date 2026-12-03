Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292081;
	b=Kn2w3XNjOcYlRP8qJ6lsu+JnNsspLFhGRGYYQ331TyRNTay5yeP5BAj67WHx1Q/FYoCF
	 dLwBviVrESCdfW4hszI2Z46v0Q43MUIxZ/k65GAoSds1gfXNHwmZVqrSz0J3k0yOl2Y3e
	 Fbs1+WSu8rqei3JvZxHasdjvJ8XCsdQf3IlUdk1DgD6jITgzwwXoZe+mic8kwEO9n7R8a
	 tyGd98CWn1M8CdIHdNYkCSzYL8CiTUBziK58Q7pJhIr6+4dNku3ZgW51/z6cizZlMo8yq
	 ef+6NMXjauS0CVIkmAs9u3OR7FUsiJaCgw7yExmbc3+IWkrAy1xjDil71CV+NQc1/Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292081;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XuJ8phoAQUJ6pn55NGj11uvXVjy7MbbSkHQuoRHkB/w=;
	b=WR/ISmh6cFQAL8BkDdNs3Ka5Pd58mET4wbCR7m6RyH/89XFWxSRHalostf2oT+m0j1Tr
	 KsCkWZSvSH41Ko3Jkr9akP8Q0KXS9wYlxWiEsxmXEIRBujVm/pBXkH9uwh2aieWs/kzrg
	 cUB8gDZzAv7HS5IshklMtslk6LETvOIqQWoowjgyCAjk1+nsaqJUXRoxC6SgmZm1Oetge
	 59m7I5cEyowwMHxVPzHCUA2ptohnHKgcwYuM4khEJJZpPMMKzloTglbUP1scDkr3Jt9il
	 I8piEhmkEuOdinQIpRWtsHsHtGzEZcLNJ83EgpKkGcTSweLgCUYhhc0xtKXDdxOy6Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hNWFpZ1h;
	arc=none smtp.remote-ip=91.218.175.12
Received: from mta0.migadu.com (out-12.mta0.migadu.com [91.218.175.12])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E391606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 10:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E391606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hNWFpZ1h
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BipaerLrJ27CN7wZUb9XVrrZqINnjrrPM6Rp8HVZ+4U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796292079; v=1; x=1796896879;
 b=hNWFpZ1hbBbUhgj5Td5HhYK1+1Nz3adxuUBZ6Nwh1VCgbXPZ4YjSJ3QpocwIZ/2kDiYkJyFH
 P7cD9TzxIneKffaZcKuz+MDr5tDH3N1SR9XBX0d1tAfUYWVpMJ+WYyyOBcDqFaXOI2idAT371hT
 SjU2wzHW67Vgqbv2BAe4zks0=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6b5a9dc5e5e06411;
	Thu, 03 Dec 2026 10:01:18 +0000
X-Mizu-Trace-ID: 6b5a9dc5e5e06411
X-Migadu-Flow: FLOW_OUT
From: Hao Ge <hao.ge@linux.dev>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	Hao Ge <hao.ge@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH v2] ALSA: pcm: derive the audio timestamp for the DEFAULT type
Date: Thu,  3 Dec 2026 18:01:09 +0800
Message-Id: <20261203100109.170640-1-hao.ge@linux.dev>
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

snd_pcm_update_hw_ptr0() calls ->get_time_info() only when
audio_tstamp_config.type_requested is not DEFAULT, while
update_audio_tstamp() derives the timestamp from the buffer position
only when audio_tstamp_report.actual_type is DEFAULT. The two
conditions do not line up for a stream that requests the DEFAULT
type. The callback is never called for such a stream, so actual_type
stays at SNDRV_PCM_AUDIO_TSTAMP_TYPE_COMPAT, the zero value a
kzalloc'ed runtime starts with, and update_audio_tstamp() reads the
local audio_tstamp that was never written. This path never reaches a
driver, so it cannot be fixed driver-side.

  BUG: KMSAN: uninit-value in update_audio_tstamp+0x728/0x880 [snd_pcm]
   update_audio_tstamp+0x728/0x880 [snd_pcm]
   snd_pcm_update_hw_ptr0+0x189c/0x1c50 [snd_pcm]
   snd_pcm_delay+0x258/0x890 [snd_pcm]
   snd_pcm_common_ioctl+0x2ef/0xbc0 [snd_pcm]
   snd_pcm_ioctl+0x72/0xd0 [snd_pcm]
   __se_sys_ioctl+0x1be/0x340
   do_syscall_64+0x138/0x4b0
   entry_SYSCALL_64_after_hwframe+0x76/0x7e
  Local variable audio_tstamp created at:
   snd_pcm_update_hw_ptr0+0x9f/0x1c50 [snd_pcm]

The reports come from a PipeWire stream querying
SNDRV_PCM_IOCTL_DELAY and SNDRV_PCM_IOCTL_STATUS64, and from the
period elapsed interrupt.

Also take the requested type into account in
update_audio_tstamp(), and derive the timestamp from the buffer
position when the caller asked for DEFAULT, which is what the type
means.

Fixes: 3179f6200188 ("ALSA: core: add .get_time_info")
Cc: stable@vger.kernel.org
Signed-off-by: Hao Ge <hao.ge@linux.dev>
---
 sound/core/pcm_lib.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/core/pcm_lib.c b/sound/core/pcm_lib.c
index bb16738bb591..a243a91f9489 100644
--- a/sound/core/pcm_lib.c
+++ b/sound/core/pcm_lib.c
@@ -245,6 +245,8 @@ static void update_audio_tstamp(struct snd_pcm_substream *substream,
 		return;
 
 	if (!(substream->ops->get_time_info) ||
+		(runtime->audio_tstamp_config.type_requested ==
+			SNDRV_PCM_AUDIO_TSTAMP_TYPE_DEFAULT) ||
 		(runtime->audio_tstamp_report.actual_type ==
 			SNDRV_PCM_AUDIO_TSTAMP_TYPE_DEFAULT)) {
 
-- 
2.25.1


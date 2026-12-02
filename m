Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195099;
	b=UaYKv8XuqmoF7TlVPi7/TIJaFBOFeq3aqxAosVOP4NMBtfMPDno8BuMszHZlL9f/Fq9Q
	 o/MJkiHN7fvVIG57/iBjjyrlj6v1rEP8kc7ljlPSURin7JfsOHP65FTOaLCFoRIMkLatS
	 ptSZRM91LqTN2+f5XwsYQsPS5CaeHW3A0I7CAlJiHtSR6RENdkwd2ZzNpt0QpSurePyjx
	 k2hq90AxwxJs0252tnhjuGLrBFmu3+a3ST0gossEd8YwEHp6tQzGFCEZfkNXsGzUDFAOg
	 RVh9OfyjXNhX5bWFylyefMoI82W3vX5/VxOanl7jc5yt/wWOCPc3kNun3/Vih3/HUvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HMjNMr40+aYoo6QjvrlZUrIoWZtWFXSCx+zOp5qLHQU=;
	b=Pb2WbhDBkIxprp7CNKGpUrZX2Lgx4a4Rxyh3vGukgCjPWPEkuEc2pM6jIIkTXEV8r3Dn
	 /nUdA9tXuxN+Q/GqmUxBzthbRSVQqQGDlA8NoJtykPtnqkMlIoj0oGV4CUUnzic/nVr/N
	 2GpwObs7itJz+b+FYdFQnLGgclv8NzVHulwWwVghKQ+Bu55R+JWxoM6oebFCYJ8Lagvz+
	 9A7MscLgOy4uF0fhr+0/gFJr6X+NbNomUBlNtwQQGwS0h4T9ChOGgTk1+35QVfkCcFI8i
	 PtDIkc/BK4sDZZ6555hNEeJAKTB+00OJG+9oMPH0JGE4A7zzxVVvsmc6F7/OJ966kEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=grdXV7iO;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0AC1606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 07:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0AC1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=grdXV7iO
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5b910c838so3072717c88.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 23:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796195098; x=1796799898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HMjNMr40+aYoo6QjvrlZUrIoWZtWFXSCx+zOp5qLHQU=;
        b=grdXV7iOf8thddbBMefV+lxaQ5ywZ+WtkjsKVgUBClVOxJCXsR+GWECm68BOGDl+6N
         KQp1qznJ8mfyX0f1hvpZfxjb4kXC0J/r1IwCOHx0+LNtgq5yPaBtuvhICGkLDQWSIvq3
         NpM3L5E0WcTyU6BqqXYYX+B7lmCt9VzGQazNLDU95EcxVkx8QamKXBjwguSoIOHBWwWv
         zallLo8vUvql+R6/29wYe/nc5cOHRPFherHN2Xf7rj9YyQ7uHKmidvpTiqF4moqd0Guk
         Pj95RVcdLgOLE6HrEamT6d03xanb8XOH+2sryYwfVXmA6j1+nSTF7/nChEm9ZAK/mASq
         mOZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195098; x=1796799898;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HMjNMr40+aYoo6QjvrlZUrIoWZtWFXSCx+zOp5qLHQU=;
        b=Wv1Tzg6isdjrq2iA08v43vuK4iSLLkdTWu8CTHnQl694LBAbn9bPGRQ2X1oQLSpHKZ
         2EU+ScII9ResC5RcDMgjxjZNw8j8n2ctIJzVYrzY74Lr0yl0FL+RXptSp2blDeKqgHVR
         xRwGwgaywbYGWHd/Y3FjzRpq5KvRBUk0WSe3tRG77N1Whnp1XFgdqyJ0lyOfnxg8iRVz
         tNCh/WOb3ISVu0aA/6GU9SzUVhAhOEjvdCXjQPN7k0JOSWmeK0xFzGLDHqTzdqeWBFNZ
         2JvoHxZJFSXVuw6DpsHuQqadskp0VINoS5qE+8X3fXefwcint3c/syFTVUNFwFLUpkka
         oGKg==
X-Forwarded-Encrypted: i=1; AL+hErESGsKX+luI3M9vvHDe5x0fvSI5Pp50AsDABndrpS7kNk4k08KETIZOOyiDxNnCEcQnL/6kRbg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7kfGX6Uy8iwzm2ujjTYpwFIegWeLh4ugpPVxrKz4y1UsnEPoV
	+XxX5uohBfoMThp3d6K/hbMs8lwpw13dOgFUZNz5Ea1TJzgS2Iptmw7ANkd7/w==
X-Gm-Gg: AZFdTZfplBRGiwYmv+AMnPlV84QSYJlkN1gB0itMdnrIx74nI+m/cB7MPng6YxRIXpR
	avCZCzLkQsl9V7YjfcqEVoqYOqGnHwxtFoHXzGpaAFsi8GuKEo9Af8E5Tg5e9w7ZCHRDZA2nVkf
	8wdp3BELEHtXz/lDaHJjyFs117CzCeJIqZxW6qOxN4w7CtIJ6J5rkchvdOVNvCv8VMZXx/y1lVq
	k4wgiQEB7pdxzxFtdSF47Oa3b7jcAH+8QugVkNKeCwkgVCZ7L8wRJCEL6KnlMQT9monHW/b6Twz
	inL+a+HQtqCw9w74dUO4G/HOQnheESYS1W2sz8TCEpMDJlaCtrPeBxuxmAvGMbgacJblcqURkXu
	zNSKOpDI4eRyEV4usTJ8ko81eaVH/bx7zZv/wYiZQ1u1HdK+T+D956LIOt84Ozn5DzVLOJdwnof
	VlvJyX82wnk64dnps7S8p5M1OJlbi8WyGpnxurSXtU7cUygIs1zDkWTDxgIlID33J2v4Xys7Aj9
	qef7TWLlZy6B+IVBdiBBcYk+RF1ZSTsiV820oNbAYZHt0yTAcIDjgJajZSF3wlt6CtyExo+L5+D
	LIEeVY75LDNRwxE0Z403cQYdu6rA63u6qQ0G5J8r0OOu/sC74CohyYI=
X-Received: by 2002:a05:7023:a5b:20b0:191:a5b2:ef4a with SMTP id a92af1059eb24-1b5568b9f5dmr35158928c88.28.1796195097683;
        Tue, 01 Dec 2026 23:04:57 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm89425931c88.1.2026.12.01.23.04.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:04:57 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Clemens Ladisch <clemens@ladisch.de>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 0/4] ALSA: bebob/oxfw: bound AV/C response walks to the response length
Date: Wed,  2 Dec 2026 15:04:48 +0800
Message-Id: <20261202070452.732525-1-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The BeBoB and OXFW drivers walk three AV/C responses by counts that the
device puts into the response. None of the walks is checked against the
length of the response. A count that is too large reads past the
response buffer, or later past a stored copy of the format.

Each patch rejects such a response with -EIO. A complete response is
handled as before. The formats in the Griffin FireWave dump at [1] pass
the new check. I found no such dump of a BeBoB device.

Found with a CodeQL-based static analysis tool that we are developing.
Each case was reproduced in a userspace harness under AddressSanitizer.
Not tested on hardware. Compile-tested with W=1 on next-20261116.

I used an LLM to help write the harnesses and these patches.

Changes in v3:
- Patch 3 checks the entries at discovery, as Takashi Sakamoto
  suggested. It no longer checks the cached formats or stores their
  lengths.
- Patch 4 is new and checks the response that
  snd_oxfw_stream_get_current_formation() reads.
- Patches 1 and 2 are unchanged.

Changes in v2:
- Patch 3 checks the length in snd_oxfw_stream_parse_format() instead of
  a new function, as Takashi Sakamoto suggested. The stored formats keep
  their length for the later calls.
- Patches 1 and 2 are unchanged.

v2: https://lore.kernel.org/all/20261130104949.2216908-1-maoyixie.tju@gmail.com/
v1: https://lore.kernel.org/all/20261125121238.1602172-1-maoyixie.tju@gmail.com/

[1] https://lore.kernel.org/all/543FD6AA.5080004@sakamocchi.jp/

Maoyi Xie (4):
  ALSA: bebob: bound the channel position walk to the response length
  ALSA: bebob: bound the stream format entries to the response length
  ALSA: oxfw: bound the stream format entries to the response length
  ALSA: oxfw: bound the current format entries to the response length

 sound/firewire/bebob/bebob.h         |  2 +-
 sound/firewire/bebob/bebob_command.c |  5 +++--
 sound/firewire/bebob/bebob_stream.c  | 15 +++++++++++++--
 sound/firewire/oxfw/oxfw-stream.c    | 16 +++++++++++++++-
 4 files changed, 32 insertions(+), 6 deletions(-)

-- 
2.34.1


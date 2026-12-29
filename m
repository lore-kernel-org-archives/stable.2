Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510695;
	b=pUOhfBlxQvxx5oGTvBcsuwZOaKjg6KkEQXV1Y+eC7OeQ2qGsZ3erD0WQwpoXiU/kO1/q
	 RAI3StV9938x744ZcSY/oYdvB7ykumJKLGmCofaHUoMTpP1EdbfGcv97dF9QiToMBUzlO
	 w6EjnPV1M5+DHu2IE5oo4mtemow+evNiYgSo1ErcGao38xJrIm6v+flE55IU1tdTkgAtn
	 fd+eMJ9tpRUzoG1erTsER6+zoO4UuIhSun7GP7NL9/73IbPn8U5/3iinrZ5m9eSezBv7F
	 weMaUwxc7pDq3wNyz+0QxO2ORY7LUym6wsEVujM5iQXiSnZ62PLuWcB77R7qN9Xc4kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tNgh/eoh+p/u/kkL0JNBvCcEVvhlRmRNSUzshBix4vQ=;
	b=x4JrbfqhIZiCwiPa0eKXWpEN8XyFFI4ufu8k2d7ZL8JodQeR2ZottEW9zAACvRDJNhF7
	 kvEE+cdwXitaFw4gggrS+rtktCkWaIvRB2MIZVqy3dNFzwfD30qBgzen5PE3swt4XHPRN
	 bc6mkNDwW88+XzsdeBM2tsX9+H7tGx+NNcMBEZQgswqPHawa0xMYP8QLaZ9PBBiXHZoRq
	 DBVcZmbkr3Ah/eCqcoGY21n6lbLddcU3+54zhPdJUOTwxr0ItsHGmIQnUu1obubyxxQvw
	 gPXAJLq7/g/a7+mo6M2S6xY5HK4wWyH86dzQZcF3cNXDHSspXfxQsGy+wChARBuH6MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJW08AWF;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6782A606A682
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 02:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6782A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJW08AWF
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55fc7e8596fso63187131cf.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 18:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798510694; x=1799115494; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tNgh/eoh+p/u/kkL0JNBvCcEVvhlRmRNSUzshBix4vQ=;
        b=hJW08AWFXfPHThDu/ZODjx7hEvVKjKwYZ6agP5k9/KVeVfdn5Ppj9A9zawMB+FoI0g
         ZcssgGe4cz62TRCd2L2i9L2SXqM25zwzYAvbuyWYnUOdqpAfJohPB7/LHDbQmnEiQbjg
         oNtrc1t5WNUfNI2rOFXOmijGxkNoNPFE2nooB3WioWljGG72POvxUdFScHDUsmrFsWOe
         cjYS2jxt7TqMsWtSXpEr+ug8p1RebJQOTlyxMobhqtJiHSJrUq888HxstSkJVCt/alNi
         p6PDCKBycJxNftf+wORgW9WeHXdg8Wzcg0Mqg8eiRtRFolFDbTASRlO5clyTdCwr3Bk3
         nccQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798510694; x=1799115494;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tNgh/eoh+p/u/kkL0JNBvCcEVvhlRmRNSUzshBix4vQ=;
        b=DaZq3Zc+1ethMz1mqHWAuex/EZZeiwcklk3WmKKP3Tt9dF1Gl4nw7VfE6THG2Jnvos
         Uhu/diSSMb8IH/lonx0JSe0lOBZ81gt8hDe63qHphwxHl8nvcoWikfY1FpN13ZtPWaLl
         VPgU/iUKPgz0fr0i2MLk70RCVfiJIwUZUjvPLF+xtywK8It0tTCfSEqY7N8Bsnh/dFFk
         j4kzhHN0amSchB81qTpFTxJ/sLb9Age+3EzL/S+ms1o0d738VWzSEsWflUl5UwRPhcjZ
         TdVTnNu+X9p/25BmyH/uxytkCTAy21qGY4VrnqxxcIWBcNRkzowl5f0SH5PqYX+nkLM5
         Ra+w==
X-Forwarded-Encrypted: i=1; AL+hErHpnkZDTGKlJMMSPH4x0EbJHYNP+yE9y664YxoFlOkqxsBzEx+VqkQM8Ht/Z33BBECP40YVCtc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8WoLGkbBXUAZ3hNkCIJKVoN4J4IACnUbEs/+1qR3cgWWQuD+e
	6uuopY3H9IYIS+BwxuCA1HUhJ2FcsbmPfDFBJRJ14rbmgXCeug9EL+uh
X-Gm-Gg: AZFdTZfbz75qXP5gOGYK6Fuqo2yuZAmXbGvx5oQTxmUSm2LXJj+NMt+ccehQOji0DSr
	b3kSdQb0lxA/nO3/1oLWKVyiJp6pGzK+hfcS5VIRTVH4r6aC6sQto41JVs2ueGyVMyX4PkKrffc
	FWdZZYRWnryDH/BBJDhp+5ATHOmkwBcXKWB2GO2sHD70TIM7pDd5LnCczhfs//yreGLj2g6MxLR
	Y/mmu/bOo2S+PfOt/PmnLcy6v2/YixXijB5B2994k16M4lYor96rZ4GakPEl8j0o7d2At4F2OT1
	DSa0N3y7pTFYOh8rxBmelS0O8xz7XEbTBM4AiLvWVUWnLjb/Oz9JzAOufNmYWmYzzu4lF5pNnXH
	6OmwGWkZ3IbgQQvx1Q0BwSKlmrNVaTL2BkQThjZI1tOMZln0ed+WUvk1bdqcjbaMfeyhOe0DO4q
	bX/Y5ol3B8PXco2oxJ6utDxmkCOg50FjWWpm3HsCWtf3IC/9spMQVRDQJr9NVWFk+vJO/H5Ny7B
	usvHFLNAIHQg+PMMHQYHJCp6b30COVxPWc+uwDx7l2p7XWqP3yVqr/kL19bNidcfYq2ev81W2Mh
	LdZhrCpZWzJdkwsTZO6REH3gYySqC6i/kndQRvF/Qb6tcHM5Z57LWxMuT9BrRPkAXeojj4LD4kY
	DW3UXFxlCCdrnWPGSf6aY6k2arYI3UpBe7es7D3aOOerORdwB/+5py8uVvGz0ENHLmh1HTvI067
	dZNg/jIzymi8XgkVqM53IA88qGC+GhoKrXQR3D/JkGfA==
X-Received: by 2002:ac8:5f95:0:b0:560:1f68:e3e9 with SMTP id d75a77b69052e-5608f4d822fmr392469531cf.39.1798510694204;
        Mon, 28 Dec 2026 18:18:14 -0800 (PST)
Received: from t3-latman-hub.tail9874dc.ts.net (41.114.70.136.bc.googleusercontent.com. [136.70.114.41])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a66c3c0sm247700911cf.21.2026.12.28.18.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:18:13 -0800 (PST)
From: Michael Latman <mlatman@gmail.com>
To: ocfs2-devel@lists.linux.dev,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Heming Zhao <heming.zhao@suse.com>,
	Su Yue <glass.su@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	stable@vger.kernel.org
Subject: [PATCH v4 0/2] ocfs2: skip reclaim for discontiguous suballocator groups
Date: Tue, 29 Dec 2026 02:18:11 +0000
Message-ID: <20261229021813.506729-1-mlatman@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hi Joseph and Heming,

Thanks for the reviews.  As Joseph suggested, I've split v3 into two
patches so stable kernels that reclaim groups inline can take patch 1
alone.  Patch 2 is for kernels that defer reclaim to a worker.

The combined diff is identical to v3.  I've carried over Heming's
Reviewed-by for both patches.

I checked that patch 1 applies before b4cc0016f8ea and to the Ubuntu
7.0.0-1021-gcp source.  I also built suballoc.o after each patch.

I tested v2 in x86-64 QEMU guests on mainline a79543c10b20 and with
a backport to Ubuntu 7.0.0-1021-gcp.  On each kernel, fsck.ocfs2
reported 1024 CLUSTER_ALLOC_BIT errors in each of three unpatched
runs and none in three patched runs.  A separate boundary test left
both unpatched file systems read-only with 1024 errors each.  Both
patched file systems stayed writable with no bitmap errors.  These
tests did not exercise descriptor reuse by stale work.

Changes in v4:
- Split the two checks and give each its own Fixes tag.

Changes in v3:
- Restore the reclaim comment and list discontiguous groups.
- Use git send-email to preserve the Fixes line.

Changes in v2:
- Skip discontiguous groups before queuing work as well as in the
  worker.

v3: https://lore.kernel.org/r/20261228142626.193626-1-mlatman@gmail.com

OpenAI Codex assisted with the code, testing and submission text.

Thanks,
Michael

Michael Latman (2):
  ocfs2: skip reclaim for discontiguous suballocator groups
  ocfs2: recheck group layout in the reclaim worker

 fs/ocfs2/suballoc.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0

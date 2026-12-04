Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404115;
	b=GJPh4M/TpIWZtEndt9mXj/k9mqNB0WD7typWqO/nTkdBy8FufzwvxXYluJhVsK2Ni+1f
	 7P0/KGFcjgfwxi0gCEKTKxz/IIFmhNhr3XiasgT6QtKaPyW4bJfddZ/VwLh6ygXFOwf9N
	 c8YMXjrwUQrehT3RbM47bD/ky8KtUBiJYpguvZDa33JC7b13EYY0Tq8czvvT7S1RpWfIZ
	 oHYg7AwSU669pnMeZajwsFmp7QYctfv4UlTlkqXvPGPQitzp+4evMZxywTXTdHJXHqRat
	 YkpfrzBxRsoKsJLX/ePAWWimro6DHElS1XWrMXSDjS52Jv2uxjfh+WJwixWXSTpsdBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SDcmleAuKjhYeTzSP2qzoasRBdJosqyCLsDDreDi9c8=;
	b=zXeibl7MMUV8Aj5lFHdTsvOYiP8hjzG6YEkoWN5WC623Cb9pAmhH/1vBEkeh9e2Jbwhw
	 khG7Nt69Rt8kuXdnE8VNafBS5ZJwcCpaz61SL21C3Lvg4FApJcM7Dp2UaH2ume+6IgNCN
	 3DRkZub5ECbZi0sd9tM0L868L0ffD1MC24HHWFt7yfLxmOANqD+KNJzCS6dfdXexaTHIQ
	 ZsMdzV6FobKdm6f7dvbSyibZ5xyqTdoQLRYSqslKakO0mJ+3lu0FxIMmW59TaEG7o7YPx
	 Ct2E+2DI0nBkyHocOOfZseuAdnG+eJ2hRdUHJyEMZ2MqdmA5lL9YOlNrKxpPLVnwpUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O8+XPyJ7;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12343606A33C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 17:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12343606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O8+XPyJ7
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ccca948203aso781357a12.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 09:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796404114; x=1797008914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SDcmleAuKjhYeTzSP2qzoasRBdJosqyCLsDDreDi9c8=;
        b=O8+XPyJ7v6E4DysmpyOTCw6L1u4eYKmUYxWIRovmRoZKXRNN8VZ0ZT33zC4kkDfyqm
         ITEBWE2QiK6YbajwbSBQvOxnLgo+E0o8jnhSEbvaqPLx5Cw+rjsJzW3/gua4Zd7MC/m2
         1yCh+TUZ0soD0/bcbI0E6FTMl1NUX5dL/e2BMTPxz4Cumm5NDKIxtC5jueienFj7p1th
         Ga4qshdfJwV+kshRJM27/PRVhdCr4hkitbqQ14QQIUniJFZBNMsQzGbEHuX9dWi0oQB9
         6b6aubdm1KAQAYCH+aWj/sk7B96mb4Gkbh4Tap7K0sSO6Tf+X4uNfcPbSudBC5TnZWLX
         cC4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404114; x=1797008914;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SDcmleAuKjhYeTzSP2qzoasRBdJosqyCLsDDreDi9c8=;
        b=AIUGxhzfE08XkggKa8JKIQeSJU+u6xtZgmriw7iPfbHEiy3mVLGOQuEJ8S8vtjc5WV
         AhXH/CWMX07YPU66Gliy/U5I3IEmFMpR2gOQe1Y2Bg2RoNaM4W0DLSUHVHboitFvEV+1
         L1KAxB8KtcgydGT96yeUiqOdiQjKisGre4H86tDc7qs5Ef5u7tWIKGHIPmBa7ipyvTEW
         S1cyVO6YM1tadvFDLi5Gw69jYwsHqVi2xxYMPlmG06MqINkqTT2BraMBORnncX2Fn6JY
         WbtaQrztdyvS4C4Sljn0yzhGO+lQhy1X39dAonkTICvGrzJDkwkryyWBA8PxN6SN5a6/
         e7iQ==
X-Forwarded-Encrypted: i=1; AL+hErEAGDKimJJ7AeLq3Z/nX10G9RIAoP4DHvIyReALgzgQDhIINPxjrxmF5WUGus+ynix/Ca2DpUY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2QcEFxeUueNMUuJsw5LKvnIcE2m3bqmnALOAO6QdOJI4jtnOs
	MTgCx13BPf9SSaDSTjWvpiTHhQbN8ys+scdNDBlCMtm06fO9l+qoSuAu
X-Gm-Gg: AZFdTZd55UlighhyfGAfuhgYRT2vo8EsoRFIBM3xD3+5+Uy3W14m6zf/wlDT7D/JoNJ
	LUvpSXzkYfveltc+JACq7b3BwJagoymlAPqYecqtYN3xcajjAYF1/6JEhf7QB3rcyp2CCWCX9v7
	IB9HPqgTxFFPZch2DYzHr/ZjOYPniqn8OLuvFZThfg872uPw7by5K8t8/FpIpPW6yUBB5B0F3Gz
	DFqTsyEo0/cB1taEzUxpPFfMu3LvXh1mZ0QoB/WrtmurvyxV1g7xdj9cvCIpVbHAMGTJpn5bjjk
	/AhWedQ1pForcM6jMf6IEo7Gn02awcMkkWi39YA9Lfo8hcxzTIXR77gPb7JjSJoUcW1SA/lv5ny
	IIxLogBJWlT/3dytw20bj0F9ki7VWV6LyrVNzd6lWnOsPcysVcUFcEovayMJ9UJVAfQKh5fFSJ3
	hyEW2qFDRhBDBHA77uXL4ISqMew9hUx+Z7jGPzLZJlN9WSHCZf6zHhWaOr9ztEg2nQUi6o0WCi5
	ot6HXgV8lU9q6YC4Wt8m1VKZavFeICLC5TnJWsfTQhPqUBnR6mzjbdHwExgOKDrKnGTR/m3/WnX
	j7e7k4cqs4BKQ7fRoSuQPfccD+nf40nwrokC
X-Received: by 2002:a17:90b:560e:b0:3b0:a757:e372 with SMTP id 98e67ed59e1d1-3b5e068db22mr2292346a91.47.1796404114271;
        Fri, 04 Dec 2026 09:08:34 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm10144560a91.14.2026.12.04.09.08.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:08:33 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Michal Simek <michal.simek@amd.com>
Cc: linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: xilinx-vipp: fix double fwnode_handle_put() in xvip_graph_parse_one()
Date: Sat,  5 Dec 2026 01:07:16 +0800
Message-ID: <20261204170716.1294557-1-0xbeac@gmail.com>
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

fwnode_graph_get_next_endpoint() already drops the reference on its
previous endpoint `ep`, and the `err_notifier_cleanup:` path also calls
fwnode_handle_put(ep). Calling fwnode_handle_put(ep) inside the loop
body therefore drops `ep`'s reference a second time both on the next
iteration and on the v4l2_async_nf_add_fwnode() error path.

On OF graphs this underflows the endpoint node's refcount on overlay
teardown or repeated probes (deadlocking on devtree_lock when
of_node_release() formats %pOF from inside of_get_next_child()):

  refcount_t: underflow; use-after-free.
  Call Trace:
   kobject_put
   of_changeset_destroy
   free_overlay_changeset
   of_overlay_remove

  Call Trace:
   of_get_parent
   ...
   of_node_release
   of_get_next_child
   of_graph_get_next_endpoint
   xvip_graph_parse_one
   xvip_composite_probe

Drop the redundant fwnode_handle_put(ep) inside the loop.

Fixes: d079f94c9046 ("media: platform: Switch to v4l2_async_notifier_add_subdev")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Compiled with W=1 on x86_64 (0 warnings) and verified on v7.4-rc5 with a
DT overlay probing xilinx-video: before the fix, a single probe + overlay
removal hit refcount_t underflow and repeated rebinds hit the devtree_lock
stall inside xvip_composite_probe(); after the fix, 10 overlay cycles x 5
probes passed with 0 errors or warnings.

 drivers/media/platform/xilinx/xilinx-vipp.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/media/platform/xilinx/xilinx-vipp.c b/drivers/media/platform/xilinx/xilinx-vipp.c
index 786e4f2e6..d997fed57 100644
--- a/drivers/media/platform/xilinx/xilinx-vipp.c
+++ b/drivers/media/platform/xilinx/xilinx-vipp.c
@@ -353,8 +353,6 @@ static int xvip_graph_parse_one(struct xvip_composite_device *xdev,
 			goto err_notifier_cleanup;
 		}
 
-		fwnode_handle_put(ep);
-
 		/* Skip entities that we have already processed. */
 		if (remote == of_fwnode_handle(xdev->dev->of_node) ||
 		    xvip_graph_find_entity(xdev, remote)) {
-- 
2.53.0

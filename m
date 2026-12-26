Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.21.217.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313348;
	b=stAqtQ6mxn23D09OXNVxdy63hcYySqOGymguQFQ0hSiZk2r2q/bw5PbvzvMjXCCm5vb/
	 WSez8UafJGHe+1H/LgJmkZJHrt5JTRWGK4SkjM5GFfPzumB6RTfk0RQDtwy9F92FTYIY8
	 5A/GnZiy3cUBwz/j5wV0W4SXR8Hk4H+2inof0xuN7L+NVUqlGErujUBHbiLInZuivqorR
	 okt+UnqJ8e2pD5am2oEzRxjnzEKhPotuxt3wTDlQKuIAbPkyBaTCVnvWDTxxAbi58/tR/
	 4RP7FnBNxzvKsJmAKq4f14TnsHD2Nyq3m+P5Ztxjb32Ibn2kbJUO0ngssjUU4yqM0vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313348;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:Sender;
	bh=OJdDtaWR3yJ5ZXuqQ/AzrPsrVJ4WaNnusPz3GhCu+Ns=;
	b=ieIaRWRd/NTYnSql8nm1iWdjLbNQiAfdPVVoNvNOps2nn8K1hbkdRBFHXDOZJnveUU02
	 +zRmYMt8fUjHk3SChPsw5PNOYFRUI0571jFD1cW0lsnerkdZhYe5Lp+6znVlpH5DBP9xp
	 WaKU3XfrpPbUlXtW6IGSABwygX0dY1mYWV++FjuqX+TurasSjpUaLeaOA3Cgm6XcdH4ln
	 UYLZ2LS45xc2Q6l/NYwweArdfjPPFMjVf9Xj51nu5xQgp+zTLpnjTEyI0wGCbkNovko4N
	 o2lKBrp34Ay9KgEny+HbN1q68qFvJOfEpdQ1ia57bLqzWSkxEmMhH7yoPX8K4U2Ecfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hosting.lv;
	spf=fail smtp.mailfrom=mail.hosting.lv;
	dkim=pass header.d=hosting.lv header.i=@hosting.lv header.a=rsa-sha256 header.s=mail header.b=U4XJNGtq;
	arc=none smtp.remote-ip=213.21.217.86
Received: from smtp.hosting.lv (smtp.hosting.lv [213.21.217.86])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93DF2606A31A;
	Sat, 26 Dec 2026 19:29:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93DF2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hosting.lv
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=mail.hosting.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hosting.lv header.i=@hosting.lv header.a=rsa-sha256 header.s=mail header.b=U4XJNGtq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hosting.lv;
	 s=mail; h=Sender:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:
	Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=OJdDtaWR3yJ5ZXuqQ/AzrPsrVJ4WaNnusPz3GhCu+Ns=; b=U4XJNGtqaPQ/Da4P1hFcWEmnmC
	4Zk0bbHI2hW4UxZfxscNGbJgPQsosGxE7poUso87dhukiQgewmlV56oRLx0SoRYXT5edEAkIv6yWz
	stY5R/IwfuJp8xLC9s47JO3OoguOOPFyeL9JASjBjWRipnt4egUkrAzgetj12oYaj4hg=;
Received: from arkadi by mail.hosting.lv with local id 1xhXRR-000L1W-RJ; Sat, 26 Dec 2026 21:28:33 +0200
From: Arkadi Shishlov <arkadi@hosting.lv>
To: dri-devel@lists.freedesktop.org
Cc: nouveau@lists.freedesktop.org,
	Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>,
	linux-kernel@vger.kernel.org,
	Arkadi Shishlov <arkadi.shishlov@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] drm/nouveau/fence: let the scheduler run during the busy wait
Date: Sat, 26 Dec 2026 21:28:30 +0200
Message-ID: <20261226192830.1219753-1-arkadi@hosting.lv>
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
Sender: User Arkadi <arkadi@mail.hosting.lv>

From: Arkadi Shishlov <arkadi.shishlov@gmail.com>

nouveau_fence_wait_busy() polls the fence until it signals or times out,
normally 15 seconds, without ever giving up the CPU.  With voluntary or no
preemption, a channel that stops making progress therefore stalls
everything else on that CPU for the whole timeout.

On a single-core Athlon XP with a GeForce 7300 GT (G73) the channel of an
exiting glxgears (Mesa 21.3.9) sometimes wedges, and the machine freezes
for 15 seconds in nouveau_channel_idle() before "failed to idle channel"
is logged.  Booting the same kernel into full preemption removes the freeze
but not the wait.

Call cond_resched() in the polling loop.  It only yields when another task
is due to run.  Why the channel wedges is a separate problem.

The issue was diagnosed and fixed with Claude.

Cc: stable@vger.kernel.org
Signed-off-by: Arkadi Shishlov <arkadi.shishlov@gmail.com>
---
Tested on 6.18.71 with voluntary preemption on a GeForce 7300 GT: the
channel wedged in 7 of 8 glxgears exits and a process waking every 0.2 s
was never delayed (longest gap 0.21 s).  Without the patch a wedge stalls
it for about 15 s.  No other card was tested with the patch.

--- a/drivers/gpu/drm/nouveau/nouveau_fence.c
+++ b/drivers/gpu/drm/nouveau/nouveau_fence.c
@@ -314,6 +314,9 @@ nouveau_fence_wait_busy(struct nouveau_fence *fence, bool intr)
 			ret = -ERESTARTSYS;
 			break;
 		}
+
+		/* A wedged channel keeps us here until the timeout. */
+		cond_resched();
 	}
 
 	__set_current_state(TASK_RUNNING);

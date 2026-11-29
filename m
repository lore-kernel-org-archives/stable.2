Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937258;
	b=CGkXMDRQ6FnrX2jTP+UaMZ4atq+/w6bQ9PmjmBFvJjDsXCOqgvyv+7QvKW9CPWblTFBZ
	 2r6fhgutdGrwjPyrAtbwbFyAt7Bq7RGqC12xa/QLefY1tYDUHW379/G4BSEwWqq/b0u9p
	 NzRm/0LKHX/jzlG7YVpauTDxVqpaoKmIYrZHPXdibxEFn+6rHGpJFk835AZReCK8G0kq1
	 5tK+Ph0aWGVhDh/mWOz/wxDEXEkLWS8XY5n4MRqqUt1PM48rXgVy5pGdz7ws/HgQcPKca
	 lub5WPUoqD+XMyNKOqA3GgIymvPwGE5X8CUofK/9J5bKINDZUve+oGbbFW3cRWYiF3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937258;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sJYLuNQWn4gbsPTjRsDb8UwckH6Nmy3lx89RnicJ2mA=;
	b=dTUl85qurlt2ig1jkW0Yol7nVJOep9nx1/iROo8L8J5Faq1NtEp1UzCTKAuFsqU9Mfhj
	 nhh4TL56R0ACD/RuS9UH72Q1l9a032sP3lrUhfH/uXsqK3cOKlnlQwX4/K8weRS4haC5c
	 mgZ4983OtZVBTpILGUc+8SkP9HIvG/xjLxylw6Jb4C+G+ENZSIzPI7wgUHKkFJC9/P+6d
	 D8g3tg8x/i03lcXdggjCANSn2QM885ypPknIL2djPq2bX0FtBd9lJkxJenn3GLWj3p3xJ
	 /quZZCPpP9UTJuMnlqSde4RkrOWgruNcUW8HxGsf7H3uJjyimdWxO3roIW29RijmYsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UX2r2tb4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 475D4606A329;
	Sun, 29 Nov 2026 07:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UX2r2tb4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937257;
	b=K+mtW05G8iRL2nFFsHshxR6lQf1avbp/7HntWTaIMykpv3vCzVHb1nLWnVXWGDhwYnMI
	 xI9kDnWqhCxs4MywDuWAlP4QcovvTAyABM9XE/uYGL7p8lmfeYFm74xNbORJyaoD8H25M
	 NWxxbAYb+1Q5GZv4/V7k6g24Z8rCMhmlDFbk3zzdcB8llX+UN56prZv0UOMzmoRnjnjLb
	 Lgh8rUabkuEofiLebzJ9Wo89VTijAqV6WSheSWOP5GERQdUN8XhXwrkD8Y675k/ke7tzq
	 Kbg5fC9q3GOljCApcKcPdG1bwGO9eTIP79lhOuU43OIdPuO/4lOYxD3Ag2/bpbZHhwg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937257;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sJYLuNQWn4gbsPTjRsDb8UwckH6Nmy3lx89RnicJ2mA=;
	b=X46DQGKPikZN8dRYKYFRRumPuvQH378aZ8CixCyyYtIQ1JzMYIa6Pd9Ik0mj3RfeIaNB
	 A53zbyqfRVqPfueyKO9cocFdKmOfI5tIDoHTHJwe8L2h9r2O003O5CebuTpdmv6LxMcJ2
	 BEwqMJU27v56l8IF44OvOXubdTeVxet3AOl3ba72EKMQY+aJhAjENwIPqxx5HoxcDJ4p8
	 W2iDEPJ8fcGkFVFhK9rkoaAx5KKo3qSK4nEjxZco23lBQ+27hy6qgbRgVs9c3rGWMgn8O
	 qUoJkjKBcYCMW7+Pc8ChjrHc0KwK/e44ST3ZcjZsxMTx4+eRk8X1Qr04jN7r9jvbI2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 961C51F0089C;
	Sun, 29 Nov 2026 07:27:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937257;
	bh=sJYLuNQWn4gbsPTjRsDb8UwckH6Nmy3lx89RnicJ2mA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=UX2r2tb49Drp8n11FpRIjHpr8YUNyUiLghiTeBXgDZfmZkUywipVlmwEgGIeWKHgU
	 poAPA0IUJjfZgAu28B+1BdDOsUkG6d196Cld7EqjMLoOmuS5KmBFlttLgzs6XmNrT1
	 /f6LK17I89bRlIlA5hO9zA38AEK7LMhHUI8BjcJWNBZB94o9R8VMxJAgzunOk18UR0
	 LnZ5mUpvCSELbOCzHNwkZQ0Pg9c0RHiaaF232I/vAbyRm51jongRx+muj5fcASQdat
	 DtjC5ZCQr009YdNV9QZpfLeKAVAm/2pkBgVdjaGqSyeUgyxcn0LRqzy13zMFPkbOJX
	 mAtjeimwVVM5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 23B0C4E387;
	Sun, 29 Nov 2026 07:27:34 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:27:30 +0400
Subject: [PATCH] ASoC: Intel: atom: Fix double unlock in sst_register_dsp()
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261129-s2p-c01-v1-1-12c1ed41896f@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QpAQBCF4VfZ5trW7hTFq8jFGoNxgXaQkne3u
 PzqP+cC5SisUJkLIh+isswJPjNAY5gHttIlAzosvMfSKq6WnLeBuEPskfLcQarXyL2c31Pd/Na
 9nZi2dw73/QCGWrcMawAAAA==
X-Change-ID: 20261129-s2p-c01-aced22f2c550
To: Cezary Rojewski <cezary.rojewski@intel.com>, 
 Liam Girdwood <liam.r.girdwood@linux.intel.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, bui duc phuc <phucduc.bui@gmail.com>
Cc: linux-sound@vger.kernel.org, stable@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937253; l=1553;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=JT22ENzszfrAov86pHLNLTbElhLN5dtgIgSIrpDW+Sw=;
 b=xdowcsPROS4gqVoVhbM88YCXYwjAN9x6e+3raNDm/Fq4fsyEPHNhvAkXF2iUJI/jBsNW62kWA
 NUN0vpupiSLCCZGM7IUfUnMTBMjf7Pp4adJVSOUTl4yJEWT7X0mA+GK
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Commit 71c0f725d35d ("ASoC: Intel: atom: Use guard() for locking")
replaced the mutex_lock()/mutex_unlock() pair in sst_register_dsp()
with guard(mutex), but left the explicit mutex_unlock() on the -EEXIST
path. When a DSP is already registered, sst_lock is now released twice:
once by hand and once when the guard goes out of scope.

Drop the explicit unlock and let the guard release the mutex.

Fixes: 71c0f725d35d ("ASoC: Intel: atom: Use guard() for locking")
Cc: stable@vger.kernel.org
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 sound/soc/intel/atom/sst-mfld-platform-pcm.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/soc/intel/atom/sst-mfld-platform-pcm.c b/sound/soc/intel/atom/sst-mfld-platform-pcm.c
index 8c0e4c1d0c0c..bbd43d1b5bfa 100644
--- a/sound/soc/intel/atom/sst-mfld-platform-pcm.c
+++ b/sound/soc/intel/atom/sst-mfld-platform-pcm.c
@@ -37,7 +37,6 @@ int sst_register_dsp(struct sst_device *dev)
 	if (sst) {
 		dev_err(dev->dev, "we already have a device %s\n", sst->name);
 		module_put(dev->dev->driver->owner);
-		mutex_unlock(&sst_lock);
 		return -EEXIST;
 	}
 	dev_dbg(dev->dev, "registering device %s\n", dev->name);

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-c01-aced22f2c550

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>



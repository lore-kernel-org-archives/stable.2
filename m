Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648372;
	b=wII6EN9eGlc8lBw/cXGldldNcd5ix+G3yVYfkwS+kfBtGhN3cifAL9H9o+LhZ5PcbUGO
	 F3Ae10OxFpSroeVq7P4aOyr8R/hM+/il9P4rVmu13XkAJzN59xTzA8LKtT3mrNfmli6Gy
	 pUu6vwkotUZMY9eXht1KKVidXelRAa23kQXvJvuFO/TxAAILTGu8vueePaxztlxnRGRDd
	 crAZeXX88tSd71ZqdVyJ0yhCDZhS9yiHLDDbwQCI26Bpwjww8s/tiAw2eDL1UIpMk60FV
	 iYgjbgwuBCBHkakmuU8JEhTvy/MlpTijwM8pVyHIYHEwX67sy295/bP9q2a+G7zX22w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648372;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bSHFvFMaXdjMzx12zGmQGpYZUfvdTwkuE8dr1N+E7w4=;
	b=Yasialt3bmerZqqdnd0e97sqSYOGL0e2K3SJ94UvnNIjRcAO8O5hEwFSQy6SyOpTJrc7
	 rOWbUNEVom71Ng3poeamNusTX2WaXhrUk6AKD+IoE5mZ3GMwmtNGFr/raSN8CTfoAgKdb
	 9W1rDo7Gd/h2M7tmk+dfcZLK2EMeLWMkoaf3QGPXfwdtKxxOLOQNktAbZdzmI+Va4jONq
	 Dyy01lihjPTRVshV8UGIIiaWTUcb9XDtVvYr8hf6r/N4KRajpMePUZywmYJfG5eWJsHFB
	 fwOf+/AfyZ3sv1zjwzcUmjxGCya9wrZT/0bnaBR40yl6nDEnDEIZylH9iTjvGJkiCgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCsvldwA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A47E1606A31F;
	Mon,  7 Dec 2026 12:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCsvldwA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F12571F00936;
	Mon,  7 Dec 2026 12:59:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648372;
	bh=bSHFvFMaXdjMzx12zGmQGpYZUfvdTwkuE8dr1N+E7w4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oCsvldwAopdjbHVt6Zdwat2kJXnp+zpEABAF5YZJzkhQnyq0C2nN1FnLbCCAEdjBc
	 PjoodpPh2SZQOk7nt2zTn39c3FN8DbHm9tvKP+W7fBZ6ek+p+RbVnJ4/GvTglFqV+M
	 4hicThNHsJc/Gq76zlcOYjvTEYnm30P8d4oRi7mwF8ProXcUPZ6wIQ4jBPiJ6xZyaK
	 EniixyYg1K6QjqhuuWXTqA0TEKBeI4sq9AGKWeRqejIn022q+UnnVp9zWI07C4tDY7
	 cZaJNdV1Ic7qOcSXbKxvYMqFDRpthmddv/C9Ko3H4CelFyt0kCv47xH7wOhrTcaDml
	 h0EToOyjScm+g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Benny Sjostrand <benny@hostmobility.com>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 8/9] ALSA: cs46xx: Check shadow_and_reallocate_code() error in module load
Date: Mon,  7 Dec 2026 12:57:38 +0000
Message-ID: <20261207125829.3434236-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207125829.3434236-1-lee@kernel.org>
References: <20261207125829.3434236-1-lee@kernel.org>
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

cs46xx_dsp_load_module() assigns the return value of
shadow_and_reallocate_code() directly to module->nfixups without
checking for errors.  When shadow_and_reallocate_code() fails (for
example on an odd code size), it leaves ins->code.data uninitialised and
cs46xx_dsp_load_module() proceeds to download uninitialised kernel heap
memory to the DSP.

Check for a negative return value from shadow_and_reallocate_code() and
return the error immediately.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://sashiko.dev/#/bug/linux-9fa8bb1a-2502-4d5d-ba3d-38f3edcc2836
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/pci/cs46xx/dsp_spos.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/pci/cs46xx/dsp_spos.c b/sound/pci/cs46xx/dsp_spos.c
index 57b0a6321e0b..b6711d008d3d 100644
--- a/sound/pci/cs46xx/dsp_spos.c
+++ b/sound/pci/cs46xx/dsp_spos.c
@@ -418,7 +418,11 @@ int cs46xx_dsp_load_module (struct snd_cs46xx * chip, struct dsp_module_desc * m
 			"dsp_spos: downloading code to chip (%08x-%08x)\n",
 			    doffset,doffset + dsize);   
 
-		module->nfixups = shadow_and_reallocate_code(chip,code->data,code->size,module->overlay_begin_address);
+		err = shadow_and_reallocate_code(chip, code->data, code->size,
+						 module->overlay_begin_address);
+		if (err < 0)
+			return err;
+		module->nfixups = err;
 
 		if (snd_cs46xx_download (chip,(ins->code.data + ins->code.offset),doffset,dsize)) {
 			dev_err(chip->card->dev,
-- 
2.56.1.915.g69d5ec7298-goog


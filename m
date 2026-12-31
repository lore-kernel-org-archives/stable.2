Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798690486;
	b=N8JFwUh92WJ2Q1oTtWmQEc4zUAypEomAiPtU3qKcgPpKorKRaanin5lVf1NyR9/iCyBs
	 n4AMUtptmRAtryoEYV7VGbM97y8PKkJePWqU0qA0LodZN1XkrmVvhfJTW8C/z3DobqEQr
	 HNVEYoZ3+oiD4gunKpVwfvmiWqA9yxiQv9c+hyOPsKQ6284Ao5jhp/vwXQh7XxTMIllaP
	 dW03zxzqRVN8lq5TKVXe5+xiO6xvy6TvoOm5IXIrhTgaUpDHStQ4aIorFuuee9+VMROLG
	 4Yuw5RrjAVCImIcOISlDe8jKz3E9tbGiSYAFexZKbssixVaT3jvsxLbcHNkvkLOAFog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798690486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZOTwhPqdhybTDtIFbfllwk1KEmnzU5ytIGxLgYMeiGI=;
	b=pdya2fWBbndSnrKLp0a8JoQNDk9qEct9IwimJWPJnIfQfdJ29HT+4e7fsb/acN5vCItM
	 anm2anfFMr+ojtdBq64Z13TAD8dr8At3kah+aEOz5fxzNcS7NZzYNKzksqhE4VxAfKvtJ
	 xTzfAgFJTdJcqN4IYAauhUmpt0jtoqPhoLbkerf1h34/GIwoL0feJG93Gv57Kvedkh+xC
	 JiVyIO/8G+F3QeQdh5+2E6jI2K/DfGLFqOvwuCn0DdbWm4nhRgGqF6VZRD5GwcbIFbsq4
	 rY7PcllSCpKc0ruE1i9qY3Dhh6ctHM+kH4qkl1MhsEBpCdWuUnXdabooHZDySmr288A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CrP4frVl;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3D5606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 04:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B3D5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CrP4frVl
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f7607efdb3so68977305ad.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 20:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798690485; x=1799295285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZOTwhPqdhybTDtIFbfllwk1KEmnzU5ytIGxLgYMeiGI=;
        b=CrP4frVlWhPnqnTj8ggV5VYcIjjMBD+3RmwqGqWEW0CrPAixCI4iu8iYx7r/0Hrbdd
         UFtfyszfvsVL0yi3cYV+UaonDk2Y/JhpZ1/Q8KPMnmkU67vECUWb1QLCQK+mLeNPbWPh
         FV+hbFRjV5h9nMFAe99uEuC5RcBnYffqDQAQ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798690485; x=1799295285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZOTwhPqdhybTDtIFbfllwk1KEmnzU5ytIGxLgYMeiGI=;
        b=H2egH+XEG22cTvP4YDXid4/QUMQYaIWbmpOKcznm1exs52G6F+qxhtgroOq8uuG9t3
         Fc/y8ytcRFyJl67GJP/RwzHZvK2/6+U9BGpycg59M1RJzh4AToF4vNUMYMmLi9Yp2vrB
         RnqNSuUoQc7AA9zaK2svsPEmd35OELAVRXfvPPklO/0LouW2iCEBIJPj4SWbJM+NgX4M
         G/gA3kUmPXyOR4sMNJNnTQ/D5UVySfYHgonDy31coj8qpRseoTme6f+0K8SuM1Dswpo8
         RvfnuK9gzBp8ATrg1Ia837SY1FEjPtFqol8xTwIaxi6sjrYmFlO/Fv3D+/91dCZxtHSd
         iR1Q==
X-Forwarded-Encrypted: i=1; AL+hErEcQ1cKJ0N6YEu1E6HUt51LZ+FRrclQqkUlkkNNTbvAqyV6bn8/C1yo+/h4p1AZbFb63TWEOJc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6563mliFUQ/QDKK/GU/v3kYf3aw7Up+pkYyYAMw6w/6g7CZf3
	1H9WAeVQ97FRAhiRw5QzAHvXHhI4RJs+6+HRa57BVWuX5Kje8Y8La9aHiyRAUpg0ag==
X-Gm-Gg: AZFdTZerRnzCeP/+YizpFzbDx6jTyxVaCc+bHTv1ALT9eoO2mEzVzPWjyASUbg4BohX
	7KwgYkHA3owEHHS6XcpokawneBvLXfD9KZZFTIPvK1EycgY2rDEe09tKObT3VDqE4kp/r3D5yme
	n4lzGo3P4ypE6lXL0GxFSv2oCvlVzCRjLyzvF3Az9eYks2dXdu9c1hAcU/6irnGMM2rQseUdgKV
	rRalp8IxlUWGnDKPATQ2HIC+nGYfjpESVDpRjmuxrY2wVfoZEt+QVP9q/q7AeftwYCrBEpBks9e
	wmtxd+HZ6CPoD73DYgE7lrE/wz1I5ilQgcYL309+Yv9PBhyKkkHVtxRLtXXH1UaT87cMu3gqx5s
	Imoj84D7ErrpPbFhmrdllS+qGf4cwY4OGD9Gu0INi6K0jE9nZahFrNF3u67AOELsg27bBVtnJCY
	5hKRI9dsNbrzv8LBdsIoA/rRoisfhmf3rBBpoAtn8HlvQ4cYNFXbpmy2IWo55V3koITI6RlO5jZ
	nK860vTY89g1nfHZy7j7+deZ6zJRaSxv4K491vTFXRG9Wt1lue1rprvRkqSgCQLue//jEl9q2aj
	nG8leQgevXklyses0atVoffHi1rp/6rAG3wBxoFYqfKDIPy2QYiYORmZtMZlxOqDNkOcSLmh1Os
	yVAr9
X-Received: by 2002:a17:90b:33c9:b0:3bb:730b:45bb with SMTP id 98e67ed59e1d1-3bbbb499e85mr21982644a91.39.1798690484910;
        Wed, 30 Dec 2026 20:14:44 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:6a86:ed2b:f73c:f60])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3bc659bf16fsm12248369a91.4.2026.12.30.20.14.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 20:14:44 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux-sound@vger.kernel.org
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Lin Tzu Yang <rongh7426@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] ASoC: hdmi-codec: Clear jack on component remove
Date: Thu, 31 Dec 2026 12:13:18 +0800
Message-ID: <20261231041320.615640-2-wenst@chromium.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261231041320.615640-1-wenst@chromium.org>
References: <20261231041320.615640-1-wenst@chromium.org>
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

Commit 15be353d55f9 ("ASoC: hdmi-codec: register hpd callback on
component probe") moved hook_plugged_cb() registration into the component
probe function, which runs before machine drivers pass the jack pointer
with snd_soc_component_set_jack() from dai_link->init(). However, the
component remove function only unhooks plugged_cb and leaves hcp->jack
pointing to the previous sound card's struct snd_soc_jack.

If the ASoC machine driver is unbound, and then the HDMI jack state
changes, when the driver is rebound, hdmi_codec_jack_report() passes the
stale jack pointer to snd_soc_jack_report() before dai_link->init() has
had a chance to update the pointer. This causes a use-after-free kernel
oops. Note that almost all machine drivers using hdmi-codec rely on
component teardown rather than explicitly clearing the jack from
dai_link->exit().

Clear hcp->jack to NULL in hdmi_remove() after unhooking plugged_cb.

Reproduced the crash on an MT8173 Hana Chromebook (mtk-rt5650 / mtk_hdmi)
by unbinding the sound card, unplugging the HDMI cable, and rebinding.
Verified on the same hardware with KASAN enabled across unbind/rebind and
HDMI plug/unplug cycles.

This issue was analyzed and the fix was drafted with an AI coding
assistant (Antigravity).

Fixes: 15be353d55f9 ("ASoC: hdmi-codec: register hpd callback on component probe")
Cc: stable@vger.kernel.org
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 sound/soc/codecs/hdmi-codec.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/hdmi-codec.c b/sound/soc/codecs/hdmi-codec.c
index d3bbca231729..ae897451f08b 100644
--- a/sound/soc/codecs/hdmi-codec.c
+++ b/sound/soc/codecs/hdmi-codec.c
@@ -1119,6 +1119,8 @@ static void hdmi_remove(struct snd_soc_component *component)
 	if (hcp->hcd.ops->hook_plugged_cb)
 		hcp->hcd.ops->hook_plugged_cb(component->dev->parent,
 					      hcp->hcd.data, NULL, NULL);
+
+	hcp->jack = NULL;
 }
 
 static const struct snd_soc_component_driver hdmi_driver = {
-- 
2.98.0.rc2.307.g244b56dba8-goog


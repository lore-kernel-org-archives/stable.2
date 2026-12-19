Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667133;
	b=i5SpZZTBWJUBfp/3hb28e2pC3lMRYNAO+ujHI6T542Fb3QWmciVq3GerKEeT3xoFy0vH
	 H3LimruLJMKKAxJ/gMd4iRsZjJUWZ/8IR7pzXlKH6SuCw33Wpr2FgpD66E6dWOyaT7KpV
	 KDegM5Wc0OQg93mqjQf/kNyAuFo3Eaa8yWahCxLyzkLstQmsl+eTa0ZpcSdnYOPhp9T13
	 YPCdapA1F8ii1kyBe5zSzaprkAO7Ch4vQl6Gqr14nziKfM6UieUkAbyJbHdqOnbkFLtWN
	 NgHpZsppudJjQfy9AVInCtILavE5LqmttHNpBGe8meRggjZbGhVWsobyBhFEyd/oZOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UOILuQUJtXgJ+p5DwiuqZYfDT1M/LG5zX2S0L71N1g4=;
	b=R7XlMj94/zUUF1NxglawXp3u0nmtJYqF0L9G0nhauvcV6pFnx5K6sgLm2N/vc70ZI+x8
	 Qt2FdoxHhhcL+yEebWunrLeugFKMlKHCtGk670PxQCuvhuj0zGJlWDP8gvW3Y2W0mxFSR
	 76J/LwxMA7JyA7qDIPV9ZgbHDSmtxG79j3O5GWI3IWsvxD5tLXeCBMv9H9cj9KzXtAE+e
	 jcwpBG6gn/3pNfb9n3wkmcjtXsTc/Sel/KcTKz/J67g+cfxpSvSAr/A7i55a/2e8QzIqN
	 vdOTM115iK2G1O+EF19oce+rq/W/G2k992mBZLDLGpKVrbsKFGAaMJILwdv2aDsxTKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXzq1h18;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13549606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 07:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13549606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXzq1h18
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b546061d58so6664460c88.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 23:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797667132; x=1798271932; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UOILuQUJtXgJ+p5DwiuqZYfDT1M/LG5zX2S0L71N1g4=;
        b=VXzq1h18W8f71291ZIUXxngMiz8CIve4s7LgR2VgkghHpizoPBxzIpsDmDkW1UaVRs
         q4002DZ+t04JlkFJ5nysPo+lIqyyykORlCzGPsKgE8gDGpmrlknTAF+/zsCsmVwBwPSy
         /7VjOWVCzccSyo9rB/Xd4+Zim3jbddiBFwc5KYMmW0raBdTnCb9FJExubQtmQXVhoJ96
         rl4s3hQ/WYyffSzeyQqJr/XA9V2uChWjk7UqR93kl+An5IYp7NGh9hcoUCIrXKd/93JP
         F2drzfN0BWQw45bwvRbgmbSRYt1ZA0SDLtHyjZYHM1KFmIU0obA1U3mcNEdKjUi453DZ
         3Mpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797667132; x=1798271932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UOILuQUJtXgJ+p5DwiuqZYfDT1M/LG5zX2S0L71N1g4=;
        b=wYe7sMxt4+Hr5E5qNNTSxA9FMCVwNPZLEboRyilu/hzK2S5Q1HLL2EabKYkZEBbcjh
         MITUuckkIcRmg7L4PMBMy5M4hD5kazXirpPYQtfUBVyO3Ic/TI9wkyPirvGAxZeoIQ/c
         3j/oelQaAG5z6vbrLPyS6YsJdQvJm2UnoiwpNDzlcSLLZ2U2YGvI+jioruITBS9yfmcF
         NVWyHE9AP0L8rLzcZRCsOKNb6NPaXJEqw5WTQLkwVR4WZP1OZ2JW1ksa+nuxw8CCFccm
         lRuku0/ufGsUdev/cSaQFwas+TVEALzopLkVgSxEjyjCBhHWadNlmr7OSJruIgioWffg
         wftw==
X-Forwarded-Encrypted: i=1; AL+hErHfC6nLYvNQdFURTd/Qfb0KkzyLyXJrnzz8ZU/EQR6y8DNb9Ytn9pNm91DtpZT2ijy7lV1eGto=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIyn9bPDEr3JxQ+8+wHw55JNNwQfwlH6qj+NNR9B6uQYxjsGVr
	Vm+XxLXDajbkqJlMteTaV0SKhc7rsyCUKTqcCvi65rcpNBURmgRT+gft
X-Gm-Gg: AZFdTZe4jvpaaqR1GpSsLJusuweVJTEIeMSAao5+UkDF6kmxBpe4zPGGW0Pe/avpeyN
	mfgw5LfZs2yQoUI3Ct0jHq1HUIlJ2KYIU21qL5INeOkvgk/5ZAA6WpDDuGKbcgymEtIUaS7ueC/
	kSytRzW4fFRNPrtHaKnmaeOseVkR6KY8GAoe6S5z02BWbN4mqhlCeaxdLMHux89vtGPP8gc7uUy
	ftqEmzh3ec6u+lZFaPFCWTs7XyIfpiYOYZNIrQyd9WLT1CpmGF/NHX+sUervGYxJyWqCXOqUQOG
	S9VhVjB1yaQHqXrvz33XGHUgKfwYUT7HrOLsSShvMZu2SSkJST9TTn6wY3Zc6v9o2LZCrtxLl4q
	g/WiQjW9BCEJLJ8+RZvPGvXMXkXCPS2q6kd3vkeDL652ULHd+BG+pS66l22e+K65bmPfnRQHnKR
	3hA4v/eo5Yu5WZTlHvKqsu6S5KJhk7btp1aaXL/FbXVwPg4bIcVl16m2WJ6gjI6AEXm7OEDi1SS
	W1LDpvtgRBiKGeIii6gxUUa/kw1mXlBP6QBz93I+mBZ7rPl116M9ktEA4PTIuC8MbAnH1girfLt
	l6y+QGB3H+s2qRXTySv1J2nAdwT52TU/kFpnfPjzOsaPBnSL0S2ERsxrIepWRZzFOO88/x5MONm
	gyaUdktnkK5RI8a5IhG0I0S9WZIY2CW1LLsoQHzhNhC7xIAHx5GcoUcZf4MfHjw==
X-Received: by 2002:a05:701a:cc03:10b0:1b7:7637:2500 with SMTP id a92af1059eb24-1c1c25a561emr732244c88.13.1797667132091;
        Fri, 18 Dec 2026 23:58:52 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm4947167c88.11.2026.12.18.23.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:58:51 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: stefan.ghetu@nxp.com
Cc: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Jyri Sarha <jyri.sarha@linux.intel.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	sound-open-firmware@alsa-project.org,
	linux-sound@vger.kernel.org,
	imx@lists.linux.dev,
	LnxRevLi@nxp.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] ASoC: SOF: sof-client-probes: Fix probe_points debugfs leak on unbind
Date: Sat, 19 Dec 2026 16:58:46 +0900
Message-ID: <20261219075846.4154712-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218074006.2955435-1-stefan.ghetu@nxp.com>
References: <20261218074006.2955435-1-stefan.ghetu@nxp.com>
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

On Fri, Dec 18, 2026 at 09:40:06AM +0200, Stefan Ghetu wrote:
> The probe_points_available entry was stored in dfs_points, which
> overwrote the probe_points entry. Only the last dentry was removed on
> unbind, so probe_points was left behind and re-creating it on bind
> logged 'already exists'.

Hello Stefan,

I tested this on a Dell Latitude 9420 (Tiger Lake, SOF IPC3,
sof-soundwire card), on v7.4-rc6 with the patch applied to the
snd-sof-probes module.

I loaded snd_sof_probes with enable=1, unbound and rebound
snd_sof.hda-probes.0 three times, then unbound it once more and
unloaded the module.

Without the patch, probe_points stayed in /sys/kernel/debug/sof after
every unbind and after the unload, and each rebind logged "debugfs:
'probe_points' already exists in 'sof'". With the patch, the three
probe entries were created on every bind and all removed on every
unbind, and the message did not appear. Neither run logged a warning.

I did not test the error paths in the probe function, or probe
streaming itself.

Tested-by: HyeongJun An <sammiee5311@gmail.com>

Tested with Claude Code.

Best regards,
HyeongJun An

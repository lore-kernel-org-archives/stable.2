Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734521;
	b=1nAbOEZWMqU5sBeYrI+/F80iQtftSHHsIAP/slpcyq9tdWkJMAGT406WDGw8JsolPEDf
	 A2kGjluZhsqrS3PmiReGNhcOmF+CssJbbj3RfcnUMbwYfOwYMVtymLj16SJnC1psVyleh
	 iPZF9ZaKAfxmb3sGeZWEQa6b5OTGup0PCdipGcJM1rVK8XXzmmGbC8YbXe/BrfN6DFNwb
	 Z6BBCqHPI7niGkMelHK5rCLsJZpwzhnKYTCJc/vmRjthA2han5UDrtObwaUNNIrU+waYt
	 jPnt0CENEW05WXnGdwBjVZQN69wboJzRf50DA0CYjyUuNT0ZSAb0fletMsj4SB3NQLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qfn7M9zuF9tOGEnTgltyUJITydul1f9IMMKXsyNEOnI=;
	b=nirTnM4dixkeYdg4nSSf6O/7H3ryKP0ESiKF3SU1WR+SLmX9e2HntVsdhyLIvMJ+LoCU
	 U5opRoIJxwtXCnYLQCX8DfR78KjLp3plvDRv9uggtGlsbjaB0RhdmF8FeGVa9olbpppoQ
	 nH+PxtDE9wOs/YhZIfjhxrNcd33dqQyIdF0gr5CMn21Y+D1ZR/+R4YeBDeyxS+Gsevdrk
	 7g4IirLLQDdVgE2+ExIzSNE91WFBKVKiEtm7rtsA4Ut3u9fF1KlZM3llBabG9vaPy5FbJ
	 Kp7D8QwDIwGvMAgKsFz4ek9hKZLMU04k99+deHrVkcftNG8nEajnKCh7VTFaofrp6tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBSM7hSL;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9535D606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 12:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9535D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBSM7hSL
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38747f42472so7025857eec.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 04:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796734520; x=1797339320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qfn7M9zuF9tOGEnTgltyUJITydul1f9IMMKXsyNEOnI=;
        b=JBSM7hSLB7s1JADpUkZkuK+f963IhzsDQs58W2lWMCgxI8p9VDsCKp3u84cQT2AXMV
         ljrKFdgsMntpLZ4C4XFUQkzyA1FYN4RMlszVJaKHr2zEYPzzAIx3QSaVFL09hH/iuD/u
         qs2k3IOm4i2QP58Gy8vuV5k3IUnVYbTOvwfXrxwIA0vya+RGlS6X8Kxq5APXtNTLp8+c
         mBpitbbDxLZsI3iAUMlutbz3ZCnZUg1CYQYxbkUzQCfPHhcnh4h7i8pQ1bv+eVrXOnZ9
         NFaMO5EDwqLepMTSRCPDxUbUNXlOW5/lyE9PRkPVxSbqVU/hNW4nm4HWaHv85TVZVaU2
         PHxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734520; x=1797339320;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qfn7M9zuF9tOGEnTgltyUJITydul1f9IMMKXsyNEOnI=;
        b=Ei3huxfA6MAp/Lg3lhBVm5tAjh1BcDuCt0IPG2HCMOlRpPEPK6hWqktVgz2hxxq3Z0
         8R+6NRIuNwxbsC2xIh6YNr4fEs0A8Zu2CzwWK+ZhyrVej7ztGLvWwkwJs/wyQVorqSzt
         OFNjRNjpTdITnq4RSWUWHDns8ri1gWqM6IA5gl5P9ptG5ULRZDBc3XdSgyu6CvBnEDNb
         p9W5y1HXVnkvIHRzTcrj+3MnSXtJDYx55erqt5SEjlunI4yz2Kz3ZPOISHruP/p5kFfR
         GGLgUP2ZFTSQnUghKPYeSLiGLmz2d7/lXDOfEN3h0RaYay2sSFreAX99cuKvwIjy86J+
         aNSg==
X-Forwarded-Encrypted: i=1; AL+hErEHdnl60GTA8zXl1Or+Us9rFXUStg7MF7ohEzOnYaz0v5tqFOzsXkLVx/0vE4QTofKJBFeYUO0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpsa4AYwBT4qVQ6xDklMNdWz91sWbyGx5ZMbQZWnKiIHoCksNg
	XAw3u6L74e0CSfIjo+X82nBKK1KFfF8pJB/T8WNxbtN3QQh0M8K3q1vE
X-Gm-Gg: AZFdTZcduUe29yEMeAruzLodHXQxpF0KUYwMWUfK7ixoqo1YKQgzIrxRzhDWnNM+d0w
	D7ifkfRGho/PMlBHTFptUUCad7JZkm2GlqfBcmo0dRbhu/ZqdfcYhIcMOKeyzU8pe9ac2mFE8ZF
	ByW5qypgadXRTJ84Bzl37thUOkOSIyR5gqMU+i1xzSBa1DlgUjLkXshNfk4DHUz59uiSCdavxgv
	mMeTAWJKCQk6StLgasHmTL+lMZ7t7VhoHgckRbEibEMwD8RDIf9NTvecYyGzI+B3y/6BfD57aZp
	xTmrogqKFZrnGqgN8gjKrolw5rnDwbptTeBp3hthzpguPcY5ZGrY1OpPjKaOSJFf1Bu7rok47c7
	vIYJP+QyD6CbPITWnVJXNqBdO1oBS24NA1MrBdc6aBtDut1DKmENQ0srI49mpak4ZZduzOMfeRY
	eAHh3TRdYJIHn32AWIX2M/JNVnpo6RPj5KkCSjgV7yGL51Frlvtbwb6F551MzoRiMubtO0UR015
	g22ItsxEwe/NcPVH4X3pZCRX2dkR0tAqvQvLWYvVRuLp0X9lQKoCf1r5Gj+X+HmYQxjogl/bd5b
	jyq8nXTSZxv6JowGxiutZsYDfwd6W4Z13uFbhzeHOlcv5bt53kI5cQ==
X-Received: by 2002:a05:7300:8a:b0:386:c724:cc68 with SMTP id 5a478bee46e88-38751fc4e22mr14228042eec.2.1796734519691;
        Tue, 08 Dec 2026 04:55:19 -0800 (PST)
Received: from LAPTOP-450UDG4J ([223.185.130.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm52604414eec.20.2026.12.08.04.55.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:55:18 -0800 (PST)
From: Yogesh Gaur <yogeshgaur.83@gmail.com>
To: tiwai@suse.com,
	clemens@ladisch.de,
	linux-sound@vger.kernel.org
Cc: perex@perex.cz,
	v1ron@mail.ru,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: oxygen: Xonar DG(X): use s8 for the capture volumes
Date: Tue,  8 Dec 2026 18:25:09 +0530
Message-ID: <20261208125509.2129-1-yogeshgaur.83@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

The capture volumes range from -24 to +24 but are stored in plain char,=0D
which the kernel has built as unsigned since commit 3bc753c06dd0=0D
("kbuild: treat char as always unsigned"). A value of -1 reads back as=0D
255, and change detection is wrong for negative values.=0D
=0D
Use s8.=0D
=0D
Fixes: cf218b2ef345 ("ALSA: oxygen: Xonar DG(X): modify capture volume func=
tions")=0D
Cc: stable@vger.kernel.org=0D
Closes: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2175433=0D
Assisted-by: LLM=0D
Signed-off-by: Yogesh Gaur <yogeshgaur.83@gmail.com>=0D
---=0D
 sound/pci/oxygen/xonar_dg.h       | 2 +-=0D
 sound/pci/oxygen/xonar_dg_mixer.c | 2 +-=0D
 2 files changed, 2 insertions(+), 2 deletions(-)=0D
=0D
diff --git a/sound/pci/oxygen/xonar_dg.h b/sound/pci/oxygen/xonar_dg.h=0D
index 24d97721c247..67c9cb42bdb6 100644=0D
--- a/sound/pci/oxygen/xonar_dg.h=0D
+++ b/sound/pci/oxygen/xonar_dg.h=0D
@@ -30,7 +30,7 @@ struct dg {=0D
 	/* output select: headphone/speakers */=0D
 	unsigned char output_sel;=0D
 	/* volumes for all capture sources */=0D
-	char input_vol[4][2];=0D
+	s8 input_vol[4][2];=0D
 	/* input select: mic/fp mic/line/aux */=0D
 	unsigned char input_sel;=0D
 };=0D
diff --git a/sound/pci/oxygen/xonar_dg_mixer.c b/sound/pci/oxygen/xonar_dg_=
mixer.c=0D
index 2179ff8e4d86..425f9345e244 100644=0D
--- a/sound/pci/oxygen/xonar_dg_mixer.c=0D
+++ b/sound/pci/oxygen/xonar_dg_mixer.c=0D
@@ -176,7 +176,7 @@ static int hp_mute_put(struct snd_kcontrol *ctl,=0D
 =0D
 /* capture volume for all sources */=0D
 =0D
-static int input_volume_apply(struct oxygen *chip, char left, char right)=
=0D
+static int input_volume_apply(struct oxygen *chip, s8 left, s8 right)=0D
 {=0D
 	struct dg *data =3D chip->model_data;=0D
 	int ret;=0D
-- =0D
2.53.0=0D
=0D

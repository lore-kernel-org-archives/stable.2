Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734296;
	b=Zba5SoGzvoiBSlm+SXHbcU2ITf6MydBtaMjEY6dSMPI2vuTGVjVyemJ2otHpiWVnw7pV
	 XBX7BWqf2svTrxZVu7FmAxwS9bTQx39Ps88hAUHo2J2BT3BlZwUcFCDuBrcUrF+wOxO9Q
	 Cju73Gz9QMk4eOTumfsguC4WH7q5ovB/TQS3+kd7lmP1K1KVUQ0V0ozvgEB7VBSrlGGEc
	 /tW5OU8UAOkTsxufGGTDlc0DoA45jz4RV93GIWQ5iecoVRHIxVC+VsqP64DbL0XGgpaXT
	 SoBZrwssn5Dp9h/KuCFiNGNRyufElYSemYxYVIR+s3Q/OKCXMzf15KIZ4dA7gmQo4iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Qfn7M9zuF9tOGEnTgltyUJITydul1f9IMMKXsyNEOnI=;
	b=LG6mz/eM0o9raLK4qZOq6WtTQpD3DGdVESjSzEOU0H6uHAjybN2ujwCsVEcI3S8bTtVo
	 4yX4QBJVQWSGTVcd5MAaASkBuwhg8hPZhFgXAQF3+bvB3I7E0lGMcTtL5Buu6/ZnsclnO
	 oP8/VpSDh6Zv0BMSa6T52Y3NkjeIXjengVHTHTvKe0Qm2tCla5/vbcOxjNlfYhJOiib6i
	 VsHCNv3Ld8wVAIjBQes2figHTifw5XwFvheIBfeMUfy5uPlnk2yJn2Vkv4UM2O0Ql+CYI
	 WLgG2qNmAgwjJN+gTN4z5RW2fbaaoH1rclzNYgvgX4ZLF7jf+klnE9xw8rhq4PbSJkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=td6s7moJ;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6754F606A330
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 12:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6754F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=td6s7moJ
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so5810717eec.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 04:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796734295; x=1797339095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qfn7M9zuF9tOGEnTgltyUJITydul1f9IMMKXsyNEOnI=;
        b=td6s7moJ2Cw1kLNszxWd0fVJI9736Qvbr2VnNbYL5H/9xXSY/61PpY0gld/FuonIsf
         06/LNvMBk6SyaEmals9B+SoPkMSJyPlr7U2/HakHPsOej4w0AUroCsc26Tb3At7js9BW
         M/gM9fYOUwwKw1Wte8NFdfDUyD4W6hQv2MBTUk8rrx1gDnF1O1iVsBDEYpCTqYqMZ3JU
         A5ZMnIjha+NecSgKhJFQ3/k32ZutOlk5YwtKM2RGMjiZ+jqb0CeCmUFD5cu375q+yK7t
         DIRY5sCy8XJKmEEKj6Mjbw9/a7KSy1yWcO7AM37KdG0kEhc9HCJaYtqiDDwgR5eNZLzp
         k8kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734295; x=1797339095;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qfn7M9zuF9tOGEnTgltyUJITydul1f9IMMKXsyNEOnI=;
        b=ZBbS/K+OpJ73bqv0xa2X2Dftkm45YThG48QSN/QZuK8HNG+ilzIrXM9V1ifDbUjokQ
         2MF7rm5skZtwRobqaO6wiFe0PDuKzwtOD7jwjKcPQC0850025uebOeEyk9AbnBAlbgX5
         6gB6doI0wGue+7LD8h4OH35dp3QmEjmP7vF4o5bAxzOXe7QuxvrIAVR4+/w3V/7D4TQX
         tmmjz42iulFWGdz8gLKQc2pjA3ZnpgC9arerDZSnonrWPFD5EQa+6c56t4Sp/Y6Gb7KK
         KVxy+0BHqFTPlJsYjlDiev1Gpx0mmLd89xUM2RXe7XGGCFz20RA54IreTMPqlcQUohxt
         pz8g==
X-Gm-Message-State: AB4q+uH28FLtPS3zlJGUsBuHhwjhrS6zuYegZwXRKyOpy0da5xScXhp6
	NrB/eTUrE1dBE8soTJjBf/u1+P87AYbkMMQtizAtgshuJUNJ9V4bzyiJ
X-Gm-Gg: AZFdTZcbQzeKmeFL1+p7tKO8Cg4jcICUa42DCKXqAcDWljGHvar0MbOOqI3ezKI+1Iv
	iZyCDvcvNR96vqxvhiN3d5XLOM6dHssu3cEAP7Vy3Pec8Rnsi4OM/DBFQVjxR78wPOiBPMpCHaC
	hHVhd4rCKnSvt+iccZTLqPuaUOBMXrjZzED/BfJ4hg9i6EMByOgzu0Wuxc5GHHcukyxx8288ncG
	lIqFbeF+k1d1yaHGEKRHe9M6AbqTwUTp9LG5W3WZ6A/7f3E7bVloU2tpKTyyqWhnbgUxE6ksopG
	5+JVwAz7jDpsB+HkbM/TIQcT8/wouYV7i2KMX7gLWLfwgzbcvCxl3FGxMhqJHX76lznDf49dk8U
	W4QCeKc+qA4NuTmOo7kaHtDXFFLEOunDsaXh8ajauKJpPt8sr+/6pglGOmmZta7p+2SSswyhQ4p
	shNVPA8iRhFYUU3CB9iWU+GwfTDjJ826OsFEZj63lMdUABf9HA1gQUHARI3PqraAXlCQxLzQiXr
	elXizsnplMKF7qcysJ9piANfE6xr8wY1rFKbMFZ1BTOc2OhcggGtx80EzLpYYjn4vCOcL9Yyqjc
	rzpie/hnBy6NsjxnT4Y9ptaXJZxfcNEyTQFS9HGCCkRhHHNHlDULrQ==
X-Received: by 2002:a05:693c:8959:10b0:386:cedf:5e51 with SMTP id 5a478bee46e88-3875215c528mr13430768eec.26.1796734295492;
        Tue, 08 Dec 2026 04:51:35 -0800 (PST)
Received: from LAPTOP-450UDG4J ([223.185.130.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm52373447eec.12.2026.12.08.04.51.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:51:34 -0800 (PST)
From: Yogesh Gaur <yogeshgaur.83@gmail.com>
To: yogeshgaur.83@gmail.com
Cc: stable@vger.kernel.org
Subject: [PATCH] ALSA: oxygen: Xonar DG(X): use s8 for the capture volumes
Date: Tue,  8 Dec 2026 18:21:22 +0530
Message-ID: <20261208125122.2089-1-yogeshgaur.83@gmail.com>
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

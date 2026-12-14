Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272023;
	b=uDe7hk7xNfHc+4DY70mV6VPXNeHMhkDgyQLzc1LJhp0uawh61uCGHl1Xjbmr+KGZCLCW
	 Gdcvexwzt9BlGuNjXiA3jXYghw1Xz+YxaW9mMXmfAONi47ovEuSjc1cMsMJSQt3KEtXZU
	 DqBhaSghhgx7iY0pyS33/WgmsytaKUzFkjP4E2T7YOAZR80TJlqz3PAWmAaY2KgNiFcRE
	 F0gDR9xcVqDZkmttxdRjxAvBCjQhs9GqzuG4JxomBEBs2RwZixGM6CAfT4+4jFgvIGK8U
	 9XQz9aONaWPnhdaElqhTlSGgMhNGu/pBh6uL1OuZmff94iTs3lYHXza5xbmBmsfQpZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=5ZwGUN35+xtKuj/rnTkFLO1ZvrzcYroiN1G6HRkJVak=;
	b=jIa7KyUEQ/B5Oftu+HoDXZ9XjfebwpI/+i+iO2GpvC/re+oxClLDchDY90o+LtIxUE5Z
	 W7ARh7bDbNFmwyy1sAk3KyyPUoZwaGR2d7cogfZ0vyKH4TG02EqZtjIshALCaHgReyBaI
	 Ve0FLEFfRehL/uHcBMxf1a3pZnYQlrs4BmNrLMnx6vVPq5hWbN0WlENGxntPKLT5uL1KQ
	 98W91/1f/QauAw+hAHkAjG0WSb27v4uw/CEAcQIrUljzTpkgRiNtQxdyRSX1/Yfi8YJck
	 I3/C+OIgEimjbuQHCU/SN3QfQ/tszmRS54LDYY0kqAowi2MD+mgR7FNp45ikR4TQDlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KLtMC0Gx;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F9A9606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F9A9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KLtMC0Gx
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8255327a28fso3991967a34.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272022; x=1797876822; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5ZwGUN35+xtKuj/rnTkFLO1ZvrzcYroiN1G6HRkJVak=;
        b=KLtMC0GxcNeMUlkDNHbG+MONn+BrVgmGTKePeWk10KldfdBcURCv3LbBgvdcOiuAPi
         PBpClqt25o+DGR8qFR82NjgJtF0JwD03Up+78SyeSEXS6yGc2+HnZ1vgaWtUwx+0ePWW
         4ilWkDaPGyKUA5KW0lkaiCadudVD+KH5ZbAb1BUsaFkm5BlEJRWdLfTdOQezDwSMEc8S
         cbVHnunfQHL8RSovKx2LhltqwPTUMwE4m8CBqKLxAmJrP7F8XB7Sqa5LVXJqcpKng9Yr
         gl38eL4L7oumpBUyJa1ApL6nU1wh2AZsYr/70j/0jdlI9t7u1RT3TlEi8ZfY5ANnk3rV
         P6wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272022; x=1797876822;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ZwGUN35+xtKuj/rnTkFLO1ZvrzcYroiN1G6HRkJVak=;
        b=St2kuNX7p8SrPJWJjfk8DLvuEUURnuqYsCnMFohkJ9c5/IkF+FeGcOwGa+EF7JPAWO
         aN7BYJACLZsx4sEZLWynSDZCBbpf5KaSjx6R5eDPljAxprmwqY/LSYjt7ZzOeVPrjeUO
         M/n1a57yxcVcAO38oy1DEo4FVfmIm/QSbVs1QvxJ5ITTW3vRDzmnSpRUWPf3G/82UeZM
         JWkvcPD/E7nGYo2rWO3tRJ6YIwPKam48E0gjrcPYON48OgK7EPQCmgDmWrzb6Eqz666p
         uxkHNgchBebel/USRy9tJTtGxJ3Bf8Ti0hIWX6aO5MGL9X82HDs/SrF254tKvocEVA2J
         ECjQ==
X-Forwarded-Encrypted: i=1; AL+hErFQBpIwKJAAR2mDE/YFHunM07GqdYGRRC6g8FH80MjBJWHZY1B5yJ1ar/TsG6AFF8dG7CIti3k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1JN3HzxOsO3Ow9JRsexJBh2dFjuLbr2p1j8SioqbyybwAJcSu
	qXunsZR4q3i8hQinA9Z3+ZldJuIjL7nxk6T6LQ1Q82r+jbDAJbgvyVJa7WHbHAw1gE1/PcCWxE2
	vItHk0NxIUA==
X-Received: from oasw1-n2.prod.google.com ([2002:a05:6871:c781:20b0:493:7af2:196e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:f006:b0:6fd:4277:16e7
 with SMTP id 006d021491bc7-71c5fb99957mr6276815eaf.23.1797272021921; Mon, 14
 Dec 2026 10:13:41 -0800 (PST)
Date: Mon, 14 Dec 2026 10:13:39 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181339.532706-1-irogers@google.com>
Subject: [PATCH] media: zl10039: Copy tuner_ops before setting tuner name
From: Ian Rogers <irogers@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

In zl10039_attach(), `fe->ops.tuner_ops.info.name` is populated with
strscpy(), and immediately afterwards
`memcpy(&fe->ops.tuner_ops, &zl10039_ops, sizeof(struct dvb_tuner_ops))`
overwrites the entire `tuner_ops` structure =E2=80=94 including `info.name`=
 =E2=80=94
with zeroes because `zl10039_ops.info.name` is not initialized.

Copy `zl10039_ops` into `fe->ops.tuner_ops` before calling strscpy() so
the tuner name is preserved.

Fixes: 2ccf5a990656 ("V4L/DVB (12461): Add ce5039(zl10039) tuner support.")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by code inspection while auditing a GCC 15.2 -Wstringop-overread
warning in zl10039.c; Gemini helped audit the file and draft the patch.

Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit test
calling zl10039_attach() with a mock I2C adapter returning ID_ZL10039:
before the patch, fe->ops.tuner_ops.info.name was overwritten to "";
after the patch, it is preserved as "Zarlink ZL10039 DVB-S tuner".

 drivers/media/dvb-frontends/zl10039.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/media/dvb-frontends/zl10039.c b/drivers/media/dvb-fron=
tends/zl10039.c
index 696831d7544b..da7fbb2e4d82 100644
--- a/drivers/media/dvb-frontends/zl10039.c
+++ b/drivers/media/dvb-frontends/zl10039.c
@@ -278,6 +278,7 @@ struct dvb_frontend *zl10039_attach(struct dvb_frontend=
 *fe,
 	state->id =3D state->id & 0x0f;
 	switch (state->id) {
 	case ID_ZL10039:
+		memcpy(&fe->ops.tuner_ops, &zl10039_ops, sizeof(zl10039_ops));
 		strscpy(fe->ops.tuner_ops.info.name,
 			"Zarlink ZL10039 DVB-S tuner",
 			sizeof(fe->ops.tuner_ops.info.name));
@@ -286,8 +287,6 @@ struct dvb_frontend *zl10039_attach(struct dvb_frontend=
 *fe,
 		dprintk("Chip ID=3D%x does not match a known type\n", state->id);
 		goto error;
 	}
-
-	memcpy(&fe->ops.tuner_ops, &zl10039_ops, sizeof(struct dvb_tuner_ops));
 	fe->tuner_priv =3D state;
 	dprintk("Tuner attached @ i2c address 0x%02x\n", i2c_addr);
 	return fe;
--=20
2.56.1.987.g2ec0ab4260-goog


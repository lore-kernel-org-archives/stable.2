Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001632;
	b=t/r6mGwBqIxFWrj97XwcvyUEyaVqEmrlyOUpRHzVTgUO3ndftqGS1AP2lyw84jTxRKO9
	 jNchcLPCxIuYFlhBgiWzaBE6t6h7jOceSigAP+GI0qb82r9NLbGz8eMxToxP2AEYbioYQ
	 KQLea8ML7xF8tHc/wkLj9o3AR8eXQ6tqtnFiSa3CIrSFumNUI2Lp+wmOP2a2O9Fo9zjTL
	 Njev/H8oIsu3msQ7XZtQV17Domdq3YrPHRdOTIK5qNnMZ5BjpqXjIqLDDzBRkg0voyK4R
	 hv5tzRXugp71unazdLXsUKJDsA4QWqJBLOmbnHyX7nvGti3WTabyP1paScUZsTBzGlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BBfRRQhk9Gq55znNnZe/pI+jXcONR1tpfifebgOhLzo=;
	b=bhpn+Iy3PwSvyC6HUjK9XQ6l7TjnU+ujSZ5Zzv0Gf737X3FeKvngVjY+G1IS8fflffQd
	 Cs60ekve0xA4dem+TeKDZM7oHKI4AbcVo+h06lXWxzh/cU5W16nMArQJbObfhYFcohZxK
	 umOdu0iUZm6bJItV+uUqDXosxlpRCikhIkR+pUM0fj0NiJ6PXfhD6wri1VM5heUQLrwug
	 YI6HJ/TWa5DtbT/zNURw+iL+sHHczs6t9CcIdulAzBPe9Gofu0IKhL88QrRDgwygd/34O
	 z+pCkylS+ISep+YhJFKcuuWblLbz+8h+wZm9tIphyi98OKur8zvmjevj0kc6Lvm6tRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TlVzS7xt;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0555D606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0555D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TlVzS7xt
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2162084c88.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 07:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001631; x=1797606431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BBfRRQhk9Gq55znNnZe/pI+jXcONR1tpfifebgOhLzo=;
        b=TlVzS7xtuig9A+d7Y0C/WiWYj9ELjwTvRF9Xk4f24CJ4q8DFTAgMYzROj1sY5U4ygR
         KRhtd48L6NzU4VLS258wtvWPKAL5qyKotQ885SZHULIz+3Z6MW3TbMXw2U6L5jUvakPK
         kUe72yLsFS3bZ4X0RASpIYB67yZyRPhchOFx40z2h3ZSD+jiQSvQbjLPk+mHH2ei71fT
         KZ/CsbW3wWgBmKS87Bn3KvkeNKXet6013L4RT792j1uEKl1g41Ki+BKSplb4JsaBwh+O
         zhmR7XzzSx3lbSNsMCKJZ+++xMvAGlIwFiMK/Q0BNboc5qmj5Zf/kL68z4nBKOvFrYw9
         0KyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001631; x=1797606431;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BBfRRQhk9Gq55znNnZe/pI+jXcONR1tpfifebgOhLzo=;
        b=raq4JJwpUFWBUiKLya6SkbWosf+uPlppLiRNcZpVoueEIIxJPzUuQ+z1CnsG3b417/
         jkpvslXV2xwLtDudurgavZTEsZix8VEAk+Btcq3ycOT2VHmSdXT5h67pUQ3yhhQ7H67c
         zBDRSxhjmY77IYFANKsfvwmE2Kfh7dd1uAyzC53FZOVSl3hKlwarGTuejA+Qc1bYHgqK
         IXqdYD9jjj2AH4gXGzmsvDX321SISQntm/k6aAdkxDN1WG8+Ete8S1uW+KGn0IXhCFnX
         g2tcayeITureH2yE0ZNxW7tw8Uv5cJYpOXgUWuO1O3PuakVKRMNAS7udxWUHKUhNHAsp
         SeYQ==
X-Forwarded-Encrypted: i=1; AL+hErHeSfGp4SRYi+IIomJaLuaHVrqx9iH7p6Zq7uqZ50BjOsvyoAjjtdIIeigxguWZ6piDBFYM+F4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+6eoGp1bp250KTHFHrjFLe4rqTJQWoFoXoYJcB+GN7Qz2z9+V
	GnesgXviCKh5ciQrXE5TZ+qpTT1ppjFWWB4VGvwSxChGVrscNVxhfMXM
X-Gm-Gg: AZFdTZdlnGeD1AU8IDevkgeLpLnHbkpuerpK4/J0MK2oQ+X5D0xelDexsPJ7qAlvmN3
	hAZk78g/FtfUtJHgnn9niS/yhKL+TeTE0bbiDqQyvSvb/rf2GYVNjiqLPziQVKoS38fZpjQC98M
	8s4U+yQbmxzyFrRNVByb+kQ2AJMrxl2UnPGsjsknlAPHslWHMAAEQ2VA63Sv35dh+dOm7V1XdUz
	g9FGCnma0lULXVSzJGEQFk/Jmt6ob6mvPMmhgzdFbveX4FQE6V17v1VizEPceAAt+IMb4CTce5L
	54YYILOrUQLkEW4Hs/bjWdD96psDfWAi6BwJEfIHEuh1FNa8Ky410L2WbZSweIqFUlqnPaUq56k
	l7MfUO2UrzhVzNzBCjU2IakiB5Jpk+4bPbOnDygPfthr1RgFlN9cz5g4RGk9JEFEcMyCiBOqBPj
	T9Hh4wVeQbdgu6SSFehaqVEB3gi8IxpKkNMfPK478AAk5hfeoEWItgcgBXywU5Z/xcTdMqH2jvJ
	EgCY8FAFntYbPVmM4/FdwSIPyypcepIv81H3xF5Z4WG36bxYC3Ft+2JFpb0HtUC1jxtWee2/tgI
	CpwIAVRSTWIjHihwpaqONYs=
X-Received: by 2002:a05:7022:b1ce:10b0:1a7:7160:ffc8 with SMTP id a92af1059eb24-1b614d92145mr2379606c88.10.1797001630978;
        Fri, 11 Dec 2026 07:07:10 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941205sm6821264c88.1.2026.12.11.07.07.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:07:10 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-usb@vger.kernel.org
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Huang Wei <huangwei@kylinos.cn>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v5 0/1] usb: typec: ucsi: acpi: fix use-after-free on remove
Date: Fri, 11 Dec 2026 12:07:04 -0300
Message-ID: <20261211150705.2915536-1-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209021812.1453332-1-ivanrwcm25@gmail.com>
References: <20261209021812.1453332-1-ivanrwcm25@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same code as v4. The Fixes: tag now points at the commit that
introduced the remove order.

Fixes: 8243edf44152 ("usb: typec: ucsi: Add ACPI driver")

f56de278e8ec kept that order when moving to the new API.

Changes in v5:
  - Correct the Fixes: tag.

v4: https://lore.kernel.org/linux-usb/20261209014542.1358377-1-ivanrwcm25@gmail.com/

Iván Ezequiel Rodriguez (1):
  usb: typec: ucsi: acpi: fix use-after-free on remove

---
 drivers/usb/typec/ucsi/ucsi_acpi.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

-- 
2.43.0


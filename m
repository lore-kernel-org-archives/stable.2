Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780748;
	b=ssSU0rT7Zlo7c004IOai0bDLj5Oi2JrCSoNTNlLP1MPzraJqrEcikUiUslqoZIyIRbxT
	 eqKMyt6BVxTJfzRks0C/mjUSLhGJ9PfyhjznQkrj7bFeAt69TJK6KBAzYNwuLukjW0oVk
	 XAP3gRjhpI+2ioa5GoZMPBdWyM58IgTh/sgRDz3Mx0RlICSTwfcEl/e+D6PtmPOXkFQaH
	 YpWerBpMiQM//b3SfoyukC1YadvRPZuN0DD4rJJW6+N/kLDWVLh6PGzNAwVv7qn3K6vjT
	 jT3JUWQI3rsnMG47JNyUahq2uYQp3gZKdCu0mD4CvUAMl6d6Fqke2jyfDFjFd7R40Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P9WlMbDeMYyqM1VW8EmA+Kqb1OssxwuZ1i5ImcNvzCs=;
	b=CiqBXnUly5H94u7G/OGA3eE0GNxar0ZVwI71P4lpn/3Z1Jt44djrvRWaeuKIJlEeMBvm
	 3qW9Nfj7t1qNqrUWLTBjgpvmQMXSP1IK4nj4BCwVx+Z3b6Koo6gtvLER4H8YXsycQ01FU
	 Ly1vs5RUf4dwmH76Ym/TTuiKS5NMU4KNi5U0O/qHxk1aynHrIcbZ+gp8J444JcwRuJRB/
	 diyjWTDqqg62Wfb/uUqaxzTyV8mcouDsc1VYvAiTBXJ0By3P0Q1TPv0eN7w5ocu53eikB
	 TnClrotNFuHG5Vx5ivg343WdPKODVb1cDoSu1n6J3nq1KDA1Xt3Yg0Ds8Kc1DTgai6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=corHY4fZ;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49686606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 01:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49686606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=corHY4fZ
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a3c08d6928so625743c88.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 17:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796780747; x=1797385547; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P9WlMbDeMYyqM1VW8EmA+Kqb1OssxwuZ1i5ImcNvzCs=;
        b=corHY4fZYGItmwkHMbfEberjqQTVId46ZEsaOJv+bq/e7G4H52PSoVHcfuctk9/lJo
         CoVN34+8j/Mg4OJpE2e/UlIfpomjXN9nYwcj3t1XCNcsTr4HNgjPimT1BdIBaeimmSh7
         yuBuDscswyggXfOewSnyzNzkvF62kZdijjBr3FmJeZffD4dye3sCtQgXWaIEFyrn8CS1
         UNZ33GyhgZQzO25lKPYkxPVsHUGv/7tWLjLlI2u5tbONhpHeXLaVhjgZmbji1+IaW6HW
         O9J1aR2MeBFjUlIUJ4+wDb499kIda872Xe2cmJqMHYXFq42Rh/dd2AEIItPxf4DpoObw
         oZLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796780747; x=1797385547;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P9WlMbDeMYyqM1VW8EmA+Kqb1OssxwuZ1i5ImcNvzCs=;
        b=s9KBH1/A6F0uIzwsaDWDS8JnWmxZVxrN0ujsMYEnL9T9cMbbk/oV//jJuO3TcOrKey
         F+cNaZJgQ80GNijSAcyD46vjCPgpzsfDV0g4lPVBr6Tf6ReqA7sImWV/YKBpEiiHK8kp
         WvXRm2HjLJej58OZh9SREntQX6MF5aE0QGTvOGjHbDPHDkiobrZzc0V3QWwe5+hsgFCV
         Zs/IKjw7JoAo+Xp01nXLIFvI2pIrwqv71yqzFb4XyXavOrXSNi7mpYmuLthDmiCrWf7Y
         YAVuBom/skieUEyM6UdEDCzFMsaL7wkJnpcO7ckfv77m78zRh8+OUJ4cZt5YAnmfuLq9
         QBZA==
X-Forwarded-Encrypted: i=1; AL+hErGLd9ppx+NdflC2xttYKznDV+K8IGmji4AgZh6F66HTeUSpAnRrLx1RxW2gsgxgSke6JhFSjhk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tI8Dr0bo2LM3JvJOmEpBAJ0I4PFcz0QZrzYB983WBbzMriy2k
	drp0QHjMh3yU8lhzWj4CsZsABbEfBJK8KsdP+0rvY5rmkQCzf4U+VfRl
X-Gm-Gg: AZFdTZdTGWWjbBsK93bfZlBF6R/ZCjor+0BooYMcmRFwxEM3KfGbUR2yvmhLNW5UYvI
	9KFu4ND7tzFdZUeUZ/gPQ33yQnHwk+9EJaObHd9dA6Xfm1kelxSclsHpjsDEbSqAkv8emZ3HoNH
	HgUEeTA7Ol4yQfyHHGmTJARNmLlTq6K2ajGjsaNhzjZCRJnGVcgvvDUcQAstyUrBTnR4HEej+5I
	empgIdk0tB1K4L1wictCuOq2lKGfZhGVxPu6stYIvcGm0PLmoVg7LgIyo3V6UD6i7yKKTg6dVZM
	J28W0pYpkacObRHjP82YtxY/G0y9avit+CFtG/P3VWwNhB1wv4yZPrCBsJosxH5iabqYFZlfH4P
	rohtFpO/G8Qcy75yIGrU34QdadILJaCG9CugV1wxsAY/2GslbSgtROtAI32frmJB5+GlInvbv9F
	DQmE6cTDymdEYL6mHPn2hGtiC/Ib9ovRcFeWaqKGOGDSPITKeVN9AU/btLGotSZTqp24ZrpGLxB
	lb1OcWYPtq3rP0iPMtF04km0DY1LFAao0FauwDGH8mPy+EU3Ak8vBG4UaqlL+T+muBmItKCZsLH
	y17s3Oq0n4CqJo8SHZvzdLs=
X-Received: by 2002:a05:701a:cc88:10b0:1b5:22fb:848d with SMTP id a92af1059eb24-1b5fe82b7abmr814074c88.16.1796780746786;
        Tue, 08 Dec 2026 17:45:46 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm3338429c88.10.2026.12.08.17.45.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:45:46 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-usb@vger.kernel.org
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Huang Wei <huangwei@kylinos.cn>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 0/1] usb: typec: ucsi: acpi: fix use-after-free on remove
Date: Tue,  8 Dec 2026 22:45:41 -0300
Message-ID: <20261209014542.1358377-1-ivanrwcm25@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ucsi_acpi_remove() frees the UCSI instance before the ACPI notify
handler is gone, so a late notify uses freed memory. Removing the
handler first does not work: ucsi_unregister() waits for command
completions that only the handler signals.

quiescing is the gate, and it has to live in the ACPI driver.
ucsi_unregister() waits in cancel_delayed_work_sync() for ucsi_init(),
and ucsi_init() assigns ucsi->ntfy before that wait returns. Clearing
UCSI_ENABLE_NTFY_CONNECTOR_CHANGE does not stick. The core never
writes quiescing, so a late notify still sees it.

remove() sets the flag under notify_lock, drops the lock, then calls
ucsi_unregister(). The handler stays installed: command completions
still run, and the connector number is stripped so
ucsi_connector_change() is not reached. The handler is removed after
unregister, which flushes kacpi_notify_wq, and the instance is
destroyed last. The lock only publishes the store to a handler that
has already entered. It cannot be held across ucsi_unregister(),
because that wait is completed by the handler.

Changes in v4:
  - Gate on quiescing. ucsi_init() restores ucsi->ntfy (v3).
  - Do not write ucsi->ntfy from the ACPI driver.

v3: https://lore.kernel.org/linux-usb/20261208233109.1134380-1-ivanrwcm25@gmail.com/
v2: https://lore.kernel.org/linux-usb/20260903232121.271776-1-ivanrwcm25@gmail.com/

Iván Ezequiel Rodriguez (1):
  usb: typec: ucsi: acpi: fix use-after-free on remove

 drivers/usb/typec/ucsi/ucsi_acpi.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

-- 
2.43.0

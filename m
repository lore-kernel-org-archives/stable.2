Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772675;
	b=VTDV5AxKqPYuYWYY8UTCIW8w+HEbeQq6vUPim3fs2B9bbxVKgHKoiOo/fmUU1t+jBYEt
	 /uerrcx1CN3ezjFZnrzcly9AkDV8mqvtQNLT7fjuKzM8Nt47K8yWFNyflQtA4QU6ewECo
	 Ch3F0dIMOW6WD/ObjEOfQbP0Px2YFVabGQzkX1G/qSH6VlJXV4eStQMdU3JuaK1wOIn/K
	 ht+iJd9V7NLj1wBZ/0Vr80/I1dVn6E8wuU7IK8qx//OgCXcAMbJ5sMjcq6NRGooP2zxub
	 UL+lPp4TSqGUMfhCEixJUbVrRbSFOIHzY8DXY8r4mmUDnyNQgXV3ox+Aknimah23B9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6UqoEe6imcwrf8YhKuuFwk4+iZqjJRBAbO/RPqbiKFo=;
	b=c75d2jynbxP4BmTo9zWHrbZbdTs+6uwbIpxe4RDLqLWyZnWBBiW5zm0L5X5wQX2R42Kx
	 oa6pjlOljLWWFiua3yY2ZER5W70zaAgeVXdFpJ3L6nE7C/1KgOpglxHO8hWd6Qiru2UF9
	 3Qq2UT2QG9ZvGLHYMFyRqnSvRrKliatjYBZMICZivT7FBdCbbuTqCVX+/sl+gf49e5edl
	 w9kimZgEoLKQBi7Z5b8WaNZ8lU6O8zn6jdiHRIrcWb+D9ZtYVMWfGKPQPgjNH9IwTBQ5U
	 Oj4/Sy9RAzGCSbpRgz0PiF8onAZdRW/oP7U0H0ww1G0dzu9ZJXGSw0xtrpzPWwuSr/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHx1QUGc;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE242606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 23:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE242606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHx1QUGc
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so248516c88.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 15:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772674; x=1797377474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6UqoEe6imcwrf8YhKuuFwk4+iZqjJRBAbO/RPqbiKFo=;
        b=zHx1QUGcqrhjE9U9p5eDrmqfIIZwcmJvG6uu0mPjM+8cMC1KRWP8ZR8K8LVqaRxR+q
         /U5yBgpARe6r5wlqZmKNcrVtqWx+b4FVm3jNZ2bm0quqlZKtdBw27tJCJjF990LXw3b4
         YoZyK844w5/iiDse7D+BUq31ekpVviZj3wd7sXlZCVF9iSbRNQyNvE7zWDu7iJ4mKsNF
         26Gnr81qmObt9Ye2/gboYwk/oyFY+EG0WNY4XscnHfci3RX8gvfckSc1ovfWvV/pz33g
         xj48NdTi4qD5LPORAfgx8nKj0tpt1RlVe0iGyNWM0xnnRfyWTbfBBtjvLN67S1jo4sQj
         5mvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772674; x=1797377474;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6UqoEe6imcwrf8YhKuuFwk4+iZqjJRBAbO/RPqbiKFo=;
        b=kDkRlW1MuRB7DBFCLWNSHfPtkQ+GXzaiu/jRsoeutxiQk475oNFOyXs/xTDt03UMSX
         waP3PXEBDBMRvSQpTaMIIMJnLSYEGpjClCIa913i/lZb5IK5DWnaVVAgFOZClUfzrIq+
         FDnClf5aKFPKXAKfUkDMj/Jd/MBdxZJV7A9NF5tHn9EEi1CgioE3YuvaTv2wEZn5mV3U
         u7qVWVOFHTuLKWLe/VPjIvQAcA0UxE2F73h2KYRBX9JR2sd+/sjT7smlSdUH6q5AJsog
         7cxkKfUSxNSJs5/al/3+g665aWB7U53iN+qrOdhHmiHok/e5oF7qR79vDdb/jMpyrph0
         S7Cg==
X-Forwarded-Encrypted: i=1; AL+hErE92KHigyWz3KbNL7UMh9no1DqCYh/Rr6W093a8I4H9f5gU1yoKzBLx3ah7B91NLdSlTrC+VBo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LNQVUxi07XG8CeZFn/5AY9sRyr9qUVK7kyYsDNOo5PODRPd1c
	WmeDVS5vAdGdP//2vr8yaaFb/9aDzkLGFkEMu3UwDCeYt21hc7GvwZlU
X-Gm-Gg: AZFdTZc9BPI/ItR0PwEj6r1C22cDb2ia+aIPxu6oLdZfRWSNEbUKSUanh/5G5M5/Jad
	J2Hq3BBCCBmqX9S9FTzJYpoQm1zK9PECjkK0/1v94ZLwal2jPaQRPZI2+xKGXuuw4s8eipr07vM
	9JMOvw25R3v3Xt0ICghHpQo21ezxpiX1yUdTnwTMSeJ1O2i3/ajUwyYcbJ2rB9r4sMitmiJks63
	4i6w310cbHuPP4FfsW9HGAwKxJZHAVTGRjRvNEMkqh2Mr98BfnIQtuf23PA0/kF0QXOlhbZKsLW
	LTEGVp7gmnSbR28Am1vV/5bnZRuhuCnbrmsePYGApOa/eda6Jxpb4jd9A27/CMgO8Fjma4isVxB
	Js/AdZVTAKMOTxZn8la5IVoMIu+BNPS+EFijI9UoUwnY0vpCwOmqFN/BexPUtooPxCTo4XLWCYM
	TZRihPuaVHhHCrWuaR+5zPon6+jPh//XkGID7OjNxj2Rk9yrRC4zYbdKgubCVMwlfSg16PBepC7
	JAyX5koejinUjd+olNnoDNt0LRzG2/1anRkKB2pl+h2yky/aWUDRuC/SumvmjwLVh15wWZ4Ch+i
	k+92PpmgCZWUfqdDqxWqNio=
X-Received: by 2002:a05:7022:283:10b0:187:c940:21b9 with SMTP id a92af1059eb24-1b5fe8b9a4amr528048c88.30.1796772673641;
        Tue, 08 Dec 2026 15:31:13 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66d5c8sm1898030c88.8.2026.12.08.15.31.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:31:13 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-usb@vger.kernel.org
Cc: heikki.krogerus@linux.intel.com,
	gregkh@linuxfoundation.org,
	fanwu01@zju.edu.cn,
	huangwei@kylinos.cn,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 0/1] usb: typec: ucsi: acpi: fix use-after-free on remove
Date: Tue,  8 Dec 2026 20:31:08 -0300
Message-ID: <20261208233109.1134380-1-ivanrwcm25@gmail.com>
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
handler first is not enough either: ucsi_unregister() waits for
command completions that only the handler signals.

Clear UCSI_ENABLE_NTFY_CONNECTOR_CHANGE before unregister.
ucsi_connector_change() then returns without touching the connector
array, and command completions still run. The handler is removed
after unregister, which flushes kacpi_notify_wq, and only then is
the instance destroyed. The mutex is not held across
ucsi_unregister(): that wait is fulfilled by the handler, so holding
the lock there deadlocks.

Changes in v3:
  - Drop the quiescing boolean. ucsi->ntfy is the gate.
  - Take the mutex with guard() / scoped_guard().
  - Cut the comments.

v2: <20260903232121.271776-1-ivanrwcm25@gmail.com>

Iván Ezequiel Rodriguez (1):
  usb: typec: ucsi: acpi: fix use-after-free on remove

 drivers/usb/typec/ucsi/ucsi_acpi.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

-- 
2.43.0

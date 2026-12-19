Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655616;
	b=AWhHkGl5uJm9YdZlYD8A0rqJ1+MT67SCditXk1iXPdtsrX6Lf2IlLOUaK54GQ5CW4Kjo
	 JlnZ0BRJ83BDTHwOUNpLYfE4CuPkhe8m+DWBQs9VRILv4NVG7hpnSMt1UwXcpM+kkfvCd
	 vUeqXc8aXt9o0x/CRyki7314BsehOPEwvSiepvSfGFnw4XbQcEg7p/mIGBjIlTO5t0rrR
	 yMf2/MYNSEXigJNi6iIw+UA5Qj2OUwSKqAJlYfcRVO1n6g3ZjS26uCqwPYmGKq52yDP9T
	 1nZTYg24iKrDdIWaSwoi1G4pJuCdpsAWYj4S5hPvJ8FeiW0pWarbdIlTgLsMMKo8XCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LgltFQ8fWBCNsDTnvqOJkvjZrfuYstRMLgZ9+2S5V5k=;
	b=QY/pBxHkQQf3Ot5UwPrmMYrJOsH6anLpWsVjnEeZoAqila8SevfxGoy031RnSHpWHvB0
	 9LJS+40kDEnVjbQKDvfOMhFcSi8N18ovzGFk72YNMKAlIyP0J9jCOQ5mKET3mc9TSjBie
	 cZAAT7AuSv5uxl84zk4N+ydmzEdHJcGpvTxt3SMJHjFblJWWLn+QYU+GrAMSYP4+Sj9GH
	 REF6+k3tB/2JiNO+fNdAh4qqoUvw7ZLgXjeaXiPWRdr8sEPan2HRAGA0mMrw0YSrnN8ZA
	 6XtkVksxxOM+mr0S3ZvoBd8A244KKULoBTXgpUf0SMejVpyhr0d+caX9RfxBQbBgvAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYAZl0CJ;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24300606A32D
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 04:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24300606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYAZl0CJ
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3b3bbd46625so888909a91.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 20:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655615; x=1798260415; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LgltFQ8fWBCNsDTnvqOJkvjZrfuYstRMLgZ9+2S5V5k=;
        b=SYAZl0CJEV/T9K+8+6FUiL40n4RzZduHR/qAvQq3DVn7kl0lrocA65F0oNvSmHb9j9
         YuytvSSW7ln2znWtKiw60KFYDMXeV9hjWFFDnFaPyhbNbXAUQkIRE8c7hwDRV8XsKlod
         /NyD3WSVPcbkjVXPDQWAm7eInH28Lhm/29bvXyo3i7YOfVZmYnyOLgE8alM66wgrka0l
         LESHI3l34GbeJV8vJRlsbOLddqfR8huLd5HK+k9SKZ0kI3Pz4OlhrUSOezYbDvS/MinV
         0MF/uWGFcbLdX5CDs8h3acdOVt7Dr6jy0nES0W6nISFTqQA1ub86D77VM64Uh8K5owgx
         M2EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655615; x=1798260415;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LgltFQ8fWBCNsDTnvqOJkvjZrfuYstRMLgZ9+2S5V5k=;
        b=1S0ox61/ykXNT95xJcvU6ds3JmniXnki1qqWIqjXBJHKQB6iKoSJSAg5Pb8VTzGMO1
         35OdvCXFqp7VtT15pVytWMdC3IHkUqK7ORvGHcHVl3AjGHZIQxQ98G10djU/hMSToFpn
         G35txW7gEb3fq52sUDEqHscRvOaV5UazXAzX8xI5e6hxAjl1Cjfx1DMiIkdbbe6uLRdu
         Zu+TM9Uu/jfCmu8sw1Vl5En0U0vBj6hepJqPunVnQEeHYL0sJTq4He8zyCPdgUFSJkIF
         MoEvmzmcwtwo6cU972Mk7XkUu6CWvEfr8NKfzRHCwZbGR7d5YvLRq24wTf+UbaOM3dIX
         GRoQ==
X-Forwarded-Encrypted: i=1; AL+hErFg7l8VBrVdven65l0QpbX9Vise3SPlKYQMEm6+BlJVqnURIZS81Fgsubhj99xwpA56Zp02TC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqMVOE9OeCf0kjMQykscn8t3DMpFZf+AXsXDhzxA+PLCMj8Fqw
	BmBNQiQAKO7pJDwbEMbWcf3rZK42FaUxUM/mQBDeNbO8vRP7+vW23iRo
X-Gm-Gg: AZFdTZdz0i0RYDjggKbWKLC3Yzh0RZ4ZV2E26oVuYxpIsd/Le+oJ2yWlnK7Qf7WTn+m
	mvlnompULqtUD/1K5mKknJ2AlDOb2iy51Qjr/IX8nej930JTjr3ANDv0QFUqoi/HtN96KWicWsQ
	tnboUvv00/DzpzH1jXe83SjIptA0TiapYn595Gaj1m7zjeD7eESYnPuYWrICI1j3B/+yogubJpt
	L/x0p26nUTHyKFAd4dAoBQOENN46dZJgUD9mQpwnepdzTa5/doD9aeFP6lv5cJ/CP/w0ftcMGxD
	jdaY8S21FU/+I5cdmXoDmAOQMxPIc5/b8F0Cs1Hq+t+p2dh5HfBzpTucbDQ+CLhxEN+3l+r8GBB
	rMggRe/XsD0kRZkL+1g5ykErxEKd4umbXvoxiD3RQfkHJfKOhnnh6a4ifCrK6pRTLrvV9nRHTH2
	1Rr4r+Oa5vHWFbmBPjCua2OgnB6cyHcNDTk27VYlR+W15J15ELrwXlKOK2kVZBzrpg+XBc7Z96d
	ShhCXFN1z59InKtf4hUrqiwW+Dcjp5YUkqtgIBl+8bn/KbTXSS/WijDzPlVchmhw5PXA40ihS1y
	Fp9OrOwz59+KfuzV6O0wImVye8QC5ouxjVIJz5HQz/dYi6Kh6w2TFGxKCulcA6/PBwUIX0jUH7J
	ySzW4cw==
X-Received: by 2002:a17:90b:1c0a:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b9b35f1895mr635071a91.4.1797655615480;
        Fri, 18 Dec 2026 20:46:55 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c52b78fsm3518435a91.4.2026.12.18.20.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:46:54 -0800 (PST)
From: l1za0.sec@gmail.com
To: peterhuewe@gmx.de,
	jarkko@kernel.org
Cc: jgg@ziepe.ca,
	noodles@meta.com,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] tpm: flush space only for resource-managed commands
Date: Sat, 19 Dec 2026 12:46:43 +0800
Message-Id: <20261219044643.3921444-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

A failed command sent through /dev/tpm0 has no resource-managed space.
Flushing the chip work space in that case can invalidate sessions left
there by a previous /dev/tpmrm0 command.

Only flush the work space for a command that used a resource-managed
space.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: e3aaebcbb7c6 ("tpm: Clean up TPM space after command failure")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/char/tpm/tpm-dev-common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/char/tpm/tpm-dev-common.c b/drivers/char/tpm/tpm-dev-common.c
index ee91f45..5c12a11 100644
--- a/drivers/char/tpm/tpm-dev-common.c
+++ b/drivers/char/tpm/tpm-dev-common.c
@@ -50,7 +50,7 @@ static ssize_t tpm_dev_transmit(struct tpm_chip *chip, struct tpm_space *space,
 
 	if (!ret)
 		ret = tpm2_commit_space(chip, space, buf, &len);
-	else
+	else if (space)
 		tpm2_flush_space(chip);
 
 out_rc:
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0

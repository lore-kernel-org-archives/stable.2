Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636751;
	b=HVK9z+ybrjOCm7FdeX4XWjX6rJXNqPSdASozxFdOqgSX0bXyOnYSI1AqxNitVIkMSvVv
	 gu8wAqbVxt64Ra7/E9jNQd73at6x4rBREgiwhE+G3ddo64b3Bl/dr9qwCgpSzrr4IcYiq
	 Jqkse+IcVVgauwjUV72jt46T/ABPY7lb0skL+HkJOtyh6C0TOPjLTxWvOcHioELDeC6qL
	 Z6N8DpXdWDYqa6mTAOtztHOWJAydy4011NXGr7G+zquIIzwJuqWu/JhBLx41W7BT/oUQH
	 ImJ1AZBCl83B1NsWytN2Vawwd7NCPxvNz+0kdRfdnSSpHpsPLgSRP4tEwlBtl8u8H9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XqKzwAWTphmOiA+6xx0IR2qfHsMf1vzOPb/orGVhc1s=;
	b=LAvd0ju/6+Orybw4mXj8sFeruhNxX9o/FJWm0vIH0KJJYshr+vhSMsQ3F4csuokmi6AP
	 y7n5RepQlDv58g6xFTCPK2PJ3Fhq9g6RyA+e8s4T6TthOSjzQzOQY1Dt5sFNrqmlA61Yy
	 HGzUoYerDAuuiK4e7X9GeSQLRV26wwnzKVUfniVXzZshebPW0Mi7HUd+HZo8RUfdunBi2
	 4Kxh2nkOkjNR0jVBkj0EDvx2S11m8PmfqN8z6SHkfqksG2TO6xr3TcURuwXVNwRGaGo5Q
	 CQcG+bVbZPjQ2ql/JZbuO4e0N8yvE3KsNs0fCzNh9U3r5+5nHOxlkgcAsjet+OGKWUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDOg+LBx;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E557C606A685
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 13:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E557C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDOg+LBx
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f712c0186cso42043665ad.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 05:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636750; x=1799241550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XqKzwAWTphmOiA+6xx0IR2qfHsMf1vzOPb/orGVhc1s=;
        b=qDOg+LBxL6y7jQ/9gyYvrcfFtNtagymit6LZYKu1Dd4lsjz8xSXolLxajGGUp/nE6q
         uLm+GtdeHkJVWqHpSuUp/Qj0VrepUL2m9279Db+JVw2CtRTCSsx2vJ5xsLFMdOOhGUfU
         X2GdzUDU8cY3S1T/VrimTGprBccZUHgKNDYjUz9DuiMl5IoMM/+ptzUnyhqqisHCuf6k
         /pS7xFyHDZn1VGm0RV7PwP/SkyctBZjfnUiLS3llxKAQtjSUeSkO5g9o2fUsFL1BTLBI
         DrR4g6ww1iSnR9fuQHoG7utmXdQ4lNKCEBXHppiAR+GbNkqC7R/H2Q8oSu4N3eFIKD8m
         0Z8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636750; x=1799241550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XqKzwAWTphmOiA+6xx0IR2qfHsMf1vzOPb/orGVhc1s=;
        b=Q5Q4AI/Zjq8xKzuHD40T3Zx7xFgkmb4HVdaoUq/mXFAdd1EMjqBdSEHKUrULddeDq9
         t07UGR9x4YW3+sY6EgKQLl07DbW6F9/z9Ec41gBS2EtSf6UxSePAEAtVv1hPljjfhGfp
         72CS4BfgHRrzRE1xd/+ehGSw4T9V4UYk7hjFKFYwx0i/Z6zP3itYzY+V+n33nGL3qBfO
         BXptwgACxiPy3d9NegWnT3yZdSyhf6eaS9kt/KTq1TYYr9WJU5aG1gI3XHxg/m7et2Hz
         WIyRolxLNsQmRvsEd5jxwPxUkbkevWcqi4xWdO8rqCg6q/uoSIpITpOUy85bMWe+YomJ
         LJ+g==
X-Forwarded-Encrypted: i=1; AL+hErHKOQvV6PyjHsfGN0WDA02mEvScUTor6VBchZbN5OZeBVf85Sj+jQCvWlNwdoKMr48jCL2KUro=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6P1iYbf7YEKJB/ICCVv9UQjtnoWanSWzXJ7YnBEZsYYTelQX1
	+QpYURi7/AnHvnlQ8Cg/ZY/miqYhYJXeImeYO64JQu0mkHjbHXk6EWSLvPkqXz20
X-Gm-Gg: AZFdTZfaQpToV8vC+m4m7UFRTjNrvNNsJUoRCqZilhVpspnEywcWcgGNf88F1vzVpeU
	sLp3T1yadyy31BWmOAwHusJpq7rqXXQpMvAQmjQdH89ke60lMH0MYeFw902gODu77KcPzn9CKZ1
	5iJ4mLEeqE6iXaV/4b/oW52ghgUuqJCMHuVababDP4dVlLM1e32kWDhtDBQ2TrhNcAAcluc+JOl
	p+82YnTfx0OYY3/RXaXhECt2TTUw03omgp/sl4mA4Mi7QNS56RjnNAFt8ajEZUSeT7xXAj/3LjD
	7xlmRRIMNzQcIBz/7DNKP9K7LHA9Oc3CRuHer9sXAdd1BkddMFvSJ+p6cA53jNH0bjYH6OKzaJr
	TnnA1N0C4d8IMEVCWKQ4z79KDTyGVIZSO5fG9Mo4WtX/6+pelHAanQsb6XSN8JLuDeR+3wVbESo
	hHP2atN7uxrVqrxXlIFY/nREw6HfJ8d5e4msvcEL7zNL8Pxu3AqF3uZkWBp7AKQQKmuKcLYwv1M
	7G7oF7kbewXW6LZzP5Y8Ul7ErcXLUvZBEqzZpA/PYfUEoR8Zf/d7hI1+SP5NrkZyAcJt7jX49TS
	pL96S29YSFtDUps1+TeSwfeCmyZgbs5uFwE2TTJBC2C0fAP4ZJ2m1xKYsG2A0z/BJXYHBRSyOBN
	xc5Wwgc23UdwpAKlp/fd21Zjmc+aOn7Wxdq9GiIr+Gs5FEjYwegy7dP4WXVYOO3J0SBcDbAh49h
	gVsktkNG3KLOzP+7yumO+w14a1
X-Received: by 2002:a17:902:fc85:b0:2f7:62fa:c4ac with SMTP id d9443c01a7336-2f7722eb4ddmr247131585ad.41.1798636750022;
        Wed, 30 Dec 2026 05:19:10 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm221730825ad.72.2026.12.30.05.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:19:09 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	jarkko@kernel.org
Cc: paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/2] KEYS: limit the work done by nested keyring searches
Date: Wed, 30 Dec 2026 20:17:41 +0700
Message-ID: <20261230131743.1916-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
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

A search through nested keyrings has no limit on the total work, so an
unprivileged user can keep a CPU busy in the kernel for tens of seconds
with a single system call. Patch 1 adds a limit to the search. Patch 2
applies it to /proc/keys, which searches once per key with
key_serial_lock held.

Tested in a VM on top of ec4bfec84a86, also with PROVE_LOCKING and
PROVE_RCU. Finding a key six keyrings deep and in the last of 150 sibling
keyrings, searching for a missing key, refusing a cycle and listing nested
keys in /proc/keys work as before.

An AI assistant was used to find the problem and to write the patches, the
descriptions and the tests. A reproducer is available to the maintainers
on request.

v1 -> v2:
 - Rewrote the commit message.
 - Also count revoked keyrings, keyrings without search permission and
   the keys checked by an iterative search.
 - Share the limit between all keyrings searched by one call.
 - Do not hide -ELOOP behind -EAGAIN from another keyring.
 - New patch 2 for /proc/keys.

v1: https://lore.kernel.org/20261229164916.46379-1-ihopenre@gmail.com

Lee Seong Hyeon (2):
  KEYS: limit the number of links a nested keyring search looks at
  KEYS: limit the total search work while listing /proc/keys

 security/keys/internal.h     |  2 ++
 security/keys/keyring.c      | 15 +++++++++++++++
 security/keys/proc.c         |  9 ++++++++-
 security/keys/process_keys.c |  6 ++++++
 4 files changed, 31 insertions(+), 1 deletion(-)


base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0


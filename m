Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932660;
	b=KmIHvo5PI7Hv5e1awt2z0sFKi6w85Mtvnm4QN5RiKmP0IFzcO3IpJX2+GtHwzRbPnfQI
	 +QF3JBBtsww96eY9fGeCCSp7BKRcpVtyzfdulxrn8g/0aa83AimbCh77vosl6BanNjvlN
	 x2F+5lD2VGhMlc/BHHeyNftkkVa6FdxAL0r8SG/Yq4pCHNRcVu2HebMeAlIfuQ+2F5HDT
	 l8p8k+FoFwsAOpFmls33N+NOZEezpZFmGyhKlG0HyWV1yA1BBn11BmQEIj8MhANDxfmKW
	 QR5z6n8WP+pKASdlaR2a3lQ0NqauJBMFPuoFrENnsX9rzhbRsXXcJKNLVl4dDmZcL4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q4AIaTcp5uUmqDmRpgCRYdxUOcmSJMO0jrcoFSRqvtQ=;
	b=3FLdrunhVtscbbYanL8lWq1wmGljkLy2WrrOwSZpDBuS/HlKfWSc7y0RBeKgflQNQVHk
	 XLDn8kh7NDlqMYCjBgPGP6VcuI8PR11qf14/QrVyS3GvYu6uoRNkHXluL1cUjs5VfsW3b
	 h5AOqdu+QZ8tKJvS2Ea+OU2uNnKWfybUjeg/g38gTnJR3Vcnep9nLv1u7b6/9zokeTFr9
	 wgoax5oh/V4G1aZz/azy1lG9G8byfxKyDN1HGJ1etGGGbdAGV/Bi2haI7DS9Q/fksUG9o
	 rCRGbH6X+I5Xpfh7mVQnqnXAz4IVXqL9DdOx2HLwuuAdIENzokYHFM515FrfuWAcZTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UB9S0qUT;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6135F606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 09:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6135F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UB9S0qUT
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab58f2d41so1437959eec.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 01:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797932659; x=1798537459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q4AIaTcp5uUmqDmRpgCRYdxUOcmSJMO0jrcoFSRqvtQ=;
        b=UB9S0qUTAaBxzTYzH2VsvXbIV1EyOmHIjjqqrT2acQVff3TrCaru+shjXVpCggLY2L
         3bdaEGWoIj1JT4wa4UCORnRHhJhr+dv29UekFQ6nJGl7Ggdqww5juR5szatcklmuUhgQ
         DPnTvAv4eXBS5AF4J3Gx8I2pQ7Kb0JLHMBbgN+YeeHU8AsmLscUIgiUF+ZN/WDjFi+zX
         bUXGPl2iYZCZLqD1iQrJhXySJmVBxtUhm8MPgas3rVYEPkbxLXeOITtPqDMJDCpqa7WP
         CH0+HFXS55EYXjI6+TTWyF+/PuyGaxINH/M+01aN5aMYKbBaQe2sL+L4pX0A2JmBfGaN
         YN5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932659; x=1798537459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q4AIaTcp5uUmqDmRpgCRYdxUOcmSJMO0jrcoFSRqvtQ=;
        b=zVx2qZc68c52jz9DqZYOiPw5U2bquSQe9QyMQZ+gkeXl58aF50KIBpe8AqoibqG9Iz
         knpMtvWGtIceAyzPKm3IL2LMJZV/vvmwnKrGimTxXv+42bHY7uAgVbsXsfXvYBh41pyj
         yLHhMiYBG5boXykyl5oIUJ83GOus5uzCgY/nWX9VBuywjMOye6FJVowaOK3v0K1G/wT9
         rYn35e5UbpstDpd+iwVGpHuFFyAmTbX1B3umIxBr5z/4opTQBGParlF6JNrEsz60aVw+
         EkhBm4IN6Im2O2Cz72YrbHsC1oBXRT1qyObihIjTzuOOIPS5N3B/5tJSbWqiWiuz7rVJ
         gBZA==
X-Forwarded-Encrypted: i=1; AL+hErEiFbRTA5VWwRWbn9L0LQrqHH31CIW7KRqT/lm5beSKILXIZ2OVNcoT+dcjEG8HlgWbJ9BuOwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrbzdl22NwdjLQIKkoTilzJjgMsCXGPu//ASlr4tpmlBDWbe0U
	EHZIXqnPnaIZxkuCVl+CayT/LzrA/yBdO70tbs29aOp0sPeZ46jxOUiU
X-Gm-Gg: AZFdTZdPXLx6ADV+a3Zn4wStLGRdpt0G02dpyWnbj4LHyTQZQus0lHwYX+BymNDWsdt
	DqXT/Tzv4XgJex+e9rD7tFQ2iQVY8qu0Fgh3i3xQa88xZo/5opn/HvgOww90jkn7ruFKtltKITC
	5eEYD3osyu8vueBg2TsAn+JwzkSYdHk4W2wxVo8PNQpbLj5yXs277fGJMnDZd9roGFzf1zIBtUs
	a98CR44u5eAv/Sl6iKECkK2+R+k0M//tqL2E0lFmhSvWAO3niaPaRV27xR+7SaGrVHwviJbLco5
	XpO8hn6pcUPjfO/CzggtdEfCU2kpl5Xpb0pnmdCLaIdeXIj4FqkKeNn4pBT/eRKtPuv3hLOh5zJ
	3u7xajSFAEcLrb2Cvn5h1f5DvAaNuJmOkv7XSuxXghd3uunXQQGZ8FTTOei6ohI0XpbFHZxQufi
	II+d0sA0rHcV+ckA4M5bjWtq4V0EcGkLCBuQBwOe+ej5YZLs79fE60sseM1P3PBKn5AhGUyFK6L
	X/H+fyrbZP82g0hyp6MI/KJYprq4/yDi23Vn1uUbC/Gom/dCP2pW8ownXxfrhDnE6lTfU5Bm496
	iOoSmLXnJtLNSj5XIHovXkIpOpYh4Nrhqv0ebQt0yjimS4FvobTFbTlhg5/1K1dse4DYJ/H09Ba
	/ljwoc9Hl3IpcLXTclbxr2g+1E9D1ensu7vgB4HDyQ3SbhmQp5+vq
X-Received: by 2002:a05:693c:2211:10b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-38b2790ab01mr1400982eec.20.1797932659309;
        Tue, 22 Dec 2026 01:44:19 -0800 (PST)
Received: from greatness.localdomain ([117.205.38.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3927a5sm31113080eec.22.2026.12.22.01.44.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:44:18 -0800 (PST)
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
To: devnull+me.7xz.dev@kernel.org
Cc: hare@kernel.org,
	hare@suse.de,
	hch@lst.de,
	kbusch@kernel.org,
	kch@nvidia.com,
	linux-nvme@lists.infradead.org,
	me@7xz.dev,
	mykola@meshstor.io,
	sagi@grimberg.me,
	stable@vger.kernel.org,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>
Subject: Re: [PATCH] nvmet: check the TLS PSK identity against the Connect data
Date: Tue, 22 Dec 2026 09:44:00 +0000
Message-ID: <20261222094400.206089-1-soumyadipsaha1990@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221-nvmet-psk-identity-fix-v1-1-917fc58ced1d@7xz.dev>
References: <20261221-nvmet-psk-identity-fix-v1-1-917fc58ced1d@7xz.dev>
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

Tested in QEMU/virtme-ng on nvme-7.5 (aa83af9da4f6), with this patch on
top of "nvmet: tie I/O queues to the admin queue's authentication" v3.

Setup: one nvmet-tcp port requiring tls1.3 with two subsystems, each
allowed to a single host, both hosts' PSKs inserted into the .nvme
keyring, tlshd from ktls-utils 1.3.0, hosts connecting over 127.0.0.1.

Without the patch, a host that holds host-b's PSK can send a Connect with
host-a's NQN, gets a controller for subsys-a and reads its namespace:

  nvmet: Created nvm controller 1 for subsystem ...:subsys-a for NQN
    ...:host-a, TLS.

With the patch:
  - host-a with its own PSK -> subsys-a: connects, I/O works.
  - host-b with its own PSK -> subsys-b: connects, I/O works.
  - host-b's PSK claiming host-a -> subsys-a: rejected at Connect:

    nvmet: connect by host ...:host-a for subsystem ...:subsys-a: TLS PSK
      identity does not match

This exercises the nvmet_alloc_ctrl() check on the admin Connect. As you
noted, the nvmet_execute_io_connect() path is not reached in this test,
since the host is rejected at the admin Connect first; I did not find a
way to exercise the I/O-queue check independently either.

Tested-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>

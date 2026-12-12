Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086930;
	b=4MJRfNVNMBttLdIi53xxzCkEg2EclnYdF0pBId6sbyks39FeNlYcP+pZBLFJxyzUVcGl
	 P2APDbxpi+aGrN9So85TqApt8+Esr3IPulASFDLXv4V2/jP+NDlkSzIbze34JMM67OV67
	 Sfn93gwMb5jciEyBSKnXeok7oQJ8Jgh/vyVrn3NLjHe1SGrVxz+vukRaLdCMi3b7bRAxr
	 nMtFtSZ4ZR9GVlkRI0BAwVveFU5SM0nVIQ6/7w43TbosbgUxrOhzPND9jnK5UCL0xZXqU
	 GfYmTtdJIbNyYq/3QJXxi2FiOtCTC4ySY3B3327ghNqvv7/EI1CrqOQ9yJiO45TmZPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086930;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=gIl9uQb2vasWT9MTf+uB8zAs2QmqLxUwSF59pVHoC4I=;
	b=P6zvwqZ1N0zNGJ1ejwIk+ZMzErnNeyWFTUxHO70c1nprJ3c5WOzm+CuZ6rIwsnxO/4Bs
	 VW3dvR1H99AihU1L5xDTq7Sb3q8Qa6bo5iCtJJiJn4gBSJWs2YN92Xp4euMx0E84xHo3x
	 FP81w0T0zyTNx0mIirWwhiyGvGnc3CRcMHBp3vSFYfl+Ms0NEQLHp1D74K2GespKIwpJF
	 4YEtX+LxnoKHlM79KWQA6PXqha47ZS6An+rFXFTmgLLptGKuMSfxl/pG4KrzQBAg+MUck
	 xl3EWMM3zXJ07wOUCxZEHWPjBWtlgZk7p+pJ+Sk33sbLdqDjiyJucmORc1hMDX0MnMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="FrU/woIw";
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C01E2606A31D;
	Sat, 12 Dec 2026 14:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C01E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=FrU/woIw
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b04f0ef;
	Sat, 12 Dec 2026 22:48:43 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Daniel Scally <dan.scally@ideasonboard.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 0/2] media: mali-c55: assign the back-pointer before publishing the video nodes
Date: Sat, 12 Dec 2026 22:48:39 +0800
Message-ID: <20261212144843.3796806-1-yuanfuxie@stu.pku.edu.cn>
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
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26aba4c2403a1kunm5859d69d120593
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSk5OVh5PQkpDQ0kZHk1LGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=FrU/woIw/06Og3v36qpHJHef3J4tKlzEdT2l+qDWc2m4NyC4DgiOepwu/q/AIVuLhJJJBxo8lK/SyCGVOn//S234aZRt2QhLIInzQ3pJ7rsATlfEV4BiDBpiw0sPDsAyMkumY2zT2G1OFJbrqZdPw3erDSnd1XXEV0MqfUdVoE4=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=gIl9uQb2vasWT9MTf+uB8zAs2QmqLxUwSF59pVHoC4I=;
	h=date:mime-version:subject:message-id:from;

mali_c55_register_params() and mali_c55_register_stats() both publish a
video node with video_register_device() before storing the back-pointer
to struct mali_c55 in the node's private structure.  The character
device and its sysfs node become visible inside video_register_device(),
so a user that opens the new node in that window reaches buffer-prepare
or stream-on code paths that dereference the still-NULL pointer.

The two fixes are independent one-liners that move the assignment ahead
of the registration; they are sent together because they touch the same
probe path and share the maintainers.

Both were reproduced with KASAN+LOCKDEP debug kernels and
kprobe-widened windows: patch 1 on the shared v7.3 evidence kernel
(clk/reset stubs), patch 2 on a v7.4-rc6 debug kernel because the v7.3
tree lacks CONFIG_COMMON_CLK.  Reproducers are available on request.

Thanks,
Yuanfu Xie
yuanfuxie@stu.pku.edu.cn

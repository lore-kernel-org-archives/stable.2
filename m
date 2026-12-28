Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474470;
	b=km6qI9cTr2iWFV6pw+yT5xlAnIMyphfqx6zCCUE2BijJXVuFePAGz5YRh7Ir65h9Ot75
	 gQcFZsUu9pqdk9LDldYd80MllXQ01zIGGWsfhNd9wIr5tM/5k1s3jXuj0/8R/EX5zZwbo
	 I+Fa9b14NZH2GLnoYuWnL/oX5GKRmTk1TeC4i6cB9JMQQ+uTqEGxORNnn7RfvWEuxLnbZ
	 S98P6s0hTM5XT8BOBkahDiAOS4VarhyN6NYDqeQSauY5dtWhOWv+0+YdKbt/n1lujMn6+
	 S0+3fWP1sVQBOnhBc01UICqK3rwusww/K3ew8DzeERuOjKhu9t/SG93UIV1zGrmaQHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474470;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=goxfYqlDl0oG0jqDxfpk52vHgq/FBXtbThjv2OVXzX4=;
	b=Vcjz2DIz2FjHc9p4YBmnKiW7s/pwpafPOkGAm/Q+4Rh+dVUhQLc7Ekj8XlcCj6rzcM5I
	 5E2nIUIDscvOg5gRekvevJ0KgGu6eJ3aU58NLgJ41Id29SdBFEVbBlj7Jgxji+VwV8z53
	 Ts2gnBrIVrzzuDPOojebEmxL9Xl2o26bRSG5eZuTWdzUBbxB1VQk4nWjcHXmkodh/YBJT
	 07ilMwZVpRwXt7V3YK2FbDZ1RhmeyIGWeW3yvd9WOWxYXOJDxPdKR9+Er/67uZhpxoqHY
	 vCMWnIWTbDEh3pwAi98CPnOyDVCVzD9OJxwvtLBJysB8vyvxmv9iNgfAIULoRAtRdAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FKKDsxA6;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1011A606A31F;
	Mon, 28 Dec 2026 16:14:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1011A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FKKDsxA6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=goxfYqlDl0oG0jqDxfpk52vHgq/FBXtbThjv2OVXzX4=;
	b=FKKDsxA6HYYjC6l9uIhCZjgqp50Aheuv+PMRugztZW6nxyl0s7IYBRIuR1VWS4
	nHm1aReDOR1cviQjTf0flzGlf6IDaJ0WdtyPRCCmIufGb5T3/fjBJg6PGD67el9u
	Vb0TBv74P55f1+cz6mRmuihQBHIkmHhzBw7IJhsuPUOGc=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAHOX64ijJr4AsNOg--.3472S2;
	Tue, 29 Dec 2026 00:13:45 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	srini@kernel.org,
	david.rhodes@cirrus.com,
	rf@opensource.cirrus.com,
	linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/4] ASoC: qcom and codec fixes for SM8250/Y700
Date: Tue, 29 Dec 2026 00:13:43 +0800
Message-ID: <river-v2-03-audio-cover-20261228@163.com>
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
X-CM-TRANSID:PygvCgAHOX64ijJr4AsNOg--.3472S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUseHDDUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xo4PGsyirohFQAA3o

This is v2 of the River-authored series. v1 was missing
Signed-off-by and had checkpatch issues; v2 adds the
Signed-off-by, commit descriptions and checkpatch style fixes.
checkpatch --strict reports no errors, warnings or checks.
Please disregard v1.

This is a corrected series containing only patches authored by River Zhou.
The earlier mixed-author series was withdrawn.

ASoC: qcom and codec fixes for SM8250/Y700

Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.
---


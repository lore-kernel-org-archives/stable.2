Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598399;
	b=sIyRuohrKlEvnjLSmoaBNBg4kpkKRR/YwjY2BOj9zOMMBrdM5WaUDhfQi2Di+Y+0AXu6
	 etSI9sbN9+XJLLlNSnz+iQfVKoYicPeLrTf8E7ZOORHTCXN98bnV0CUwkRpQHFTBnMiXA
	 0dqBc3y6uRkm7Tj9Bs/dBDhNL0Pi1KMMX1ET66DPRkgsAWekv2g0YtNB1lpQJX90VXKMQ
	 A5p5zFo5dRVQhs7CJNWa8s+0ro7ro1NYM7llzSWdfYmoFAUN2hMNBhiDXh3vrD3f8lGKW
	 f0m0L1iVQx/flEkpU/UXHVjVY1UhlOiOunn4EDdCn5JWJsbF0n/ogFpmGr3E1MG3MrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LRDV3NntT5FaJDACde7hta54Dxk44tVIWn55cv8Q9YA=;
	b=exi/8seioaQDyxUVklVS0KR/pXDuImuOkltYMubZCnG70CRv1fX+QC1wslHyyJvhIhVN
	 +QGLg75OLOUtXVI/0iiFrB8CLIHM9qI3nUiIeVNZY/36tm08QPZmyaGVFuh5t2hmnT2x9
	 iT3A5bgapbFFwG6uhPNQfG6hCirxOtxn6p/p5iKYZbp7lpAz/RzF15oJ301FQK6P2Knqd
	 6T+UwfvqGiCR+VR5nDeBILlqsvqPnWB17pWcqdKNOiDHxN/O4YD+Qg0r+7GXKU3QtpyhB
	 OFmjyVwSkotf5Fe8ACJYaZfTovLkxoBQytRaSJxmvNxb4RiAvIiQuaVsGJoMLxtLD5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6Z4VL4H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1242606A684
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6Z4VL4H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A6131F00AE8;
	Fri, 18 Dec 2026 12:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598399;
	bh=LRDV3NntT5FaJDACde7hta54Dxk44tVIWn55cv8Q9YA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L6Z4VL4HWCNk0DXC+vIaqeB4dwjFFNpoW+Du3YuDLITzs4nLt2nuoIzRcYuhRbPCh
	 ryOcHSEClrYvQTbB7b8+rTcBcAidfsMbsjhxYs3upLTqjiidRbTjZlYAjTuay7nZwy
	 ihPtxrVnmnSNxkRHZEOJFHY9OM52LYXYQKF322KAjFUIG1gBM4CzKQAF89cRyj9qDJ
	 jA/cY3VUdksGtmgYo0D7v8YGPI3rUeVVh/mV2jbyu8XSoWsWkPNrvcjvVNhxZYpgCq
	 GeyDkluW1XAsd11RfWEpjOPS2TnOZMidq7uuUPURTKygjVSX6AqxcDn29hhgLUX+dC
	 vtQWVd9WWjFPA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Zakaria Belkadi <zakaria.belkadi@inria.fr>,
	Mike Christie <michael.christie@oracle.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Subject: Re: [PATCH 6.1.y] scsi: target: core: Reject emulated data-in commands with a data-out buffer
Date: Fri, 18 Dec 2026 07:52:34 -0500
Message-ID: <2026-12-17-1-daily-reply-0016@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216091027.247824-1-zakaria.belkadi@inria.fr>
References: <20261216091027.247824-1-zakaria.belkadi@inria.fr>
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

> [PATCH 6.1.y] scsi: target: core: Reject emulated data-in commands with a data-out buffer

Queued for 6.1, thanks.

-- 
Thanks,
Sasha

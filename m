Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366939;
	b=1z+1X58uv2a0oGSjQ7ZphL2OvqZ+b53KsARwPGabHfeSDYVZ4QE87c74URXbKY6H9Y20
	 L1jFBlsQn7wjizo8ge00TB1+1WHoXG/moMS0eJLUKiH8WdEBERVOEYuqCGLWJipQrhEQJ
	 YxPUEPWWj6e48ez0UJOXRo5LWNKqp1ujQJaG938f7AbgX1keSMDikqU0Vm4g9Ldv09jVc
	 fLUCKCzEotOw2bSbj8q2bdIPBX6QG+k7BJ203jUPcSxCJvwFXzxH4dXfUO/jOzixUWOqZ
	 ALXCvetMnlpXDLM16+kQsKe7oha6UxeV8qD8XRrM82A+L0XdGZTXs022fYgDHIopq9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366939;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WyZOmdPpU6e8vBk2AdyHE5WiKg27wwJMYYI9ihHPOI4=;
	b=aSPVu403f/lo4xQEDPHUjw6e3d0YvraxKPP+a6FOw6CbpLmj64rM4mnS/TrzpIZFodxt
	 NowNnoLnZ8SgrucLOupXVOb12vSVS/37zUCvrPfjJ9LL8sGgzoGU4PwHyTXcX33+Suo3R
	 9Jj3o/DDh3GxGuhKgPOdZaYUwFkdHtEaJd9l0JbiB7WaMErV+6rTRdHUOcgV3RDdM599G
	 b6lIDgV1UGXsl+kHhlGwskdn45lnCSViMz/PoxMfuHur82fj3i6ssGcn6UXsCmf+ThwR9
	 EJ4hu/QwS+w6iGavcLKvB+5Acj4vJLH/vhsVpR+yoZNo/A7faZbvZTUBW/zvsYZS7dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJjqBVXL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD43606A32D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJjqBVXL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC5631F0156C;
	Tue, 15 Dec 2026 20:35:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366939;
	bh=WyZOmdPpU6e8vBk2AdyHE5WiKg27wwJMYYI9ihHPOI4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GJjqBVXLTTKl6+sqbKjFlSeqNDdEa/4+yA1XHLuWdmb02Eee8njpFEojqE+Rc6i/c
	 O4eU1pQRrK+8DnJVxb11nac5oQw0qCk4mmkpLJCVAoaKg9GaK2V5hMGr16qBlapGWF
	 p9mLu2INFmYg+vgjK/aeetXn8nxUOvSjCNuUMKscjPCtsRS+QyBIjnCCrgi20FVS/m
	 BNc1CY7/nf04lY2w+1jH+Qca0hB+ziQp4KClpnJQLxbgMN1oNwXcqElAVsGfws/rdz
	 M4WaVp6B+AWTatSzjsyb1dsZF/vK15DMPoABBjysO1PPbrdfKVbBkcfS5l1sAR/QjF
	 JAO09KTJ4an0g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>,
	Xin Long <lucien.xin@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Mark Bundschuh <mkbund@amazon.com>
Subject: Re: [PATCH 6.1.y] sctp: validate cookie AUTH state before use
Date: Tue, 15 Dec 2026 15:35:20 -0500
Message-ID: <2026-12-15-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215005936.476323-1-mkbund@amazon.com>
References: <20261215005936.476323-1-mkbund@amazon.com>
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

> [PATCH 6.1.y] sctp: validate cookie AUTH state before use

Queued for 6.1, thanks.

-- 
Thanks,
Sasha

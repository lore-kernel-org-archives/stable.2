Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366954;
	b=iSVn0m3I74fNQxEnnXt/P+N/HX9jm9cN9x9kRGEixJoWftW+7imz9N+9J5xjVPh4UBsJ
	 hBBj4NZjaWR2vC/ls6y1e/xBpN0jKo1F/WvxEjc2s0ewjF7MwpajmcqdtgB/Y5pSQrTcA
	 s6PTLsj9nSvrjzF70lGQ5oILBFtazfIhwrx069/tAB1vLAFB1O2W01YfXrhuHg8A8QrtP
	 rcTEN16A2wXF117CZGd7rCpVrG2eb1ITb58bmHHUENmwWrhwwX5hts45eJAtSaE1ajLcm
	 ou0D2m2r2TVPrsXAT7+GWIgV99gGnFEA3w5i+6W7+MoMl86iTuI/J3Qtez+VqLtY1mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=T7GFYmE4ojvmXEyDbIg7coqX607PlxQMxe3+OY4hUDM=;
	b=RYIZcx4CiOOsfL8qmnpe9p3LCqS28DeZdS+MuNdUMzR9Qf1KfL6AXEfPhY4eDw9DHyCc
	 ulLMff5Otx3Npw7tlk5RKsdhR7YsnIL2nO4m+IGO3To0ngFbsuAuOv/iNF+BBE/wTwglN
	 Xl7ckLNRD0hUV5XbzoaRr8QqxuRoQ3hm6A5QXB6733j9hZikMLxmRVf1T0xVALmwEb54B
	 kgV4ROZOAWX2vn09RwJv1nE//zHh8nmT9IjTApCVCGP3Ah0ThqicWbpAMElkEdHxAH49q
	 nei8Ao49kLZnQVQAzCdYE1AJHYOd/8/w94XE4SJ/c0d8QwyO98lgGdLQXgGj8fSQF9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hC7iy0Q8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB960606A327
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hC7iy0Q8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1F71F00936;
	Tue, 15 Dec 2026 20:35:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366954;
	bh=T7GFYmE4ojvmXEyDbIg7coqX607PlxQMxe3+OY4hUDM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hC7iy0Q8BCHDQe8RuyOGd7FbehegIkm8gwq0xicKScTOzFH1MyzsWY2pDspWl3Tsv
	 6VdLEj+0VUzuXle8v5e+el9QFO1Sk3/Lu55Ck01/dPXfsE9MLohxaKySkRqv9sr/FL
	 zIiSLveYFocFK0XRExUoWe6zM51N6Fq1MKwmIcb6tlSUBFMEVT65s4zT27dyKGN67Y
	 cbHafRjLkIppfxIc/t6LPTVbY85rEqGLoFxLdtM+FCDPJZWPygrakKI7sMzA8JPyUE
	 3mMzhr8uVMEwro0aPl6tLoLHvvQV+UISuHSXm7ocAgViTu79sXxq63mCV+k75KjjQa
	 lJ9UXRTA41u2w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	njavali@marvell.com,
	mkp@kernel.org,
	Sashiko <sashiko-dev@google.com>,
	Laurence Oberman <loberman@redhat.com>
Subject: Re: [PATCH 6.1.y] scsi: qla2xxx: Take the port from ISP control/status
Date: Tue, 15 Dec 2026 15:35:32 -0500
Message-ID: <2026-12-15-1-daily-reply-0014@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215142918.2570568-1-loberman@redhat.com>
References: <20261215142918.2570568-1-loberman@redhat.com>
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

> [PATCH 6.1.y] scsi: qla2xxx: Take the port from ISP control/status

Queued for 6.1, thanks.

-- 
Thanks,
Sasha

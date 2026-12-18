Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598424;
	b=0Wq4lSYrMGFXvV70jFwqNoJ3fjSsjyat/RcW9u9h4soVTNTDFeCE95iq4VSP047TPi6C
	 PWx5h8D5B0etyysH7aHprE25U+56okt/rTKbk+WfGSDxgU9ko3LSMSmgG/5bmA64BTioQ
	 2atbLyl8MoXjty5spfbUsZOPck3F2szOt8UQVofefqJJnU3bJ46qik2NFSh7P/bXwmhg/
	 GSvm10YY3az6cjZzHk5qbjn1Xof1MjQM62dHQtRuAR4E4o1tpfRRtJN5VbRU0P/zlOTyC
	 hBoV1GbPUQhu5UnghozPVUilegnfngyKNQnDlxX9RT7ct6ffN0bfEWzhssLjDptXYUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598424;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7MDO/E3GwJRc2bOa9KstfdCbFzxluSV4Mb3oMV0E554=;
	b=y2SA865lFZ6hyKqtyKt1c1QRcfiF6FC6dbiUCL5MegIt23MeN6XopPaqYd/fUb6H9iOC
	 6TnvHkIaWGyD+0YQa1YFQ6+WgiLgEqkncz1p54LuecjPsX/62ywdgWXYUeOs5MZDYwf7u
	 5aYO7xM79bfhb39Wf3uihzvVb1k31HEu4RGNHCklq5B5zSmi39HbD5bcnevWtQWBdkrsC
	 j/ilfXRxmn1ZZuhwzD88LPbLHL0IWZdIml3BdGUf1Fr+IGED0cjZPNwJ6FPOFdKwDk3WT
	 9Rf/qO7nXfGVCFW3FhkTDRbchY4PzSKlWk6a/khcH4o+l7EC74f8imTAiYCsBXSY9kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGJaq0fW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE4C606A33F;
	Fri, 18 Dec 2026 12:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGJaq0fW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B599B1F000DA;
	Fri, 18 Dec 2026 12:53:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598424;
	bh=7MDO/E3GwJRc2bOa9KstfdCbFzxluSV4Mb3oMV0E554=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gGJaq0fWV9pdhVbwFqxfFOumi18NZtVtNTvzCjXqUEJ01OSCSi+lZvs0un/1MoNiX
	 52HiPhhICLOdbXQ3dx7CTFW4XEJ8CR6uVJsrEWuvTCQL1rwmswyhKVM2wmTVYzQCZP
	 UZmPA9tQWLN4ztxxNwepXkxD+YMCwXlciOBMNfTkcEqlf3/QXmmRcZxwjO2HLnluie
	 C3tHhcMYywD7FxsZ7FBxwmo100X/xd/QcEDjEV6cE/i+P2sRgs+yKP+WBwu3j3ZSMa
	 mhzNiFDNrOR3WEcu4uRb2rcKeR3YTVm5t304fjR9UxYQmLhp4bdLSQQjZa4ipdoOMa
	 3kYZ0spLJ7BBg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Mark Brown <broonie@kernel.org>,
	linux-samsung-soc@vger.kernel.org,
	Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Subject: Re: [PATCH 6.18.y] regulator: s2mps11: fix use-after-free in devm_of_regulator_put_matches()
Date: Fri, 18 Dec 2026 07:52:59 -0500
Message-ID: <2026-12-17-1-daily-reply-0041@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208173114.589411-1-jbt24@mails.tsinghua.edu.cn>
References: <20261208173114.589411-1-jbt24@mails.tsinghua.edu.cn>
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

> [PATCH 6.18.y] regulator: s2mps11: fix use-after-free in devm_of_regulator_put_matches()

Queued the 6.18, 6.12, 6.6 and 6.1 versions with André's Reviewed-by,
thanks.

-- 
Thanks,
Sasha

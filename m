Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749305;
	b=5UvuQh43QDEXrsaKH8v2CUNKlJl5UoWku9Jvah3Cgjy3iuNMJKd9MlKCw7JYCoD5tqNP
	 osCfPYQRGS5J7wPUTu5tugtzq4ToG9FkzmaDJAZUGIR7fznnMVwBcES35d4EHIrWBvYTw
	 Eel3zG4aGW2Lk5BiCTGlvzEu5qSBgSGsxWhpfSkyIZXPUoQUc6zagEnJJ5gXugf63LBUf
	 FdAjD9FLAL9lC0ZUCiy38JVEXP15qajiCzUk+R6KItCLrO5n4ZGmHUE1xXT3ABThE10QZ
	 ppUzzlFxJ5I3jW6jP98mJyRK8cYYoRM6QicH7yhZUgxEWlRawArKRwrav/COFb478tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749305;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mYzYIh997kkweh7FiLmrbKCvdk9AEvGkALwqSkZHxBA=;
	b=ZI+YPd7EtVYWd8VCX6n+ZlWeGRbrxk9pfNxxg61n36VhHtShc6sa5ScT8qh45fIM6Pcz
	 SG4dM3AXC2XpErtv/tr62axNqjw/7Fs0XIuUq4IvNRWWEvCwDOLMrqVnhNKjPjsxoo6n+
	 DiavMaosZKbt53+R9gS9NcrR1jdd32DKHFXqr8ebuEur+a1+UXUU54KsZ5ktmZYR0oeW7
	 kFqE2/oNuOJTB81U5gqCuNgZ7i1+22PZjv1PHUSB/rXQPjB7vhNRNtOCv1UsUYKXsRVM0
	 WZMBby1uqQ3zgr4vyh56+IBN6B/dPkxHAWA4ZuSyqpuB3eJ7AqV5tYpJTpTqMptW5Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VXZd/hDG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB04606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXZd/hDG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BF5A1F00936;
	Tue,  8 Dec 2026 17:01:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749305;
	bh=mYzYIh997kkweh7FiLmrbKCvdk9AEvGkALwqSkZHxBA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VXZd/hDGpX2elUNRYc8OBDmLxGOAGANJT9QKrAVaQkrer2B+xRyrQdrije3wE1dKr
	 UnM1ErtAfSDT6JDqakNFtzXdCWJrXoEuEpw2JlyzGaQRoNyKdwtH8Zm2QJZbC/gs2J
	 k3bYO659wcajoyqNwoBNjcECPP0s+hmo25H57TeyKfIdNLfGyKGgE4Jf1Mw//UR3Zu
	 nmG6TzquKgMTkf6fX0JAd3HxAlBQH/vCqHbcR+tOZOlY5CJJndiUa0PVFybhcWLbbk
	 arEc9uPE0Bk9j1BZTwa6aA16fNPojjcrZvioCeoP5upQ7Xrws12ezkerGaIZpWxGkB
	 JhxZzkER7X79g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Shung-Hsi Yu <shung-hsi.yu@suse.com>
Subject: Re: [PATCH stable 6.1 v2] Revert "selftests/bpf: Update tests for new ct zone opts for nf_conntrack kfuncs"
Date: Tue,  8 Dec 2026 12:01:16 -0500
Message-ID: <2026-12-08-1-daily-reply-0013@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208044628.55877-1-shung-hsi.yu@suse.com>
References: <20261208044628.55877-1-shung-hsi.yu@suse.com>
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

> Reverts 6.1.y commit 2af4d8146c6702f579178094ba44e160790438d7 to fix the
> failure.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha

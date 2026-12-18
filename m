Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598414;
	b=HKhDbcByMYOnqTMpMf8Qyrxt2BUm8AutzuUE/n2jIX2iQ5VW7WDOeVnSBgaggJ4RoMWW
	 GSo4+rtgEyn+93nErGqo9EbXvgtymwb3++gews18gRFonCiWVII7rBE5SDUy7uEd1dAy/
	 28al8wyZPAJg88raE/oOGjNZbc+qDNIpyXVr4lqspjdegkSy+M8RSvYsoN14pDeGaGvBT
	 jNf1+LFmTgSb33Qf8r/2IfaCCAfpR9I2n37PIaftgQish2821GatNzsxN9jxK1qqdnrU3
	 Ud2LCpHIFdmN7Fknp58MhMy43ZlTaYodORZuHblDAh1A6r5j1EOmKgXVqfCepiQHsmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598414;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5ZmcujDp+UI6klxDOMbTPiUl+hEzkCij9fGQDXC/ek0=;
	b=ss647j54Vn+voHLGkwn2z15D1bMJbTXTtk8n/kFqGhRKu6i4xsWJWEgptf5XaVmhL+dx
	 VQdDLiV4j/88D055HkpZ6/IXo0B0JE8kAo0pFQzAqLzYsmvled6uLcfabsEBPh2t3dPo4
	 gC+kLTqaDGeN6oXXg3n1duL+nT3roB7TUeL4jPZsXhd/FtohdIMiJiTOdvV4pNZ8O9261
	 Ppd/DDK6vh8G68d4dnkGjOElvVdYaOavKTpe57skcVA8m6qg398e6LYURVv+LzA9NoXfx
	 XZ7p2SQqgHQk51tQVCWyVX02qLWbN79w+xVGOnrsRoMYxxeHztxKVWG5htghokhiqog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2xqy8W8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA63D606A692
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2xqy8W8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F33C1F00AEC;
	Fri, 18 Dec 2026 12:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598413;
	bh=5ZmcujDp+UI6klxDOMbTPiUl+hEzkCij9fGQDXC/ek0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D2xqy8W8Umrfzl3xzIaybifWdBYH157a9jSIYdx7VKLbGShfkEsQOsyCRnxeX2cfJ
	 Jp+UZ9BaITkQuoYnEx9YUeRM0g8EZUSP+pW5TyNqAT6w+U27NYduN6q7VoymSWk+/E
	 NXkTddVDBfOUX+PYfkcgHjU6UnR6+oqKTMtPxWCEd6ChJjkmVSJ/UvqGNG2biCZpCP
	 ebMkeZBStFr49R3n8Jms7O8uoQlbzuezqU+xBCKSWGl5zwZk6ZVz1/aQFE0pztt9m6
	 kAg8MxXqDp+dAHMncVUn5h3xR2oGpaZF+7tEg1khsfbGM9EYJmN3fe1Q80Gw2oFlR2
	 SAoBl96d7WCkw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Aveline Noir <jm5905938@gmail.com>
Subject: Re: [PATCH 6.12.y] drm/amdkfd: preserve the byte address when removing retry faults
Date: Fri, 18 Dec 2026 07:52:48 -0500
Message-ID: <2026-12-17-1-daily-reply-0030@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216-drm-amdkfd-retry-6-12-v1-1-4fff6a3604a7@gmail.com>
References: <20261216-drm-amdkfd-retry-6-12-v1-1-4fff6a3604a7@gmail.com>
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

> [PATCH 6.12.y] drm/amdkfd: preserve the byte address when removing retry faults

Queued for 6.12, thanks.

-- 
Thanks,
Sasha

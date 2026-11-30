Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055934;
	b=2l4hO9NOtwwMapSSMuBzbELyS54i9C0aNJjP+h8gk9oY91W2iUqP54MtA2Wc2+AzGVLx
	 CCJoPANOdUhndvnlRUVBuxwo4azkd2CinDSpR3QrEb8vW/AVaJKzq8//8Pfy2NmMm7ZQd
	 zROWdTnEeBmQMVUDrzor1JefxAMcvZa+CIn7n3EPz333/3+A5cl4YfLxW11S4EzQO3pXB
	 jDI2v2h2YKwzFZcj9zLuonlbNr2ZFhMIGaB5sGnLRnarFb3/GMrzffD0rpkcDdpZI2ZOB
	 XK/YVynB6QwQReJoO5lT3blKZmutQ7ZR1DIXAh0QXhSQDX+fsvB2GyaCgdBE455Mb6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055934;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=Kos/EQQFoDPJlZg/muadquxlVhCpuZhYnPKQUcHVzZ0=;
	b=oX0K66Ej4Ec/Vme2qRxbBSlssrGMF6bGeG1RcueA6X0zY6wGH8ZyJDJNZD4moT8ey5wM
	 2e1GoE3y2MZW1yyMqX+ZOY4S7tFprThdzy1IaCxLZBpMwlxShWbOqdPKknnry6/9FeiHX
	 gMEO65XCVt8XxBRpBri0MMYu8dPxEM7YllyPP9Ean0pWBi/O9SUvrFx+egVns7jX9wfbC
	 ttp1U+cqjOa8Y4N5G7ePHQulEaCXHZ4nU4ZsTyKWOs9ll+zQqvEnu9EmTjs7CpCqpEss0
	 /30IaoA0W9XNikQdlRyXGsvkemEk1VPxvNCzqnR0uY+AzFITvR1CubjwuESGP8Izt4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXXjyHxE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36387606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXXjyHxE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99C9B1F00898;
	Mon, 30 Nov 2026 16:25:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055933;
	bh=Kos/EQQFoDPJlZg/muadquxlVhCpuZhYnPKQUcHVzZ0=;
	h=Date:To:Cc:From:Subject;
	b=hXXjyHxEKuWLUj59gvCpMyj2wiFRb09PTJhT+1GMmnmoiH+KPuqkJeRTU7+0jowlF
	 uPFT0WSYJqdc4G5A33LFjy0zbXWwU2piUTPW0VQGaz/L5oHF/+nst+qUD7WTyAwcy0
	 Lxbka8xG75zOks0WB7vZxpXRqQHSaEWjoH+NlxwBJDOvqjDxYIR9ImDAsdVWwT6xtZ
	 4sLH/rCx1cKLInbZRflbIIR18yV2i5z/8qUx+lgFG0NuFW6cITU3U13XRGspObmmFG
	 saYDcC5kebKx1LJvQlj6iXwNfA6jA88lS9C4huJkpHExix1ZpMrfWBTnxeP5w/3fG2
	 eIV2NDxXhR9TQ==
Message-ID: <3830d260-fc55-416d-9a61-c70d4ee1e271@kernel.org>
Date: Mon, 30 Nov 2026 10:25:31 -0600
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: stable@vger.kernel.org
Cc: "Lin, Leo" <Leo.Lin@amd.com>, "Gong, Richard" <Richard.Gong@amd.com>
From: Mario Limonciello <superm1@kernel.org>
Subject: Backport TPM fix
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

This TPM fix from 7.4 should be backported to the stable trees.

commit 313acd594a799 ("tpm: Call cmd_ready/go_idle for each command 
transmission")

Please bring to 7.3.y and 6.18.y.

Thanks!

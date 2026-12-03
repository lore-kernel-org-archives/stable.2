Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305680;
	b=HUd3s8Bi1LiAPRyUxb22bZR/4aN46nZZB4Jpe9SpVLuu5dk5mNmzKZPWT1SZ8ew1tXiI
	 mYhyKP6Un0/SzZvAr37cQDhwcaEoEl9xg7/mkfJivJIvIjhVBv117/KIjuHEG4q2YYjsj
	 uzR6/7mNvyWivDftWWqvWIK6YnP4Q18S5MZt92rPAI8Hczvd1pPi63ahuayKFJp3nf+gT
	 P6ViEkzmyRg52IZ6qDCMe88zNl3cVh7nVWfmXUPjRcwC+DVV7kLrXYnYEID9Bzr/0Q7LP
	 4zmVumQBQ+v537LkeGyqmpCs1JdnpSYlccpe4jBN+762HHoYyA/ZI7oNOu1SDiLmhjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305680;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=04cfvy2dI1Ecce8pm/OB4jwFKEBqip4SFw4Q1QN2j64=;
	b=qIlz+R7mBB5vl10ck4Sd5VIoMH2f65NcYZ51VrvTIJ0S1p+DoijnaeBipAsTwTG0B71m
	 gCjUCEc6l0hCW4s1ap7z1Fv5yM6DggdWLpVxaS7NcZ/qu/qYgfoYFNpK4FlE3+nvOAHVL
	 Clln1NjaHKy35Nv9FNPGih63cCW6bZtxD72bLUK7TXGal+wNrlvr+XY4rt75dvwyyZ4Ra
	 5C+LAA8b1HxpopO402nevujAyoXVLaEmIUFCjhwDQmIvO/nu5lRZ5F/OLBMS0pz/IG03c
	 b3nvwmIYBOWLtzLa4qkTuxWdqKxZroQt1AJspoaGcVRuSmoUz142x5jIHtnvJQDC3CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3F7x4YB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B23606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3F7x4YB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D40471F000C1;
	Thu,  3 Dec 2026 13:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305679;
	bh=04cfvy2dI1Ecce8pm/OB4jwFKEBqip4SFw4Q1QN2j64=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i3F7x4YByXzRz2OJ+OX/JvEwNSesczxUHEEilqIvle5fEE2esDMW8Tcs5uUm2nziq
	 STBDi0KLM7NKWsh8h+40MQgCg6oFj5BLXvd9lxtFTNNuM+NdPtK0SxZ0TIZdAqLidA
	 9o+WTjV26ZuykryEI/KLuL74vL/UK3483aGFYhCmC56erAOBOh/gw7Fh2Kw1PyfXC2
	 8h7kify24EM29qBfskpcUP2QaUznJU/UrmTkCaxx/6jhdJ4LE/0CA7VEhhIsmcwDV/
	 eESpeCNrf3AHG51tahoYNxCnT3zy7go5qMVXjn0NkR6U3hfL+MtqSuDRxm3R5oCLBM
	 DG3iI6Q16whQA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Kent Overstreet <kent.overstreet@linux.dev>,
	Borislav Petkov <bp@alien8.de>
Subject: Re: [PATCH 6.18.y] x86/rust: use `-Zindirect-branch-cs-prefix` for RETPOLINE builds
Date: Thu,  3 Dec 2026 08:47:33 -0500
Message-ID: <2026-12-03-1-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202162230.20170-1-ojeda@kernel.org>
References: <20261202162230.20170-1-ojeda@kernel.org>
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

> However, Rust code does not get the prefix, e.g. for a
> `CONFIG_MITIGATION_RETPOLINE=y` build:

Queued for 7.3 and 6.18, thanks.

-- 
Thanks,
Sasha

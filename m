Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598396;
	b=rUrV5WM85SAmd+JgcyNlBsYR1aqhR81kGitex26Fe9bwPfV6V9KhCzjL88mkZHl1k0Ax
	 zGhyx6NdiDJWn3VS+BeDOGLWWC2ziehrvebLQhgge5Dp+NVDRjNKjrNbJYtW+ZGIHxT7U
	 s+j0CfVw8LNV0bfwHLDhBcRrFW0j2ZuxAN9C5gDBaO2SlMJYzsd+KHTjG0R3CEmc2Qyk1
	 q7Il8hBU74MqTcooxLoebUaETelRr33e7CD1zLCioPhmvDV1ljpfZ8d+oETND1grbvTo/
	 T4iUvK4ycD3znHamSzCxN/VbnoRtu8So6WuauUIk+5Pi+5VQTxYGVD03VGes8UBh76A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598396;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UEPeYr24/hp7d7dcsU1GfDciintbnzMU7C1ahmUu5aU=;
	b=ogRtKrb/BwLXM8C6POlEUb0T240njizWNIS8APOziHQIN7Zl672WAqzle9KI9R/hgsBN
	 tmrOXu9E8NPfPkvO3B1hCl0ydSQNtxeL8nXD/OBl4mpMV2OIoO5rRjux1u4PhMUHfS80i
	 hIj5LF7fqwSwnctz73FgBNEEOmHYHbqeVjofkvEkQDYrgZnWiHFVqmAdxSj5peJxDxlhw
	 vpHrIRry+aanDPWVgXAAixjkwhylZU9oPJQamp7zJDCOkk0QZvFU3cMXE8U4K39vZ5moV
	 LJfmYj3pHejm+Ml36y5kqjw1fVZBio6JXTii2zHomsXQ9yH0TEN+eCIl3OObjxF3zQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqltFMk1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA5660A2612
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqltFMk1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D7791F000E8;
	Fri, 18 Dec 2026 12:53:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598396;
	bh=UEPeYr24/hp7d7dcsU1GfDciintbnzMU7C1ahmUu5aU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PqltFMk17NSlxovaq9M4x8YgmmR8sjEFWzIjzL6Jcs7meHBnIMDIJfSu+FcJsUFft
	 YiWPzGXa74c3KPY9OBS+n/lOpYXfEjWhnOSWfAAdnq8K26IXuXPUg83+FoAgCS4P0f
	 COWEVtCh87OWxXni2KI6cbYki1vctZHpTuLuVhfczEIVC2WN9HKQdoXsxcBcFGW9ut
	 Ny1dKyHm8fX82ZJImyNC0U6cLwLBSLa5qmF/EK/XBLcoIZgnrm9W+6zBWrnM8yEIcs
	 35yy3WO2VCmmJO4LgUEeIV8l6HxWcplM2kSpqDVDSjE0u/JseUjMpH3+61JKgi/MlG
	 60xbd8XZuBYlg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Mark Bundschuh <mkbund@amazon.com>
Subject: Re: [PATCH 6.1.y] fuse: fix possible UAF in fuse_direntplus_link()
Date: Fri, 18 Dec 2026 07:52:30 -0500
Message-ID: <2026-12-17-1-daily-reply-0012@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215215702.850553-1-mkbund@amazon.com>
References: <20261215215702.850553-1-mkbund@amazon.com>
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

> [PATCH 6.1.y] fuse: fix possible UAF in fuse_direntplus_link()

Queued for 6.1, thanks.

-- 
Thanks,
Sasha

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749315;
	b=hrT14FAHACQcqgBUub0wtN8XmXkDByUgkQy3Lb8fLwtI2z+faDooAPD48gOYbvIVtwR7
	 cyA750pfb5C3n9E7/9xM3xax7Ml+tWODstqcnc3O8u15SXAUaUYM83cLB+xOa3woetoyn
	 ln7h/IGm9SjBnhEp0Ue3oB6FbyothY8Fb3/2lI3VRWaA6YLnY0QdowqtXwEkFqiD8SL8L
	 K4T8khsINXIB4qNNaJcvT4Rw6mD+CNCOus9gyg1jwDklvm3h819l4jwWZqoyE8ozXyLbo
	 6t+PqsFkMTH2IIKiJV1zKFbNI2CX7HDK31X/1EGIHBme0BmMWcgBN1+2eR0CrXcsKrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749315;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=13va+As36AExkp+MVH7j9bNY5o7ncI6YKFElreA0YQQ=;
	b=x6D340Jc+MJS4/7Tbr3Dz8h+4FYOo2s7EI7hEME/ptuqugH66KvTXAOJ6+/gC77era/n
	 LxfOB8phDekrL0nTTveKOCo2pSu7pUppnZKlk9OKFF3wCs4uvvmVS7bG3Kc5LpOMV3Reu
	 BTnoKTRlN2GtKSi7DmCfsNhQbzfpZb0mVNo/jWaMQEQ9oJ83ZW4Ou2/fy8jl9JwVDahQG
	 U1Dbn3MIdI1fp9r80YiPx1TF/xYNB2uhiH9Fl8DbhZBgsG7aDNZDak21OAX0PdyRcsONo
	 4qVNH58U15N19qcnxsiQKla+z+ZtuvNYTvWHbUVxiglYocRVEB9AQhggd608GkQan7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QcNAvi/U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A892F606A33A
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcNAvi/U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F13101F00A06;
	Tue,  8 Dec 2026 17:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749315;
	bh=13va+As36AExkp+MVH7j9bNY5o7ncI6YKFElreA0YQQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QcNAvi/UtjhhACZFSkD9C5MAfreSizbp62+Kx+GXsOptAj5cjTyZNwL0ZNXuPOzZk
	 bHWgzx1m2e+CKBeiUJqID3rLbscbtm92KAHLNX5uSIM2k5i254MtNZzg/PsKxU4vU7
	 mS1mYG47+MIxjqM0IwyjXREsS5D7W/93dxVTksrndBdHhiZzQ/DFNxIPPc684y0lqW
	 uqv9g4Ar3nSEr4pVhc29K06qZEy1ZzQ+Xf2Wb/5sTi7yLOD1eIIGTeKTiWfAJzukQx
	 egvqc2WoKGQzq5fQsEswOjgkyXNpM2eNR8lPfRTKdcy56vmQrt0dTqfkUFk9KLiJeC
	 FDcHgIZFCV0pw==
From: Sasha Levin <sashal@kernel.org>
To: gregkh@linuxfoundation.org
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	Ibrahim Zain <zeroxjacks@gmail.com>
Subject: Re: [PATCH] HID: logitech-hidpp: request stable backport of e606d8329be1
Date: Tue,  8 Dec 2026 12:01:25 -0500
Message-ID: <2026-12-08-1-daily-reply-0022@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179660737459.37219.11969578786527599502@gmail.com>
References: <179660737459.37219.11969578786527599502@gmail.com>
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

> Backports for both series are attached, compile-tested against the tips:

Queued for 6.12, 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha

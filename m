Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105737;
	b=is333XkdnlwSSxjNkS8aQhWBbLXN1hisJCCLZx2M7IV8krs9VGKWdJMFfzlMoI+xjAHV
	 OJEZavE4F5KP4TpqIGZPsLBsa2L0mfFbnfYG1HLCUxQxc8Yp164QDJdaFHJgWya7DLH/s
	 JZKeFx7Ctsl8JDsFBBT4Gk+29KZUT91wFpKX3bY4UULMIse63Bpn77Nn85a5apqYVQalO
	 sXYTS04xZT0J1bvoMg0dfNfFAjRQ2l1UQ7fBJbD3rbf5VNGjjqppjY7V1Y1tAcsQmeXoP
	 W9Bk2AV1neMnIkCAw4R6nZZHOujxJhb3mPv3hutrbwrl4p9fBuKg3UxOUczV64x2QoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105737;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qEI4B7xLtSm1OWmSO0ceTpBAoKjTVlNwQbIrtKhjo6I=;
	b=MsxVpe+o/XHIRo/bdTr7bd8A65NNOMDjheQnFerTD39cRSj/4eF3vGUNX5fSsMqCO7qY
	 CkeVfA8tftdv2Dy5zUQ+UEq4n2grD0NuWFp4vqFKJUNYjTVrsQ0S1LmEovQPs97Ywe5UB
	 HX/yFK3jh+Ek8Ui2sfLmRG6imC5okEmGAdtLSJAk93Haw/mUzJI5l67mX2pK2lie1JGhX
	 BKWni3Qylpg0oI1sITc/kA81CXgwvqiPTsBeb6Tigma5fGoVcysy5uu28232pa7Kg0qYH
	 vS6b7OLt045qrC/UzWdFqjciaW242eonKrTeiBkFkcIh68GbvXrGxF/dcL/JdYve8pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNi+sVvl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259D5606A338;
	Sat, 12 Dec 2026 20:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNi+sVvl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A6021F01566;
	Sat, 12 Dec 2026 20:02:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105736;
	bh=qEI4B7xLtSm1OWmSO0ceTpBAoKjTVlNwQbIrtKhjo6I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MNi+sVvl70qyA1M3q4sy/vqtkWAOLuv5C6yGQ00wn1GXMBfw9w4mOiI5EEK22kczl
	 xBXYeh5q0mQgxxhCqDhDDGynOpLkfyM6GqIllOXpBvtr35lb8SBB7WTzHjqKJU7PE6
	 Vv2I94zpECDJpK7kDZRT5ulbDiEsn/SHJh/38m+M0gf4OlzKBfH/xoibhtCV1g0z/t
	 Q8IvjDTmn+BrrwKrwtqN0XAZFhEssSZZIlXMPDlGWdAI3MQztKoEN+Hi0+HHduHIMB
	 RqWxZ69qMidUbxuVRiX6EXf/G15QIj8S17cMO761e3Ll6eSJ31nXzCP6l1uzQttZ8q
	 APLux0IYYm4ig==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Johannes Berg <johannes.berg@intel.com>,
	Yuchao Zhang <ndaugoing@gmail.com>,
	linux-wireless@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.12.y 0/3] Three wireless fixes for 6.12.y
Date: Sat, 12 Dec 2026 15:01:50 -0500
Message-ID: <2026-12-12-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212-wifi-612-v1-0-25650eef67bf@certik.com>
References: <20261212-wifi-612-v1-0-25650eef67bf@certik.com>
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

> These fix CVE-2026-98829 and CVE-2026-98424. Patch 1 drops a reassembled
> fragment chain whose total length would overflow extra_len. Patches 2
> and 3 undo a wiphy network namespace switch when renaming fails, and
> move a wiphy out of a dying namespace even if one of its interfaces
> can't follow.

Queued for 6.12, thanks. For 2 and 3 I took the upstream commits as they are,
together with eeee52cfd1d6 ("wifi: cfg80211: restore netns_immutable on
failures"), which patch 2 had folded in.

-- 
Thanks,
Sasha

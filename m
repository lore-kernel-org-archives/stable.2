Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598413;
	b=MTAzFeuLZBB2w3k9lci9l9GKnspeG/tADGjznn0fnGj9UlZrhamWyIj0gX4oX73r95TX
	 upPW9XecXns862S0nOVmg+R9iYbZ84W+5UroD6/KjVPpmh37GuxuYDZii3N0JudYumtyP
	 J1AXaPjJ78BxuBoXRQSozrR+APDrlwJXY+ITJS446nKhDMBUT38hgTgco/yq+CfUZsmF+
	 gxWIsvA3/auzWnDuy8zk1h7Xe9LRo8VM1BUrEemx8akvv9JmxnKAq3lOajqAfXbg9lfIi
	 u/Y39goAqiF2aLBKrhD9B/X5TyQqX6AnwPXXW2TVM/shgSBdQcKo7BlJOvadFbs1XRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JBkl4hq8z/r9Ttb/94NhA6nqQWhFRLLd6W17Q+Gv/AM=;
	b=KcN+Ocj2brNVzeA4ZKrEiH8WojAbXEubvPiOOgnNKMGBeVrXE/BJ+KH5ZHVNilACcrgh
	 7Tb5qQmBbtKjFqB2hh3bn0vQwnATNFs4Qz05drgAJ+X1B1RKlpwuoQ+v4ZzjUk/vZPX2s
	 2tWOHRcN5Qxjttfis29P3j7WVaEOOsw92M8pO9X8adCSsuW12YjpEgFcRwb5HZk8I/DqZ
	 BZTReUveUt9jeDoOMM2/RLQ58HpxrybIrwreXtGzWWd1ltUSJSC/gui2hDyCRgRsSEtsd
	 vxjFm3jLOh1D21jkMYQg99DxZvJxvY5qCA/eNZVSar9YS+n2kKd75fdQ5cUPb8vFGnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pvd27IS+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40E160A2610
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pvd27IS+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A94F1F00AEB;
	Fri, 18 Dec 2026 12:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598412;
	bh=JBkl4hq8z/r9Ttb/94NhA6nqQWhFRLLd6W17Q+Gv/AM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pvd27IS+99JkDl0IOL43Kvm6ijvmQVNdElWVYRln5bHODZCTQ5RLDjHwAGHjhkEIW
	 qXBthgyumKA/ePph8M8TVOX49XCQMl3LvuvvCM+0wLHiD8rL/Ub/IdQx28sGjaVomM
	 +YGg1iVEIKuwz/DZadIMMrDOglbRh8Rb6RuwaKBVxLTFP3x3M6IojpeixB8SV9RcTC
	 HqxtMEk1Yzz94jEH4o8rTGYjyhWwJZMXjbXIGK/d4PCl7yoTLw2Q0EJ2hCT+ha7Jg8
	 NCeTFfBvlyMoe2Mbc9X4ByeXufcc0qBnnXT/FnLglabRkqnJ81YmmZWHKnzRlsaj5J
	 lumUI7/kA38mQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Frederik Schwan <freswa@archlinux.org>,
	Ronald Rechenmacher <ron@fnal.gov>,
	Imre Deak <imre.deak@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: Re: [PATCH 6.1.y] drm/i915/dp: Fix source PHY updates for UHBR links with LTTPRs
Date: Fri, 18 Dec 2026 07:52:47 -0500
Message-ID: <2026-12-17-1-daily-reply-0029@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215160306.201098-1-freswa@archlinux.org>
References: <20261215160306.201098-1-freswa@archlinux.org>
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

> [PATCH 6.1.y] drm/i915/dp: Fix source PHY updates for UHBR links with LTTPRs

Queued for 6.1, thanks.

-- 
Thanks,
Sasha

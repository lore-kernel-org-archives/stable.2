Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733129;
	b=yhk+vYqABGgb0nf5OYf/q91Ph+hpPPl3b/YCyIc7EuQT57/lsGCqvhVaKKx6qMZ/Kzu6
	 mZiYbRQ6y68KUwoDCDHhKDG1S69p52dfryoagfVeI2FcENHQegNwNxXVmDSR4mq+FLNCw
	 FkXLyp47ABRdx/EgrZkrEByTzSoGyw5Kvi2xOr6/KuOU4is6geg3x3IxJVjWwNryTusiP
	 u/Jz+u2w3Fic8SLr3l46bTkpamwWo22ZNlWqtYIWqCMqF6gTwu6RN9dEOCqjSbmKtS1Jx
	 kmoLt5eDggcB4gjAI1GjTH+QlpXAzQDtalgYXilnKbwfxzNaw6yZ7U/FIYJHvnHDjgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733129;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=X3sB017+GQAOCkh0W+37EDBbs5qfXPNr5ExiGQbZvTM=;
	b=as6QCsjn91iJriEOnKujTF3peNAWY8BkT+u+YMRaYIvtZ4uLmeR4zk5vMIFW48T3PEJA
	 6rq0/+qzMXLFnB0UuoFsWVvP2FjUOXNMF5XIaE2LFai0jUZx3k33oMnd5jUSzpLPHZ+AX
	 91bSt6AerL5F2niNLcX0rSlLdIMtd69nvjajJ25dEwVsWvnGmaRAPmey0J+Zr+P/oMOLA
	 CDiNSg5fo9rMQvqW+g2ch1Luu/JKlrJVvbJvn9MOaV4OtrwiGIccscsxmrvMu2bbvotQa
	 4D2Jk0bu1wO3wCIxfYAoxzTwdfnf7+MFrZQa1Kku+NXnzql2AXfT08zd5nTScrwOLjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCg0E4Aw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE995606A332
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 02:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCg0E4Aw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE3591F000DB;
	Sun, 20 Dec 2026 02:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733129;
	bh=X3sB017+GQAOCkh0W+37EDBbs5qfXPNr5ExiGQbZvTM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VCg0E4Aw2U6Lh1gWOTDvoLqdEXesDgwA9HH6QHGYzF0Nh0iDYIab0Dl+R6j3DYVUH
	 vZxoQmctcb3zY5RxU+MsWylz8hMu+LlJ4v994fuQCJlELInAaCQ0U3/6BCdx1czfUI
	 dzMdALZGC+wXrcZEWfbN/OSCtQMO9g9fAwPpRnjJzP17R8LVpYyRmDpJZzMloZVHfi
	 g6wSV1ashi5pem9Uryc2HyQIyeFFHFTLenkOg2bBQ+sy/LrmMNPLqiyhIxLW1OGluZ
	 CojaJVh8sI+80d0C+29Tk15WfInPWcCWnFfmJnfz9egXNA436WIYJiMEWamLY4bf9h
	 7ZQ0rWRsVlpSA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Ratnaker Gautam <ratnaker.gautam@kuleuven.be>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Mark Bundschuh <mkbund@amazon.com>
Subject: Re: [PATCH 6.12.y] smb: client: validate NT transaction response layout and offsets
Date: Sat, 19 Dec 2026 21:18:16 -0500
Message-ID: <2026-12-19-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217222518.275220-1-mkbund@amazon.com>
References: <20261217222518.275220-1-mkbund@amazon.com>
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

On Thu, Dec 17, 2026 at 10:25:27PM +0000, Mark Bundschuh wrote:
> [ Upstream commit 83d0d5e0ca22233c75daf139ec0063b9d2ff1ac7 ]
>
> validate_ntransact() assumes that the response uses the fixed 18-word NT
> transaction layout.

Queued for 6.12, thanks.

The 6.18 copy that is already released still counts the offsets from
4 bytes too early, so I also queued a 6.18 follow-up that uses
&pSMBr->hdr.Protocol as the base, as your version does.

-- 
Thanks,
Sasha

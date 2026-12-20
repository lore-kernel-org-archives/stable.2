Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733130;
	b=Xla2PWKvXOYST8beZ/Wdu0fdDW4uQd/Ayrq77O2RmY7ENmlUohUj2QQWs966scVULgdj
	 v9SlvM9pQ8Uo6XVqFArifKCMQ6hae1trsOharkoDf0p/xbiYwORIz1Nd60lre4v30h3pI
	 JER4lb74HeeN+1ebGW/g1jGAM4kQhNRaLB5gqR9lAKkyiBphE4BrVXW5hHyQ65CzFthyU
	 NaWHZ9+mRYxJb0y9urGyC4wnS4PjkBni20EVIG1WAJ8gDa4zTfFjGA9ENqCyOAsZkxWUx
	 2nxTgEfos3lccFoAxcZo0npmKSjc1HNgNmi8P7+A1OtveSX+dUDissEuz4QDRHXf0qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733130;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1NQN7LDBBfXtpYMW8taCp8PdF0rpOVuxDDMfn35W9Ug=;
	b=rSFuHphwj97NJypStnWGsSLS0ud6U0n1gljr8AEfe7LBQQ8xN3IRJ4ST33be3Obaie+D
	 qGc+cMtkqITvrpslg4DRZE2Yo91o4+Xvcy18TqMRmWcIMIeE09eh7oFrMsz2zrCwijoyO
	 ZA6cmc6kNo9XV2nmdbOTJ4SPvxxv/TPAs87ZU/qHBxSTJEGhIbHOis34+ZWJNIyjWG1H4
	 a7PNutg4KdBjkV1hrFBfx6CHkTh5fwpv2NH/gaNeMsp2MC7R/LfgDZr1PyZ+ct0EWd07S
	 OjO5hh4gHiUzBbxMYoTgKOJ/xc1Vc59o0C4H/2Z3i0KpbrCAfn6JfstMcvyeGZlchAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M76nX0LL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA34C606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 02:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M76nX0LL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3F431F000DA;
	Sun, 20 Dec 2026 02:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733130;
	bh=1NQN7LDBBfXtpYMW8taCp8PdF0rpOVuxDDMfn35W9Ug=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M76nX0LL8xn7tOoAX+gNV2sGUZpJeyKaubzUWQ8o2rnhYlh00AcMfrOCU3F9Kowz5
	 PtLlbKWHddRAMDrKjWpCo6+T40bnSZIY+1NoXA6aEpgCaz27Un+Ac91f9WCVzfrLH/
	 YgrukPd1klyoXfpMdOL1mTXbxmzWQy3d5PZmWaxuxJT/lBFqqueLMnAbAVgIMjM1a2
	 Mm7awx2zFc7nNyVpT9kla4FCprvi47D/YvAMPE8U/8V90KyfP0abu5VbBpgOkCnP24
	 vvcLGY6ffqMN3rtunjpo642c+yWrj1tlcJki3hqr9wRH52jabZhYopB4PrLgMFela4
	 O+li7BrLZ4UKA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Ratnaker Gautam <ratnaker.gautam@kuleuven.be>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Mark Bundschuh <mkbund@amazon.com>
Subject: Re: [PATCH 6.6.y] smb: client: validate NT transaction response layout and offsets
Date: Sat, 19 Dec 2026 21:18:17 -0500
Message-ID: <2026-12-19-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217222622.550085-1-mkbund@amazon.com>
References: <20261217222622.550085-1-mkbund@amazon.com>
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

On Thu, Dec 17, 2026 at 10:26:23PM +0000, Mark Bundschuh wrote:
> [ Upstream commit 83d0d5e0ca22233c75daf139ec0063b9d2ff1ac7 ]
>
> validate_ntransact() assumes that the response uses the fixed 18-word NT
> transaction layout.

Queued for 6.6, thanks.

-- 
Thanks,
Sasha

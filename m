Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499144;
	b=C9+8WsR6iT9PFpqTTIpPeZSkyc/vjs/SKd6fFgIGgJi+pgyZzpgdmMcqWZlIyRZP9ZUR
	 EUJDs6Uk/TlInX8dnyMRBDh5Y3HoSPJhnz9wvmoMFY3PgzhKIGAwj7+dngBQ64twbuQFe
	 /OSiCxHBXnNFE01G+P78CpZ7ZAdwCmq+RxqlAjctUTd0IpfTOTS1UD22+6B8P8IVGpWGt
	 tib75sYtzrkHbyIM2Vggvo5ZKbE3UQqq1bCQ+q3mko8YUK0t0MoydkpzLi5bW/FMJahk/
	 HDNicCoogQ+oLc9ZbpzwH7A2qNCBbO3rb/FiKdf60esh8d6b1dqlgvhjrymyzaETOww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499144;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Ebh4FsToUDE+EH/omk0ugJlnsXVGt1CmrWCd730l3oE=;
	b=kQzomt5EzUYKCH9bxN9db7l86o6fkOwqmGn55/nC4CkbiFh09KZjCEtZNFuATaaWamuu
	 Hg4dp8y3YaPpjBxRpic6ZIeCv19jiLAY3C4RNtOo9lHP+hK1nLHNQpMqkTsfZ0sSxx4cF
	 MP1EjFwuUwa9AdtT6iWULO3EMILSlUTvnQGZvrQOFmhNaATJpDnN8haWWPIlbi9YcBI5x
	 4v7iVJtNbHxPZ45Rm9i70huBiMfjpmvvDjfIObzg91S7jHCHzU7N97V2uOVCLY3y4jovA
	 mWkvDUMIxTTU4x9q+pv1Wo471NA5cdSywMN3f2EhxKblxMNmJi0heGkXa2Ctp/Sqwtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsomPodC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5E2606A68F;
	Mon, 28 Dec 2026 23:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsomPodC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 504A81F000E4;
	Mon, 28 Dec 2026 23:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499144;
	bh=Ebh4FsToUDE+EH/omk0ugJlnsXVGt1CmrWCd730l3oE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=dsomPodCgwAzdktgtZADM4y1BO4CxTXmmZ/5T1MEr6dmsBxetUdgmypt0N0dV4Ej2
	 yXApa+aOr24UXMsCrqFI3tUeAFn3ejm9prwH8w8RdFzmf0YCZdR2MXtq/jObJUp15L
	 n+YD1LowtO017tUPvnMHS44zJqG2OTewLpfctaiKwhbdfvjrHFn4hUnqQ5t3TzjGSg
	 cHrFiBoiQalquejMwHGqUSWbrrx7kGUMEny3a90YTVjw1O+0fnQFgrrhQPIAAhQwbL
	 LKy34fsSSdnVrfZEogtms0556zqzxZDHzsReJZzEPyrC0aqLwgmGSivJ+41tfrpb/9
	 I67tlk1uq8NaA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 60672436365B;
	Mon, 28 Dec 2026 23:05:42 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Luis Di Vittorio <divittorioluis@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, linux-sound@vger.kernel.org, 
 Bruce zhao <zhaolei@awinic.com>, Weidong Wang <wangweidong.a@awinic.com>, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261218043338.53554-1-divittorioluis@gmail.com>
References: <20261218043338.53554-1-divittorioluis@gmail.com>
Subject: Re: [PATCH] ASoC: aw88395: Fix firmware bin header array overflow
Message-Id: <179833396937.962067.956193248404991089.b4-ty@b4>
Date: Sun, 27 Dec 2026 01:12:49 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1128; i=broonie@kernel.org;
 h=from:subject:message-id; bh=5nq/cFcyOQ4xie9BRYIyRBqGxRfVCaN7q5NXKQ4B6kI=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNXrttc3fZe/PCQWHBoNV8XS6rE3LsmB6laItIvt6z+
 dCaCferOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRkwyMDH9d2t73SB7ifvfd
 eqK8psebCW6LjLWDFthdyzp5mbkkxICR4feuWx3vlzksXu83PWXbibcye9dYGC/rXX32qPFiPtN
 n9/gA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 18 Dec 2026 05:33:38 +0100, Luis Di Vittorio wrote:
> ASoC: aw88395: Fix firmware bin header array overflow

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: aw88395: Fix firmware bin header array overflow
      https://git.kernel.org/broonie/sound/c/161e0e2061bc

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark


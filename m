Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155433;
	b=JIgTEiJnOrpkhD+ykDOJWWYpTMimCCExQoVRvXjTconU7oL3jpb41RQFEAStc+NUcwKg
	 9SXuojC/HwVJPpcqyx/oEHK1ydIRnmWqa76/OEwIcU4olCU8iJ4A4tpbS1eBjDkB9vAZD
	 iKyrTFzKq3Oq1nQ67D7Oebyxre6GVttMgmqQVeDGOG1ldqSXvvpBqfI+Pe5d2eY0lYth0
	 EsQf5k4ZhtFoqy6M900FSMi3df79itgenK6rbCKYYW8G08fludls4bgpv5tS81YfIp6Rd
	 AEODWPC6MQUwBjBkfupu8b2Iko3vofMDkbcyS3EeJBrjOujzP5eLp0b4HYARCNeEfEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155433;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=1CPgFmduRkmHrHX0En1EEzbBRbnMrMP38klITZ4/+Io=;
	b=UWbIcRirHpTn2b52v9Gyi6jNfAwCIq8KbXcGFzMM5MMgCW7sYV6RI2yRkLRTbb2t3JSv
	 jM4rmbYqEdXDtfs6K4BdgPvsfMwwqWfyteJVHX21lJ5YEDk9B+u0NcLqn1D8PEzKeu9Pq
	 0NIKQtaotJENUaG934XDjdL4Vg/mwdb2neScWVUYXt4hsV6QA3X+NOsCUgj50C60UVNy0
	 whae3eM/1JAuCm8kMTFGgVefq8cZqGdFnFaPYFO5md1gbih1Qx1FC4YhIbw5o3C6kOMI5
	 YgW05b3GNeqPzA5QXR5zehhtn2PkwqHIOYSeAw7lpYjkht1kY1y0mPsyrtCKVDy8ufQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmulAqat;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0669C606A31A;
	Thu, 24 Dec 2026 23:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmulAqat
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 960B71F000D9;
	Thu, 24 Dec 2026 23:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155432;
	bh=1CPgFmduRkmHrHX0En1EEzbBRbnMrMP38klITZ4/+Io=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=KmulAqatx2PkS4c0anu5udwv49GfIRDywoAyxTRe7B9mKml7TBXb6rH9OEKIcxQh3
	 IpkyNHuUaWXKlqgaS5GtbX0aMTey8C5m7c7JU96K/LPKXJ7SMy4pSPXUMnlLawg0E2
	 c65FJFkqUDa/m2bY9+n0TLNH1T+2YKli/h/0aLZd22uYW8o2jRpCFHQqsVw7Jo290I
	 TRwWs3dkqQLdfkZyT01TFRnOzTFSNr9W3TGe5Eoxt6SUfi+QCuUQjk1sqTEyDUvIAO
	 sIG130+DEeOFBRUYo/ihsjNjyONVWeBmWGn9qONoZHDpSvxhwiDUKJ5LX1E6eck6xz
	 Lb77RuYKmqFjQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id CB71D3E69272;
	Thu, 24 Dec 2026 23:37:10 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Peng Fan <peng.fan@nxp.com>, 
 Gyungoh Yoo <jack.yoo@maxim-ic.com>, Graeme Gregory <gg@slimlogic.co.uk>, 
 Eduardo Candelaria <jedu@slimlogic.co.uk>, 
 Stephen Warren <swarren@nvidia.com>, Laxman Dewangan <ldewangan@nvidia.com>, 
 linux-kernel@vger.kernel.org, Lee Jones <lee@kernel.org>
Cc: stable@vger.kernel.org
In-Reply-To: <20261213173939.3576603-1-lee@kernel.org>
References: <20261213173939.3576603-1-lee@kernel.org>
Subject: Re: [PATCH v3] regulator: max8907: Duplicate of_regulator_match
 table per device
Message-Id: <179811918428.962067.14051346054348079078.b4-ty@b4>
Date: Thu, 24 Dec 2026 13:33:04 +0000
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

On Sun, 13 Dec 2026 17:39:28 +0000, Lee Jones wrote:
> regulator: max8907: Duplicate of_regulator_match table per device

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] regulator: max8907: Duplicate of_regulator_match table per device
      https://git.kernel.org/broonie/regulator/c/cec252758318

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


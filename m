Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396463;
	b=pX2xZNjou8ZfOkDCcoIdMqNWa+rJs20S3NUaEsClqqk7hBmbWcxfRkzm5WisGO6NpWQI
	 iNQTKd/+5yqNAfQXSngvpSufGKJxuJox64LvEjOuoAh8T8ZsemU9ecnZrcKEBYc6NbKtl
	 CRUGHN4aInNavo6jsS8dmibMb1kzY6osd0wqz7rYXbvH7jHcpdjC1tf81lQ9Tu1Tiao9g
	 MoWgjKChTU0PFyTn51Yzoz+QlXl4NhcSX2BYsDgcVVAPEXhs99zq9y1mxzBFMgNIVFPm0
	 ajPcT5BcG4Y/JGSZMiRp+PvFYStcwxRaXumkVw7/2nu5/SSx8b5oLPLHVTgBo3RZA1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396463;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=uGLmXH8TNEUvDXRua4dm6j+OcmmbSo/e23vj27ink30=;
	b=1C5mlXq1YEz0uUCkKxi21MQWGN4OIWwCPkuM27I8AN1WdVoAyTP1bqNjlVUDi39h+fjz
	 FQMcC2flca/cesE6klZSuPLI0UMIzaBD6oi6SRMbuEK/BKnQhOMf4k+Gb7U2HzlCyP0jI
	 7gvFnFpipvhGeKNFDB48hzWTN/A0XxfMCbS4Mw4GPDM3jYR36K1/WNhf9bhdJuzrC8PPp
	 m0UOX0NKmT502ThTZY7oNRUCkXYWF40AynBHmjPkUaxJ77ypPO0yFaifmE7qrkPPlj+DQ
	 kwd1B+yTMVOstBDXNUn7IT1Gyl89Zt8P2N1Noxj4oLsu5l8+AQp02UKP1jcmNXMa42A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hA6FbeqF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C20606A31A;
	Sun, 27 Dec 2026 18:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hA6FbeqF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 723FE1F000D9;
	Sun, 27 Dec 2026 18:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798396462;
	bh=uGLmXH8TNEUvDXRua4dm6j+OcmmbSo/e23vj27ink30=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=hA6FbeqFm1R4CUGEp75w4faCa8FZZOl8e0h2CVtKuu7mCvFQrE1t9NOvbVzjvef+A
	 EXyyF7Dj3v8UYfM0kuHQ8/edQghh6dBWm0cM8E1zAfoRP41e3Dw6RqfrskaqlxLS+t
	 S8m/rzgFexLl59rRhS/R3RF6fsXrdUdKjOLqBmis4IOXqC+46dq1YxjEdPRNHo+72R
	 +kvFUbyraLOCsoxjSYAjFJPRuLW/dkMe+sa3/0Kbi66RutYCVPNZNiGrzAiFU7m7tL
	 X6SiGRYfY7AH8U9fOFBp64oD5pdNeKB9zwVi6FejM94gB4eimSQncufyMdTkb253Am
	 iB/0ttN7ZndJg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 2C7B44101968;
	Sun, 27 Dec 2026 18:34:20 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Ruiqi Liu <Pnut@vip.qq.com>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261225-b4-regulator-suspend-state-show-v1-1-36791028a08f@vip.qq.com>
References: <20261225-b4-regulator-suspend-state-show-v1-1-36791028a08f@vip.qq.com>
Subject: Re: [PATCH] regulator: core: Fix suspend_*_state sysfs output
Message-Id: <179833150760.962067.17139551358533794033.b4-ty@b4>
Date: Sun, 27 Dec 2026 00:31:47 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1121; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ZakXezGFn6LsqVXThQiffQyvtjtJEjam/oxK5ObK4pY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLINo9SKd1abPLO6rcwvUOPz/m12xW2Lr25rhJ6W52Zl9
 H65obiuo5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABNhCWJkWPDvZ9t+udQ1K9Z5
 dm38tN/tcO+jLQUr830aBCNrDphUH2f4K/AmZ1294N/0V7/jpsWybJeQf7Q4/9chDtGNM17KTfT
 +ygYA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 25 Dec 2026 05:02:22 +0800, Ruiqi Liu wrote:
> regulator: core: Fix suspend_*_state sysfs output

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] regulator: core: Fix suspend_*_state sysfs output
      https://git.kernel.org/broonie/regulator/c/f2f1193e9868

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


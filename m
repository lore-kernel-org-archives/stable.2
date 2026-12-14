Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280673;
	b=NbxGU6BnncjB2Rm0G2afIFOxJQENwfQ0hX1ULx1Miw+VZeABbQHLP+AjSAowustASdjW
	 DanqGDSrw8kWBpDiPWmMzzmO+VF4OSOCZJcljv1iu+79VIdNtrBleYoqDJF0VDyQAuHbY
	 MAzGhmXA3OLL1L4MFEAF6g0ZUgcPfMdMXOWmxQQHB+PfpCDRYa7TdVxqLYM3rllpgbfo5
	 NSaQ4CumAbW47BF930x39nGZdwmXvQPotTtWBJFXs8rYgLtLn+KM3iCK7Ru10x8EVcaDd
	 +oeDryxCou7rnGZxna2BAsw/yLbmhC6G9gHl1IenOporYulwsQteYM99r/uFM9ac0xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280673;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=07lCM7dobyS1zehz2LNzOmRVPiYHDEEwDNDLUlmZxTM=;
	b=IJdlWZEIm8BaL8AQlpncQQ4dzZwcnxYoTwnzs4/wUahEJf8SDLCCXMORZDqu9m7z8f/v
	 QoyF8QMBYbkj71ijB5P2VcWHrDcF4UoAzMWOTZGJbBis1fvlWHfRCFfMLitZP1ZqXvJ3M
	 BfScok4RsVulnUh081/ZmBjdbRZGwAFznqAeC9ewj4O2Y6nB8hfc727N0lQiqaIsmajs4
	 3G+uynPmWsCJDa6JpNKT1QMZZoA4MQT92nyLKRCYwjPz53Wtd7Qd1hwN2lb6AEnOQT5ek
	 P5hTZerD9/3ThSK2O6eVz0aK1ykIov4m7wuMbCPu/kun+iU2QsQmy2c5L6IHy/cYG4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NB2Z3nE7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D106606A334;
	Mon, 14 Dec 2026 20:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NB2Z3nE7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 051411F01565;
	Mon, 14 Dec 2026 20:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280672;
	bh=07lCM7dobyS1zehz2LNzOmRVPiYHDEEwDNDLUlmZxTM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NB2Z3nE7L9OUECzmW1Ow1afeVH1G2hK2jr/KcOjVT5cFkXlmEvm5w2BSwKJS3JoYr
	 P+TShxGeLNd8uFwW4Ra46lZZYCS+NqBHd3FAm9939ie5Rn5Xx5XELchELGxXGI4Wif
	 vZLk1ne4sVLGEVs1xmZrEnDx9OP0oZY1yLDNCayrsqejMhk88/iCrvJKL9oCi02JZt
	 cJxefmA6Sj+3f4LnnmBLI0z0oXVb0sZxfruew4DPDgtfjnx5TXXAoRRV+L6fQ5vWHI
	 F9Gs1Cl4Kf49Eei8bciSTLZBLim0p9KtecIXkUXV7E+VDJN6AzW4vM7M8/m95d3Jq0
	 Gw81Dc/mFiBdg==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Mark Brown <broonie@kernel.org>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/3] arm64/gcs: Store the GCSCRE0_EL1 register value not userspace mode
Date: Mon, 14 Dec 2026 20:37:26 +0000
Message-ID: <179727176225.4176538.12265159057554023624.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261105-arm64-gcs-store-gcscre0-v2-0-954d5bffd69f@kernel.org>
References: <20261105-arm64-gcs-store-gcscre0-v2-0-954d5bffd69f@kernel.org>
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
Content-Transfer-Encoding: 8bit

On Thu, 05 Nov 2026 13:00:11 +0000, Mark Brown wrote:
> At present we store the userspace GCS mode for a task using the prctl()
> value set by userspace rather than the mode configuration written to
> GCSCRE0_EL1 which means the register value needs to be generated on each
> task switch when the new task uses GCS.  Since the mapping between the
> two is easily reversable switch things around and store the value that
> we need in the context switch path.
> 
> [...]

Applied to arm64 (for-next/stragglers), thanks!

[1/3] arm64/gcs: Ignore attempts to change GCS mode during signal return
      (no commit info)
[2/3] arm64/gcs: Move gcs_check_locked() out of the header
      https://git.kernel.org/arm64/c/825bbdbefadd
[3/3] arm64/gcs: Store GCSCRE0_EL1 values instead of userspace mode
      https://git.kernel.org/arm64/c/de5bc22b6bb5

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

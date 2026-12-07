Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605597;
	b=JP73eRnwZWTi6frVKs2gyNmgpCiUUO24McL+yn3WsbFACb9GD+bbkhGWcAkQo+uk1bQN
	 lYgrNl/aSI1WLSSvbxQAehcnHwRMxsjp4wKQFzV5SzglI+pTbKht0GVuGZQJhRvakpEAL
	 cZ+P3nWfNqXMhujUCiFFMDUttrStN5qdwrPqsdIginNP7T5YVKbhPrU50zvZdgfJacDT/
	 L4glAuUOmOmpbnYc3gM5J0+qrw5BN3zCTwkvflgFUn6FYDO0DLJj90GbyVgOESQbOB6Nk
	 ewHdtVbvRvkolKpzRsdltVyQHGY3Cvhw5OwDa0QrzirKryAePQtN5WjzjDaX/eJlijw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605597;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YpRyqIJLMUH8icIJofUx1DLofpbIs7PiCAOpCH0RXAQ=;
	b=VyJv1B1Cmj742S52gasnbHrwR7H4G51+62YanbMuPM1+tTQSXmcGoHTRERVWlQsoj3e/
	 lR+isF7acePPj3/JXi2shSpjtI5onIcpPSUN61S8cGHlVeQOcMpCVAFlU2GIIPQD0lGws
	 6NIzzet1knBAJXwIKQVhofsDLDpk+z6n3A1dckd9Nhn6EdjxjtPpB7cmPxsTFRYeDep9x
	 ImQ4VgWoakQgUPcW1Bas5MbCBuxrDC65t6T51rj56GwDorMdNZem4Uk4w2qsdoPYg8JcW
	 m14jceoPXmoP0tE+V7GYfLGwblflgGkIswo5pGvxx4tpWeyD01+J427HUEQo4Ze5XKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJPyidRb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5C1606A326;
	Mon,  7 Dec 2026 01:06:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJPyidRb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC1FD1F0093B;
	Mon,  7 Dec 2026 01:06:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796605597;
	bh=YpRyqIJLMUH8icIJofUx1DLofpbIs7PiCAOpCH0RXAQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GJPyidRb7Frw7g6U81w6RQtUrGuPjbQPp6Lzt7LGSdVMod6Ptq3iqLFBBC6g2mgea
	 qU1EsH+2Ew1ylDcqj8Ahsn5ovZYYpnUkC88kgqNUxS+Cds2ozvRqAn0Kx6dO6gI58W
	 olWpm0u8GAh7MRoU9P4ZC7hC8PENTh9S8UUq9J3v86/bZ1Bb1fDW0a9fLaf21+THIF
	 M3yQnDHULDAl8Cy7iEysA+lmOByztIBn4bMsCHrS5JiaTu91jCIAdRYuBZmnLqYqib
	 zf8ih8voM48TB6Gzgrn0UNNk3U/gBWlcFcYJL4OPxe8524H7hj8gogKqOoJdFy96Q8
	 yeBUxlv8xyvvw==
From: Thierry Reding <thierry.reding@kernel.org>
To: Patrick Fischer <admin@tsv-stahl-riesa.de>
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Prashant Gaikwad <pgaikwad@nvidia.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-clk@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/3] Tegra114: Fix CPU DFLL voltages
Date: Mon,  7 Dec 2026 02:06:21 +0100
Message-ID: <20261207010623.877028-4-thierry.reding@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261029-upstream-speedo-t114-v1-0-81457cc9d94c@tsv-stahl-riesa.de>
References: <20261029-upstream-speedo-t114-v1-0-81457cc9d94c@tsv-stahl-riesa.de>
Content-Type: text/plain; charset="utf-8"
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

From: Thierry Reding <treding@nvidia.com>

On Thu, 29 Oct 2026 10:32:58 +0100, Patrick Fischer wrote:
> Since the Tegra114 CPU DFLL got its CVB tables in v6.18, it computes
> the CPU OPP voltages from tegra_sku_info.cpu_speedo_value and the step
> of the vdd_cpu regulator. On a Tegra Note 7 (Tegra114, TPS65913) every
> CPU OPP from 306 MHz to 1810.5 MHz ends up at 1000 mV, and the DFLL
> never changes vdd_cpu: it stays at the 1.10 V left by the bootloader,
> and the CPU runs at about 1.34 GHz whatever cpufreq requests. Three
> bugs cause this:
> 
> [...]

Applied, thanks!

[1/3] soc/tegra: fuse: Fix Tegra114 speedo fuse offsets
      commit: cc58c4664160

[2/3] soc/tegra: fuse: Store Tegra114 CPU and SoC speedo values
      commit: 8b6394880601

Branch: for-7.5/soc

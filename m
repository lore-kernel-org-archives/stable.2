Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416811;
	b=ZyKQtDsbFYY/cv+fJ0KRh65VHAhVgmxl/aL4I10p5gHqHBbnxRNiyrsBhn1pDeAiTykj
	 8iH9be8npcLDfZnMqsm+cCNBR/3useqQFfg4O8blXaabPP8ypZft8kxYykCQK3kxbsWm2
	 9mfcG5J+yJSgi/v5UCYxwjkc0zV4nH50ynRc3Zqz9f36MnyxNh9crgvJauGdb+tfVJQhi
	 1TAyIxawqr29M4zdTvBoH33xA6JYYgm8uDViLIcjLPK9YEGKTeHW1+Y/FOa82Xza6S8FF
	 zSt3F/GoO7W1Y+K352yC1cm4+or2qsmaJ29JUu84zsQbfrbQHm33Ls1Kyd9fvgu7wkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416811;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7qb3HjMiB1SHmsbwNqgM2M40q6tO5UcvnsFYGi1JjXQ=;
	b=22+OPxheqQAZ69IFXis7mhOU1khNYjnXLVoIwUWMN26N2dPVr226pSMwMPQIg6bzeN3X
	 9r171gQLQ6J9n90XRua2AsWtrX7YdUwJXLMT0wSheMjwb43rOHb0IiWCX8DNJZE+1hz/a
	 P7M5DepYM85fT6yq9yQinHD5ljwF/bylHs/N6Q1Ks98OGVuF04Hn18Gk2o4+MHvS9oOIR
	 GEDQXhpcggXmbZqMxffoNr3AQ/klnoXx+f7VuOOTWUYzs8+82S7sDlGDrkcv7MS6dFNJu
	 HG7EKS6GI0UEpeNjMqyxGAX5Wyo0Ks3t8O0BxJpjvM15cmn/Eph0tqpYyVhKZjt4dDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6ysnhSt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0664606A321;
	Wed, 16 Dec 2026 10:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6ysnhSt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AC551F01562;
	Wed, 16 Dec 2026 10:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416811;
	bh=7qb3HjMiB1SHmsbwNqgM2M40q6tO5UcvnsFYGi1JjXQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=P6ysnhStY7my8O3vj0Q8w5ue7+GFwhFhLz1k1BfuZoPC2Y+iLxaxvr+YBYBCYZmmd
	 GfpzQgzYZDXARbPqDwwu4fawhe2/5dNK15P0oJwKSeVgo/24BZ7tL7OUC8KVoDlHVi
	 387nVKAPQ1mVsR4lD5xfEB32ugFB0WrEUt6b8iXVJd/VRmWWXA6zRkm+nt+g6Id/51
	 pw4K2cHdgICIcjTLf0bzddMjjJ6tCaF6IVwCZlPlYFK335blIaKaQ2gUFRLayiXji/
	 teVMiWubTo0XjtrMDsuvYOfHhCmJC3y7upx2+nBHBxvau2ZWsPuW65MkEbbUh/IPZG
	 xqCSvgqa1IhEw==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Daniel Baluta <daniel.baluta@nxp.com>, XinCheng Wang <guomin16600@163.com>
Cc: Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 sound-open-firmware@alsa-project.org, linux-sound@vger.kernel.org, 
 stable@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Bin Yu <byu@xidian.edu.cn>, Shuo Qin <23159100078@stu.xidian.edu.cn>
In-Reply-To: <20261214014852.27651-1-guomin16600@163.com>
References: <20261214014852.27651-1-guomin16600@163.com>
Subject: Re: [PATCH] ASoC: SOF: Intel: Pair platform ops initialization
 with cleanup
Message-Id: <179735555150.5619.11510198907421244250.b4-ty@b4>
Date: Tue, 15 Dec 2026 17:25:51 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1145; i=broonie@kernel.org;
 h=from:subject:message-id; bh=xRBbVT7wbk5/gHq0zhjDgIu/W6WfkcGtgzYRb/1hlUM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKV0tNu/9C2ULZ5Fs949f3+rJwVP+QaVS+qhD1xWm9+Y
 3Lxhu7ijlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEwk7RMjwz2zT6yZh+YFbPI8
 ezCV5c/7EvfmjGu573zDfvwPlZzo9YuR4fjmOIWQTvOr3Uvm31SRE3n52jvKep53F//Ui2LZPY+
 j2QE=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 14 Dec 2026 09:48:52 +0800, XinCheng Wang wrote:
> ASoC: SOF: Intel: Pair platform ops initialization with cleanup

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: SOF: Intel: Pair platform ops initialization with cleanup
      https://git.kernel.org/broonie/sound/c/fb79f7e11a77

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


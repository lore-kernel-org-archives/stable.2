Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053807;
	b=XwqzQmVbPiZq8kzJReTDYBdOibkIn5/kqddjfQgZ9MYKVDForlGVLgiMENhMRm7rObCs
	 Ikh0l41Y+jNaVqjfTfhGS/4VvbIJok0wszniWjVynoTIZPQG4ZuNanwy/GSTZO4U8f65E
	 C2VHJBmBaKZHQWJQXR9Pb2qn/4UMgQQC5yGixVTVDIrZIJ5KrW2yXnIuAsDq8YqCX0wk9
	 dvkIpDbzRnv6z0WLnVfYhFK35EKIAfXrHfqpUpVEJXosUSzMkd9vfBkn6ZT4Cj1inWiSH
	 VADMmerLB3/EnWCKHe+t9FqxQ9BcYKDrseQ8zkmtxPvhUgHnxD58pfShhH9FEqrq83g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053807;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VBLt25bXWSRE0zhXAEG9YZQzJFwuBrSthlz7QguqBTQ=;
	b=L3FiMtDem4PxWp0lptjYV3tQkRmkUn6FzJ1DRybpEqfvxJ/+ZZ7aMO3pgjGWi0w1dUeN
	 WdQUrizbFThwdr6TfxdXafv6OwbShR9D+mFt0A3r3NlGuBbkvufQhMFLIwF4cuX2g7WcA
	 DhtN5A5sp1w50SLzgMQQks8n28XHaI/CUJsuFHydlJ+y2r50BZmJ8jBn00/4B3H4/dQtb
	 YrBCc+GtehAV6YwmHfpcneNXhKG+dEHHbHbAa6pj8vt7TFravm5XtvS9dIEKEV2ir9omi
	 paXeTMkT8yuKKcrVTikw4YL41itV2yU940KvfzAQEeuF/0HTPdM1A8cF65VjkCQ6Mig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VsurgsGE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB9D606A33A;
	Wed, 23 Dec 2026 19:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VsurgsGE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B84A1F000DA;
	Wed, 23 Dec 2026 19:23:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798053807;
	bh=VBLt25bXWSRE0zhXAEG9YZQzJFwuBrSthlz7QguqBTQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=VsurgsGEisWBnisfEejoOp3HL7Ilk3jtds1fgGZc/iehFGOfYsewRSOurckhNIEPa
	 1Fv38rAtZ2NfuYaWqbETk1us2I4Z+Svfh95n7N90RLVBnv+G8xbGJp4fF4l+Kdfw8N
	 OoPneZPYWu4D/Mol7HNeOezOWYDNFF5jYqnrYsrdmVNCUjl7Tvmq9vV+WQAuxMsT63
	 hutmijeqNW3Whf7xCNi463elMhq3dUX6szt8BrO8vut3EFsp/+m55T6a+tPA6tEGNK
	 wkoOLOKEo/y3nk9YDQFznnuEBKz4ibuiK9CgBtjrsqkOgmqnIgtjI3uzdAbeWWlg5n
	 YNCnroov6Q8hw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id A3B8F3B67C98;
	Wed, 23 Dec 2026 19:23:24 +0000 (GMT)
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
Subject: Re: [PATCH 2/2] ASoC: mediatek: mtk-btcvsd: synchronize IRQ before
 clearing substream on close
From: Mark Brown <broonie@kernel.org>
To: Ilia Snezhkov <iasnezhkov@gmail.com>
Cc: lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz, tiwai@suse.com, 
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 linux-sound@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 phone-devel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261217000841.23794-3-iasnezhkov@gmail.com>
References: <20261217000841.23794-1-iasnezhkov@gmail.com>
 <20261217000841.23794-3-iasnezhkov@gmail.com>
Date: Wed, 23 Dec 2026 19:23:23 +0000
Message-Id: <179805380349.962067.12850616260889876947.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=872; i=broonie@kernel.org;
 h=from:subject:message-id; bh=IsdafGA0EJvEd1XNmOGxdo6/1k0zDy2HVWPP/X3Rwng=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ15NccXrxdRP0hh8ThJbaPs+VMLbL3fzOVWVkhOftc8
 Tbj8FVrO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRe7MZ/kdKPrG/n92qt0dl
 Xu+mbB/3SV8s/J61vdqidV8hYd0qIT5GhoNZx41lHmh9aq9qmvHAjOlCZ2vlLcZDn17YLL3o1CR
 xkBkA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> In mtk_pcm_btcvsd_close(), mtk_btcvsd_snd_set_state() only calls
> disable_irq(bt->irq_id) when both TX and RX streams have transitioned
> to BT_SCO_STATE_IDLE. When one stream closes while the peer stream is
> still active, the shared BTCVSD interrupt stays enabled and an in-flight
> ISR can dereference bt_stream->substream after close clears it (or after
> the substream is detached once close returns):

> @@ -890,6 +890,7 @@ static int mtk_pcm_btcvsd_close(struct snd_soc_component *component,
>  	dev_dbg(bt->dev, "%s(), stream %d\n", __func__, substream->stream);
>  
>  	mtk_btcvsd_snd_set_state(bt, bt_stream, BT_SCO_STATE_IDLE);
> +	synchronize_irq(bt->irq_id);
>  	bt_stream->substream = NULL;
>  	return 0;
>  }

What stops control writes scheduling more work between the sync and the
stream reset?

-- 
Mark Brown <broonie@kernel.org>

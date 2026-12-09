Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818608;
	b=urXIW9+6v6CeHqjexfq1OGe4FsBmJUFTF8DWO4imvprRRL68WsNlw5b0FAcnRppG6oGV
	 +pB5dz3MKhM7lQvB3VEqCfHc1HegBFYwep9VRh4zYgNZAZvPLGMoItfEbrxvLQ4ngHUsU
	 4YZPLz/DDCsWs/mbuakOq9A4PmYvBL3v1Elh0EWXqqi5iMDv8Rj4myKrJsOQG6CSG3520
	 I9SgyU+i1GOla4Ww2Vw6qiHb9IB+R/bJc2w9tAcgjDeY2SXsJeWhY80Mn397neUeHuG9Y
	 5Z0nmzoDOlxMXg/FMbBSeacJBOWqNyRWpw4nksZHXTTFdOFWE9Tsza8FxxyXLAfF31A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O552swJIZXecuXgbNbdD/Ok8nL2g8rwBYUyWbbZMf3o=;
	b=2tvwkCzoZukXEewB2hL7j/7lDTZy5dy8/PE6Cc0K9txrG9XeOGL2RthMFxNR9kP2tFFp
	 JN1+gTaF55MTIWs0nvrDnvPtDDbTtENfjo7NoPrcnpALPvawSftXpyx+IHC/b10pCIb6b
	 ifo3UrtqNxe6PCi3onKLXqVMkvlIgTfjShjMavMxqyCvhOFZJtYrOkNEQNg2XZxzQUpnF
	 lGZ2GBuC8uQqmpSKHDVFnn79B08Sf7c47zfHNoZo6SYGD0QO17oaK33jJFFIgKC1CVIn1
	 SKWdpdIxJbNN0pXC9dmQ+CwPlWFIfnoDts7PdGLM5lXnIDfxOKPnk8YOjSuSS0cGGdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=cNHn3hd+;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE676606A33C
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 12:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE676606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=cNHn3hd+
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so1894105eec.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 04:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796818607; x=1797423407; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O552swJIZXecuXgbNbdD/Ok8nL2g8rwBYUyWbbZMf3o=;
        b=cNHn3hd+55scGX9rOVRImFqkF8CLNE4sIdmJfWuUls65OCLI9R6pr/uvdtk9zS8qMN
         0bzwPQfrq4jX9bBGrmVX74zxel4LQGta6/GhXRs+QDeLlMjgc1fTYuozHD3kbmMEzDtk
         4IxGyEwXU8LsCX0ZEH91BkNjwcV71eh7/rhAI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818607; x=1797423407;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O552swJIZXecuXgbNbdD/Ok8nL2g8rwBYUyWbbZMf3o=;
        b=cQEVkfnaYo8CckA1rjMtWkbZqwFB9WnnXADkjYFuQ8CZz939xY6W+KCUcVwMFxbQsg
         G4crFXdZkJoZY/07NVEe/yLqNwrl3nsH9WvgfpClEvVpOp8vYhMSrf47hLW4Z9Q2KZXD
         F9XInzl1SwXfEgcW51rramHdBOqpHusRtFM3+rPudDvcEh4gnEIkNx7ZDuETZmgL3bXe
         j18DG74m/GvCzeJkcQmovt81X+JC7t4qCxnsu23nHyUBTO3s5mLQJoVjn8NSAa26W8nt
         MiKFS5Zl6kv20Ig1+S3b0kDQsBq8jX58IoZedzby/WTsLgBcSCg6xTYaI/NmnPrPcYSH
         zL1g==
X-Forwarded-Encrypted: i=1; AL+hErFcNNYDNXLsY1w0mY8mpu0LXfBq/PrH/H+Dhm1xAu6Cb87AmU9O7C4j+rvsmkuzPer9pK9Du8w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGL5lWl0bc5dpoTrn60mgUhLVciBvgh5VpgVxhzqqdV2xd1npbn
	33CV2U0uYylYCrn7igbLEW0fwe++AReX5j8uzNBwpvIBtjRcG3qJMNmnEYHqaNTpWHU=
X-Gm-Gg: AZFdTZdEXGSofFWOx0Vpsp0QZgglJ4oW/mPAoNIP3LmCta0EpkOubnj9i/Rv6io2WBe
	JQDqTXWXlNG2EK0MNqQHLAfOjS398dAWEuBrQywOlQ6kpKRRZH6GEGjQs597CclZgHK3FE1wt03
	oV1qsF1Hm3klxHTVnwCGFcuYLupN0W/pdK/BKcR8+QOr4bzJkyf46ts/i66BdCpGCx4LGzHWeGZ
	iV6YKNpNUYtYiGIfp4YsUYQ/brzQyzGS/6Ns9WVFXBSrLpkwLI2DvHAerI6Ux49C7L9tP9cdBfI
	jF/q1cyqdWC7afto8UAjfEhzl1KAJKouF49VR019m440C9+sgUeOyt5hlvaQzsTvWIX7q40hebT
	tQglCWwAN21UDP4yj2qDKRaYHZpFJvbjcanjnR8d/NyU+z10r548lZY19AIWzGtyL4IkXqLPEVh
	XqelI2JVGyfks49OlTPj5HjS729e9/mXp+1hgKwntCUYF+L1EFGAGvfWOnwW1s2p1z2osrECpZo
	vybNkm+u6bD7bo9cI9WWBt8V3oDSARl4jEMHwg4+4mznpUYpPKL7qhvqCDpGNKHWMe6Jezf1i4Y
	ZbhPk02wZ3NVnw6NOgFVmubq45O4LjFZRuLiFLiTnrpzXUDPVcT84qelshzGiCKVnT8i5yFJQyz
	UzJNn5iv/fQI4
X-Received: by 2002:a05:693c:894b:20b0:387:4c2a:ecf4 with SMTP id 5a478bee46e88-389bc3bcec9mr2422833eec.41.1796818607025;
        Wed, 09 Dec 2026 04:16:47 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm7527897eec.4.2026.12.09.04.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:16:46 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 2/7] accel/rocket: Reset the core before detaching its IOMMU
Date: Wed,  9 Dec 2026 21:16:17 +0900
Message-ID: <20261209121618.432800-2-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-rocket-fixes-v4-2-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com> <20261206-rocket-fixes-v4-2-75a6279bce98@gmail.com>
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

On Sun, Dec 06, 2026 at 07:17:13AM +0000, Arun Iyengar wrote:
>  	rocket_core_reset(core);
>  
> +	iommu_detach_group(NULL, core->iommu_group);
> +

The detach is now outside job_lock, which is fine: the scheduler is
stopped, the interrupt is masked and synchronised, and in_flight_job is
already NULL, so nothing else can attach or detach here.

On a ROCK 5B+ (RK3588), backported to 7.2, with jobs that time out
because their client was killed: 34 "Enable stall request timed out" and
9 of the iommu.c:157 warnings in 12 job timeouts before, none of either
in 23 job timeouts with this patch.

Reviewed-by: Sidong Yang <sidong.yang@furiosa.ai>
Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

Thanks,
Sidong

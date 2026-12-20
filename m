Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756351;
	b=A2kZ6zrUpG9jTo2g++ehPCpj3EPw2djF2YpHKzzRFsTFxa+yjhCd/D7S8pAbKFpd/Bm4
	 UkgufyvJ1/Wir3orHXwp07y6Ytkb7y2BS653ej97VgDCslEtoxogb+/Z08Rq9k4otQ+MM
	 +T4Qd0WVvhCksM+fY7ukF98kX7W7WWwhberwhkGshKYzPIMdGtqd9xC3XoWCMnI7Lxs/3
	 N7p6Pk3WwDU4zPjpvn7DCXhY07sd8w1T9RImlqnAtLOELgfsk4UmWYKn1NgUfhqZEIVjb
	 7iYYJcsYf/5cZq13ITeGoTosp8mUi+ioA5viXNJN9PuPS8iI/Fq/7YgGhcJOpMedgqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M3m3IIVGKS7usW2ym2ne137rvHdEHN9FO8XZSXAmqeM=;
	b=x/BHpTGLwwqVTBXICHLu2ZCFhEkp+8+2ChT5i1sy9b+trYQZBJXtnXYkkORjUHfOv0FW
	 snLBfCjQyP7iuuXeSpf/PRzo7Xg0yXSLzCQCXWaaSNUNOzaiuSfxSzG24KOrVv0uf9VLY
	 hOevEsvO3iPpuQXzVoFjo+Fh/EJG8aKCzurXLEeoX3ZB8X/B3ZM6CPnOjTAEcDfG86MMX
	 hsj2WqudKgfPyI5dZ0szBy8G4mYd9u5lIaBQ5WJwrgwCGrjf7tjd0tPdckxAvgLjOalUh
	 jEtpJtC1vgm1MC5OZxMACeZpjy5zY+frBTI1kjDHb3+qxbyhLZvSn5S2a3+pbzmS5Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ziNFkwqu;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953BA606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 08:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 953BA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ziNFkwqu
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so8471802eec.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 00:45:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797756350; x=1798361150; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3m3IIVGKS7usW2ym2ne137rvHdEHN9FO8XZSXAmqeM=;
        b=ziNFkwquXdqMRUuRzcNRk40MS4TzM16MPc+Ywpm2oUdZoNaBL1mA35j8SbHqTZeU0g
         P5GGWNLcKH8VFbD3Tasc9g6JJ1Ephbf4aW3Y2qxMPbRYmLhl/KAJgctI4y7UQc7mQ1OL
         YR1fKA1E9HTkA9/5AHQ/YG1x8weqKyhsL8HgRFMaLccD84DeF+96sYaRlChYQ2LedENI
         qKTbEjs+rJqpRm7bHJEaIcz0Q1ZydrcOz2ow1Ne48TST3IFNm7ax7PKaSfCWq0al9in7
         UV5Y556e3IqbkyAofTcSTvwXe5YSFTAyyf2T9nlszC5ri0Xtbip626KZZDDcSUUidFE0
         yU7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797756350; x=1798361150;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3m3IIVGKS7usW2ym2ne137rvHdEHN9FO8XZSXAmqeM=;
        b=goUHMUEZ1uyigDhBg8oXKNpqRnOqtMarITks0e5hztMKltZm2Ge2YkWc1Jcn+qtea7
         HzAr46hXKVy0TF0IiY86NDLhDJIPsUmGkKKc6lIHySFzrK3QJzMcs+kUWzYGVnPGcewh
         /IuAuC752b3YOCpBHT76W85nteBOD8h0JhWIMRoIGrf8x1DyAJXECp4a0dxCQWn9SXFZ
         Oh3P7EF6oZg7gw+GoKEynLJ1Yss3R4rLewTl8lwaKTnR2p9wf/pFbTJ0JR0+RMjt7H+Y
         HEmKUlO0doXr+Y96GNY+o6sVQqRm0XLU3U+KgIYzIs4ZPUjomIwGjwYOV4D6FeVun3CM
         dLHw==
X-Forwarded-Encrypted: i=1; AL+hErH65s0BsMh03FxIATczTP6zfwzgYma7eFcfRTXC015bvOQPCOw+D2Cm0wBSN6yXK0BDQzD591Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJLYAzFv3+lXXFrRT56dL9Yb7gM6FkWusKiqtW76chb7AF8fnD
	f/kUkpC41D0il9v7S5zRYddtEMb7bcz9GepsWN1FDEa0GrwnRn5e5fEZ
X-Gm-Gg: AZFdTZc5oCGK9QAlUjK7t0vZOBZ9MlP+edUmBkyPraJby0mdezhsxwDAoWHQsPPdHM/
	0h8t9cn5DI8z6acm+aUCYuZ5+2KqagzPO7ju1+F3NxOdv+ms4MfxzbcnVC37wj5kVCi3ZrbIojT
	TrQ6kOZOyvEMMcbXspYgpsR7v00X1xma6ddzRrsz3v8hn69BljmdfLGfMNPKCTS4QWLSxo089AR
	w4/q2WxkpRsIBZ5boQ0rtr10jGnPALyFICKNIdDgd58Vwlx3B34VD8in1k0+hKU/UOQB/uhkG1w
	deth3zTRoCYwUp5+ZxwWQpbZuNUOXoSp6hzW+j5XrZOGaWKL26gE/fzCQcooa/rAH/Gi8c2J+q7
	hWQtj+GTpYJUV4wl5iDg6fmOiHTuNy5JKPxvvtxEsXh1NV2ALDDSjKQHLk+HnELTpu3QWDyR3HZ
	NOVipNVXTIxDfsU1j9JdtS/xcThsS42M4otMDEE8jbb7oCMJIy4oG2SpsHXRXCWHUslBgX+E8NY
	IeXmOEnnwgV5/Mk8/CIcx4SETH0tq32J2G74Tnpo+2i6gQu6l25NUYbRLAB2wf3sEquSMfwicLQ
	nI6jU2T3dG3tMzLslPgZQqcGwKU0LZ7/B4VDU5L/iPHW7wCP0VcZUjmwS8IluObk9erUzoJhts5
	wMMk=
X-Received: by 2002:a05:7300:1496:b0:387:6822:49c with SMTP id 5a478bee46e88-38a9a4c7798mr6228995eec.31.1797756349581;
        Sun, 20 Dec 2026 00:45:49 -0800 (PST)
Received: from DESKTOP-0MCCH07.localdomain ([103.250.137.32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm13944976eec.13.2026.12.20.00.45.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:45:49 -0800 (PST)
From: Prachoday Sutar <prachodaysutar7@gmail.com>
To: shawn.lin@rock-chips.com
Cc: linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Jaehoon Chung <jh80.chung@samsung.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH] mmc: dw_mmc: don't send CMD0 when no stop/abort command is prepared
Date: Sun, 20 Dec 2026 14:15:32 +0530
Message-Id: <20261220084532.5637-1-prachodaysutar7@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <14aa66ff-4301-4e0e-bfc4-7e835f8bea09@rock-chips.com>
References: <20261219092008.18685-1-prachodaysutar7@gmail.com> <14aa66ff-4301-4e0e-bfc4-7e835f8bea09@rock-chips.com>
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

Hi Shawn,

On 12/19/26 18:13, Shawn Lin wrote:
> The reason dw_mci_prep_stop_abort() prepares a stop command even for
> non-multiple-block data commands (single-block read/write, tuning,
> GEN_CMD, etc.) is a controller workaround, not a strict SD/eMMC protocol
> requirement.  On the dw mmc IP, after a data error the controller
> may not generate the Data Transfer Over (DTO) interrupt if there is data
> left in the FIFO/data path; issuing a stop/abort command with
> SDMMC_CMD_STOP flushes the data path and guarantees the transfer can be
> completed and cleaned up.
>
> Given that this is already a controller-level workaround rather than
> protocol-mandated behavior, why not prepare a CMD12 stop for all
> non-CMD53 data commands in dw_mci_prep_stop_abort()?  That keeps
> stop_cmdr non-zero for every data command (so we never send CMD0),
> leaves the state machine in dw_mci_work_func() untouched, and only
> requires changing dw_mci_prep_stop_abort() to default to CMD12 instead
> of returning 0.  It is also consistent with the existing handling of
> single-block READ/WRITE, tuning and MMC_GEN_CMD.
>
> What do you think about it?

Thanks for the review and the explanation. I agree, that is the better
fix: it is smaller, it leaves the state machine alone, and it still
flushes the data path after a data error, which my version skipped for
these commands.

If the card has already gone back to the transfer state, it may reject
the CMD12, but that can already happen after a failed single-block read,
and the stop command's error is not reported there, so I don't see a
problem with it.

I'll send a v2 that makes CMD12 the default in dw_mci_prep_stop_abort(),
with a Suggested-by tag for you.

Thanks,
Prachoday

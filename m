Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661325;
	b=hNpuBFE3+/ulQHgMgq5H0DE2Bmza0AJlYR/bR5skQ9LPZZWLkqes4byWNpgk/+XmZuKv
	 dGMUS+/v1oiDLf93XNVZYkfTY0i80t+3t7WrqoMCazar1ftD9l4J+yDrSG2S3KCTAw4r1
	 sLcOsNKkBfIcqCVue0BU177hTBB5Y6OxvP33fFoekCfzCXZHsN9/vEKFWeBPKety4LHQw
	 3CTW74CAdqT61TKmTVBjRzdoMwJ1k7wxQyBqJjO6mdMZ9ONmsGl8IkpasbEpdudEDwwqk
	 clvaieWdZlpSWYiR4GGwxDkrbZGmNN3aX44iUYexm8elnWLMoVSPvJWA8wOPyrYD9Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xEprEQGygZ34FvKvU5pnUp7dV/INygxub71hBTs0JQU=;
	b=kJHmVkIG0vykbpAfg249Le/2DJHWooTo7l1O88E9XJCMlDARGWQp8+GyDNGHybPPym+q
	 Y6VWbCxESr1WkREGZ2JlHYBuVz2OdOUEqUcv3oCi/rNCL3hmEJeT6jX2+p+QTiRNe9iXC
	 Q+1qDMVcOrymNCtMzwKz1i3Bk5I6hnhOTlYcV25mYXpzkSvaFYXoAAAvl+hbbAhzCmlxC
	 wm6NQZNMN+fMdT50vSWtYvkqTofve8V+fIFu5N5+txisc1jAWmvL/ASeSlvSEOdeSlkab
	 o+MzGnAY6Op/x+X1bM+eRj+4TZXp78gYGQ1LRD90AuXzw6yOW5ajbTXOEeyacUT5vKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xp89t5tv;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3242E606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 20:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3242E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xp89t5tv
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-96409406075so431092785a.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 12:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798661324; x=1799266124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xEprEQGygZ34FvKvU5pnUp7dV/INygxub71hBTs0JQU=;
        b=Xp89t5tvosvWZQg2yw1297Ly5rl1d4hbY+d+RJeqRbVvtFq8Me10hCwHvKJw8g7uoE
         IHW8AnssOy8+W3TxtbT+aVpAml1L480lJJi+Q4la8rV5OBJpdbxNV8OR8ZVHEVQvKzIw
         BF2Kx1EwdXONLItItn3m6mvK+Mv3GDMBAMhdCC+SKeV1WieNJPQE7hIJJ5fLUB49jB+f
         j0NEpPO6LCOk30DL4Xu2k3ebQwrzGOp318GhlZVaOjjVOGITVtM3GIciP+GaDRMWcUm6
         20Xk0iZscwz94A9kW15wJ2pPo/8Ce3MKe8hdMzPrgFJNzlWeiLAYfLCFZTmfHt7Su4lk
         rFNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661324; x=1799266124;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xEprEQGygZ34FvKvU5pnUp7dV/INygxub71hBTs0JQU=;
        b=X2U/EtLCL1aGXaFv9u1sM3n0lFOMbS+iN9qL+oYSbeDkE2w/AqPUbp8q0p6qFFQEt5
         e1Z67BlRj34qtOqTp6ySB86o8q1h4VhnX053iiTpU+HHZztkWAtbMPtLsjRvRm6M5ozm
         4MNAGhJZZMnkZiJ2zL+Pu/DW1eEBWMe6Wh5Fm9HcNWhL7yh4jZNtA4EcbyI1VnGpUytS
         m4GBHlXye6RW8xRQoRCxgfLtcJiRraFB0cIrRnqQUqTRt5X9kaY6bIaCrUnIe9TFg/ck
         ZFpd5dyJKlplKKiRmsgEkcI+Scps2ijjYqYPzifWh2gQ1xvBww6DvntL3RLLK15Gx6DY
         I3vQ==
X-Forwarded-Encrypted: i=1; AL+hErFf65zL17jHaN1WoIL0zUoWeRgVAt1gzu5BMTPDk7N3nWcS5P021x+4QMJrxpiDej/58UvBbuQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/jAPwUfWu91PH7j/TRN6O4oHS0yllKBVQQOf5bAG1Wm76OYrT
	FHNoJy7HWP/8hme4a8Hcx27cCXaqtpaTSGKkNybX/QUx+YzIvf4YDizQ
X-Gm-Gg: AZFdTZfujL6HkzRDVm/cEWQOKrFSZJpYtY4vX3JL5qSEXQ/ybzZFiWTheli82KXM5Lm
	gQvSgB2wpbZqMuADw+upCEvPnQAr+XVPLHljRzznMf1/9PbW7T/IoW7skmhDuSrhrGgycIA9kPC
	Pf18CpS+akeTe6J68v00MQRBZKKxfti6GXiBsuszvqJ5qHKx5Y1nAYhUp2RojRUSt3fn1/3lZjy
	4nlX91S92zSUaM49Dp09IDTUAytxsN15lbsXrnw6cdi7enGSVw9gsu7zIfDF/em+74xd0VwNXCw
	C79h8sFW8XHrQ0t3HRW73UVcW8yzOcBJLtbsp+yNqdUMrgabqa4/NpHlcRboSEQ8aHBMb85hzMp
	sUJ1wSftt8w49Ow31KnzqVHc3/rfze2uAGKKo30xUU/EHstUVAa+6u2lBjzdeUe/9IwGlvLs351
	l//2Clz7K29+bq0UifBAo5025rO1a5xIS0ZH1SmXk7PBlhsNaw/N6lf4wD6Tkm0gJbOPav+21da
	AY/90dERF7vE9nmno8TJFspg+AYhUOxNekQ2kBt+qTkYFNlvtxNRA435VLMpmulX+zloypVIlFl
	J0ZLSVreYPLp3HvlLTg4QQpJ3x7lznZdwm11KtlM6QRe3Q==
X-Received: by 2002:a05:620a:19a5:b0:949:72c3:def2 with SMTP id af79cd13be357-9562ba34380mr5250839285a.69.1798661324195;
        Wed, 30 Dec 2026 12:08:44 -0800 (PST)
Received: from Turin ([187.15.141.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9582b99f58dsm1627154385a.43.2026.12.30.12.08.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:08:43 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
To: Tjerk Kusters <tkusters@aweta.nl>
Cc: Nicholas Dudar <main.kalliope@gmail.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Sven Auhagen <sven.auhagen@voleatech.de>,
	Richard Cochran <richardcochran@gmail.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Paul Moses <p@1g4.org>,
	stable@vger.kernel.org
Subject: Re: [PATCH net v7 1/3] igb: do not let XDP frames span more than one Rx buffer
Date: Wed, 30 Dec 2026 15:08:36 -0500
Message-ID: <20261230200836.3699505-1-main.kalliope@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261120-igb-rx-ts-fix-v7-1-63b03045978e@aweta.nl>
References: <20261120-igb-rx-ts-fix-v7-0-63b03045978e@aweta.nl> <20261120-igb-rx-ts-fix-v7-1-63b03045978e@aweta.nl>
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

On Fri, 20 Nov 2026 12:10:38 +0100, Tjerk Kusters wrote:
> Such frames span several descriptors. When the program does not return
> XDP_PASS for the first buffer, no skb is built, and igb_clean_rx_irq()
> handles the next buffer of the same frame as the start of a new frame:
> it runs the program on it and may pass it to the stack as a bogus frame
> made from the middle of the original payload.
>
> Limit the receive length to the configured maximum frame size while XDP
> is attached: in RLPML when no VFs are allocated, and in the PF pool's
> VMOLR otherwise, as RLPML then has to stay large for the VFs. Larger
> frames are dropped by the MAC.

I tested this patch on an I210 (8086:1533), as applied in dev-queue
(b4b8b9941870, same patch-id as v7 1/3), against its parent
(96dcdfac88b5), three runs each.

The port was passed to a KVM guest with vfio-pci and cabled to a second
I210 port, which sent the frames. In the guest: MTU 1600, no VFs, 4 KiB
pages, 3072-byte Rx buffers, Rx timestamping not enabled, and a native
XDP program without frags support that returns XDP_DROP for the first
buffer of a 4096-byte frame.

Without the patch, RLPML reads 9728 with XDP attached and the rest of
the frame is delivered as a separate frame, in all three runs. With the
patch, RLPML reads 1626 with XDP attached, the MAC drops the frame and
counts it in rx_long_length_errors, and nothing is delivered, in all
three runs. 1000-byte frames sent before and after the large one are
handled the same on both kernels.

The VMOLR path, rx-all, legacy-rx and the room for the timestamp header
were not exercised, and I did not test patches 2 and 3.

Claude Mythos 5.2 assisted with this test.

Tested-by: Nicholas Dudar <main.kalliope@gmail.com> # I210

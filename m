Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061577;
	b=tXoT8bI1/dYvYOqHuYUd4dB8NcztfVyuc8mz2qfUZ6cY6ptM1GwlNlYG6t+SIbslY1Bx
	 BATxkOOq4Zerqc54hYaY8Obwb0fPz0/e/yYd/hozQhBWq6tqTVmTkpf3limFqa5FePT5R
	 PdG3xJ7jUPXAJ9XmT4/yQGSKypsiryGGN2SOdROv7u3hqrTCLPGHT9PuJ77/Rx0Ys6FEb
	 24NR1sZVS0tTmFRlBJHtTUv0kORZDyMoeD0M1p6N5YVEkNgO0+nf3oEnPaleNURcfW1xp
	 +OISlXRYwJzl1OuRKsaXd94JgCHNFsQFqFmYfemc5+bK3zWw7/R6XkNQh4ykI1j7hhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061577;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rFAQOB6XktK3Wgpko5KcVOVpx7RGmnAAmY6J83jN8qE=;
	b=0vxeWICXztjzcHhyqvJ6mIIEwNW8vB97baobWe8NDa/9V8SQyMExrLEJZkarqMR4xCzr
	 zr3B3sUWCYY3AAqZv5yRonZ+NIhjM/NQl4iO+hDKNXDD7c2/SWZqFIuR+2dN+SbYApk5b
	 WAZfnfH1LxTpuQuVOyV0RRK2lecpyj2KWCq9S1+w9UF0Z+3w/vdwJfiKb1dWrp0BX9DJn
	 /sLbgmIIboQyWuV/Eql60YB6Z8hHb9ZE0H7/hwyMZxHhE0rxUZ9efnBzqWK2fRh9+6ybu
	 NH7kvwkDtlLvALvP7Gz0cxZX5bC3gUpmIiYbN4Kl3FMFiz8UNp19fQFZRZpMap0DW6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C1UH/qbY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6143606A31C;
	Mon, 30 Nov 2026 17:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1UH/qbY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C0541F00897;
	Mon, 30 Nov 2026 17:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796061576;
	bh=rFAQOB6XktK3Wgpko5KcVOVpx7RGmnAAmY6J83jN8qE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C1UH/qbYrBubDa6YOHOjKJkYti0pjybRtF13m3t67vu75+rT9hG35NGE29fqGfaEz
	 iO4H/WbIPaP3lwZZ+qbng3VTBaTplK7AM+XRgDHUrf812U0nt8w/Z6rKCbBjs7WsQ9
	 lBr99S6W7ESnRWJzdy4eRL0e82SV4jt7Qvx6NpSGFJEHn/6u1v0ic3f+w+blqTzu69
	 2nYnN7JMudXVUd3Fvodc5Oux/AY+7nZ9GH4F/v4hwPZxDtB7oLXffVqV6YjTmsn8m0
	 9d4MZ4dtVxSdYO06IEZgOdzEchXbaC4vxZEth4smcxkBvKiWs3J2ux2F0qJCJTp99a
	 vTVs9XexpSSHw==
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Cristian Marussi <cristian.marussi@arm.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Dhruva Gole <d-gole@ti.com>,
	Dale Whinham <daleyo@gmail.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Haipeng Lin <jimmie.lin@gmail.com>,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] firmware: arm_scmi: Don't mark OPPs as turbo without a sustained frequency
Date: Mon, 30 Nov 2026 17:59:27 +0000
Message-ID: <179606152414.2081657.10948730605748518220.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261121-sp11-noturbo-v1-1-37e1083cec5b@gmail.com>
References: <20261121-sp11-noturbo-v1-1-37e1083cec5b@gmail.com>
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

On Sat, 21 Nov 2026 00:56:02 +0000, Dale Whinham wrote:
> If the firmware reports a sustained frequency of 0, every OPP is marked
> as turbo. With boost disabled, cpufreq then has no usable frequencies and
> fails to create a policy for the domain.
> 
> The Surface Pro 11 (X1P64100) CPUCP firmware does this for the two
> clusters that have a core fused off.
> 
> [...]

Applied to sudeep.holla/linux (for-next/arm_fw/updates), thanks!

[1/1] firmware: arm_scmi: Don't mark OPPs as turbo without a sustained frequency
      https://git.kernel.org/sudeep.holla/c/3a40be5397e0
-- 
Regards,
Sudeep


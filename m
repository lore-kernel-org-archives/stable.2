Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305686;
	b=2F64MQteicrjMIpOyI7mnnAQTQENSoxXh0gYrvgIuD1+3PTnIz+KQCcO+0x4N4zPjfjK
	 6p4i4lGCF+YFQIYMGwCRTm6MT4nrcxuI/fCVXlCipx1WJeRamYJVJRSJJoS3Ls/uen1m1
	 6nqBrE+UqBCKdKeD3wdi8YMY422gm26Mq+9w7T+OiYJn96fuU2Y6X5jnoV8OR1JYDOPN3
	 PTzcyw2PPemTG7U10aWIuo6N5On4P04ae9/JZOxtf/QKmiIsmPO3LHpFzhjYnkXrIcd1F
	 dO9NePd5jZ19Rqdmrk0znPYMgtq08yHg89hf6G5qz9WamgfkC1UOFelMsYld9kCkTng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305686;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oB0iFPbhVp4H3VID4Rxt7Xdx6q5vmcTiNdnU/280s58=;
	b=ATsKCr/CeGTCg+ibpDu9pgvaeZSPqqS8z1PEkeOi73npMDwCGbX0pK4x3YotsdP8XeEf
	 nHANJgyzXwlNWl0gpEoIxv2nY4o5UnEMfCe/MY4SsgMvsxyy35UzkPtDqLVSXZ/NNXrKv
	 m6x3ZN750QHxG7Spb4NdtvzMkbyXyw0igKXeK3ulORbvHUgQhHY2ldTR2Q3nrD154Wefh
	 UvRyHYfYj90p1D18lJffEZRXtOiCL7lilOjoP3EbKrQ4ZiafHIRyHNrDMXqwx1z9zZFgf
	 eP5ICBzgHLpEsvgpLUCHsF6E7wPiSWIjBfjoibtk5xPTGkdCjPDy1rrxsyS6OXmHtVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7vfzw7M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2637606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7vfzw7M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 562CE1F000C1;
	Thu,  3 Dec 2026 13:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305686;
	bh=oB0iFPbhVp4H3VID4Rxt7Xdx6q5vmcTiNdnU/280s58=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I7vfzw7Me9qG9RDURCXHjCcDTfgZaJuEoR177J+kawWGCbkMDBpYlpU+o+LD9t7BT
	 1MHgsr7iLWR0rJIdXwoTHQZptiRsYUxtM+QMiyiY+MWSg/BE8I+B4r+IDDjJmIGnPr
	 IdYJVi5/s3L7HNSGQSe57ZDHLZA67AFbRhdV5AVUV7RBpk+HjbWxY0xdbfkw6TvvPf
	 0ln/3RI2M7zPN7qWp55cL8jlzI49EKuUnb3BF7TBsPfUEaQh0JLbMy7GM2QLjEBz+1
	 qbxzozCiNZ19XFsMHUP/unT3CiDlgUXJ7N445QRRod6Y1GDc4qdmcrgYpU6VzaQN69
	 /ukljdJngc80Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Ivan Lipski <ivan.lipski@amd.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Hugo Sales <hugo@hsal.es>
Subject: Re: [PATCH 7.3.y] drm/amd/display: Hold the VRR vblank reference only on active CRTCs
Date: Thu,  3 Dec 2026 08:47:38 -0500
Message-ID: <2026-12-03-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202143058.3202995-1-hugo@hsal.es>
References: <20261202143058.3202995-1-hugo@hsal.es>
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

>  .../amdgpu_dm/tests/amdgpu_dm_freesync_test.c | 99 +++++++++++++++++++

The new KUnit cases call amdgpu_dm_handle_vrr_transition(), which 7.3
doesn't export: its EXPORT_IF_KUNIT() came with 7f50f13108a4
("drm/amd/display: test VRR transitions"), which 7.3 doesn't have. With
the test built as a module, modpost fails. Could you send a v2 that adds
the export or drops the test hunk?

Also, how do you want the IPS follow-up handled on 7.3? With only the
driver change, disabling a CRTC that has VRR active reaches
dc_exit_ips_for_hw_access() in the on->off branch, and IPS stays off
with all displays off on DCN 3.5+. Your RFT
<20261202-amdgpu-vrr-ips-followup-v1-1-9ee6b801271e@hsal.es> fixes that,
but it isn't merged anywhere yet.

The 6.18, 6.12, 6.6 and 6.1 backports look fine; they'll be queued
together with the 7.3 v2.

-- 
Thanks,
Sasha

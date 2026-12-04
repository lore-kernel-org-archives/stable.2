Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420441;
	b=XMPItQJxYpYGGjdtF+Dw5jEoKr1eYTqUCxwP+bpAOF9Ch5PJcjYcm3SjiUmWmTgZayBb
	 uSC2uP6Rx+gBS0YNKm4WfT94U2JUmPh1Y8KY8LHasAcaTk31sB9xXAmWPT/zbAghxplGH
	 fgVk/0ryFO62y7FKNtVYU8NDxf6U5rZtPkhZSvy5h1aXbPdXaDY0Z0Rd2YPSqskX7IGj+
	 +D8Sn+TQ2LpZv6xeZ8DaQuXcW5r4ZfaCsbVooZX5quSkLd7ZOZrojPJjyq2M3pkhzQhfD
	 /92mP8eicHuTPb9a1UkzHnryTiopP4JdRqyDlzEQ7be4VWfjCDES3+ZCVjYSJ670Wyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420441;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KpphMUM51/Of6muhdcTkUh/a7TO/Xxo0ApLh+D28pHY=;
	b=YfpflGWNKNGOlhb5Ra7COBomDIKRSbWiXdvZ4V26lxb/GOpXTtizhJA5kpGAMlx/RdO/
	 tmGxiWJeB2PjCtYHfjX4BOROON4DjdoVF+jwjynSa4xF0O2MMsQIEdnJ385Djhwv56dQ9
	 +5HO/JfeM447iCrxMa6U/nFohEH/cTXlCKDr9kuWISYhkKzepQFgFp2i+iQ170469rokk
	 D8XPSjh1dRLS1ItzbU+Sw/NDVNGdb1gjQlxivn107JQJYIhg9NJo49nnYVxEgIESNvSHx
	 V7zsfLnko26ozrWlOxylp0Ti5pA0+AT5Etk/jY/8tpHMGrxd9v0ZHKguC5Uw7pWRjTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UaGcxr7t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F7D8606A33D;
	Fri,  4 Dec 2026 21:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UaGcxr7t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F7A11F01813;
	Fri,  4 Dec 2026 21:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420441;
	bh=KpphMUM51/Of6muhdcTkUh/a7TO/Xxo0ApLh+D28pHY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UaGcxr7tGJoTzs4Mo5KuCypapztB8rWMAWUBlBhtrV1jKHT9BFSQmyM3kK4IW4LMy
	 VNy1//QPhcSYIfUKNU1BoB7FOiKIm46eoC7fzJR2WCLGu50zTxBjCWP360d3GqFrSo
	 Z6pDw6vqeA7pkjeSub6IjnnE90t9p6iAMA/dI1oUfovZ49f3XB6VsX/TqWMu/ZqO+z
	 ICzYLszDONuuilOmPuxtCjuVdmjJ/2u8wJGaBSsp8w3OJtni6apz+lyAOjWZ+TATgz
	 joJJbReNERBVMlKDU84Qhi+4fyxF9ihYVv3cZW1Bg4mhTgg/Hw+I/CVbG1xNPsCDqp
	 p5tMg5G88s1vA==
From: Bjorn Andersson <andersson@kernel.org>
To: Maximilian Luz <luzmaximilian@gmail.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weibin Liu <liuwb@xiaopeng.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH] firmware: qcom: uefisecapp: Fix GetNextVariableName overflow
Date: Fri,  4 Dec 2026 15:40:02 -0600
Message-ID: <179642032006.1328189.16129183660845468460.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261105040140.66496-1-zhugl3@xiaopeng.com>
References: <20261105040140.66496-1-zhugl3@xiaopeng.com>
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


On Thu, 05 Nov 2026 12:01:40 +0800, Guanglei Zhu wrote:
> qsee_uefi_get_next_variable() checks both variable-sized parameters of
> the response before using them:
> 
> 	if (rsp_data->name_offset + rsp_data->name_size > rsp_data->length)
> 		return EFI_DEVICE_ERROR;
> 
> 	if (rsp_data->guid_offset + rsp_data->guid_size > rsp_data->length)
> 		return EFI_DEVICE_ERROR;
> 
> [...]

Applied, thanks!

[1/1] firmware: qcom: uefisecapp: Fix GetNextVariableName overflow
      commit: d3d7131e0638f818f9f8f2ebdcd052d42e33ada0

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592266;
	b=iZ1XS0AiwP8YI7JCFi+zt978QJLT5Mvp40O/w0zYp4ADuMaNDMyIACpEkJy7hEmbD44s
	 85hq4rY+vn2gxaynbyxvUJBLf78eSkPr6vNkpGpBJvVxEONEmo4pZrF6fkfcv2DCguqQj
	 QQUIBZfFD6nKZFvHV7fW0Ysp6bpVLtMLPFmIybmEmYvlw3JZI0iAVCkGMVi9saqhfy4mV
	 KKHbaXbru397qO8rDUsKRtGr4LJSFkSzJEk+Siikjw4WsvXY8slyjpZozcRXmVyBuMXjG
	 w8LQqq0dOmNk++bqHbNW6RPee9kwohVRk9MswyBBkBOquz0d+4yZmHj/8Q0ZJPN+Avg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592266;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mzE8BLjwWXRLKD0cGCOd1+ZMdvumqHtIhr4Gvzbfv8E=;
	b=h7rABgihKqlmxLqHeTZFPdsl8HKQqJEOVn3rHyBwUpBcpcXmXc0ymIP4C2FR99AauUN/
	 /b++q+E9h0/M42GqpevT3AQ+LhvSOSD4qhMd7S0pjRSYRsjPU80T/KbfER85PrQ5W5vpJ
	 UQzlfHV2xWywT55JjlwQ49V7Rl/gVI7/gU9qtTh5jN+9+gzITNhKzgChVsyYUYkN6yqdf
	 uoymyI6v84lOskYkGCuERsjD0rTm7TS297SXuBE/8vFbnBMlMnJHSH/AHbCZHw8XBYjMb
	 C62cICu64QYGaXGdWUpIIS2IbDxd6xp2UswfSySEhopOt/DtyLTjfP/bHbOJklOelMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDNv+o1H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201D5606A330;
	Sun,  6 Dec 2026 21:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDNv+o1H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 426951F00A13;
	Sun,  6 Dec 2026 21:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592266;
	bh=mzE8BLjwWXRLKD0cGCOd1+ZMdvumqHtIhr4Gvzbfv8E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hDNv+o1HMiXV3DHi1Yl1w4Tb2crkm/ebTUkuTayGwCHcDgC7lLHsHPHZmwaYFUThn
	 WPd9TZsFgZMrvXgHm4mMv0E7sA/b6ma7sL2DqvvLt/Up8EmHBfVwn79KTeaoixNxQT
	 9VZJZkrQ4jpE/nEJE1Eb4N0LF8ScdtOaXu5SCU6kW4aihLdzT960siAKX663pUCv48
	 KebgH9b3c/yIxqZN14Bu+kYmOUjBLciPCA2gW5icixtjHwTjLI0ptGBy3+Zl1rnoKi
	 fTycN3Q0zjxF6ScZkxUSxGAfHdxjxClr9qBb3QdSQpZvF8ermfLsOJQocOZlFyMDW+
	 v3cD/U66CbH6g==
From: Sasha Levin <sashal@kernel.org>
To: stable <stable@vger.kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	"almaz.alexandrovich" <almaz.alexandrovich@paragon-software.com>,
	ntfs3 <ntfs3@lists.linux.dev>,
	linux-kernel <linux-kernel@vger.kernel.org>,
	=?utf-8?b?44G+44Gg5pil44KS5b6F44Gk?= <1691565877@qq.com>
Subject: Re: [BACKPORT 6.18.y] ntfs3: fix OOB write in attr_wof_frame_info()
Date: Sun,  6 Dec 2026 16:24:03 -0500
Message-ID: <2026-12-06-1-daily-reply-0012@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <tencent_67C566122EF5FC0064BEA77899BB87B04908@qq.com>
References: <tencent_67C566122EF5FC0064BEA77899BB87B04908@qq.com>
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

> Please consider backporting 859d777646b5 to 6.18.y and 6.12.y.

Queued for 6.18, 6.12, 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha

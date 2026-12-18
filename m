Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598390;
	b=Xb8RsxzBk/t5rx2BpeCILXY6blyngQnri5J2WRMDWppbPHcUHWBe8TxavSHhtwYuZyhh
	 Qcgf2Qok4/MC0GT+iGUMM7vVCJnxADNHoaopb4f4JHLKxeLWd5c6d5POSQeOe1EB3dM4k
	 vHydUU31ruotFS3R20aUXxa0eyQaYywlkvLz/USEiMCM1l74uBMmFf9kCZvp9bxqItTJ0
	 Eov8QRfUlCQ+Lh5BrYVsIsZRa1AGL/PuaMnfztH9tjASuVKf2/kCHyNmWGcqPAiMfKkce
	 STIqbPPD7rBiSRQUkVp/4QyltI4ZL4DjJFSUItRCF8O/YRGIHpmgTQ4QZXZYGXVwUQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598390;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vk99H9MIaiqd0/pW8UdYMt3Sog41QsUtIOkP6TFKLCQ=;
	b=vK56lDwV9zj6um5aYJ9NdSd7UIxoe+9TRQNQc2XRs+Uu2nMoJJmhNeRHZWsedgDcZCuQ
	 PLebBegYYMrbgjjfZjhe25Lom8QhJ7/U4aH0l4Fl2P8sL6p5GbjeLrqzngDqdZ1XYMM+E
	 I0gA6Px2nqFKTXMOQSQbntMYZq/exWB7fez0BKNg4kdQwCEHYnRahRTsw0KkOCcIWNV8Z
	 0ZU8ySaK+6vrJ6FY9BOptrl4pli20XDcPmKS93rrSSNdKimjW7Y95pbyX6uxSHBSV/MaK
	 DH+O+L6LMAmlDOJZZsZJW1xh0tbbp61NIwB/WZDRCkhlP1n2cGQmVGKAR50u9Nk867g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXDhLwID;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15ABB606A697;
	Fri, 18 Dec 2026 12:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXDhLwID
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 166341F000DB;
	Fri, 18 Dec 2026 12:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598389;
	bh=vk99H9MIaiqd0/pW8UdYMt3Sog41QsUtIOkP6TFKLCQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dXDhLwID72Qj3wlfcIJpZGstb4hTAxgQQq/3f8PNd3OfkoKXAtWcqFkrEZ6JNpm1q
	 s9eYcEzsrqDbmQAkTMhpg5oKW0wo6RXWTE7VdgewMW70IYYcrhTziYQ6TaA6bnndVu
	 TyjcZzirEYCI1IGv5g4rnYcIJczp2LauuQ/xBXXA+Ry2qPwm9zrMo0WOMVQX6CjHBe
	 c0ZnuLw5m5VtYwjL5RhAVJIFbT65vAf4UM4GNyA5U4CUAs2mXUF1KIZm05jWZ9WTOY
	 kvnAdJfHkFJmMdBPK3gn1m7I8c4AqZ6NNDLvMm2T/wYpTeLggUZyw3b0BoldHpjUio
	 b6Q3tR6Rqczyg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	netdev@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>,
	gregkh@linuxfoundation.org,
	Pedro Falcato <pfalcato@suse.de>,
	Bjoern Doebel <doebel@amazon.de>
Subject: Re: [PATCH 6.18] net: skbuff: limit folio refcount when rearranging skb frags
Date: Fri, 18 Dec 2026 07:52:25 -0500
Message-ID: <2026-12-17-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216151539.809418-1-doebel@amazon.de>
References: <20261216151539.809418-1-doebel@amazon.de>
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

> [PATCH 6.18] net: skbuff: limit folio refcount when rearranging skb frags

Queued for 6.18, thanks.

-- 
Thanks,
Sasha

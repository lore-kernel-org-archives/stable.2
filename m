Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507167;
	b=P0H3rj/YGCEEQqbfmJG58Z4IOArPwk44CjKiJXeYVG5i5IUCpEbxAkgaE68V3JVXQdaw
	 dAjnG9AfeCzUgMJCidSPIV+EOJ+K9vQQ72kBFO3ds+28LN+uPhMuUgRBxaSCCfOJOZQS0
	 tye511hACdGx5sMWWQmsdfEoGiQPVL1baxvwnM9klWAKNyyk6lMA/6GHW2zy7bK9Tds3r
	 WxCEL/NeSh04dHx8EfdkVCsmazqbhyN1bRgsqVe1Gpwah2IrVZ2MQMqv7F/KOnuchmOEC
	 xHn+YDGFmodeJuSnxF4qfXIRV0YzB3aVZ3bSMkDLVqVdYi7TFmVg6bbK0RZ0suXelNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507167;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=m36fr3sU9JPEwKN8rCP7IUzQU72azBGsMyrZ6PLSJXI=;
	b=ryNhO+BeEdn8X70d/WN2HkrT+OQlfC2P1TCAtbvaSDNqIIHEHf32Zdp0Dtn+QsnNGKkL
	 Q/++VQ1N7tMnvMiZR10OZsvgsEAhoctokepx2j7Bzbkkl5PupeLBpaAXJHueD9zOxfrux
	 mfX7Z0Gb4L5JtHaIuIlxLQl7I9Qpr3PpKSIwpNnnvy6ZryNu9Ve0HPl9W8dSVGB9xItPD
	 KyIHHTc3tqVa18qqFe1dhcj6XxNg+Q+skmz+FnrqniuKTOiNxCsFND5XqMUVmVm+ldU2N
	 cNW/yR/1or73tOc7RQwdFxJJyifsHpqKqNKf8CDo7GCsmDoPsGfyl/jF55sXL7Aa5BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQncvif9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E02606A31F;
	Tue, 29 Dec 2026 01:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQncvif9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59F7B1F000D9;
	Tue, 29 Dec 2026 01:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507166;
	bh=m36fr3sU9JPEwKN8rCP7IUzQU72azBGsMyrZ6PLSJXI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=QQncvif9LAR3s+8XrORChMpEzGBPgVdFRpCSRyW+uilhaf/QiONt1SDXymqwhgNZe
	 VImsSFXRAOFZWpO6yK7W7myV7l4kCU5ujbMcqGW4is+ER6zraNAyPCikAi4i+XMVOw
	 jtrq4lPtt269Ca/5AVVBuF6JDTPswStrQnAjxZIQp5LgedS+VRSTz/e32ltsBJG+wb
	 ny2aBEoCc+36b4QVjB7OQJKQVAHeqLknDv5uWGyBj6BoauH6a+vvJQfyY1WDppHtAS
	 f28kS5IySPNwSzMH7MOP1+xHvbQuuBAO/r9WCQZYnC/fpUdhksXjKrvS+T0+BaiNNJ
	 rJmlBs57lTM5A==
Date: Mon, 28 Dec 2026 17:19:25 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Hyeonjun Hong <hyeonjunhong330@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
 <horms@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH net] net: qrtr: don't flow control messages to the
 control port
Message-ID: <20261228171925.4bdbdb81@kernel.org>
In-Reply-To: <20261217123439.2226605-1-hyeonjunhong330@gmail.com>
References: <20261217123439.2226605-1-hyeonjunhong330@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 21:34:39 +0900 Hyeonjun Hong wrote:
> Any local socket may send a datagram to {QRTR_NODE_BCAST, QRTR_PORT_CTRL}.
> qrtr_bcast_enqueue() then calls qrtr_node_enqueue() for every node with
> qrtr_node_lock held, and since the sender is not the control socket the
> message has type QRTR_TYPE_DATA and goes through qrtr_tx_wait().

Please address AI review and repost
-- 
pw-bot: cr

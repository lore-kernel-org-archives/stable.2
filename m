Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663176;
	b=yCWmkX/nFi4o/OjTMmiRHfYkQ8f4TbJ3IovrcRGvFEMmcXDWz1vycJ2D/REtCwFxjGrN
	 aAGgGRm5PL1To5GgbCMgwvXYrQKzsPSqIYV/3CNOQTSXabtrV0eKLJVsr5WwZ543wP5GI
	 Qu8OOLrH7tc8Cp6+I/v8u/GJovbXXmyw0Krd/V0n9G0Jaz4gE9ltiU5PPkbmOjYfeCBzy
	 /zf9uSOZIzye4MhUgI6GRZ5lSWRIBB5HijiEQuACk2e9yAlZrPKd52BtV15BqSUnuKWpO
	 +F+F44EeP7i8xvLctjhzLq4/DMbfxHUZMbIN0aalyjC5bFdTPBqtMJ/h7mC6typlViw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663176;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=duzqOpP9tJxnITml/JG4DQVoAOTAy/tOnq9ax8jZoHU=;
	b=5RnAfT6JHdh68ZsnAF8ZOtIMf1V87/6dO45+zYkAAPi1uSHF1gW4j/52F+wCkOPVhzyB
	 6r53zCLurfBVXOd2t/yZCQkktHu4ukPQH/jd172DEFSui9JkEmiTgQAQU/XIx40KUbm56
	 /xp2HvsiCljamNAIFkFs7tD66rwN2Z8zIh1X3PTEO5v90FQZs2m37Z1G+JDnX/D1kiFyG
	 VK9WiNPvxFeCa41RIAXsaoXgfp/R1DxUAnzaiFJmQ/32skbWgHsOUPDPqa6KDYGeSwK1l
	 IWVJME7ExSTglSmtkYumQLXZ33QR+kw+qbnMGVjEcuNg8xErG6ARVGex2XVsg9/Da7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpSvKfSo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F802606A683;
	Wed, 30 Dec 2026 20:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpSvKfSo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C592E1F000E8;
	Wed, 30 Dec 2026 20:39:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663176;
	bh=duzqOpP9tJxnITml/JG4DQVoAOTAy/tOnq9ax8jZoHU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bpSvKfSoWDZy8p9bj2pKuhW1yU5gcXzxzVP6s16gHY4R07wVtSn79bgpI2XoUrkKu
	 UirJvFZKNqznTCGVi6ZiRfrgXoFSHxJVdeQHTf5Zaq8L2095nK1FmitH63BaoM/TBO
	 SXyytheZR6qdooymcModycpm0GqV5xrFBuNtZHa2AG3NZXDqlC2cqsbs105VP6ljGi
	 kfB4+84kuaQP1Fi8Dr/zFlHjWGiB+jzE0OL0YOv5o3PmpzC1ZaDCBFYaUKKm1Hv+fB
	 mt3rPsTBqlPhtEadglUVRm4WW/4WvdeOVnYU1c6mSeuk7vvONQWnrwGuJJZFbrplYQ
	 zQqdAaN4dp3iQ==
Date: Wed, 30 Dec 2026 12:39:35 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Minxi Hou <houminxi@gmail.com>
Cc: netdev@vger.kernel.org, aconole@ovn.org, davem@davemloft.net,
 dev@openvswitch.org, echaudron@ovn.org, edumazet@kernel.org,
 horms@kernel.org, i.maximets@ovn.org, i.maximets@redhat.com,
 jesse@nicira.com, jhs@mojatatu.com, linux-kselftest@vger.kernel.org,
 matttbe@kernel.org, pabeni@redhat.com, paulb@nvidia.com, shuah@kernel.org,
 stable@vger.kernel.org, tgraf@suug.ch, willemb@google.com,
 zoltan.kiss@citrix.com
Subject: Re: [PATCH net v9 1/4] net: openvswitch: read the datapath features
 once when sending an upcall
Message-ID: <20261230123935.3f78be55@kernel.org>
In-Reply-To: <20261224065246.3615325-2-houminxi@gmail.com>
References: <20261224065246.3615325-1-houminxi@gmail.com>
	<20261224065246.3615325-2-houminxi@gmail.com>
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

On Thu, 24 Dec 2026 01:52:43 -0500 Minxi Hou wrote:
> +	/* Keep the hlen decision and padding test on the same feature value.
> +	 * hlen is the number of bytes skb_zerocopy() copies into user_skb's
> +	 * linear area. If the value changes before padding, pad_packet() can
> +	 * extend a nonlinear skb.
> +	 */
> +	features = READ_ONCE(dp->user_features);

Would be great to get OvS maintainers ack on this so lets respin for
some nit picks...

here: I think you should drop this comment. It's obvious that we're
doing a READ_ONCE() because the value may change, and usage of
the local variables indicates what flags we need to keep consistent.
-- 
pw-bot: cr

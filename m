Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239278;
	b=KuzwmQOUZ5IHLGe7o3DV03VdE+GLiWEaeoXrGQbNXkg2RVLHiYbP4CLwQwirC6NecH3U
	 qpMhoEvRwbjdIyMvZLc7ozXXywWidIuKCSJUPlyUNRibWiAKve3lVx4tPTkylbHeK6C59
	 9hKVQO7m2k13UZ4UGU6kwQD6ZqQ4/sNPwYQWw1Ol4eyVHsTRM5l6g320ozI+7UkX7sDrO
	 xruHE5x9Yd8NwpVEaBLXy0u3EoHx8dBeJDtKaQ998vQnIIGHk8eiV0jwK07t/LRTehayy
	 u5SB46RLmAFfQ4uvI2uxS03OregAsdRUAUQQWB5Sj4w2qwqvgWqSHbdETwbwhhEAXkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239278;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7oBIIcIkg7bO2kzZePP+AU+/WU6cwyQG/Au03WbSK6c=;
	b=VT6ZNmQ679niGFXLYzLgtxT/OhVoF1Hj/b3K5nYSpyD4OTw+c2X3xLjFpCte3hjgM61O
	 yeElRcYIdsYcVhZdoKvk2tPMp1kgyUFaX4mpEq0J6LXAXrcrW0MAh1PhAVRfcknXfJ3+G
	 FvA/3etkdO+S0STS11viiCzVG5p6tawCq0XK9mw2Z00NryF75d5e91VeEg6w2dLsiaDGJ
	 uwP8cRi82qPstw9koi/SjZZ1Z3fn5yFcehYGwNQVGSbLDrjN5UiZVFcvFajagX5VQXQTg
	 axfWQz3J6yQQoZ8GFagmmeOV963RvAXjfH2nmPiwR8Ixcm6hM578ggma0FObTiQN9yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4cLoIsY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A364E606DD8D;
	Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4cLoIsY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B28A1F01825;
	Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239278;
	bh=7oBIIcIkg7bO2kzZePP+AU+/WU6cwyQG/Au03WbSK6c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J4cLoIsY68lucIbFKkA6uGzcFH9xqEv8UIiwD2kNvBz//bNwT4pcXFCd1JI+3UWLa
	 546FAEbi/QjrwZ7QnWS5lwTUozDBWqZAyCxy0b6zGrG0VQ/M2xNP4lzg+QW5Ko0xbq
	 285quiteXiFvKAOmhSJCWSGZQMH2uQhtKH4NI8qoqHdzMKBZQD78vEhUwAiLWFIeGb
	 vt7UpQPFP38DBgI4z6UWLe4dFmuR76P573NTHkQ/7+pJSubVkSSkyL+3AfKmVUfsYH
	 fBfdOR7zzQNfSne5kedIq9ucVH6zvQZcRHgLcL4XrzbWfi3YegrLHZ0zvKUoSfduOl
	 dxZECgADWGM9g==
Date: Mon, 14 Dec 2026 10:07:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-wireless@vger.kernel.org, stable@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Francesco Dolcini <francesco@dolcini.it>, 
	Jeff Chen <jeff.chen_1@nxp.com>
Subject: Re: [PATCH] wifi: nxpwifi: set adapter->wiphy before wiphy_register()
Message-ID: <20261214-transparent-mosquito-of-merriment-cf19e7@quoll>
References: <20261212150435.3848481-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212150435.3848481-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 23:04:34 +0800, Yuanfu Xie wrote:
> nxpwifi_register_cfg80211() calls wiphy_register() and only assigns
> adapter->wiphy afterwards. wiphy_register() publishes the wiphy and drops
> rtnl_lock() before it returns, so nl80211 commands can reach the driver
> while adapter->wiphy is still NULL. The driver then runs four synchronous
> nxpwifi_get_802_11_snmp_mib() commands that sleep waiting for the
> firmware, and regulatory_hint() when a region code is set; that keeps
> the window open.
> 
> On a 2x2 chip, NL80211_CMD_SET_WIPHY with antenna settings reaches
> nxpwifi_cfg80211_set_antenna(), which dereferences
> adapter->wiphy->bands[band] and crashes on the NULL pointer.
> 
> Assign adapter->wiphy before wiphy_register() so the cfg80211 callbacks
> always see the wiphy, and clear it again in the error path of a failed
> wiphy_register().
> 
> Fixes: 73b01e57ed3e3d6102c0cbcb21f62086c5429437 ("wifi: nxp: add nxpwifi driver for IW61x")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Tested on v7.3 (x86_64, KASAN and lockdep) with the v7.3 nxpwifi
> sources built out of tree and a fake-transport stub module that runs the
> firmware handshake and calls the exported nxpwifi_add_card(). The
> unmodified nxpwifi.ko registers under an 8 s kretprobe window after
> wiphy_register(), and a userspace NL80211_CMD_SET_WIPHY is sent from the
> other CPU. Unpatched, 3/3 runs report BUG: KASAN: null-ptr-deref in
> nxpwifi_cfg80211_set_antenna() (Read of size 8 at 0x1a0) followed by an
> oops. With this patch applied, the same command is delivered inside the
> window and completes with no report. The changed object builds with no
> new warnings (default and W=1) and checkpatch --strict is clean. On
> master the patch applies with offsets; it was not built there.
> 
>  drivers/net/wireless/nxp/nxpwifi/cfg80211.c | 2 ++
>  1 file changed, 2 insertions(+)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof





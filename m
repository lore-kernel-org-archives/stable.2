Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366808;
	b=20Hi4onjMdW1oCHObSQ+ZLjv6vqsPDiNxPcrsXwnckeCWzLyuQ4qJSLba6/e5d+uv+zt
	 9xB7gmgXlHTd18kr9Q6kwCHqPsJ27z4toOoZoNBVasPgMT9r/Ea2RBK21hWp2V3t6fLqT
	 +5OURVQbj0c0kNihzmayfG446Mbb7PFok61apSD9god27qVPWsoIuJ33xzxsf/dBUO8DA
	 vEHH46VuEcxxjs4r5XoM1p2SbSSmMK3fa3In4IWpiTu/mm2KxrNBL/97MsX2dYh4kNrzq
	 Gax5TdyxfSwhGQxRtrrjoR1q5MZwE9u872GZEs732h2sBS9hWgZ6M8BkgEJfvDqyj1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kPVEC7mUk+iqMo8TlK9/K6M3WTgO6hwjxbsn9Hk1NvQ=;
	b=4FKpJbW4C4UEg0pGhvlrv0qlSAGRFCJf3twsmPbgI1TUc69bhjS8MqUBSyycEq9hwnUP
	 U4s+c5xxqY3enXWhNRYpBifxgyPZEKKm1r+15htKIqpO7uEPOVecDqQvx0x4jU/ZN13qO
	 NViGahIi2Nr+lJN8T9F8OmHwu1tiUU2+UVm9iSwju65VioJ8rSlcazkPKMa/tIZpUsPqm
	 UlfX0VVjdRkeLsJwUMp25lIMUSt7tlJ0cBlNhj12Nf8SfK7c16Q8J6XnGRpDTTwFAJJSV
	 ozTyyXSmq3cWfFxmDeQDNOmuHWpFAbW8Q4iXAuNi/M00M79GAKkcN5sYJT6tBCZGfUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvpn.net;
	spf=pass smtp.mailfrom=openvpn.com;
	dkim=pass header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=L+SA2Icv;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E9B606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98E9B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvpn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvpn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=L+SA2Icv
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492690dd5daso979881f8f.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvpn.net; s=google; t=1797366806; x=1797971606; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kPVEC7mUk+iqMo8TlK9/K6M3WTgO6hwjxbsn9Hk1NvQ=;
        b=L+SA2IcvOsZO9seP2Xl2J7BoItOm5UMrYxMFk4+/9q5JUd7XdKgOKMwHKRZJ6BLchC
         YPWh5M/qf4xneWUWwu+VkaBI/52eMJwN8ioAYFf54re3TX45mYq/lTBkp9cVzloMukeI
         oQ+YzhXLLETsDBcw59PpPNaKhr9X/QIInfp6/4L3Yhjg9kZTqZnvi0HMMe2kRvBdzvQV
         yt+lcf6vh/CcQLapF52FE2re/LaDCZ8a4TmISAabfy9S/bwTHRa9GSDZgOUEXUPUibDD
         +aaW+WkYmRhfN+t/4X/1+uhv3D+7iKHaxdu6d7FjIvxRmTtXMtgc4K07zs7xatvzqSZP
         E07A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366806; x=1797971606;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kPVEC7mUk+iqMo8TlK9/K6M3WTgO6hwjxbsn9Hk1NvQ=;
        b=EDGxg2wGfIiog5nKQPrq4Mk0IGWv/Bs+oB+etrMgadnk/qvgLW7GGCynhmNbkkanYl
         Lm32o/k+kN+8J8B5ZmEi5VnqLtam5LEPDiiuVhqpoiefOzFT7DDaFk3uouIxGRMHLp/b
         xdl114z7Mw4j4RCVTlMFzLP5kZXogdtT0uZkxrwggMAV4j9feB+Y5krf+AbIbMJySGZZ
         xneWBbS0vjBFHxF6FinoBvsEjwUKCSaBQ0FZfSOtaF/STf5lS7sDtEMptq0th2XR+0G3
         elNwMhdW+ZmLahctY/kLsxFCbw8WzBcXkWjSTDnLivfI/ptsHwYh6p8YB/ajXOmkgQSW
         95pA==
X-Forwarded-Encrypted: i=1; AL+hErEVtvVg5Hu70Wvh0V8VhOMUJaYPXdkiKqkdYpRtT3Ao6Z43wWX3YjOAwOmzb9aTqiH7fOKIZLc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFll8DgcQc5mnn1M+8N34gALqIRow0v5vt3ceBfUWn0AFJAhtim
	EWsChTwShQU2Gh5yRiy57jXxSfAjmpN6kwrBKVguR6q5LNCLtTijm+oTOnxu/EN5It+H1Sw8giY
	OuJDmltCqYfgPJlbzKgCeMXhsSiNkl9HIuB4B0NE8zev7whGi6fY=
X-Gm-Gg: AZFdTZeDCVlv+IGORJ1zuk494E3Jbv0vOCj0qus5AUOjtpd7BiBgsqtPNr2lSUaCWK0
	VSIODELQWYa5vCsHAf3xL4HfZDbVg+jqTgE2EhDSnYl3Czl4dwwajIFG/u/sTMEzki236HX/mSo
	h9gE3npiv7tNARona+Lb7YhR2V+vDR5mE3lECeH9ttrs1THibVcx3pEBsR+HxeNd1AbwdvqRUNZ
	+e5pYoHOzzoUF19fjVuu1v8gN7AQV+PdCxLMiNgqHchNiL/MEvM/qJTaYgc/NMczrX2nSl392t/
	GyhHVFgxSfhc2xLy97E1D8ubHn4DIZdC+WMS3kVoFxHJSEcGP+TEdaGWbpboMgl71fSNcOuXLBZ
	aZaIZ9W4FjjgjRj2ZgfUIlT9s+9GJ4YGp8If9k7J0IWg/EERmf4NV7XPIDHTOX2biwRTxYStT3T
	oJ0C81rfVrHWqnStyWHifePNRf5c0wjTQDHHX9YErL7Z7cjwimBe9tI7Y6UlZydTesJG0yG82JH
	thJ/VzDgH2erbgHq8hX33iiV/DN/INML0fKbOs2Pxd8C9XMez+X1kgmB3Y8SHQfhH9KiVXSiVaE
	YhEpvb87/MKEh6iELxOEMQCQkUxvioN4N9ffSVTNRTDv+c/NfpIHxxkfXMVrNsD0RvR2JVDi39G
	RZzDgrq/TBqvE
X-Received: by 2002:a5d:6f0b:0:b0:48d:ee35:b3fe with SMTP id ffacd0b85a97d-4ea7a7921d4mr116041f8f.8.1797366805930;
        Tue, 15 Dec 2026 12:33:25 -0800 (PST)
Received: from ?IPV6:2001:67c:2fbc:1:300c:9ce5:c06a:425a? ([2001:67c:2fbc:1:300c:9ce5:c06a:425a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm737428f8f.28.2026.12.15.12.33.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 12:33:25 -0800 (PST)
Message-ID: <0df3bed0-2265-4ffe-85f0-feea71edd2fc@openvpn.net>
Date: Tue, 15 Dec 2026 21:33:24 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 4/4] ovpn: recheck UDP socket family before transmit
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, sd@queasysnail.net, kuba@kernel.org,
 pabeni@redhat.com, davem@davemloft.net, edumazet@google.com,
 andrew+netdev@lunn.ch, ralf@mandelbit.com, stable@vger.kernel.org
References: <20261214135827.1480856-5-antonio@openvpn.net>
 <179734349339.3136.2817664099477785453@kernel.org>
Content-Language: en-US
From: Antonio Quartulli <antonio@openvpn.net>
Autocrypt: addr=antonio@openvpn.net; keydata=
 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
 ifS0+hzvnPVD9wXa9kdjO+0H
Organization: OpenVPN Inc.
In-Reply-To: <179734349339.3136.2817664099477785453@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 15/12/2026 15:04, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] ovpn: cross-family RX float causes peer deletion in
>    ovpn_udp_output()
> - [Low] The comment in ovpn_nl_peer_modify() (drivers/net/ovpn/netlink.c)
>    is wrong once this patch is applied.
> 
> --
> 
> ovpn: recheck UDP socket family before transmit
> 
> This patch makes ovpn_udp_output() check the socket family against the
> peer remote family again before picking the IPv4 or IPv6 UDP transmit
> path. On a mismatch it drops the packet with -EAFNOSUPPORT and schedules
> peer deletion with TRANSPORT_ERROR. TCP now uses the same shared
> transport-error work item instead of its own deferred delete work item.
> 
>> diff --git a/drivers/net/ovpn/udp.c b/drivers/net/ovpn/udp.c
>> index 055cdb1bee13b..b61df89453913 100644
>> --- a/drivers/net/ovpn/udp.c
>> +++ b/drivers/net/ovpn/udp.c
> 
> [ ... ]
> 
>>   #if IS_ENABLED(CONFIG_IPV6)
>>   	case AF_INET6:
>> +		/* IPv6 remote on an AF_INET socket: the peer floated here via
>> +		 * another socket
>> +		 */
>> +		if (unlikely(sock_family != AF_INET6)) {
>> +			net_warn_ratelimited("%s: peer %u: IPv6 remote, IPv4 socket\n",
>> +					     netdev_name(peer->ovpn->dev),
>> +					     peer->id);
>> +			ovpn_peer_del_transport_error(peer);
>> +			break;
>> +		}
>> +
>>   		ret = ovpn_udp6_output(peer, bind, cache, sk, skb, key);
>>   		break;
>>   #endif
> 
> [Severity: Medium]
> Doesn't this turn the cross-family float described in the commit
> message into a way for an on-path attacker to tear down a peer?
> 
> The outer IP and UDP headers are not covered by the AEAD. By the time
> ovpn_aead_decrypt() runs, ovpn_udp_encap_recv() has already pulled the
> UDP header, and the associated data is only the OVPN_AAD_SIZE bytes of
> the OpenVPN header. ovpn_udp_encap_recv() then finds the peer with
> ovpn_peer_get_by_id() without checking that the receiving socket is
> peer->sock, or even that it has a compatible family.
> 
> So someone who can observe one fresh DATA_V2 packet from the client
> can deliver its UDP payload to the other-family socket of the same
> instance before the original arrives. It decrypts fine and passes the
> replay check, and ovpn_decrypt_post() calls
> ovpn_peer_endpoints_update(), which installs an IPv6 bind on an AF_INET
> peer (or an IPv4 bind on an IPV6_V6ONLY peer) and sends a float
> notification to userspace. The next packet sent to that peer, which can
> be just a keepalive, then hits the new check in ovpn_udp_output() and
> ovpn_peer_del_transport_error() deletes the peer.
> 
> With a same-family spoof the bind is fixed again by the client's next
> legitimate packet. Here the peer is gone and the client has to go
> through a full reconnect, all because of a single redirected packet.
> For the IPV6_V6ONLY case this is also a change in behaviour, as before
> this patch such a peer was not deleted.
> 
> The TX check is still needed for IPV6_V6ONLY being set after attach,
> and dropping the packet is clearly better than the oops in
> ip6_dst_lookup_flow(). But would it make sense to also refuse the
> incompatible float on RX, either by ignoring endpoints of the wrong
> family in ovpn_peer_endpoints_update(), or by checking the receiving
> socket against peer->sock in ovpn_udp_encap_recv()? Or is tearing down
> the peer from TX the intended behaviour here?

This patch turns a kernel crash into a controlled peer teardown: without
it, the very scenario you describe (a single DATA_V2 packet delivered to
the other-family socket of the instance, whether redirected by an
on-path attacker or sent by a legitimately roaming dual-stack client)
oopses the kernel in ip6_dst_lookup_flow() on the next TX. While not
optimal, we consider this enough for the scope of a fix to net.

The IPV6_V6ONLY branch was not crashing before, but it makes the TX path
consistent with the check ovpn_nl_peer_modify() already applies when the
remote is configured via netlink, so we still consider it acceptable.

Refusing incompatible floats on RX changes the float semantics, so we
prefer to move forward with this patch as is and improve the behaviour
with a larger change in net-next.

Regards,


-- 
Antonio Quartulli
OpenVPN Inc.


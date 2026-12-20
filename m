Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=87.98.248.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797770401;
	b=iVabqHaGvHS5G9wm1KpXb4rQui1jnWfmR+8BA4RZrY3WO1ZmK7eiZN9c23P9du+qUoxn
	 MAaxoARV0J2HVytQvt2StxVM4XB246krv7QKRKerIzjUPoKVjoCR3MClmNQkvyddeNGp/
	 4J2iatUzMWxbP7jy+yzA4I5X6I6m1Kbhw79hr/NI9Q3t3jYICpSXT4dJ5GpO5FIDgdE15
	 61q9OiGkZbpJEZn1fmMP3QfZv6+OpNbNYV+C0XbnTy8OuFRvs8z2Id8IQ90Tf2AKa4lfp
	 jGrmHr+dgLLOmQnjJf+TykEMGGAo0Ba54sNJ5JB+LeFYrwfroorwTWjos5DY6bmY96g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797770401;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-gpg-fingerprint:X-gpg-key;
	bh=At30RqpIgp5HHCLhwbE9lA804kXoID1uq+EFv2AO0g8=;
	b=ZokVesbUljeDM8NQapMpiybdL4Kueh3A8EKIKEBcoAnIFYqEKT6HMxapGQSaOo9nkGoo
	 OGtwTgbLA092pTkt/SHWeIFCFdLBo9IAh5Ctwc70QQPFJQ2GoN3DdK9IWE0oMjgPAvIdz
	 idHNqVm0LGHmoVNHTSMdwIF6cuoKEFJM5DEavrFdnZrQKZBJ1QthKdsgChnSVNPebRWWB
	 c5coyuf95nnmyLn4di06rQwAf4n/Hm6GH7/tdA0GLx4S/Z/5pNQTs76heGfdQGHzgsP7R
	 w+vAb5NSvZMOAzSQKFWMNKWRKOIFwTr3TtTwZYr1H6/5dcm8IbILWILO8gR51rLADNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=miggy.org;
	spf=pass smtp.mailfrom=miggy.org;
	dkim=pass header.d=miggy.org header.i=@miggy.org header.a=rsa-sha256 header.s=20170316 header.b=C3ZanXlf;
	arc=none smtp.remote-ip=87.98.248.19
Received: from river.fysh.org (river.fysh.org [87.98.248.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3349B606A31A;
	Sun, 20 Dec 2026 12:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3349B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=miggy.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=miggy.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=miggy.org header.i=@miggy.org header.a=rsa-sha256 header.s=20170316 header.b=C3ZanXlf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=miggy.org;
	s=20170316; h=Content-Type:MIME-Version:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=At30RqpIgp5HHCLhwbE9lA804kXoID1uq+EFv2AO0g8=; b=C3ZanXlfuS8/Ln4xhykltNQP9T
	wqMO74XkXBdn8G2x5S36LWMk9fKbzD+eyjyK7hqGFb0X05s+FvLysSNghMRNn0YWUh+Jcml74chrm
	zEClggZFSCNbx7acq9FMb2K2TqY4XYajurjCYuCTDRg+0Khe9L3sX1XM5Em5oE1QqhQU=;
Received: from athan by river.fysh.org with local (Exim 4.98.2 #2 (Debian))
	(envelope-from <link@miggy.org>)
	id 1xfGCc-00000000JJN-3oZR;
	Sun, 20 Dec 2026 12:39:50 +0000
Date: Sun, 20 Dec 2026 12:39:50 +0000
From: Athanasius <link@miggy.org>
To: linux-kernel <linux-kernel@vger.kernel.org>
Cc: stable@vger.kernel.org
Subject: 6.18.69 - ICMP ping often not working
Message-ID: <ayfMlkuF8_AEwBTu@fysh.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-gpg-fingerprint: E218CE1D
X-gpg-key: http://www.fysh.org/~athan/gpg-key

  I'm not currently subscribed to either list, so please CC.

  I rebooted a KVM host and its guests to 6.18.69 this morning.

  icinga2, running in one of the guests started complaining it couldn't
ping various hosts, both remote and local.   Initially this appeared to
only affect ICMPv6, but then IPv4 as also affected.

  The outbound ping packets aren't affected.

  Replies are coming from the other host(s).

  tcpdump shows the replies coming in.

  Firewall rules are not dropping the packets (double-checked with a
temporary INPUT chain ACCEPT to be sure, and watch the counter).

  ping's recvmsg() gets EAGAIN.  This doesn't appear to be a configured
timeout, as it takes well under a second:

1797770195.269584 sendto(3, "\200\0\0\0\377\377\0\2\323\313'k\0\0\0\0\1\35\4\0\0\0\0\0\20\21\22\23\24\25\26\27"..., 64, 0, {sa_family=AF_INET6, sin6_port=htons(58), sin6_flowinfo=htonl(0), inet_pton(AF_INET6, "2001:41d0:303:e2f1::1", &sin6_addr), sin6_scope_id=0}, 28) = 64
1797770195.269798 recvmsg(3, {msg_namelen=128}, 0) = -1 EAGAIN (Resource temporarily unavailable)

That's 214 microseconds, versus 45 (as shown in tcpdump) for the reply to come back.

  The affected hosts were using 6.18.66 kernel before this reboot, so
the issue could be anywhere between those two versions.

-- 
- Athanasius (he/him) = Athanasius(at)miggy.org / https://miggy.org/
                  GPG/PGP Key: https://miggy.org/gpg-key
	   "And it's me who is my enemy. Me who beats me up.
Me who makes the monsters. Me who strips my confidence." Paula Cole - ME

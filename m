Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784176;
	b=bhhugBw2zkqUfJ9+d113NcXZvi7pMhKwrKnco6xu5vntjtgJTmUOh5TvTmuZtVYkQwbf
	 jS9odUG93JroS12gmveeXWsrwiS1e5EczsWt5ITbFTgj9bkiCo1ng9QL1wwSSUydg/yoP
	 CxxwF8T1S+eUTsvBJpz6sxm99A9gFyE4AoOyBzZlUzNWhFAbwh0wCiHw5DRfZxWgWFyFV
	 EY3yzttoT3YkLGhNXd9O7jajWbFyOOXDp/uVggOpZyqLrb9qViTjmzG/XrP/o8GCDNyga
	 QVKUg0nJ0Xai6ws4zwxzOF6AG3KVpeclvyUsjxh9qHuGMz9UALXOdhmHcNPFmHaSZHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784176;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kv/9WRQMeTGs9YWQaH1xyYbGOh4vNW32yGNfnruu8wE=;
	b=mb5zsiOqs/sVSDJfP/vRbb1pTCZKIAMj2YkCH+z62UGAdnXOMauTEoTjzArFx4RVhMnm
	 Uu5/NWdW/3gK+52YXVt/IUzfaCH670xgn3mlgzRRCa97DEy8oLzyx45Ht5GKiv6ixzD1W
	 dvJleFMDaR6I319xTQrulZ6Q0gBxsPhVCCVhfN0o58XwZrbuMOmfaR7L1b5i7YqvTazLJ
	 mEe36Hx0C99HaMRKOw3CXlu3vdNcRtzDCfYtm7bG7Spi+sM652O63rVR8uAV6A/D3tiXc
	 jaybw9G1iwXyOs6F/tW9v4bAdGUO8Erqh1hhfnWkjrHdJHnLjtjvbo291IZmtrZTbAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cNX4Qnsf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D859606A337;
	Sun, 20 Dec 2026 16:29:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cNX4Qnsf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AC301F000DB;
	Sun, 20 Dec 2026 16:29:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797784175;
	bh=kv/9WRQMeTGs9YWQaH1xyYbGOh4vNW32yGNfnruu8wE=;
	h=From:To:Cc:Subject:Date;
	b=cNX4Qnsf0jD7ntwdWFChEW75DupaUwk8izL2Eo8V/f0y7RPlM5M1czhJgJqpsxHDN
	 6FOSN3hzW/Vv4YTvss9n/6XPa+eBuLzMiZBEUNqVHxYFsXBDrADJVoUTZifglTJWAo
	 gQzg2Un3QI3s5aEsJUZuRTZxXqtohulzkvk+duyc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Linux 6.18.70
Date: Sun, 20 Dec 2026 17:29:18 +0100
Message-ID: <2026122019-dance-cocoa-009c@gregkh>
X-Mailer: git-send-email 2.56.1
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

I'm announcing the release of the 6.18.70 kernel.

All users of the 6.18 kernel series must upgrade.

The updated 6.18.y git tree can be found at:
	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git linux-6.18.y
and can be browsed at the normal kernel.org git web browser:
	https://git.kernel.org/?p=linux/kernel/git/stable/linux-stable.git;a=summary

thanks,

greg k-h

------------

 Makefile               |    2 -
 drivers/net/tun.c      |   95 +++++++++++++++++++++++++------------------------
 include/linux/filter.h |    9 +---
 net/core/sock.c        |    4 +-
 4 files changed, 56 insertions(+), 54 deletions(-)

Greg Kroah-Hartman (3):
      Revert "tun: keep the socket filter on the device"
      Revert "net: change sk_filter_reason() to return the reason by value"
      Linux 6.18.70


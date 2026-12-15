Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350478;
	b=Bmjbji9kif4lSvpZX2e9wwBf5PTf9/FS+e6zIkqGWcaHKcfO4eS49wEf9byoMkdmk3kt
	 C9nKJWLzPyVRo3zaGZp+5TupKdkWLW+Z/tIdu1Jsh2cXf1cTHv+C9VSd56/nKBn6VdXJh
	 ZGW5J28ZcNpUfqx8OFZzp1IbxP04I43QinGMbRum1mZ11KSSwdEeUcagRohSWDUQzOG2q
	 kHVY3NiG2+9kCLFvmDlnjQ5kRqIzwyfH/XpEwYMTF72SXo8sp/w2ffTUM1j+880YQpv/e
	 kg6tXReeVhwSnd8bnlTVZQhkdW0yaskeaGtSay2CtPoKdO/MxyLQKMpCO/KZF5amw5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350478;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jeyH+vIWNthMhnyBVl6WwjrF8S1isu4k3Es2SAtJrmY=;
	b=Dri57H28AfF2tYnOFKwRsQ7m+y9lu2uDybnTDJjT/I/qEsL/EgaPwGne/KQU5JDBaw+I
	 jmNDaqEalkDYLkfEzx+T4HEOjyv3nYYZLUbZLYjCC5nO4yamVc+CWhuUmc1bTkoJVpQHS
	 0N1WrusSP0twJQOGeL4b5KdhU5mDQ7iWReQZrNlUkKbVdeozuz4ghA04DKu0kN7DaqXhG
	 VhjUzfA3KJj+rcCLZGLlyhrjDj9s5TXVCXSgpW+oCKTaSqecOh8M6qxTtdcJxgmsCgdHa
	 9gHABRuQgVcjv3DlbmYWeHjiGP/fXgP4kGpgOAheQQykr8zhTvGM5exhc+Ifl9q3MHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QoqHKMgJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC5A7606A324
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QoqHKMgJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 131971F01564;
	Tue, 15 Dec 2026 16:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350478;
	bh=jeyH+vIWNthMhnyBVl6WwjrF8S1isu4k3Es2SAtJrmY=;
	h=Subject:To:Cc:From:Date;
	b=QoqHKMgJ7RIJLWIhgz68bXfBfnzd7sl9XgTMhYKjxOQoHIL/49FDjH0xVzKHC/g5Y
	 VygrpSXPu3McSAdvwaeDUjHEdzLMCtIf0jGYqFuxwegWNzW93PUEPPP5FF/pD6oKH6
	 PLcCgzdiMrUrXNP/HnBLhExpJTG9WQuL4MO3NLhM=
Subject: FAILED: patch "[PATCH] thunderbolt: Return -ETIMEDOUT if XDomain peer returns" failed to apply to 6.1-stable tree
To: westeri@kernel.org,mika.westerberg@linux.intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:44:33 +0100
Message-ID: <2026121533-heading-lumpiness-c6e1@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x a026947e08d65375df593de2d02fbfacdf34b173
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121533-heading-lumpiness-c6e1@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From a026947e08d65375df593de2d02fbfacdf34b173 Mon Sep 17 00:00:00 2001
From: Mika Westerberg <westeri@kernel.org>
Date: Thu, 5 Nov 2026 11:32:00 +0200
Subject: [PATCH] thunderbolt: Return -ETIMEDOUT if XDomain peer returns
 ERROR_NOT_READY

The XDomain protocol retries the message when it gets -EAGAIN from the
handler. However, this also happens if the remote peer replies with
ERROR_NOT_READY as tb_xdp_handle_error() also returns -EAGAIN. This can
lead to infinite retry loop. Fix this by returning -ETIMEDOUT in that
case.

Cc: stable@vger.kernel.org
Fixes: 8e1de7042596 ("thunderbolt: Add support for XDomain lane bonding")
Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>

diff --git a/drivers/thunderbolt/xdomain.c b/drivers/thunderbolt/xdomain.c
index 563a8b65c854..2c95e1786770 100644
--- a/drivers/thunderbolt/xdomain.c
+++ b/drivers/thunderbolt/xdomain.c
@@ -1370,7 +1370,7 @@ static int tb_xdomain_get_uuid(struct tb_xdomain *xd)
 			return -EAGAIN;
 		}
 		dev_dbg(&xd->dev, "failed to read remote UUID\n");
-		return ret;
+		return ret != -EAGAIN ? ret : -ETIMEDOUT;
 	}
 
 	dev_dbg(&xd->dev, "got remote UUID %pUb\n", &uuid);
@@ -1425,7 +1425,7 @@ static int tb_xdomain_get_link_status(struct tb_xdomain *xd)
 			return -EAGAIN;
 		}
 		dev_dbg(&xd->dev, "failed to receive remote link status\n");
-		return ret;
+		return ret != -EAGAIN ? ret : -ETIMEDOUT;
 	}
 
 	dev_dbg(&xd->dev, "remote link supports width %#x speed %#x\n", slw, sls);
@@ -1472,7 +1472,7 @@ static int tb_xdomain_link_state_change(struct tb_xdomain *xd,
 			return -EAGAIN;
 		}
 		dev_err(&xd->dev, "failed request link state change, aborting\n");
-		return ret;
+		return ret != -EAGAIN ? ret : -ETIMEDOUT;
 	}
 
 	dev_dbg(&xd->dev, "received link state change response\n");
@@ -1564,7 +1564,7 @@ static int tb_xdomain_get_properties(struct tb_xdomain *xd)
 		dev_err(&xd->dev, "failed read XDomain properties from %pUb\n",
 			xd->remote_uuid);
 
-		return ret;
+		return ret != -EAGAIN ? ret : -ETIMEDOUT;
 	}
 
 	mutex_lock(&xd->lock);


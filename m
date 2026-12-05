Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443983;
	b=rLutCnGnPnxObckuGf4m6Dx3LaSQUtHESobXsRvX2Q9ud4SVUQsK0zVsUfeGyhzfMx6B
	 NcQ71cCN0vD+p8orzLGQ6yV8a3yHA0PQ+r1s1uuGoqAhCC84IjqJnAXh+E4lhA0T6QNO2
	 6rEEp99lw8/LHBI+9H4TpfhJerJE6x/h2pLmM5KyzWEitCWo/u9z9EcDifkBY/KMWFcM+
	 SE4gFomB8IVr44ZGLTRbYld72hjJaMwqmiVJ448luRHHj/jhfIKDBSDva0LmRs7JopNNi
	 8uRoiVLdptf3R5/jyFDLA1KbMAmluT/uxtB0RoSHgt7OPEz2t5KQjCL53SWyzCyGPcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gqlXH4cMtaRotmJiNsVpI/X3mDheN4XYHYV/u8mQ4qM=;
	b=4XQGO05a1W2LNVx+7rRXUlhWp6Mgss6pS8qmveN9n6iMflXhCIVIj7XP3XJ5aMd9Ntj7
	 VtWfCtNuzQ8iJlCxKxNhrUQzfe8asaSxvp3K5awMPCABRpq6InDrM+1T7B85PqXiLcqbg
	 t3Exo/V0dZmk3Lb60TvGds5NB6gS5S/wSe1s+7px66KwaI/EuselUP5BPzUgR8rhN4ezd
	 M2tTY+i7x28rP3ft+QezrSLPbx75Vm/k7AvMB/x244+LD0jDBfRTpDyXXL0qrmi6lfdtT
	 dNRsr/1JsAk7mws354xqsplsBVPAw4b25xXdEEYJvs0eLMryOFw+0g0FI5u5iuAMQ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=KysJpI0N;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B2D0606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 04:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B2D0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=KysJpI0N
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-38431138772so2317429eec.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 20:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796443980; x=1797048780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gqlXH4cMtaRotmJiNsVpI/X3mDheN4XYHYV/u8mQ4qM=;
        b=KysJpI0NaFKSC4O2PHfGuLKsM0RkkhyKR7JyTaKsndDfRdhc8xXXx0sqMLUPO0bFxD
         fwWhzlG5ZFhg9HmqonEFPVcNWRZRtsIthYqGLCl52Qg0TaYhQqGiFjihdAvEuLFOx+LG
         CjbkNlXT1imNtooMp0vRWyWunHs5uYUP68iBbOuGbvb5gosOq+R2h/+MJTmz0PhM0DPM
         zu3ddhW+hNEfrO/ixaLGmCtffL+xCmNAnquThbJunkiaBOxEr464Qjec6zHayY4WAwSu
         uBTX4doSmFUAmqqDmxnyEAqum3EahL8p8KoH8mNzYXO//YRqX+fetdafjzn6F73zHnQU
         38kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796443980; x=1797048780;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gqlXH4cMtaRotmJiNsVpI/X3mDheN4XYHYV/u8mQ4qM=;
        b=apyZt8RepfIZ01xDsZDDUb82xNgBbUd5rAEXXkUnbS3BwzSLkn+gpsEeVm7SUNeILf
         dQiKnch3mXbCgy3NyWubRBvlswPaUcCe9PwbLDM01q7cvxsUXqPqFS7R6/GABxokCJoG
         Y4P+/nk3DQu+PnQZpjjj2d0dYcm6mTFrYdQzMGaztatbE5S5LjmqDhrrTZKnXjSkPFEn
         +cKC1xNxjXHCKRXuSML8H0TDYUF79LlK7yFDV1H373jFui5PtJtjZBi5qRhPUY1FRFxL
         U7ZAtQXd897cFwHlreoItNOoMW6oXmoKvi4+DZMQ+MuTKeeSlYgMxtHLTc7pUwSz+Czj
         PZFA==
X-Forwarded-Encrypted: i=1; AL+hErEI2uqvOzQS5ru5qoEAOeAzUzCLuCpNExGV2+QotfiAsCEF0L5OF/g22nqRB293WAml7qg7Xp4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJnHMUOCJN1PcfGkoETh0DvnscUJcCSLcFrHPRjKgBA6OpUyCY
	63E1ygjNEjTUOKfsEm/nFC7kbEgRN69MSS1mwk65rMN9HxKqBNhma1w7h/8godlc9GJyJT5eMWe
	18sgcUifMeTW+TKuoSV9dAbvWIIjpwqHVoa5cibQ/lQOPSb9b07A9
X-Gm-Gg: AZFdTZf3ufCXkj6yp0FZZDmY9V1VtY8J7x8k+IIIQ7aJ58VcKfq0jMPuJhlWGoqENhc
	6+12QwnYwP5B95oPcvSfTf/8bb01gv0xBAXyObt8EtwCpf5I9B6mIEQzJ5xUoVv2OfZOhAflqe6
	7ccotx9A64hVytZKSSTICWxclNVPQRmpvj/Z2HY/JH1ynt7QZpXUvlbwBZpZ5AeVhwgnvvu9m5e
	Rp9WFBg4JKjVR3xjMs6wX5aTwJyr9sqDdYJN2Bx18MOx7ry1uQV3VS8+6sYoJTadvTm3w93uwNd
	Sdh7NOIjB/Afp5kCwUueQqpAm2q9U0oQUPyYU7/kyrYPpXkGGk+wF0a27gpl4uMn7vxDqaxo3rT
	AFZJkrBATIHo1btfE/NxO42+wCD8=
X-Received: by 2002:a05:7300:599f:b0:368:7c2d:a612 with SMTP id 5a478bee46e88-387521552e5mr3735761eec.10.1796443980440;
        Fri, 04 Dec 2026 20:13:00 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-387521b3bd5sm625934eec.14.2026.12.04.20.12.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 20:13:00 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH ipsec v2] xfrm: iptfs: give a runt-started inner packet a MAC header
Date: Fri,  4 Dec 2026 20:12:59 -0800
Message-ID: <1c38647f-c20d-4046-9956-ee0a926c9778@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

When an inner packet's IP header is split across two outer packets (a
runt, which RFC 9347 allows), iptfs_reassem_cont() allocates the skb
for the rest but never sets its MAC header. Any packet socket on the
device then pushes back toward the unset header and panics:

  skbuff: skb_under_panic: text:ffffffff82071ea5 len:-65455 put:-65455
   skb_push+0x53/0x60
   tpacket_rcv+0x91f/0xee0
   netif_receive_skb_list_internal+0x49b/0x10e0

An unprivileged user can set the whole thing up (both tunnel ends and
the capture in its own namespaces). With GRO on the ingress device,
gro_list_prepare() reads past the head the same way, with no socket
at all. Rebuild the MAC header from the outer packet.

Fixes: 075694765446 ("xfrm: iptfs: handle received fragmented inner packets")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
v2: fold in the fixes from verification record
linux/patchwork-verify-2026-12/runtime-checks/pw-15031824/, so the patch
no longer depends on C1 (patchwork 15029420) landing first:
- if skb->mac_len exceeds the new skb's headroom, grow the head with
  pskb_expand_head() or abandon the reassembly (Issue 1: standalone heap
  OOB write for long MAC headers);
- write h_proto only when skb->mac_len >= ETH_HLEN (Issue 2: short MAC
  header corrupting inner IP bytes).
The v1 note below the fold that this copy relies on C1 is dropped, and
the AI-assistance note moved below the fold with it, out of the commit
message.

v1: https://lore.kernel.org/all/e7d0ab12-61be-4ba7-9a2d-4a71ca73dc4e@mid.andrii.net/

Found by an AI code review agent while testing an unlocked runt state.
Validated with a shell + Python (cryptography) + C netlink reproducer,
no kernel changes or fault injection; a sender without the SA's keys
cannot reach it (ESP drops forged runts). Tested: the reproducer
panics unmodified kernels, as root and as an unprivileged uid, and
passes with the fix, with well-formed frames; KASAN and lockdep
builds, panic_on_warn=1 on the fixed kernel. GRO evidence (no packet
socket needed), on f0e68014f4ac: IPv6 ESP-in-UDP with runts through
GRO + rx-gro-list at ingress triggers KASAN slab reports in
dev_gro_receive() (read of size 8); the same traffic with runts=0 is
clean, and the fixed stack forwards everything with no report. Also
reproduced with the sender on one host and a KASAN victim on another,
needing only CONFIG_XFRM_IPTFS (the xfrm_iptfs module, or built in);
present since v6.14. A reproducer is available to the maintainers on
request.

The patch was written with an AI coding assistant and reviewed by the
submitter.

 net/xfrm/xfrm_iptfs.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 76272b0a1829..2564e1c74c78 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -9,6 +9,7 @@
 
 #include <linux/kernel.h>
 #include <linux/icmpv6.h>
+#include <linux/if_ether.h>
 #include <linux/skbuff_ref.h>
 #include <net/gro.h>
 #include <net/icmp.h>
@@ -845,6 +846,31 @@ static u32 iptfs_reassem_cont(struct xfrm_iptfs_data *xtfs, u64 seq,
 		}
 		xtfs->ra_newskb = newskb;
 
+		/* Rebuild the mac header from the outer packet, as
+		 * __input_process_payload() does for the skbs it allocates;
+		 * packet taps push back to it on receive.
+		 */
+		if (skb_mac_header_was_set(skb)) {
+			/* C1 grows this headroom centrally; stay safe when
+			 * this fix lands first.
+			 */
+			if (skb->mac_len > skb_headroom(newskb) &&
+			    pskb_expand_head(newskb, skb->mac_len -
+					     skb_headroom(newskb), 0,
+					     GFP_ATOMIC | __GFP_NOWARN)) {
+				XFRM_INC_STATS(xs_net(xtfs->x),
+					       LINUX_MIB_XFRMINBUFFERERROR);
+				goto abandon;
+			}
+			skb_set_mac_header(newskb, -skb->mac_len);
+			memcpy(skb_mac_header(newskb), skb_mac_header(skb),
+			       skb->mac_len);
+			if (skb->mac_len >= ETH_HLEN)
+				eth_hdr(newskb)->h_proto =
+					(xtfs->ra_runt[0] >> 4) == 6 ?
+					htons(ETH_P_IPV6) : htons(ETH_P_IP);
+		}
+
 		/* Copy the runt data into the buffer, but leave data
 		 * pointers the same as normal non-runt case. The extra `rrem`
 		 * recopied bytes are basically cacheline free. Allows using

base-commit: 23e2765f3805a334b6b6dda454df2ff7b7cb1889
--
2.53.0

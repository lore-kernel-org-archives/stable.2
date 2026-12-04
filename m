Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397816;
	b=eWxgXjANNq9eS11Pa0zesEs/qogC0E+k1KJvq+hglv74GvladRON6jWDbfLI5S5Sy2iy
	 hKAyCFdOOzCb9+yIk3yDNa/sepsZ+u8UnbT+/axPeODCmHDSpMpnFJPwxj7+UDjG8Zv7j
	 ckXm3TxgEB/TY6VBTlWhtLsqbAEAJfI0VqJVAMEq9Od8EiYGwlhqRyOAdNAO/53vM5W6i
	 KLoMVkXa1KPLRJuRnGtN8FkHpIxeX5s67PDU1Z8/IlsUkrwlgszVfHPCVTJ6ejpYBRCNx
	 HaCOEvPGKKmQuAMFtxJT2s7tDwXsA8B9KMWojDdX1VShdiNKOoO1g3xlRB/4taY/8Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OvlUr4AhKwHgwT6Ijd/JesOpIUMY7btuqZfWYwGLoNc=;
	b=K25H6wCGvV+OQaNfMVjZeT7KlFSv1Pu2c6INb0hA/q71rQ5iPBrZucBFkTBk1d7eQmdm
	 /JN+tmaqS5Z+wtqkc8BUzTLPG3Miaphq29stik2Dcd0ypPt3G02LCTNtiKolfDU3wrw1w
	 ZGmmwDXUAvUko6qZaymXuyFG608uAIBtmykvtrCcSc+dd3x6l+2kS08yFFhKlC1gmqFKF
	 +EXHeJluaV3YGEuRd1i44LGuqOajDOR5TsKz6m6UET5ZG9M9VRc0XjxU4EXR9xxouy3PO
	 NAQjYWyLmb9hSrmG8zD+z+ioASbBMkWMWmBLlcgiw3jSmFdmY7l90EJbuZVq6MrUgOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5c6Rs19;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42818606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 15:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42818606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5c6Rs19
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so11692725e9.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 07:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397815; x=1797002615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OvlUr4AhKwHgwT6Ijd/JesOpIUMY7btuqZfWYwGLoNc=;
        b=L5c6Rs19JGUn+39TDyTbpb7tsGReioYyJF08lAGWg+6nKkvAu0jrfbLD1HWp3YVAdQ
         DGb6NIV7pMLWuSTutWOU0UpuLbZtCUKh4IYapuj8IBMvtUxl5x8QRBkVYn3UGD0tjQqK
         VLOUtwZ0S0DXZfUayJiAIberwG8q1n2+pD9noXenx1TsaeW8QHJx41NoPFR+9rNTa47T
         ypC3MhjkYvXm4NX10RtGZmovEv0YDNFyHqM5gXwM9sGsm2ZHFjcNmAPgb/6bgnoHmYQx
         oqCex/RDEKYz6LgJnsPoqVB57+VhbBuvACW782a8Hxh4kLo8/PDp9eRXRt2M84ER9cAl
         exUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397815; x=1797002615;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OvlUr4AhKwHgwT6Ijd/JesOpIUMY7btuqZfWYwGLoNc=;
        b=ezgVeSHygxmZxXQUHYUuSYnXjTEaTixqv2K0C+6dxBzbYhZJEQ4+pkHmKj/eYV1XVL
         9Cxrfs/oR+hXMoM2U/z+oS8lydzYluyTF7toCvaW/4RX9bi8H+OeIUFPBSl86LpHpim1
         3UQUED23pzpjq9Uq/KFaKpX19C9MvcuKbebfqiD9EIb7t1Gj0zL9FZJq0BAENSV34m3L
         /mQ9a6cdkVXAl+TGHTS61UcicqFrhaYo+4IzoSJEixo9z5qSXYgPiNCxJqQyPkLRhY29
         QpIU5T7ci6DnAPOfXZQNzuxVtpooJOcKOUKTusFazAbp8L8iOGb/R0gsLfsJtPy0185x
         fEeg==
X-Forwarded-Encrypted: i=1; AL+hErFqdTQdsSAcELgQGh0CBR0l/MCFDZNRfwiFiM87JvevoX9RnKwcqQxPoIvTIX9+RxyJB51I7Kc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tcYNsYUxVODUItY0QOtZQ6gQ7wwRmr1nTJtPinraYfoFTT5Jb
	7nv5u5NJewpAJ0SLwugjt9/F+eS5jxDCZCHCawEzwayZSphkToZ+DMMn
X-Gm-Gg: AZFdTZe7Pt6xqZh1gzW1hVTfqkmAoE5Ib5yQgnJAi1HZInKPP3SVIxKT1y/t1sVwbGs
	ltY80zrWK9E2n8mzHZ+URU8kpCl+hXYYCQO5at8ijsoEXBJkMSFAi1gHQmPjw50HmFyRYWWJGhT
	UP61Bg/Qs4gdI4XRqAdyRHW2gKRTwQBDTBOtjKmR1jEZzMeOB9jE2Sy4BVfu/DnTGqPcpSPknbJ
	Jq4g6rmC8WzPJ2QuJ4cb/N76Ydega2OWj5tDF1nrPbpKmunVeqgbOinvSDtXsRl55brG27dYbqe
	ipq9a3kkB++XIuRVOVHzFIhuTkO+9FMiND4W2KlFjwzRbVdmI+Ou1/7MpUOSbEBPEeWrLEh7wfI
	lqfBvMYz+LxgrXgXWHR0/KEM4G92XGL4fHMjtTlhEMqhVwMje4M63PSjeclgqdkbJ56POmMSR23
	sybvMFO1k2nAHnogKhoLof2XXmucbIaAV03NCf663dCdMJXKdTM7ihPdmHZk4e3TZbWin0r88DR
	5EZkMZudBhidduHkh39wgGox0B9MjVcR595RAomq+oIrHllAS5EHrfTs9KKXIjBIfaQE+79c6aZ
	xsmD27uIWeStKTeSoHMtD7dr8dPeuizWjyANSQPyN4GmP4lTkVkNNciTlcMIY/dkwQKERu/FFIg
	kM0wTv2XxK3G1KlyR+01RrZ0fwtQTxliYtVw=
X-Received: by 2002:a05:600c:1da5:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bbeb6edf23mr52847865e9.2.1796397814449;
        Fri, 04 Dec 2026 07:23:34 -0800 (PST)
Received: from pc.tail250202.ts.net ([87.110.86.243])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6fb7casm38234085e9.4.2026.12.04.07.23.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:23:33 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	peterpenkov96@gmail.com,
	maheshb@google.com,
	Janis Edvarts Lacis <janislacis06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] tun: reject iterators that are not user backed in NAPI frags mode
Date: Fri,  4 Dec 2026 17:23:03 +0200
Message-ID: <20261204152303.1731917-1-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The fragment allocation loop in tun_napi_alloc_frags() assumes that
the underlying iterator is of type ITER_IOVEC. However, an io_uring
fixed-buffer write to /dev/net/tun uses an ITER_BVEC iterator, causing
the loop to interpret bio_vec entries as iovec entries.

This can result in an SKB where the sum of the fragment sizes does
not match skb->data_len. Consumers relying on skb_frag_size() may
access uninitialized fragment data, potentially leading to kernel
memory disclosure. The length mismatch was reproduced using an io_uring
fixed-buffer write to a TAP device, see the reproducer code below.

Reject non-user-backed iterators in tun_napi_alloc_frags() with
-EOPNOTSUPP. Route both early rejection paths through the existing free
label to release any skb cached in napi->skb.

The bug was discovered by looking through patchwork and seeing Willem's
response to Sashiko's review. Tested on an x86-64 QEMU guest with 4 KiB
pages.

Fixes: 90e33d459407 ("tun: enable napi_gro_frags() for TUN/TAP driver")
Cc: stable@vger.kernel.org
Suggested-by: Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Link: https://lore.kernel.org/netdev/willemdebruijn.kernel.3587ccd7685e2@gmail.com/
Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---

v2:
- Route both early rejection paths through the existing free label
  to avoid leaking a cached skb.
- Mention potential kernel memory disclosure in the commit message.
- Add Cc: stable.

v1: https://lore.kernel.org/netdev/20261129171337.815175-1-janislacis06@gmail.com/

For the reproduction, the following code was added right before the
tun_napi_alloc_frags() successful return:
{
	size_t frag_bytes = 0;
	for (i = 0; i < skb_shinfo(skb)->nr_frags; i++)
    		frag_bytes += skb_frag_size(&skb_shinfo(skb)->frags[i]);
	printk("bvec=%d len=%u data_len=%u frag_bytes=%zu\n",
        	iov_iter_is_bvec(it), skb->len, skb->data_len,
        	frag_bytes);
}

The output in dmesg was:
[   31.723287] bvec=1 len=5042 data_len=946 frag_bytes=4096

The reproducer program prints 'written: 5042'

Compile the reproducer with :
    cc poc.c -o poc -luring

======BEGIN poc.c======
#define _GNU_SOURCE
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <netinet/udp.h>
#include <arpa/inet.h>
#include <unistd.h>
#include <net/if.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/syscall.h>
#include <sys/uio.h>

#include <liburing.h>
#include <linux/if.h>
#include <linux/if_tun.h>

// assumes that one page is 4kb
#define PACKET_PAYLOAD_SIZE 5000
#define UDP_HDR_SIZE 8

struct packet_iphdr {
    uint32_t source_addr;
    uint32_t dest_addr;
    uint8_t zeros;
    uint8_t prot;
    uint16_t length;
};

static void die(const char *s)
{
	perror(s);
	exit(EXIT_FAILURE);
}

int setup_tap(char *dev)
{
        int fd = open("/dev/net/tun", O_RDWR);
        if (fd < 0)
            return -1;

        struct ifreq ifr = {0};
        ifr.ifr_flags = IFF_TAP | IFF_NAPI | IFF_NAPI_FRAGS | IFF_NO_PI;

        if (*dev)
            strcpy(ifr.ifr_name, dev);

        int err = ioctl(fd, TUNSETIFF, (void *) &ifr);
        if (err < 0) {
            close(fd);
            return err;
        }

        strcpy(dev, ifr.ifr_name);

        int s = socket(AF_INET, SOCK_DGRAM | SOCK_CLOEXEC, 0);
        if (s < 0)
	        die("socket");

        memset(&ifr, 0, sizeof(ifr));
        strcpy(ifr.ifr_name, dev);
	ifr.ifr_mtu = 9000;

	if (ioctl(s, SIOCSIFMTU, &ifr) < 0)
		die("SIOCSIFMTU");

	if (ioctl(s, SIOCGIFFLAGS, &ifr) < 0)
		die("SIOCGIFFLAGS");

	ifr.ifr_flags |= IFF_UP;

	if (ioctl(s, SIOCSIFFLAGS, &ifr) < 0)
		die("SIOCSIFFLAGS");

	close(s);

    return fd;
}

static void put_be16(uint8_t *p, uint16_t value)
{
	p[0] = value >> 8;
	p[1] = value & 0xff;
}

static uint16_t ipv4_checksum(const uint8_t *ip)
{
	uint32_t sum = 0;

	for (size_t i = 0; i < 20; i += 2)
		sum += ((uint16_t)ip[i] << 8) | ip[i + 1];

	while (sum >> 16)
		sum = (sum & 0xffff) + (sum >> 16);

	return (uint16_t)~sum;
}

static ssize_t build_udp_packet(uint8_t *frame)
{
	enum { ETH_LEN = 14, IP_LEN = 20, UDP_LEN = 8, ETH_MIN = 60 };
	const uint8_t src_mac[6] = {0}, dst_mac[6] = {0};
	size_t udp_len, ip_len, frame_len;
	struct sockaddr_in src_ip, dst_ip;
	uint16_t src_port = 12345;
	uint16_t dst_port = 12345;
	uint8_t *ip, *udp;

        if (inet_pton(AF_INET, "192.0.2.1", &src_ip.sin_addr) != 1) {
            perror("inet_pton(src)");
            return -1;
        }

        if (inet_pton(AF_INET, "192.0.2.2", &dst_ip.sin_addr) != 1) {
            perror("inet_pton(dst)");
            return -1;
        }

	udp_len = UDP_LEN + PACKET_PAYLOAD_SIZE ;
	ip_len = IP_LEN + udp_len;
	frame_len = ETH_LEN + ip_len;
	if (frame_len < ETH_MIN)
		frame_len = ETH_MIN;

	memset(frame, 0, frame_len);
	memcpy(frame, dst_mac, 6);
	memcpy(frame + 6, src_mac, 6);
	put_be16(frame + 12, 0x0800);

	ip = frame + ETH_LEN;
	ip[0] = 0x45;
	put_be16(ip + 2, ip_len);
	ip[8] = 64;
	ip[9] = IPPROTO_UDP;
	memcpy(ip + 12, &src_ip.sin_addr, 4);
	memcpy(ip + 16, &dst_ip.sin_addr, 4);
	put_be16(ip + 10, ipv4_checksum(ip));

	udp = ip + IP_LEN;
	put_be16(udp, src_port);
	put_be16(udp + 2, dst_port);
	put_be16(udp + 4, udp_len);

	return (ssize_t)frame_len;
}

int main()
{
    char dev_name[IFNAMSIZ] = "tun0";
    struct io_uring_sqe *sqe;
    struct io_uring_cqe *cqe;
    struct io_uring ring;
    uint8_t *packet;
    struct iovec iov;
    int packet_size;
    int tap_fd;

    tap_fd = setup_tap(dev_name);
    if (tap_fd < 0)
        die("setup_tap");

    if (posix_memalign((void **)&packet, 4096, 8192)) {
		fprintf(stderr, "posix_memalign failed\n");
		return EXIT_FAILURE;
	}

    packet_size = build_udp_packet(packet);
    if (packet_size < 0)
        die("build_udp_packet");

    io_uring_queue_init(1, &ring, 0);
    sqe = io_uring_get_sqe(&ring);

	iov = (struct iovec){
		.iov_base = packet,
		.iov_len = 8192,
	};
    io_uring_register_buffers(&ring, &iov, 1);
    io_uring_prep_write_fixed(sqe, tap_fd, packet, packet_size, 0, 0);
    io_uring_sqe_set_data(sqe, dev_name);  // use dev_name, does not matter
    io_uring_submit(&ring);

    // get response
    if (io_uring_wait_cqe(&ring, &cqe) < 0)
        die("io_uring_wait_cqe");
    if (cqe->res < 0) {
        errno = -cqe->res;
        perror("io_uring_wait_cqe()->res");
        die("");
    }

    printf("written: %d\n", cqe->res);

    io_uring_cqe_seen(&ring, cqe);
    return 0;
}
======END poc.c========
---
 drivers/net/tun.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index ae05b1e58aba..f0e254a194c8 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -1502,9 +1502,16 @@ static struct sk_buff *tun_napi_alloc_frags(struct tun_file *tfile,
 	int err;
 	int i;
 
+	if (unlikely(!user_backed_iter(it))) {
+		err = -EOPNOTSUPP;
+		goto free;
+	}
+
 	if (it->nr_segs > MAX_SKB_FRAGS + 1 ||
-	    len > (ETH_MAX_MTU - NET_SKB_PAD - NET_IP_ALIGN))
-		return ERR_PTR(-EMSGSIZE);
+	    len > (ETH_MAX_MTU - NET_SKB_PAD - NET_IP_ALIGN)) {
+		err = -EMSGSIZE;
+		goto free;
+	}
 
 	local_bh_disable();
 	skb = napi_get_frags(&tfile->napi);
-- 
2.43.0


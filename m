Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797545737;
	b=DUv+3CnP7S2o98toOs+tymV5rGdBc6FseDgZcQnvKMYfVABABqkDbbCEbVaGbhELEX9s
	 Q2VELZnW+3PfUkYui9FlwhA1rAn/5iB3sYsE5CwHTANzHhA4UK/oWbNzVYSNtkD0uKmQK
	 k86NrOVquj2nBcWH8NHLesIIGOX8wXxtsK9ZStC/9L4G1kXDYh4V5gfXCp8Ma9tMyQyoB
	 LiAhfErrntsoUt1V5C5qxLZtAhTTdE2B7/FNipdwZOJ2VtTsi61rK/mk9QYxm0Ewfbt4Q
	 S1v0k33EwwFivdZgScIbMoWIew02LdpZg8Yf08gKZUjUvq4ifh9Ylm236s5yNavQZFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=u66VEBJa4uikYnoKMLXSb8NbVq28wV0/+pwPsOgyM6g=;
	b=YTcx3rPCZpzEzQLNpy5KFA+9dl9jKqI1nQ/wtwvqkSw6HmVq1z8BmqMtNtSL8QiVy8Xm
	 LV37tDstznSKVZ8Bv9NthxVy6H9Zk718oePF+FQqUMH2oH24/fxMT4zTcSFIfOMdVAM36
	 VgBD1MEAYq5KjU7cDzIbWaqdL+J+JtY9NvoRAIYagYqRpZ4H7+MpDRMuGWv1oA4g6uAJ1
	 J0eTXeA/DUuLq4xbWp27grW/oQuNFDv+H/qH3SQxq6mwcX4qlon6QfkmvvDag54+MySiD
	 /f8vtH0zFvkE0pEeFD2CIV9H7OHJDO+iGxkwMRqUyGmaSqpVteliAL/g0bH1lqwKHdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKt1mNmP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43BB5606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43BB5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKt1mNmP
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso629207a91.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:15:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545735; cv=none;
        d=google.com; s=arc-20260327;
        b=GseRQwT6VQKTLymdDUkWi29wSf9i55SzzqK487Oi2unLZcmBYZlL8QVxTeGeHbIMEt
         XPsHLLhIUAvXrLGGmFX3HBxeXRcSYu33gSzI2SCln5QS43b99sohKQV2vq5XbM5zDRsM
         xhJelhXdtI+ouVodlLud4tf/iV4JIo1KpwxtvjBAG9vqUtL0DsfanuXHDRvR8VBDoarA
         kC1nvukMNYxYmJrJI5/TQ17bndEDtMzrcIxEQw3VCOSuH0Y5AQtyIFNHEoJPzp1Lk5kV
         XOINmvdMqlUMQobitKe0GTyiB9OCYmv5wIlkrnvPd2Nomy3tscF0orIET8GcUYZPoGqB
         KM7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=u66VEBJa4uikYnoKMLXSb8NbVq28wV0/+pwPsOgyM6g=;
        fh=K1MJTJ5jsUoA9sLowmbTvm4lBkwxQXQol/pd1gY6esQ=;
        b=AeQnZC/OCp6wDz3Uecm6fo6gUL6hi5hTR9sBsJI9yoJt4IHmi5MRuyjT3DyVJT85wp
         D3LwUeMSrC3RsVF/lrm2z+npS7fqhl474i5VUkbDcponBMTXxkguXRKtdlaP1MAdixqk
         yQjhy56Aq9f5cUkDil9sV5OkF8tZql6+Ot7u4jqRtA13l3PijtlZmsFD0mFD+awOZooE
         S+mxA+hYQj+eR7bxBtgFsQ4JqOi8/KsQwUBvSGuezqHMPZyBrg5E3SQ6NTT2dJEvB1at
         XibVWpjPlJPf755X6iRsxSBbVMjq/1ZT1Eczq/oAqJk4XeY1Xd9JaG2AwODQvU+FcTMe
         ZUJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545735; x=1798150535; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u66VEBJa4uikYnoKMLXSb8NbVq28wV0/+pwPsOgyM6g=;
        b=mKt1mNmPsEbEMz/ykMXhRjhFDgHWKDHPJ0bhoCDpzm7mqkdmcmEjpY0TEI2tKY6Mlp
         Y9umXEFcAeuLxCsU82biMwN21BbDKkMhF5g6278Il9FM1+9oP8+tQ4UvEd5gZK6g+ViX
         9rHkrrafQuZIOFt67nF7pmjCRffyYvwq4C/jSXBRpS6NFdiy0O4ydDUtAenVL4SeU2F0
         eEhQ8DIFD3TcfhQscmYY0bKNZ8BT5BG3T7mtdTFpZCl7RNvJs8UWEaqf1IYBcvqT7keB
         dhd0QR+EgDK52ktTrN/9UTE+CkvU1Y3R+CEl3lNH5Svg9VdyJfySSNWqTdAgOwVfYZaL
         hsdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545735; x=1798150535;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u66VEBJa4uikYnoKMLXSb8NbVq28wV0/+pwPsOgyM6g=;
        b=gD3m/8AVdhpLwcDV4w+jK39Viins1ghsCN0WEsH9l+9mGPntu+4FsZQKFY839OvUEJ
         QxM/j+8IFogksLM4VxKxmjx3m5hJS1FG6pskBUXDY21L69/TbbviGfFuWSmXPPeHvB2l
         6kB+9/wQVva6BitOOfOyP3Hy89qU5gZyV6GraIaK0S5TxLLcNxhvn00Rdf2DkKgL5bmR
         Qb00TArWipq3G0PXWMwFBfHQoNKTCx85G8MXmWYEAns3PtgMy+Ng5OnwDXJGfDozIixD
         ziqF1aAz5HkkXKo9yybNWuXMGP8t7RD3R8nZK97HCJVFZw11h5FSKuREoXlEt4mk80D1
         WDvw==
X-Forwarded-Encrypted: i=1; AL+hErH9mjCDwNmwBGCgL8XAgrTstT/TZWlCV9gZB2Q71SajJDZo5+vMCWhUJjSLtVNT55pIDpNeT0Iy2bwPXrDv@vger.kernel.org
X-Gm-Message-State: AB4q+uF5QUr12Mrznukb9XKJ4zoRUvLLrJMGS9pRf7ath0JFm9y/YQAy
	ESUe+4RgvyoHzd38CHsywHN3GE2/UEkHpFjAE4ol/4qeZU87UrFOepyjDGqxwjHt7wGdlBoBapN
	HUiDH6/TqLht/3NVZIR+r6x1A0d+KqKc=
X-Gm-Gg: AZFdTZfTOaYtLdMpGEM501zACwbsCiGMolASd2R36aX7ZL12uq5UlyoXBCS2lwsS0mq
	sEkbjfZ8qYOUS5Mjy/m25hPGMuH+ykiFhaC8w5q2tlvZAr111COYR7DFXLbfNjPcmNhWR0E6J0A
	TT5rg0zAmsXrDRp09hcT7HuMvrAoEXxMZqWDvjuKl2/XyC1OllHHJmK6/q+av9Z9HYKFceOysv4
	qsdG0XAuuEQZVqeO+CMv9GcSm+hzocPZ/TWajOcIfFNSlpDn739o558vgRbNoVE7fdP0NKIAKlV
	bv7BusYw/+jDi72lzCp19BRkL4QrReri9nRmOaboGSD/K3ULJX2ynvSM+pWdaXbWCPXGXcEWKeD
	5yBcivUuBbXmpiqis//nXRSZHdSi8B9gUq7fi7fLmELwP7szngDA+QGyZJ48u
X-Received: by 2002:a17:90b:3e87:b0:3b0:9a1b:b708 with SMTP id
 98e67ed59e1d1-3b970211d28mr2440891a91.62.1797545735408; Thu, 17 Dec 2026
 14:15:35 -0800 (PST)
Received: from 697753085301 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:15:33 -0800
From: Jialin Yang <zeshimengxin71453@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 14:15:33 -0800
X-Gm-Features: Aa3M54oVji_BkcP-lq-PvzTBVZZ9cXc8az9ChMUbr8viOsgt0lV8fc0rn5MBpAw
Message-ID: <CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com>
Subject: [PATCH 0/2] misc: fastrpc: fix Audio PD remote heap allocation and
 warm reboot
To: Srinivas Kandagatla <srini@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
	Jianping Li <jianping.li@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

Since commit 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved
memory for Audio PD in probe"), the FastRPC driver assigns the Audio PD
reserved-memory region to the DSP during rpmsg probe without allocating
it from the device's DMA pool.  For reusable shared-dma-pool regions
backed by CMA, the pages remain in the buddy allocator as MIGRATE_CMA
while the DSP owns them; any HLOS access through CMA, dma-heap or page
migration then touches XPU-protected memory and can hard-lock a CPU.

Patch 1 allocates the entire region from the device DMA pool with
dma_alloc_attrs(..., DMA_ATTR_NO_KERNEL_MAPPING) before
qcom_scm_assign_mem(), verifies that the returned DMA address matches
the reserved-memory range, and returns and frees it on remove and probe
error.  The DMA pool field accesses are guarded by CONFIG_DMA_CMA and
CONFIG_DMA_DECLARE_COHERENT for randconfig builds, the DMA mask is set
before devm_of_reserved_mem_device_init(), and no-map reserved regions
without a DMA pool keep their previous handling.

Patch 2 handles warm reboot: driver remove does not run during reboot,
so a probe-time SCM assignment stays in place if the Audio PD never
received the heap.  A reboot notifier returns the unused region to the
HLOS and frees the DMA allocation, while leaving it assigned when the
Audio PD was initialized.  The release helper atomically checks and
detaches the region under cctx->lock, the static-process path rechecks
the region under the same lock, and fastrpc_rpmsg_remove() unregisters
the blocking reboot notifier before teardown.  The notifier is only
registered for channels with a cached remote heap, and unregistered
conditionally when notifier_call is set.

Base: char-misc-linus (fastrpc.c is identical to torvalds/linux master
at <426c963dc35117b206c5e74993efa201c8e8db85>).

Compatibility with char-misc-next: commit 5bdab8e3f765 ("misc: fastrpc:
map ADSP remote heap into remoteproc IOMMU domain") adds an IOMMU
mapping path and fastrpc_remote_heap_release(), and later char-misc-next
commits replace of_platform_populate() in probe, so this series does not
apply textually on top of char-misc-next.  When rebased, the
dma_alloc_attrs() allocation must happen before fastrpc_remote_heap_map()
as well, and the DMA buffer must be freed after
fastrpc_remote_heap_release() (which handles both IOMMU unmap and SCM
unassign).

Compile-tested with CONFIG_QCOM_FASTRPC=m for all four combinations of
CONFIG_DMA_CMA and CONFIG_DMA_DECLARE_COHERENT (both enabled, only CMA,
only coherent, both disabled), including W=1 builds.

The corresponding downstream implementation was tested on Xiaomi Mi Pad
5 Pro (xiaomi-elish, SM8250, CSOT panel) with Linux 7.3.8:
- Before the fix, accessing the 8 MiB reusable CMA adsp-rpc-remote-heap
  region hung CPUs; bisect narrowed it to that regression commit.
- With the fix, the 8 MiB region at 0xff800000 is allocated from the
  reusable CMA pool (adsp-rpc-remote-heap), with zero allocation
  failures, zero heap errors, and clean device stress.
- Two consecutive warm reboots succeeded cleanly (tested both with lockup
  detectors and netconsole enabled and with default boot parameters), and
  sustained storage/memory stress ran with zero lockups.

Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>

Jialin Yang (2):
  misc: fastrpc: allocate reserved DMA pool before SCM assign
  misc: fastrpc: release unused remote heap on reboot

 drivers/misc/fastrpc.c | 204 ++++++++++++++++++++++++++++++++++-------
 1 file changed, 172 insertions(+), 32 deletions(-)

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

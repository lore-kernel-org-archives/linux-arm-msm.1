Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593661;
	b=a+AGetDpfaP/sK359O2y+v4fk8OAZLchNO50DC2Z0+F7YsrzW/oc8oQKoq9D4VhUhuum
	 1nc/of1ItQ1qYFp9RxSQhEOuroWEGWr/2cn/F5qhLDPVIlZ+GLOYWAMkfW/zI/CMu97Ew
	 cZemZ3rq6ylwLjdw1svEpw0XOATv2pL0pAGe0RQhEOJN9UaB9dEONmD4M3lLMPjbbH8OS
	 pd425dtp5ebAC1bWGX2bLmT6y+I7e7mAEfQabGbP/U3HIYRaPeFJvhx/s5hKVbRlyJLnr
	 msUKpF+7KknHVVZ0fBO9eswk2I0wLpTUzRcy1s43H+G3PK4yjcdL1TAU4FdN9WMbf6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593661;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1/7TZoIb92g0Gfu6s2RKQNpUBcemNNGkFYQKp+xNi1s=;
	b=W9RtElCR00am9xW4OAAHiF6IMFEg6mkz2eg4Iumz91f0ISKlh4AIVMR4nBg3NQptCn8Y
	 L0puAVYPa1wOdaZDdEm+js7rTfWf42UegmlHmPLEYDhId5dOUpxS5o/AJiqQzGMow2yw/
	 PKyU2GPSfXbjTBLcdRjYXQkwvfEVMyVwrycMHpJeJsxtK1rQl5Zg10nt6a0RNO9pBiQjy
	 PMAHXU/ni27wXkeaKXE0ufFL3RJEdhs1H85xwYkVvUVhgGffMLp7AdROS4TzTts32QaIe
	 950hBHnQr0hFivIfSTag7/lebfX+zpzFEkFYwZId5czfYK1SPuIoDWKmWzYXDKqOkrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzXJXUiC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8064C606A335
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 01:21:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzXJXUiC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B9B81F000D9;
	Wed, 30 Dec 2026 01:21:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798593661;
	bh=1/7TZoIb92g0Gfu6s2RKQNpUBcemNNGkFYQKp+xNi1s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AzXJXUiC0xX2gA+syzHWooE5BHRvW3nDvo6Ks090/tuICH1y3om7m6YFGPCsDAUIP
	 f1LZpFctkOEcj9YiD4+tDs7j5HKk0hUeorBDOxqcYt2CD/NsgC6L64lHEvGlwiIMpn
	 vqugvJCL17J/UMkKAAJJzRRU+2Axs/90JIAAs4gBe40XuB+cPkwa8OngohbmT1fmgt
	 hhFe6/UcJDUpl19b4MyLzZXfPQ+DlZrh6vU+i8BnGeEmGaE6/qu2//LEU7w+vevxQe
	 1fGeVy0CzOnVydiXYlCOdHw8fqe36e/R85KqA9IbYZk4nXsfoHGkv0Bh3VR9CGBqO9
	 Fb72D19DXsnvA==
Message-ID: <sashiko-outbox-292225@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] pstore/ram: skip zones overlapping the initrd
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261230010704.522760-3-xiaqinghuan@mail.ustc.edu.cn>
References: <20261230010704.522760-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261230010704.522760-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 01:21:00 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] pstore/ram: transient initrd check lets post-rootfs probes
  corrupt RAM
- [High] pstore/ram: ramoops_probe() maps unreserved buddy RAM after
  initrd overlap
- [High] pstore/ram: ramoops_skip_zone() misses shared PAGE_SIZE initrd
  boundary pages
- [High] init/initramfs: initrd_phys_range() ignores bootconfig tail in
  initrd_mem_end
- [Medium] pstore/ram: ramoops_probe() shifts paddr for dmesg when
  record_size is 0
- [Medium] pstore/ram: dump_mem_sz underflow and range wraparound bypass
  bounds
- [Medium] pstore/ram: skipping dmesg shifts paddr by unaligned
  dump_mem_sz
- [Medium] pstore/ram: ramoops_probe() checks record_size instead of
  max_dump_cnt
- [Medium] init/initramfs: data race on initrd_start/initrd_end in
  initrd_phys_range()
- [Medium] init/initramfs: initrd_phys_range() misses retained initrd
  under retain_initrd
- [Medium] init/initramfs: initrd_phys_range() passes exclusive
  initrd_end to __pa()
--

commit ab0a77a1fc55d9748bbca99ef4197020af0bfc4a
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

pstore/ram: skip zones overlapping the initrd

This commit checks each ramoops zone against the physical initrd range
during ramoops_probe() and skips any overlapping zone, reporting the
effective zone sizes in the module parameters.

> diff --git a/fs/pstore/ram.c b/fs/pstore/ram.c
> index aa056d0395a4d..3e3eb5ca86cc7 100644
> --- a/fs/pstore/ram.c
> +++ b/fs/pstore/ram.c

[ ... ]

> @@ -720,6 +722,29 @@ static int ramoops_parse_dt(struct platform_device *=
pdev,
>  	return 0;
>  }
> =20
> +/* Skip a zone whose physical range overlaps the still-live initrd. */
> +static bool ramoops_skip_zone(struct device *dev, const char *name,
> +			      phys_addr_t start, size_t size)
> +{
> +	struct range initrd;
> +	struct range zone;
> +
> +	if (!size || !initrd_phys_range(&initrd))
> +		return false;

[Severity: High]
Does relying on the transient initrd_phys_range() allow post-rootfs probes
to corrupt live RAM?

Once do_populate_rootfs() calls free_initrd_mem() -> free_reserved_area(),
the overlapping pages are removed from memblock.reserved and handed to the
buddy allocator before initrd_start and initrd_end are zeroed.  Any probe
running afterwards (such as CONFIG_PSTORE_RAM=3Dm or built-in
chromeos_pstore_init() at device_initcall) sees initrd_phys_range() return
false, maps those live buddy pages in persistent_ram_vmap(), and overwrites
them in persistent_ram_post_init() and on console writes.

The commit message also states that nothing stops the memory from being
used after the initrd is freed and that built-in DT devices probe at
postcore_initcall(), whereas DT /reserved-memory devices are created at
arch_initcall_sync().  Recording an immutable boot-time physical initrd
range would protect late probes as well.

[Severity: Medium]
Can initrd_phys_range() race with asynchronous do_populate_rootfs() on
initrd_start and initrd_end?

By default initramfs_async is true, so do_populate_rootfs() runs
concurrently with device_initcall probes such as chromeos_pstore_init()
and clears initrd_start and initrd_end without synchronization:

CPU0                                 CPU1
chromeos_pstore_init()               do_populate_rootfs()
  ramoops_probe()
    ramoops_skip_zone()
      initrd_phys_range()
        if (!initrd_start || ...)
        __pa(initrd_start)
                                       initrd_start =3D 0;
                                       initrd_end =3D 0;
        __pa(initrd_end) - 1  <-- __pa(0) hits VIRTUAL_BUG_ON

Under CONFIG_DEBUG_VIRTUAL, the out-of-line __pa() call reloads initrd_end
as 0 and panics in __phys_addr() on x86_64 (or warns on arm64); without
CONFIG_DEBUG_VIRTUAL, it computes a wrapped range->end.

[Severity: Medium]
Does initrd_phys_range() miss a retained initrd when booting with
retain_initrd or keepinitrd?

In do_populate_rootfs(), when do_retain_initrd is set, the initrd memory is
kept permanently for /sys/firmware/initrd via bin_attr_initrd.private, but
initrd_start and initrd_end are still unconditionally zeroed right after.
A later ramoops_probe() then gets false from initrd_phys_range() and
overwrites the memory backing /sys/firmware/initrd.

[Severity: Medium]
Is it safe for initrd_phys_range() to pass the exclusive end address
initrd_end directly to __pa()?

init/initramfs.c:initrd_phys_range() {
	...
	range->start =3D __pa(initrd_start);
	range->end =3D __pa(initrd_end) - 1;
	...
}

When a page-aligned initrd ends flush against high_memory on 32-bit x86 or
ARM with CONFIG_DEBUG_VIRTUAL, __pa(initrd_end) translates one byte past
the linear map and hits BUG_ON in __phys_addr() on x86 or WARN in
__virt_addr_valid() on ARM.  Since initrd_end > initrd_start is already
checked, __pa(initrd_end - 1) avoids translating the exclusive end.

[Severity: High]
Does initrd_phys_range() miss the bootconfig tail stored in initrd_mem_end?

When CONFIG_BOOT_CONFIG is enabled and bootconfig data is appended to the
initrd, get_boot_config_from_initrd() trims initrd_end and saves the true
end in initrd_mem_end.  Because initrd_phys_range() only inspects
initrd_end, a ramoops zone overlapping the bootconfig tail is registered,
and do_populate_rootfs() later restores initrd_end =3D initrd_mem_end and
frees those pages to the buddy allocator while ramoops keeps writing to
them.

> +	zone.start =3D start;
> +	zone.end =3D start + size - 1;
> +	if (!range_overlaps(&zone, &initrd))
> +		return false;

[Severity: High]
Should the overlap check round both ranges outward to PAGE_SIZE boundaries?

When a non-page-aligned initrd and a sub-page-aligned ramoops zone share a
physical page without overlapping by byte, ramoops_skip_zone() registers
the zone.  persistent_ram_vmap() then maps whole PAGE_SIZE pages with
write-combine or non-cached attributes, aliasing the cacheable linear
mapping of the live initrd.  Worse, on 32-bit ARM and x86,
free_initrd_mem() rounds boundary pages outward to PAGE_SIZE, poisoning and
freeing the shared partial page to the buddy allocator while ramoops keeps
writing to it.

[ ... ]

> @@ -786,32 +811,60 @@ static int ramoops_probe(struct platform_device *pd=
ev)
> =20
>  	dump_mem_sz =3D cxt->size - cxt->console_size - cxt->ftrace_size
>  			- cxt->pmsg_size;
> -	err =3D ramoops_init_przs("dmesg", dev, cxt, &cxt->dprzs, &paddr,
> -				dump_mem_sz, cxt->record_size,
> -				&cxt->max_dump_cnt, 0, 0);
> -	if (err)
> -		goto fail_init;
> +	if (ramoops_skip_zone(dev, "dmesg", paddr, dump_mem_sz)) {
> +		cxt->record_size =3D 0;
> +		paddr +=3D dump_mem_sz;
> +	} else {
> +		err =3D ramoops_init_przs("dmesg", dev, cxt, &cxt->dprzs, &paddr,
> +					dump_mem_sz, cxt->record_size,
> +					&cxt->max_dump_cnt, 0, 0);
> +		if (err)
> +			goto fail_init;
> +	}

[Severity: Medium]
Can dump_mem_sz underflow here and let ramoops_skip_zone() wrap paddr
below cxt->phys_addr?

If console_size + ftrace_size + pmsg_size exceeds cxt->size by E,
dump_mem_sz underflows to (size_t)-E.  ramoops_skip_zone() computes
start + size - 1 without overflow checks, can match the initrd, and wraps
paddr backwards to cxt->phys_addr - E; a later ramoops_init_prz() with
sz >=3D E then sees *paddr + sz - cxt->phys_addr =3D=3D sz - E <=3D cxt->si=
ze and
maps memory below the reserved ramoops region.  Independently, if
start + size wraps phys_addr_t in ramoops_skip_zone(), zone.end <
zone.start silently bypasses range_overlaps().

[Severity: Medium]
Should this skip calling ramoops_skip_zone() and advancing paddr when
cxt->record_size is 0?

When record_size is 0 and dump_mem_sz is non-zero, ramoops_init_przs()
returns early without advancing *paddr, so console, pmsg, and ftrace start
at cxt->phys_addr.  If the initrd overlaps [paddr, paddr + dump_mem_sz - 1]
here, paddr +=3D dump_mem_sz shifts all subsequent zones to wrong physical
addresses and breaks log persistence across boots.

[Severity: Medium]
Does paddr +=3D dump_mem_sz shift the remaining zones relative to a normal
boot when dump_mem_sz is not divisible by 2 * cnt?

ramoops_init_przs() sets zone_sz =3D ALIGN_DOWN(mem_sz / *cnt, 2) and
advances *paddr by *cnt * zone_sz, which is smaller than dump_mem_sz on
common setups such as 1 MiB mem_size with 4 KiB console/pmsg/ftrace and
64 KiB record_size (0xfcff8 vs 0xfd000).  Advancing by raw dump_mem_sz
places console, pmsg, and ftrace at shifted offsets that do not match prior
or future boots.  In addition, if 0 < dump_mem_sz < cxt->record_size,
skipping dmesg bypasses the *cnt =3D=3D 0 check in ramoops_init_przs() inst=
ead
of failing with -ENOMEM.

[Severity: High]
Can skipping only the overlapping zone cause ramoops_probe() to map
unreserved buddy-allocator RAM for no-map DT reserved-memory nodes?

On arm64, the initrd is reserved in memblock before
early_init_fdt_scan_reserved_mem() runs.  If the initrd overlaps any part
of a no-map ramoops DT node, early_init_dt_reserve_memory() returns -EBUSY
for the entire node, so memblock_free_all() releases all non-initrd pages
of the node into the buddy allocator.  Skipping only the overlapping zone
then lets ramoops_probe() register the remaining unreserved zones, which
persistent_ram_vmap() maps and overwrites while the pages are in use as
system RAM.

[ ... ]

> +	if (!cxt->record_size && !cxt->console_size &&
> +	    !cxt->pmsg_size && !cxt->ftrace_size) {
> +		dev_err(dev, "every zone overlaps the initrd; ramoops disabled for thi=
s boot\n");
> +		err =3D -ENODEV;
>  		goto fail_init;
> +	}

[Severity: Medium]
Should this check !cxt->max_dump_cnt instead of !cxt->record_size?

When record_size is non-zero but console_size + ftrace_size + pmsg_size
equals cxt->size, dump_mem_sz is 0 and ramoops_init_przs() sets
max_dump_cnt =3D 0 without clearing cxt->record_size.  If all remaining zon=
es
overlap the initrd, this check is bypassed and pstore_register() fails with
-EINVAL and a misleading frontend warning instead of returning -ENODEV; if
another zone succeeds, /sys/module/ramoops/parameters/record_size still
reports a non-zero size even though no dmesg zone was registered.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230010704.5227=
60-1-xiaqinghuan@mail.ustc.edu.cn?part=3D2

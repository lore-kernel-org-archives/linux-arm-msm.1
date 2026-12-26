Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286287;
	b=zf3a4bjpW5VrG6z0uXakGBLnTr6bge+n0mgsiQAsJbxhPU/6YLf2VLedDOCPvmL+06X0
	 fsyFg/LVOILTSX3GUu7nDhNWa0h5dIEZWVo1iKy4SdN17GQTbtpTXWZ2BpGOwAQ9XhtF1
	 RDQO+cHR2goiHvTc53wPYi/XUy5NZ55ieTuwM4p1jY6arZPbbsMZ+zZeJptsggNL/b9Sh
	 2Enmg+bGlhlbx7SZVH4Pw1X3+8AY994WHsxsBxTWxgKFPkPhvURQ7CmxYvApYu+7yhTuq
	 snee5EPDk5SZb6tld/gD2pb502925OvJihqlo5tIJuTEiqY0+bR7lTdOEI/7iyuUzSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286287;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nNcJfTOWx4OrFHETGxBiNgv3+tZuG2x8wkXcKQZVY+o=;
	b=bFAKNud3cl9kEGDDtlZjoU05L5wJbbOWVDC9A8Mb29ELwdBURa6gkVnaL6bN/qgxCnDa
	 q2NdPWGfoBYcoL4oMbN1I6OnpHUyygvno8Em28i8zo/jQ9Z/+hlo1TF3pjdk9cWJm6r/I
	 /dAKtVuq3QILOIckIO3lfX+oTfKpL4bJ3L+Ja3i4lHOWbxxQmWVQbIc7CdFW2VmYZSKq6
	 Eiy5VdDO+v9LRnMmzlWx3VJDVUGov1BQSlCjhZQ3b1LGARpbIbtQ8ZnCAh5Qmbfwkv3fn
	 a2ezAtbz/YP/JYb40oWQJm1FrOKHWSSbBtG55M9RbtXdZgWhl3QMiWVAceF5CD3+GLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4pk7bkU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6953A606A322
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 11:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4pk7bkU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D0AD1F000DD;
	Sat, 26 Dec 2026 11:58:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798286287;
	bh=nNcJfTOWx4OrFHETGxBiNgv3+tZuG2x8wkXcKQZVY+o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S4pk7bkU/+xdrOK3v0ypC/fKNVPyi4vXhqQeVFKljDZyexcpDgiELb8mghZvcJJMK
	 c2MFgo6gcdszK4+jKs/yMVeqn/M8l88LqKxdyTBuxoKQTYEYRG0f0isMaqQZM5ZDND
	 ic7rNjqZFTgem5r7T44TuOmcpQ+g3eoFneOhTXb6YCRg2L9Xx5IKQkbNTndfRJ9D2f
	 WNV5Jsnffqudqibn8oqmlwsapflUF/g3voykwOfhZx1mhGYErNrNWGqcVcvTRmUF7/
	 WC2iuVRQ2izOu1OPURDT//xg/hdioJL2FLWGPiUdwbGnA5f1yoDv/Tp4WPcH7lBv/+
	 mhTqd69iftjrA==
Message-ID: <sashiko-outbox-288881@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] bus: mhi: pci_generic: Validate CHDBOFF before
 writing EDL doorbell
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-bus-mhi-host-bounds-v1-3-d08d61eb9237@gmail.com>
References: <20261226-bus-mhi-host-bounds-v1-0-d08d61eb9237@gmail.com>
 <20261226-bus-mhi-host-bounds-v1-3-d08d61eb9237@gmail.com>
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
Date: Sat, 26 Dec 2026 11:58:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bus: mhi: pci_generic: missing Fixes trailer for commit
  48f98496b1de
--

commit 8350f69dbaf67896bd0eddcbcf9acb74c1d131e5
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

> bus: mhi: pci_generic: Validate CHDBOFF before writing EDL doorbell
>
> mhi_pci_generic_edl_trigger() is reachable from userspace via the
> trigger_edl sysfs attribute on devices setting .edl_trigger =3D true. It
> reads CHDBOFF via mhi_get_channel_doorbell_offset() (which performs no
> bounds checking; mhi_pci_read_reg() unconditionally returns 0) and then
> writes two 32-bit values at base + val + (8 * MHI_EDL_DB) (+4 and +0).
>
> If the device is inaccessible (e.g. link-down, D3cold, Unsupported
> Request returning 0xffffffff) or reports a bogus CHDBOFF, edl_db points
> outside the mapped MMIO region and the writes fault or corrupt adjacent
> mappings.
>
> Validate that 8 * (MHI_EDL_DB + 1) bytes starting at val fit within
> mhi_cntrl->reg_len using an overflow/underflow-safe check, returning
> -ERANGE via the existing err_get_chdb cleanup path otherwise.
>
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

[Severity: Low]
This fixes an unvalidated CHDBOFF doorbell write in
mhi_pci_generic_edl_trigger().  Should this include:

  Fixes: 48f98496b1de ("bus: mhi: host: pci_generic: Add generic edl_trigge=
r to allow devices to enter EDL mode")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-bus-mhi-ho=
st-bounds-v1-0-d08d61eb9237@gmail.com?part=3D3

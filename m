Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797162946;
	b=tCaHYYCH/m+Z+QQUL2q6THfn075HT9lNCCU4/46Mn5JhfBwcVp20yK42D0VuWtCR27Wx
	 keshmE5l5qEyx0O+fKccbEmL7Oy74cj2AttYO8tJkWbz56hpYygB1Q0BCBpBLW/0MzBvV
	 8Z6Kq+9W3bL6nuZ6OyHbugDFAilFWS35uJr8ccqrKvNfxogysdfbMAXKKsdwOj5bCAX7O
	 QyLMOX1TqvH/wda5VtUys2spIIRvXY5srm16kSFpFruqnFf297wfX7IF65NBsAYZnZvbn
	 8NvOlFOY3qMVPc78QqfeP/0vUt6r7ccajo9sb+5k7cuVHkiKM7XqOnqsBJWDn7c02iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=tB9v+MZG+dhuY2sPUJZJPXinRuYKR3M75g/jr8+3qiA=;
	b=PLK71VAFDyLm5qZZ/7kWXrY8Via5QuFqOPEYtIh+mp8YSdLPxdzV6PgHJp6r1mbZk4OR
	 mTbyVVqfguuIUiNNRGdUn7HoAxuTtfFt5s1UUYIuaxvMtyUX+h5MGepufZwtBwkQY8Sli
	 4f4wS5iYQO3p/0Kmpc05n1tptOnWLzW/93ioWfPBQqcbwmHvlzxj7YQc54zu5pPNoMfNi
	 EJqN5X1Mokc/qiIq06kRCuv2LnoMf6JViSeAhJA+A2d+tAHAoyAX2VRxK9KnJKoVNHCIZ
	 CPSjlVj2omLmZGcGAzR66naFsiNGTiSpnbOiUGYGd+qjq56wTGTFV29DKNZ7XTkXcmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W91ZaUki;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB425606A31D
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 11:55:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB425606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W91ZaUki
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so1683444e87.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 03:55:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797162944; cv=none;
        d=google.com; s=arc-20260327;
        b=IxJhQo1jCnGLvMTRr/2IUY1p1/QGBDXrJvSpFDkVfZu5M0qNSAaB9MBzLRvYwG+km4
         uF9sbfqCENLYg0L8CcrF5rgsHg9Tgb9QtcNBMsSbtiWfVpacH6zRKztYjLKODQJ+APH3
         H9UqDPRpFS9Y/2FKfz9ixMCFDZSrtJanpdnkUcDdotFcU498MZRahyJ+jfK+1+plEVmv
         6PaBiRnyb/cMjI5E1aXMv1vY7RG7Ee5dis7z90eGfRukpuKbeceONlxJT9S0y9+cY5E0
         X7MupjrtaYOKGeOTsb6NZSdWY8ZLlKXq8JGfCH5zamIY0n9psUWvTO1FVgmrGVYreTdc
         5HxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=tB9v+MZG+dhuY2sPUJZJPXinRuYKR3M75g/jr8+3qiA=;
        fh=s68wQv4dAawyqAOgiI0gysyGmhc2UBMhCAAQodLj4qA=;
        b=H7ouR9KYtityT5X8BaKR41oc7gWuULQX+abweHVokztUZcjaMSf+ECgFo36APFMAHm
         Z59YRtE5bdATrdme+fkIqSDIiWLwDjHuLQOFPxEk4+VjgxUve925B+8XuvytwKjB0smU
         Dq0v1QqOHP5GP11ouTtVE34ts1ptToqyalU+BhJn0jqdx6QQ7PFX6HRVgbz/ivOF4aQs
         vX2JAO9002LpVbYVKj9NyKU3Qc283uuTEcYxQ7tRSlqQojpl64/59NOYGv0RNVekvJyb
         3sO6rErAbdPbgs2vK2+IRA5r/GsZFq8tOVWsXSk0wTnOZrI9DtKozLP3v/tGY3IQFOEY
         LvYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797162944; x=1797767744; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tB9v+MZG+dhuY2sPUJZJPXinRuYKR3M75g/jr8+3qiA=;
        b=W91ZaUkiirXhTb5tNiqC561WiQGlUiAqzf3mgQTBcdEniJAM5wmFjzIiCa0sCFbFG2
         UbfMRTLAAMcWGv/YF+rx5c2XA7zpI7XVuYUOFPMYIG9W1MCk2V4JqqZQZqVjhPN+m69e
         jC/kaFFJmSaTjBkZB/PKXe0xBBWZQ6PBiEw0yz3n7AyZ1QPA5WDtVN0mt7+nWIGgghcN
         H1CfibinDA4gJ0IJj4eksT5VOC1ztuJrLLGgUgC5kNIAaMD55CuyNzIQWvQYcNvM23Ns
         esDB3CJHUU11/gfz0lFhF0CCD6lU0IZ4zpXTEVBI75GjxiHgaGcvCoJ79dWqlicXsT/S
         OQFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797162944; x=1797767744;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tB9v+MZG+dhuY2sPUJZJPXinRuYKR3M75g/jr8+3qiA=;
        b=ttx07B2nfK6nCNxHLb/WPMuYjAWJ+KOc+BciAsp8xdZz4nrvcYgMVSiNAcY1a/+qx+
         c8wxCSOotCgr2FOt304QJYXzBpfrVjJROzTfUeBOV8+upKwpwVNPy9Y44KcCXqtBmJMp
         QIQrklm6e2aItIf6fFXB22Oo+PqJV0a9scLFqyLFk/wvbJh4WE/AUNzI3qyjw1QanG9y
         GzhTxcgvWHJ1ksDUzttIqjCI+d+h/dfMqBBfrqQHO44Ps1oGLDiRsDcLFkxbcvaH5d3+
         341G3pI8Wy2K+H9n06sHXyhxq3nrH9UrIXBMjXBONVYXtozW94Opz9nJ/a2KAIzmZt1+
         RL2w==
X-Forwarded-Encrypted: i=1; AL+hErH6sOK0XLvdrTxMpR23kupSiRediYeO8qL+PvyUXFE+WW5k+CruyI0InqMzq3aAKVwULPV6agAHdER7Hzst@vger.kernel.org
X-Gm-Message-State: AB4q+uEvPrxc5ZOMlj/E2rhnVuUOZEPomFag3U2Nt0W04q4cTzOF9vyh
	YKzr9ilW0YYq10zgtADkRcWLJE0JQCQuJ4S9a2jpGMEF0qQh245KtFPJXDj7oPScBEnAYiEDcnn
	LTmsgMwvg/R/BG8nRxjQ48GN4WHFiniU=
X-Gm-Gg: AZFdTZc6ZnKI2i28Zm+V/zaKd3e62lQ99lOcQ1BXolC1iBJAhfEM+Xbqd4jHmRsdfAL
	NYKhevMsGr7CzVTSaYI9BHIneBTXSEsGzL+bmnJ/VC7U2gY1XqwyhUQJNjwa80umc04LGjOW8mj
	1Lrxk6ruYCtxwGnUwCW3ZdR5JCR8p6etsgTui7BbW62zAPG8c0QLnDcmffp43t/W7bdyylEOhVD
	MdIeVX35SILyunwySsAcLYiGslIid7/7/pjh7VMcPths6QDF+jxq865u8SFJhLtcu/9QP//WcBi
	38J/iEMJU+dQ1NbDam8Fuq8AHnDGGimCYH4vjzWCQAJSro+3l59GngQEAp1eQvfXaCPjtFGEfdE
	EIurNlkfdd1Mx3QAjuU+B3p1jN7gd93gZlvTZme4pruPeZF2nIkqUukGuh84YaVvycA8FD/8=
X-Received: by 2002:ac2:5691:0:b0:5bf:d6a4:a133 with SMTP id
 2adb3069b0e04-5c518360480mr771095e87.3.1797162943922; Sun, 13 Dec 2026
 03:55:43 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Troels Vognbjerg <hekatombe@gmail.com>
Date: Sun, 13 Dec 2026 12:55:32 +0100
X-Gm-Features: Aa3M54rXfoNunFEYU8-86xvHOJ06K7Su-QM8aNob5Tz0gOLjhAJsjEHJyiEec7M
Message-ID: <CAPMyOuAcfkwkmUfBui8V52ySTkmC_xFxGWpum7D_c=6c_TtMpQ@mail.gmail.com>
Subject: [BUG] arm64: SMCCC v1.1 register clobbering on Qualcomm Glymur
To: Mark Rutland <mark.rutland@arm.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Sudeep Holla <sudeep.holla@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

While testing a KASAN-enabled kernel on ASUS Zenbook A14 (UX3407NA,
Qualcomm Glymur, BIOS 316), I encountered an early boot panic in
arm_smccc_hypervisor_has_uuid().
As far as I can tell this is caused by Glymur firmware clobbering the
x4 register during the SMC call.
Changing arm_smccc_hypervisor_has_uuid to explicitly declare x4=E2=80=93x17
as potentially clobbered by the SMC call made the kernel bootable again.
However the system still struggles with odd lockups and spontaneous resets
that I haven't been able to pin down the reason for.

The panic message:
[    0.000000] KernelAddressSanitizer initialized (generic)
[    0.000000] psci: probing for conduit method from DT.
[    0.000000] psci: PSCIv1.1 detected in firmware.
[    0.000000] psci: Using standard PSCI v0.2 function IDs
[    0.000000] psci: MIGRATE_INFO_TYPE not supported.
[    0.000000] psci: SMC Calling Convention v1.1
[    0.000000] Unable to handle kernel paging request at virtual
address dfff800000000000
[    0.000000] KASAN: null-ptr-deref in range
[0x0000000000000000-0x0000000000000007]
[    0.000000] Mem abort info:
[    0.000000]   ESR =3D 0x0000000096000044
[    0.000000]   EC =3D 0x25: DABT (current EL), IL =3D 32 bits
[    0.000000]   SET =3D 0, FnV =3D 0
[    0.000000]   EA =3D 0, S1PTW =3D 0
[    0.000000]   FSC =3D 0x04: level 0 translation fault
[    0.000000] Data abort info:
[    0.000000]   ISV =3D 0, ISS =3D 0x00000044, ISS2 =3D 0x00000000
[    0.000000]   CM =3D 0, WnR =3D 1, TnD =3D 0, TagAccess =3D 0
[    0.000000]   GCS =3D 0, Overlay =3D 0, DirtyBit =3D 0
[    0.000000] [dfff800000000000] address between user and kernel address r=
anges
[    0.000000] Internal error: Oops: 0000000096000044 [#1] SMP
[    0.000000] Modules linked in:
[    0.000000] CPU: 0 UID: 0 PID: 0 Comm: swapper Not tainted
7.4.0-rc6-next-20261211-ux3407-kasan-00292-gc06b7be638e4 #43
PREEMPT(undef)
[    0.000000] Hardware name: ASUS Zenbook A14 (UX3407NA) (DT)
[    0.000000] pstate: 604000c9 (nZCv daIF -ALLINT +PAN -UAO -TCO -DIT
-SSBS BTYPE=3D--)
[    0.000000] pc : arm_smccc_hypervisor_has_uuid+0x164/0x1b0
[    0.000000] lr : kvm_init_hyp_services+0xbc/0x1a0
[    0.000000] sp : ffff800088717bd0
[    0.000000] x29: ffff800088717c40 x28: 000000000000000a x27: 00000000000=
00018
[    0.000000] x26: 0000000000000001 x25: ffff80008a0bafe0 x24: 00000000b06=
ce000
[    0.000000] x23: 00000000b05cf81c x22: ffff80008a6acc80 x21: ffff80008a6=
ac000
[    0.000000] x20: 0000000000010001 x19: 1ffff000110e2f8a x18: 00000000000=
0000a
[    0.000000] x17: 0000000000000000 x16: 0000000000000000 x15: 00000000000=
00000
[    0.000000] x14: 0000000000000000 x13: 0000000000000000 x12: 00000000000=
00000
[    0.000000] x11: 0000000000000000 x10: 0000000000000000 x9 : 00000000000=
00000
[    0.000000] x8 : 0000000000000000 x7 : 0000000000000000 x6 : 00000000000=
00000
[    0.000000] x5 : 0000000000000000 x4 : 0000000000000000 x3 : 00000000000=
00000
[    0.000000] x2 : 0000000000000000 x1 : dfff800000000000 x0 : 00000000000=
00000
[    0.000000] Call trace:
[    0.000000]  arm_smccc_hypervisor_has_uuid+0x164/0x1b0 (P)
[    0.000000]  kvm_init_hyp_services+0xbc/0x1a0
[    0.000000]  psci_probe+0x2f4/0x320
[    0.000000]  psci_0_2_init+0x20/0x38
[    0.000000]  psci_1_0_init+0x1c/0x68
[    0.000000]  psci_dt_init+0xd4/0x130
[    0.000000]  setup_arch+0xf8/0x170
[    0.000000]  start_kernel+0x9c/0x520
[    0.000000]  __primary_switched+0x8c/0xa0
[    0.000000] Code: f2b0c000 52800000 d2d00001 f2fbffe1 (f821689f)
[    0.000000] ---[ end trace 0000000000000000 ]---
[    0.000000] Kernel panic - not syncing: Attempted to kill the idle task!
[    0.000000] ---[ end Kernel panic - not syncing: Attempted to kill
the idle task! ]---

The relevant KASAN configuration is:
CONFIG_KASAN=3Dy
CONFIG_KASAN_GENERIC=3Dy
CONFIG_KASAN_INLINE=3Dy
CONFIG_KASAN_STACK=3Dy
CONFIG_KASAN_VMALLOC=3Dy
CONFIG_KASAN_EXTRA_INFO=3Dy

Best regards
Troels Vognbjerg

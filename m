Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853555;
	b=d6VjJw/KgFE5C2f5GAx/6GlnIZgYO52fVcTmwyoZTD4Ldwx1AWaYcCyEm2ppRo84WtPO
	 RomU7MFj/FVFBQ9331EW+Cyhldj/7D5BKnXzJZ++2VHwJtuabGwv6j2ftBqhSl4dvJ7vv
	 UVzXbLp243KkJ+mK+F0UgIA9NZrvMLrfSrfTdjHaSQ61H5uC2XnBjhZu9ZYih72ejb9ZE
	 qehRIa9ROMRqKjwibDEWJ3CpjtlXsV1iHKxGLyEAOizquaQlnYdWnuOUyL05TJJU6W+wQ
	 m8f3fIVnxnABxGPv///jmheolJc2OrkYAIbrrw5RwdzvdAZPPlmidsQZVSVOHTkMxYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x1LN5m3bAaFJi4Hf8DDK0BZw1g39l/2G/OFsxa7sk18=;
	b=pdNi7UBR+7u04beSt5mmKolKzH54wWsgqn3nioH+ecSXBdUlO43rplixw08tU1iHiUF1
	 8wKDmt8PfMhP4paj34Uy8M4kTnbuJHLhZ/4viwOr5YMWDc9Yor6f1+b4LcEhRE+7yiTXj
	 Ci6E2s9UO9/h8o0vozapKo92KdsLCo/3q+5vNbqE2o0avSWIdPjHmlfx4Inr+rkTPpGN+
	 XUuayF9pryPWaY6c9ovZgjwzztlzmATkep5oJRz1zb5CMvqfnpG/2vcqSrY1c4onzAh6j
	 pIip2IrMyt2yLSxeJDGjk9JEw6O6rvFEC7Ez8ogH9FFsFXZmwKsD2JQTAfpErJ+HWvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRUat+cF;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D65F1606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 21:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D65F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRUat+cF
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b040694fe2so263711fa.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 13:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796853553; x=1797458353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x1LN5m3bAaFJi4Hf8DDK0BZw1g39l/2G/OFsxa7sk18=;
        b=BRUat+cFmIim8glL4gvfbPF2befLHhsR+vOfU3xJwEhV1wlEj7r5qKbYMsb/ukLvRl
         YpMnv7g7nnXa1LMhNEHTl29ELdCESp1+82D9ACk2WObLZEuh8oQ3ObeR+lWrMa5rF2eq
         ta34PZVsekeaUUHVRb2o4fJLEBHa4XT4V8HDowDPSSKTq033ZLVAPy0mlLPM5htUSR/q
         yBbQGtMZirOOKJQqQArHOGK0Y3sFjToEzJpYPwcLvO40A/87okNhlodqm6klb6BZcsPi
         EkVf4LbIXxCmB7S2NK1ZgFBlKkR36oV/q4VKnF2ZJkpYLQhdVvxFh/IBQkLsGCHgi7oN
         a6tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796853553; x=1797458353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x1LN5m3bAaFJi4Hf8DDK0BZw1g39l/2G/OFsxa7sk18=;
        b=s58r2HThyxUpGvUYISHZ3RtXyYpvPfRH5648W/Hyd5QRchBrnXA4PEryuohmENGKju
         XFd+E8DLsqGWY0KDCtMHyWwt3Y5jcJyNkp79aZbN0D8Mn96RK7VqKh5FagB2SSxooRqW
         PYY4tAjJgsRsCqUvXibeH31Q83UAh2cU9+WrwL9bR6vXuSXeWVLKDCnlWpQRj2GXBkk2
         mFeQ+E7zPrHDZs1MFwfaRP5rz7ohT19q0tdDDuHrryi75BAjMhJqvyxMEXSQEoUH/Cpt
         9rqx/plmkSNSa4g6eq6XeBMruBGRJ+itA6/N9s4FMzUO5IHnnv8TNGhaF1bWmX5HT8w6
         8+rA==
X-Forwarded-Encrypted: i=1; AL+hErHzrFblwVvpbJHhYVNgYDe+/AONyUSIoC/JP3M3Qm0Nz57dp5J1kWrDS2mjIhoanKuKy1tvEzm/TWw9yzfK@vger.kernel.org
X-Gm-Message-State: AB4q+uHwVv3mKYRxLcL7RITZv+rfB+TkoJHPIMF/Ke1lEKvuViO65HP7
	vy9IHq5PeErV84NG9FEX/BMKNI9+nH2U6SlvM54jx3cK2Xf25XHrLQdo
X-Gm-Gg: AZFdTZe7yo4AojKJs2q4Mctq2ibxzjjqcA0aNyinxgZ4faDZ2zmJiSiZyWObtVhgkzN
	I/D4Ovx3LfG3pbP68V0yx/q4zM5UDCfZbTZ8oAoBUG0JL8evt7g4hq96hGXQ1c56j1wVigzdd7r
	0DtpDT2QYdty5Veaf0SqcXbb+TFy8sAgUMuTbIM5QcSIWApwt6PjNK/NL+HiB/VHws787MvVwRz
	o1u7gGSTYbVLw8MO67s9J0ae7MW7ox7UfAQDolFrk0/E/TBr/NW+/RvFO2s7FUzBHzf0IvOFH4X
	jM3ke2IOzqHNuTa1FzDV+hDouiAhBTRkvryanVCECziAxEYNsdE61UqLLgJHfupKR9K/RZoLlOL
	2tuWiO9FP9CKZgWFFTa5Q9xfhFOm9a5dHUCpb2xtp0hxm5m/af8mMYyJxXjwclsG+tuiTOYvXoU
	4gup9IkjLare2vvdyDu2bp2WXb+rMKxecZYBN3mlZ3boiK06iwDzQjiomw216LzBfENOW3xZYxE
	NFmq08wZYQa76wc6OMY1kSv3Do3vBJRFJkNZ+afh2f6uocuNU81/LHafNb0tFdmqevyB3/ofMzU
	UvC/eMdefPo3ED+G46pJv3oKQk3pn8t9Pj6tulgQAQItDdPPTvaAjasNNync3m5iNypczkgomvn
	vX1AK6czkScFGjGDq5X7KUI/Opg1iNkCeKQl5Kkap9eDn6mvZeU0OVfWGyX5NvPEHVOrGCC7HbU
	SFLXG32/HoG4PwIVNXiyX2SYmsbL+HGYkw+ukrZ0WNyHV9sW44uwlK
X-Received: by 2002:a05:6512:1245:b0:5c3:3b1a:1c9 with SMTP id 2adb3069b0e04-5c3b4bfbecdmr1108650e87.50.1796853552711;
        Wed, 09 Dec 2026 13:59:12 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4468ecdsm806815e87.10.2026.12.09.13.59.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:59:11 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: Keep compute-cb devices across channel removal
Date: Wed,  9 Dec 2026 23:59:07 +0200
Message-ID: <20261209215907.4143158-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209200535.4083406-1-gabin278@gmail.com>
References: <20261201084430.398721-1-shengchao.guo@oss.qualcomm.com> <20261209200535.4083406-1-gabin278@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 09, 2026 at 10:05:35PM +0200, Andrey Derkach wrote:
> I couldn't test your patch, as that tree doesn't
> have the fastrpc_cb_devices_create() rework it is based on.

I have now. I backported it to 7.3.7 together with the rework it needs
("misc: fastrpc: iterate CB nodes manually instead of
of_platform_populate" and "misc: fastrpc: move ADSP duplicate session
creation to the driver"), on top of the v7.4 fixes. Two hunks needed
porting by hand: that tree has no fastrpc_remote_heap_release() yet,
and its probe creates the compute-cb devices before it registers the
device nodes.

With it, the oops from my report is gone: the compute-cb devices
survive the ADSP stop and are reused when the channel comes back. The
same test then ran into a separate bug, an exported dma-buf released
after its fastrpc_user and channel were freed, which I've reported in
Loic's thread [1]. With a local fix for that one as well, two ADSP
restarts with invokes in flight pass, FastCV zero-copy works after
them, and the user-PD leak stays fixed (memory flat over four CDSP
runs).

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712), backport to 7.3.7

[1] https://lore.kernel.org/all/20261027-fastrpc-fix-v1-1-4610a10a2901@oss.qualcomm.com/

Thanks,
Andrey

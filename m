Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816292;
	b=osmAtKak6hv+hw7ijbmgZk9Tiim7C//ZLaPBJVrDmtwC3gmKn/h0EslmsgpIJ7qhPIZG
	 m5tl5jzkmrYlZD9otsUEPp0JydgLGXBylhY+vGmHmk+9HZqpxH+AS0+2hmChAd9SWCZQ1
	 Ln8sGrKcpkd12GTjhvoFAPsQNj2FuEgteuIiSGoJ1YaGSNmNgKGZOR3wvkPDvfYfoFaRD
	 d5981m0Hm8lvCMFPCqEAIiRoUtcI0t1Br9o/s3rxeEqq24qwUUEaCwnKxTiuCnZvh04Vx
	 DBZmExGiq9holNqwiCxbULLtMcj+z3ZJl/gvL2Lgayn7tTQLcwRbFoG5EzT2RUcYLlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=322jMFElj17BXCy7NieBQtJKedkSk71wDmSMb6e3bow=;
	b=yQMn04MNUcUl8HDLPeJtxk+/5s3hwHL3QtmJbFd1/ua/FSZiGJAvAEk01Zrz2pxYX39f
	 XNcFCZHUwvz83iLQFdXaa/oMIQQ0g9oJL4juKOeLXaTE30EX7aEQQUtezrmsfuS8DIZUP
	 COxcooTsjYbBYRrKGu7mrO2BTLApzi3ZRRvc6BD0VaECX7WjXw5JltcCJ1EicIJjls88M
	 MtdYbcpan5XKAxVIcuwE6GQM3edTBUxKkLnvCvkXSCFgQMSuWzbzUyHtjy211UpozNOBx
	 rUXP/9g+gO3ZQBd+LTh2VUGVrGVW3BOPxPIM5eToUcODPGL9yRqWC0IpzCl0Mk6qp0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dkGWTeaa;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1308F606A330
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 11:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1308F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dkGWTeaa
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so3493185e9.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 03:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816290; x=1797421090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=322jMFElj17BXCy7NieBQtJKedkSk71wDmSMb6e3bow=;
        b=dkGWTeaaJLpXjcz3cMmtpvZEahj7wg8Asz2OpG7pY3cxrYn7tLEoAsCFRlhikYgHcF
         eA6Ag2X3DrzOWhRs3PeTnu7pgclJaUzZIYTJSvY2xc/YKPLC+xys805h5JP3YbkYmCIp
         Xw7N1JF2nhkYhdyLMuz7UMSPywrduDhuMs3f8AdGkkkhIyIcWL0hr9CYbKXhyXsb2N+B
         IICwGk/lBBqoItpSbYCpJZr4552K1ROKyfZKQjNGbEy7k4uqwoe5ZAB4pRVajOCsxZly
         iGznMAxgeH7AxEm93EEqzt9HSBVRNwtV6b9riT8odmtnu61GXBsc9IuampybIxKDvOoy
         fgQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816290; x=1797421090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=322jMFElj17BXCy7NieBQtJKedkSk71wDmSMb6e3bow=;
        b=OfWqygIS+7PFDe1VL5xt1csLj3m0cs6Ud5MF+lhunnfNy50qVvC+Ivr5fCvBABozFg
         Yg4v1Lyd9KhDoUEvn6mrU2HMMJngLu4MSEgYFkOSGsKvPQWIfh6Kuv24m7Y7NqYc5Gy6
         5FziY50Ib0Erre71Eo9z/STm+HdffDPsunRe7oZVF0yhyjFnCgKCEVR7zphIzvBAJtSh
         cMb1QZ8wOuoztYkngwMTHzS3QteRD2op4/h6u0KmDDiWOReCJB0P4Rw/TfimgoJXUmP5
         mInNTZiSpL9BlfBqPdNG5YPCYuJQg/ex+a2uJg3F6J1lonfOBhjALwjNB37Uh1VxfoT9
         euUQ==
X-Forwarded-Encrypted: i=1; AL+hErGgeeSBzBth0nqe8O1kZ0k9DLZ4ROYtTNOA75N7zAYnMbmkvcHPUzgjIr7D0sgVF0mQuMw2X9rS2MwNGesj@vger.kernel.org
X-Gm-Message-State: APuU4Z/j6C9XSIytitB41qAqDsQxeh1pbDl94wVIWLSlFWBQZw4KQoAP
	HWrWx4MlecjizSuhroEvOiaQygs411M3mub1pwoxifZvsPvZTqjV21tG
X-Gm-Gg: AZFdTZfTPdZJvKacC8wpKiZTDRrLHIw126br3Ja/H2RDj3le5SM+HrzfGYZhste5pAZ
	FiuMHYjMcoVfocZ/hoOA292IiWcTqq0eg/iaOaQxtzmMv8MVqbyBIHVrUDfutWtPsMh9Y0wgvyA
	Cz3Sz+c3jzajd3TqI/oizMZ4TJtbBVV7Tj4m31JayCasGf/TJogOHgKM0EJkW+r9ZlTUvK0k8fB
	M1H8lsqQ0br7v0tOiG0reICI4P7IDv795B+i6ZMN5LHUq2je38J2x8MZkWzl4D78IC6NRF3VE7A
	tE0Vb9NZprN61Ly8wwoyapuvIHfPvVE3NcEmA1XWC0MrsLtawZmnswcYxdujSn2oBQgqokv0P5B
	Cchiqe7Qb3EPUgi7Mq8osy8qthEZ7zxmG3qW10XcymOIUv0yePENQj4lzK++Np0pQpo7bK5NhDQ
	2R8p8jJdeE76lkYv7FFRXoe9jUmSJ7x5WSV1oaOp761Fcnhkdm3x5MKF9Hx8z4zNlpw/KVVnHjB
	Sdzo/btEE7mgI9bEIdVlJktXNVUgqQVvxZEMA5c4BZIBkrxbzXmr708GeTp41fceOkYwY7QPySj
	Zi1yOdQjpQG4TZibLw4fDWTk9RI=
X-Received: by 2002:a05:600c:3489:b0:4bb:680f:9a3 with SMTP id 5b1f17b1804b1-4bc0ecc557dmr39210505e9.2.1796816290087;
        Wed, 09 Dec 2026 03:38:10 -0800 (PST)
Received: from Fedora ([2a03:32c0:f001:923d:922b:1921:2b81:8045])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dad090sm25950545e9.14.2026.12.09.03.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:38:09 -0800 (PST)
From: Yuri <urad3010@gmail.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>
Cc: Arun R Murthy <arun.r.murthy@intel.com>,
	amd-gfx@lists.freedesktop.org,
	andrealmeid@igalia.com,
	aot.lerwin@gmail.com,
	bbrezillon@kernel.org,
	chenhuacai@kernel.org,
	chris@kode54.net,
	contact@emersion.fr,
	dave.stevenson@raspberrypi.com,
	dharma.b@microchip.com,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	gustavo.padovan@collabora.com,
	intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	jeffbai@aosc.io,
	kernel-list@raspberrypi.com,
	linux-arm-msm@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-tegra@vger.kernel.org,
	liviu.dudau@arm.com,
	lumag@kernel.org,
	lvjianmin@loongson.cn,
	manikandan.m@microchip.com,
	mcanal@igalia.com,
	mripard@kernel.org,
	nouveau@lists.freedesktop.org,
	wayland-devel@lists.freedesktop.org,
	wuqianhai@loongson.cn,
	xaver.hugl@kde.org,
	xry111@xry111.site,
	zhengxingda@iscas.ac.cn
Subject: Re: [PATCH 00/12] drm/atomic: Try to make atomic+async usable, and clear up the "async update" helper confusion
Date: Wed,  9 Dec 2026 16:36:51 +0500
Message-ID: <20261209113651.30246-1-urad3010@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261116091130.13950-1-ville.syrjala@linux.intel.com>
References: <20261116091130.13950-1-ville.syrjala@linux.intel.com>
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

On Mon, Nov 16, 2026 at 11:11:18AM +0200, Ville Syrjala wrote:
> The weird uapi semantics of the atomic async flip support make it
> really hard for drivers to implement. Try to fix that by filtering
> out the no-op junk from the commit that userspace likes to put there.

Tested the whole series on top of 7.3.8 (a linux-tkg build: Fedora config,
BORE scheduler and tkg's misc patches; in drm those only touch amdgpu and
add an eDP sink wake-up in intel_dp.c, nothing in the atomic/async paths)
with KWin 6.8.4 on Tiger Lake-H (i5-11400H), eDP 1920x1080@144. This is
the KWin case from
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13834 (KWin puts
already disabled overlay/cursor planes into the async commit, i915 rejected
it, KWin fell back to vsync). Arun pointed me to this series there.

Result: tearing works. Async flips from KWin are accepted (1809 async flips
in an 8 s fullscreen mpv test; 0 with the stock Fedora 7.3.7 kernel, where
every frame fell back to vsync). No problems in normal desktop use.

Backport notes, the series did not apply cleanly on 7.3.8 in 2 places:
- 02/12: the amdgpu_dm_plane.c/.h and tests/amdgpu_dm_plane_test.c hunks
  failed, in 7.3.8 amdgpu_dm_plane_atomic_async_update() is still static
  and has no KUnit test. Did the same rename by hand (no AMD hw here).
- 11/12: the hunk adding __drm_atomic_get_current_plane_state() to
  drm_atomic.c failed on context only, inserted it unchanged after
  drm_atomic_get_plane_state().
The rest applied cleanly, full build without warnings.

Not caused by this series, but noticed while testing: with VRR enabled
(KWin adaptive sync "Automatic") the panel drops to ~48 Hz during async
flips (vblank counter, panel VRR range 48-144 Hz), with VRR off it stays
at 143.7 Hz. Reported separately: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18051

Tested-by: Yuri <urad3010@gmail.com>

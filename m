Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489949;
	b=AdTkaJkQy/Z3V6XZTk4zGIOR8FzOHa73KwRaJWe8p3Z/KhTOyIdtwJfkXPsrqND7MFQk
	 QfTKYZt3pNG5m86N+y+D0sJbJKlK7CzVe3gWp18CuVbNyXZo+aaqDgCN53ZbzD3eWeXe1
	 E5QMhu50RnfjbG1FlIerpz/aAwDeoIuv8S+vXv9V0pXWlSsChO+fTU6zmDVGRL4hLwPzI
	 HMYNWEiGzDsdiQdETR5PI95gyZBIRWDGoFIuWLPjJZ4s4wV65zIV+nYNGWiSHnrwWos/p
	 JUqamtytUEDA+hzvt0PIdNGH67bd55onQcqu0dmFV614Xzg1Y3YY8607F2V0ofEoWUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=71s4ZEr3PPZKE/Q0B1sHfXtTDKyXqnMAGjYlK5etmck=;
	b=vvL8Dj5/uxel2w+sTBCFZfytd9HedLlMcEZDbTkviSOBw4/QzqaaJZHKc9I+VyBneZcv
	 13gTI9tG04btuvzCFWszzrAlTIacj59Y0e+Geq/gP3XIFg21szLhpasmi7H8+9YpkSwzY
	 H1osVVuQTRS2yu6qPbf2kSLswt4B3f3GhTNYWwzNESuDwrLZ3Nk1fr1vRWeygP8QOhPhI
	 Rql0uDn51QbL7TL/KTVt7k5yDFDLyTwgVy9jCjxdexvPJPD+3M8dwhfAgGmYwwlzCiDLN
	 R6Bmi9BIPef0QN5TfsfOYZjDbMAGra8VL9jJxfJn34GUio7Itrs92ztaYeo5wVs8csg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4RVmCo0;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57570606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57570606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4RVmCo0
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94c93485068so37454585a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489948; x=1798094748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=71s4ZEr3PPZKE/Q0B1sHfXtTDKyXqnMAGjYlK5etmck=;
        b=z4RVmCo0I4nhJk6ULMOIU0hgbNNZjsGiYnD8QU8/BENTGZCSt2VF3PcwhzuK/7D9DA
         R3JimaAmX+on8JsNK/OBkQgm5jH2sU2YWt7SljNcnkV+JIX37IvybiOR7COj6+ei880U
         mskfKKwdLBv6Z2YGJPLALkWtMZ8ZNlkO/wqRMbvT79KtCM+Cp9ltK51M0nvQ5/5YxvY1
         kMbluyAxUksqmGzwmOLutE/GENWCltjD2mc5PJ3strZECSee6PldArLgZTQ7TqSRl3M2
         Zg/+U26s0DpqBOeffMqCgrBM24xaMGmGDJlLDdc4ryxm0X10EKbwyKQD4z9i1EfUmMvX
         esvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489948; x=1798094748;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=71s4ZEr3PPZKE/Q0B1sHfXtTDKyXqnMAGjYlK5etmck=;
        b=HeTDeiqIvQJIpk7EbHKwuPN21G8Vk85JciE/s7/MXy/ohNwMqN9YMKQq4QBgYWVQOv
         oCqy+Jh6rsP1EsVEk8Iuh+MaWGuXNdkykigZo85/uzCdxEY2S764PstiWjWAK9wefqZA
         /LqEgH0PkKQW5eUjbDDEYHzv/gkkaOrxuOTzqNgHVKmIhbP9iwMmgAHnKgCLNuApEkMS
         fJ3CgzGCA6WiAgclNgI0mMo/Wve9LRj8iPKTLeOc6p/+9obNHzkpPcms5Tens7gULkGF
         wjFGDm6g27ZAgQXrN3s0rn8dTyHsWcvJ+y5YcoosfQik4k3/slkiUmdYBz/Hd1CxArlK
         /C/A==
X-Forwarded-Encrypted: i=1; AL+hErFZ3YOIGRG2mpiUEOYrl52JEKskEufB9jD3/CI3+ohq9pD6RQIEPVxrFOEzng5v4bldPQOAqrdouaBfIm3F@vger.kernel.org
X-Gm-Message-State: AB4q+uEh5kIRSJ8DGUG0Ers44aoA+OtG6zvWMRUqSEV4HEFvPi4dNaLy
	YlQJjWrQRojDx9+ozhqf0ck49td3TiWB2QAFuKf0eQX4q2QmW8KASFtw
X-Gm-Gg: AZFdTZf3EKYgzDZ3zE0PATFreCFBbph5E9ibcij/oWvMdFC+kdyVXHfw3wPGVAq8SSN
	bIYp1vk8EXsPXnsEie/OurqISqEJ7et1g57OBgQgFltUhZd/4bs0rIeAUwaXyKDJr7rneSDNqcB
	nAakPL4sPj6jbSkN94UroHKLIBA0/XCaHO4B6goJX4ULZu10TqAk4+LZ2pZWvM6rnJJtERO+EqP
	PEMHgwnDhfiK93+MjPKN2P7JpBFEZof7V593liNypkWVOTk0s9L383CZ1PU5lHnLQwcTzLiSu82
	/frkK697DJU5nr9TruFkDMVfib6icMjEf47lMiYdo4lS3oRdHPGFlI9g0lu9qKK6Yl9jfitzQYh
	P5VfmI6Hpzd35H/EhXEuo+nVaUZXdq2aAf3xeIEKOj22RcnOovAvRkfmaje4gv/uGtUwln7YOYn
	OWdLik38jlCqnqHyrYly+GRKZhwvf4UxhfY5por6smgnSqzsKadIwo5TR591GSjJK25K8EXmXED
	LER+TUrPvxYyKGH1jePg6ydxD4lI+vz5xan17hvCYGXm0lvREqhCfpkncickcMZ64j0mBwRYxuc
	2Hu6wglIyWxQxePROYnzZdJuPocBuZ7Q06P+vOrUckCxLzKhUAtw+9LIOb2EjQKhSLInyCB0peR
	2IVaR2Dc=
X-Received: by 2002:a05:620a:318b:b0:94a:cd97:52d9 with SMTP id af79cd13be357-94f10e62e33mr135138485a.27.1797489948332;
        Wed, 16 Dec 2026 22:45:48 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f7a35b1sm349644585a.43.2026.12.16.22.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:45:48 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	Jean-Francois Bobier <jean-francois.bobier@laposte.net>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Riccardo Mereu <r.mereu@arduino.cc>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] ASoC: qcom: fix DisplayPort audio startup on Q6AFE
Date: Thu, 17 Dec 2026 11:45:36 +0500
Message-ID: <20261217064538.73952-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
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

On a Xiaomi Pad 6 (SM8250), starting DisplayPort playback fails with

    qcom-q6afe: AFE enable for port 0x6020 failed -110

The AFE needs the DP audio clock before it can start. The codec
enables that clock in prepare, after the CPU DAI has already tried
to start the port.

Moving the AFE start to trigger alone worked with a large buffer.
With a 960-frame period and a 3840-frame buffer, q6asm ran first
and the AFE start timed out. Patch 1 puts the backend first so
patch 2 can move the port start to trigger.

Tested on the tablet with a 7.3.8-based kernel. Patch 1 was carried
back to the older link parser there, with the same check. 150 playback
cycles passed, S16_LE and S32_LE, 100 of them with a 960-frame period,
a 3840-frame buffer and mmap. Ten probes with the display off passed
without starting the port. Toggling the DP route mid-stream left the
port working, 30 of 30 starts afterwards. Speaker playback through
the same DSP passed 20 of 20.

Turning the display off during playback is a separate problem.
The DSP can still reject the first start after the link comes back.
With PipeWire the stream recovered on its retry in 3 of 3 runs.

Discussion:
https://lore.kernel.org/r/20261005161824.36445-1-jean-francois.bobier@laposte.net
https://lore.kernel.org/r/42emyzl5p3kpvq7e3b7npaaghl62r4skrpdflszk7v3jagexal@6jdg6h27eofw

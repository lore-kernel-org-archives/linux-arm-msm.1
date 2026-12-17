Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528958;
	b=laqqkgksYbVao+LiGYwdhh0sot52TpiEZNLeJdycdk7c8uJNb4k5yD4AOkkFhQYy3fq0
	 kZk9r8Jh0i0csgq8RjkbYfqaFZzVgFl6qNyvCD916PafkWFQJrxYSBLN+bqMViu7beIrv
	 nimJ3eXBdzoVyAD0qja90t3TEU1O3M/qLj3yq7AncANGlV6Nds7XvzaNGiXkYYO4Chgsp
	 ttNVJzNVz0bz7fDmZG7aCKNm68LhLLRle5Dt/FIhDUhc3oUamQrh9sYuChSF3+Q5RpVV8
	 46k4Fj0vxSRXyUOCz9CAXCD+GqE/zLciFbig4+u9lG3WbgvO9x8qmo6Zy7PViZSlPbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kqVqYxAhmu6ktLsBBrIHowqgSmIuwPXT9RUh6vwtyts=;
	b=2q/4wsAQIG8miVQ91WErstQPUqf2agoKLNXTn5z5fCA90wWfivGLU2fe6FpcCF2IOnsr
	 dB3tYAKI0jfdwDInKNbTkFRmq2kTAFgKg/fjWxqidlIxDptCvhpKo78ey8SNE5rza2Txh
	 td8mJ+w1onLzPm1aj5Sj7jWk7j2gL0ajO5oSHE9tPHN3PQqjea/njkOwjjygEkvxfUMg8
	 g86Hk6uDIsi8r1pA+gitcWEehGbs8j1BTBb2UiPzP3QrPyvztxXqBAZeyjl5jAiA4QyWx
	 xUFvImmWWAsnBt1C8/zEVa0bf4Iz/8MLkitZLwxqJzBNvOY5N2Iwe6VlS890kDKVvjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqzQF1bC;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A356606A336
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A356606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqzQF1bC
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so589860a91.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528957; x=1798133757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqVqYxAhmu6ktLsBBrIHowqgSmIuwPXT9RUh6vwtyts=;
        b=WqzQF1bCqvzLxsys54ZPA1fKxZvpnJB4QjmMAMdek0V5UdWqS/chj1IeVSt/MaZKY5
         Do+y9YT9OfKzh/IhN7wo8quJNK0QX9Vt1v7GhysXZQdZinfRupKeft5+KMZYuZO3PzRU
         55ro1sx9E3qJmrUikm6AN9SabfUys7BmasVj370+QA01wvPCyYAVjFDoo0/DEE7iX83Q
         +BmVMlolICHhSJ1tb7jKOJf1Xaw0EqUtJjkx45sgrO0jDAjdaFWczuwFn65zI6A8eobX
         Buu6KffN+flVtNBRDQLM/68lDJormVi0RhPUuP0l5vG3IxyK4SQ7U2WlO+0tS4hpNRHW
         tzXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528957; x=1798133757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kqVqYxAhmu6ktLsBBrIHowqgSmIuwPXT9RUh6vwtyts=;
        b=fg+9U/ZDuMaJJt7faDPg+BbMaE6WJ4tjX95Oq0fPaqcj/hXTovBCPNruQtUjEAQ11Z
         wLj1bQRZGosejQH5kgVRNX8Bhje7jTYeLjSkgg3B/JMRT1xpZ831l4P5oJAKsiOre4n4
         kDFvcQ5MDYEV+J4nKNVOJtW15pK7nUNeKf00qk5A/Z4rYZtYgLJSCgI3/elDQiMfA0rB
         r0WFfHyPG9mNNceAtZw9IGDLn2NSaDNubz8CP6TZLwEMv2gfF2N21PGeKD9XijZLlzpK
         0QipqhqxZBN4f3ysZ/vsZL75gFfE2zce7amC7lUGBxLotO/gMz/xyH5s3j2J0nDdk1/K
         Iy8w==
X-Forwarded-Encrypted: i=1; AL+hErExPm8KCTo8OEZqm1EF4ablbF5OAVFWr+wQAIob241CP1a/BQlXKvWX7pQaRPWiVPJv5a9V7B8b4t7WeLWt@vger.kernel.org
X-Gm-Message-State: AB4q+uHSj/KepRKVdU1VaJNKEMb0yIrdGg9Y/zA8YKR30DcAxrxCtdhG
	wnSkgUbJ4v2ZavRyYdKlRyqK04BTpQYPqCyr5NAf1h4gx8Te9SWD85UQ
X-Gm-Gg: AZFdTZfwLGbYnUI3OcvoLEH/XGHm/YRVrgiEINuK3Nr1oRWNxJOCHo2Zy9cpekhTikV
	sf3gnXbrZXzVsBg+Vk3Evg2h3KtFL2Y4JhE2xtLyL87w5JORLzh0BW3ph+1hBzg67VG3qw9GHC3
	3PS8av68uCN6hd58KT8EZbiG+Tkq/sLAGdIb20jf6q7SzgEQp11/yTRwAQn/ddLYjwaeajcU52X
	xv2R7v04OoUm8j1YJj4d3dow59qzPhUocSc2viywic+OdrebvacodmKKxr+1H6xV/TzkIr3wAc3
	eAZAOd1b60esvfUsAbQpgV9JUT/wBztT5mhhC5CeCRytnYFO/F0BlBVSk7YzCBSEj+eqmeJTvUq
	JOTlQmdZsZioI/aqZCEklMpP/LSvJLTdmfd07r4JWtA9Qqg5OoTGT5uOISZ0sMb6+3E0ht1FIuw
	69sLASREmeeiSPfbf7WWdlDYKPqs88DIap4MzwPX2xfCDL5YRgi1UcjILP5eqpOAE4+fppaTgdC
	cOLjlyPiWJig+BmVnxy0AgMHYWppFSugKxv6MGzSGG7gPtbdcoGJVlWiSwNqLAptKbnVa35hnDX
	TbEslZ9enlh86mvI/vhcus02qOwlPxy6s2fkhDA6OoqVwLa/bBVOppFFOZzrsP3XKA6jDkOSb1F
	KJaeSkia9
X-Received: by 2002:a17:90a:1189:b0:3b9:86c9:3997 with SMTP id 98e67ed59e1d1-3b986c939f0mr344844a91.19.1797528957340;
        Thu, 17 Dec 2026 09:35:57 -0800 (PST)
Received: from [127.0.0.1] ([81.88.147.213])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm17071573a91.17.2026.12.17.09.35.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:35:56 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: "Beat M. Liechti" <beat@softbase.tech>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Federico Amedeo Izzo <federico@izzo.pro>,
	Zhongyuan Zhang <zhongyuan026@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 0/2] drm/msm: fix CTL/LM swap on color management changes
Date: Thu, 17 Dec 2026 22:35:36 +0500
Message-ID: <20261217173536.26528-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261211065643.14520-1-beat@softbase.tech>
References: <20261211065643.14520-1-beat@softbase.tech>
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

I hit this on a Xiaomi Pad 6 (SM8250) running Linux 7.3.8. The tablet
has a dual-DSI panel, and a 4K TV at 30 Hz is connected over DP through
a USB-C hub. GNOME is set to use only the external display.

After login, GNOME turned the panel off. About a second later the MDSS
started taking SMMU context faults at an IOVA inside the greeter's DP
framebuffer, in its UBWC metadata. The register dump showed the old DP
pipe still pointing at that buffer. In the same dump the DP CRTC state
already had ctl_0 and LM0/1, while the encoder's last flush had gone
through ctl_1 with an empty mask. The faults did not stop, both screens
stayed black and the compositor hung.

Without the series this happened on both cold boots with the TV
attached that I tried. Warm reboots were clean. My kernel also carried
a local patch that kept the CRTC resources on colour-only updates when
the DSPP need did not change, and the faults happened with it in place.

With both patches applied, and that local patch dropped, the same
sequence was clean 4 times out of 4: cold boot with the TV attached,
login, the picture moves to the TV, no SMMU faults. Replugging the hub
in a running session, which turns the panel off the same way, was also
clean.

I did not test colour changes on their own, such as toggling Night
Light.

Tested-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com> # SM8250 (Xiaomi Pad 6), DSI + DP

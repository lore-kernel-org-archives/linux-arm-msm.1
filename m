Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796493851;
	b=fZUZ8YwcK+aJCBCY9D3NQIyRJWqiKg7m/Lr5DmARifVq3QuaXPV3yIrn97f+tjuFE0Q5
	 IcpYIPxYHL+HYZ+QmI4D4/GvL1Qg+kAm49rlcaTiC5cJJvw8hxLVoUHnHmT/m3iaj9T6K
	 ffKpBRRZBlasR5pIiO0g69JYvnNElk/nLEtsF3odXOFJSxqN41FfEUQBmE9PEEE+wvaXm
	 HaOQuIXTqudbecjV2+3W5NBIAjPOj6bWwghlqtHucjkp1vlRcAlTXK/q3/7XU69mCyzJm
	 SCrqhqMQJ8bQbkNagj2qAVoNGLqnigaB36IxNM6BkbVHGNId9Vo041iv2oerawSSg7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796493851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=8TXEb2/hZCKrTzilMTdLTSR+kQFsxpzoiBs7+uzXpak=;
	b=dGzA2eUJ8tBDbVAWHQWK59qeSL/K0g+sc97SxHQslxwvq6afiQhfinxGRSPOgVFXk6Mu
	 1DymiUYbqxEufc13hNurN8zzqf4zLiHJXmaaVlAtsnven/egG5k8lrIrrkAwbLkCn/A1c
	 C8HE4wGrYK57Pnp3Fe/oeE6Z4zf7Agdh5WQzAU2URE0yidWuQDWut0KiujVRMW0fhojNn
	 CYOzs/Vm0Af6yNvaDGkjdhazFBa9bZ/zdoss/nI0i1jl6kPP8fsXcqiVQ6sn2BoU7UpPH
	 rGVO25ojA3iHOHTwPATfTRw9ev4sKvMPpphGkKXLe1TeHFH4gsdqVy4YXwkOZNsMbsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hM7xj2NY;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD23606A33C
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 18:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CD23606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hM7xj2NY
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso2016247e87.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 10:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796493849; x=1797098649; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8TXEb2/hZCKrTzilMTdLTSR+kQFsxpzoiBs7+uzXpak=;
        b=hM7xj2NYsYasNLmQAn0id1bcNUg+UjtEw4knJCVJfG+HgQXOdTayEDssN/V9TwcLvs
         liC9/OoIG8+RIPXdQl0LpALNmV+nVrYY3ksetP44F+5iQb3IFTBxjsBZJhelTImh22K9
         ++Z2a9DgJF8yQM9+qwCRk5E/2zAbwHG7BpHcqs0g8epQy00HMOBm3vIjpZxlc262enev
         2c4YpRwgDXsuxUHwXv3tyk8TAxYvXWTSnK8zGhAMexPpGG+DpoktU8Zdxj1j5+hlDNZM
         IFSzDTTKhykrr4FeAmHi9KfKjgqAZyQZn/e2rL/VKBFjR9046oZLQKLIgFh3PgtL6CE5
         VGdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796493849; x=1797098649;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8TXEb2/hZCKrTzilMTdLTSR+kQFsxpzoiBs7+uzXpak=;
        b=sQW622hxguQ6pV8zx8CYSRr4xNTuDRnZsDnOLErXms3nHsOP0c9h12pqYE6zOoAOQL
         VMB4mW5S+W7WiWpIcQNQ+nZe0thQfYYK5k0g/8rdJUCs+L4i+QOUK9+TDqOajLHNMVYk
         OD3kKgFET4UUkOQj5m5KuH1RHY+xAq+WDfNfJdp6g+tSgsUHfMnvchdGeELWmNUMqJKL
         gC9AVB/8g32rfQuGUcUVoHcMecL2VSNj3rn+mT4zJ8zTZS2SbH9hGHcjgdKdl4CwDzOo
         m4mohhCJicYr3aT2lDkjwzMDxpXpJCKC1axd/565wctuOvWuK3sWbl1AVgFoIlt2wKYp
         3uVg==
X-Forwarded-Encrypted: i=1; AL+hErG7mgaycPfVGsqDM7tmWbHhWOf3GX7Oua14GHmZBMhPO0Kb44MRznabNlwcpn2i6GvejlvtbdHvCewDxtn+@vger.kernel.org
X-Gm-Message-State: AB4q+uHjmyv1qa1o65BKSs+CRvbpFDR80h4qLjufU20iEJ+MVuIDhCQP
	Uydz9Z9+AFS9rlCbZ8kl0fTWXdwcuQwXGrq0bofQ9N62orwrXM8Ic/JA
X-Gm-Gg: AZFdTZfKF9GiVvWfAOKeJ8C6gTWacdvIsb6m9MOjnD/SmfUqqJVRnFCLvvQLIXZ7mNz
	UB37Q0WLCJ+hDgxL0bxLn7uE+OvtHWZ6GbjGhTd+LnBIvdLu3F6H9MfIleizxOMoMFqFnYMCxnn
	TiJttqPe4+wG1vkThRYZcv4hf2ZZwvljN3+6CbpNHGHN2Zq1uMNnNs4oDopL7H2+hvPInbQuKIO
	OAvlr3rtPCdqCjorDdK3KuZLDAASwByjkAnOwPdQEx0VVG+49cDxElIwDAIl3ZHZewSYgE4rPVj
	NL89p52ppUKdxT41Im9f3reBR8JhVLfNLBB41BcdqHziUwZPkAIGrKjV8ISJsl8NzUQYwn7/jAk
	lNGmY+SDkRB7qKKfhZD3cetFKkeTaH9e3ve1EgrcaeaXmCUY2/mLVhQesdHU7Q3c873QUmy1/EB
	uqbk6sg0cZDgtglVrFfcbWtLGkgTmhbWLGg6uh6G5B/GTzSAHZPrWXbfint9p3Sy0Xq7SlR8TT9
	/AxxJprHOiXGoeVlIgwBVRZKgTfaZnMXqRLa1ALPpAUX8Cw1MF18QtJWD2gzisiCiyb7YONB2YZ
	54SMb5GWM9kuFwmsZTmVyShQ9qadEVsLVWbFQ31ZJJsj/i4psc+i5wLIQO3qgXjT+tQ2ms88SCC
	5pvRF67auabSx/S1HLx5cs07kEFEzJeQMGbDqnYJP77iCw+YZgT3kqzRUP1pntCYQ9OFH6IH0Kc
	duFM9NmsGMf1E2ogmHaseP3TgZuecHMuM=
X-Received: by 2002:a05:6512:252a:b0:5c3:5fb0:8519 with SMTP id 2adb3069b0e04-5c386165aaamr1416475e87.27.1796493849162;
        Sat, 05 Dec 2026 10:04:09 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0036cb9f9sm20906591fa.5.2026.12.05.10.04.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 10:04:08 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Stanimir Varbanov <stanimir.k.varbanov@gmail.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Dan Carpenter <error27@gmail.com>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH] media: venus: core: look up static codec nodes among children only
Date: Sat,  5 Dec 2026 20:03:53 +0200
Message-ID: <20261205180353.1404720-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260928-venus-of-node-ref-v1-1-7579fb84445a@ixit.cz>
References: <20260928-venus-of-node-ref-v1-1-7579fb84445a@ixit.cz>
Content-Type: text/plain; charset="us-ascii"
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

On Mon, Sep 28, 2026 at 11:42:39PM +0200, David Heidelberg wrote:
> Use of_get_child_by_name(), which only looks at the direct children,
> where static codec nodes live, and leaves the parent's refcount alone.

Tested on a Xiaomi Mi 9 SE (SDM712, sdm845-venus-v2), on the
sdm670-mainline 7.3.7 tree. Without this patch, a few unload and reload
cycles of venus_core ended in "of_node_release() detected bad
of_node_put() on /soc@0/video-codec@aa00000" and refcount_t warnings.
With it, 15 cycles of unloading and reloading venus_core, venus_dec and
venus_enc, each followed by a hardware H.264 decode, log nothing, and
every decode works.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712)

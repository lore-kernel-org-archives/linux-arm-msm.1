Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201653;
	b=qMGguAAJ4E95phNQF+4KJ7Uaime4akIFlkkUt0tssjb6bZ6urn25/X6GUu5A2UfwVgi8
	 Q3oR5jJmZt6uf8RDalEkGohwu+gglFn8QskgVLT9WGrel2+GdSXdYKYnJyZTUTHh7odRt
	 pyUlKQzBUBaYH6z+yG9ZHEHeVeNBm+SmSCU33itF4StCUnFKwWLyezVrXiMUtrATUz8/i
	 NNygtmEfNnGIeij8PdoD4L9gKbCBTy0bFDjK++H1znHa+TiP8vOybQ9TvxxMnESmK1ObN
	 DJALT01hzciqTJ3Iq6PJB846C8DIkJyrtiG19My7ILBtOyCpBT2R6kuW/6UWakzzkQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yu3nJxn0WCd1ee25BdH8VDN6569X/UxUKMwFjxzvnWc=;
	b=o8GcoL2fK5emJckZxV1dY8eanA5dOtpIi3dXfDQuZPEdK6N2riLLE7zw7lFIV4OKYXI3
	 5W6rqhVQLeo+EjpfACo6F2rkMMR4+qLvacJEo9Qkr8WY/GuXSPy4JMRHX4QXsF8Q1IHA1
	 /TRQw4B35wTvxhmZF9xck9oqvh90KxrULzpQW6RYTiqPVXrjSSduSYVoXstTK5CO9Nly8
	 vmHywgE+FWsjcLZjPcubDnkwKVcmcHYKBV1I9xQspysHtL+0TXypKWqrxt3mPWxEwSTB+
	 o+P/T3WxSULuNu0sIXqxUIEygvQr5zrp7+x/NdVooJAGqVjpfRQdxEp7bmMIuC/73yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="cb/XVQ2C";
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5F2606A320
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 12:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF5F2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cb/XVQ2C
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55e717f7c9fso36873971cf.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 04:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798201652; x=1798806452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yu3nJxn0WCd1ee25BdH8VDN6569X/UxUKMwFjxzvnWc=;
        b=cb/XVQ2Cf0V35hL4pd/R9SBxfjF9CLm7XYz+/VFqjl0fVfhe21+M7fGmtAt+b2SmR4
         V8ApkXWKqr+3Usqhbjbuudb8fbg7QF9gdI5gWT3e1Avha9bOG5Bg8G5Geo499eFXYLGu
         mya6CRSIj6ZhPBY6GRYaWPQrXLLhTS/QoU9trDMHIzTwANBqQwyxXqXmoB2HeOY+Ac70
         IymEifchTzq4UxePSOI1eQ8lZzlRUUtQFPwv6GvHG1JDdnmmnoKQZcVBePR3pvubD350
         yv4Th8BVHr1HHSqDGlQ1d/kj+aZifFHTwMy5E6uhkzix/Y7/WfH8RyZk31ZXJejqodJ9
         W5mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201652; x=1798806452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yu3nJxn0WCd1ee25BdH8VDN6569X/UxUKMwFjxzvnWc=;
        b=PxBPhbwRktY4p/+2PKo+wd9FnJAiD5OWthn5nch5lklqdxJbyoJTxKCeAaBoHNfzT1
         bkOb35p/ppYVCkC+eBRsHNUIpn8J/Q5tFTjkCNQJ22pBmF9Rbcwp+H4sTHfrdNDn3Ptz
         nmnfnnoV4iSyOnPQmbIojd3DOUSgSVvJC24y53YZiqevakqsRqidfbfLlQkYw3iLT14g
         VUkJ78aQDIQlFw1r16z+ZUeI3BiGqAiEHhAJ9xn/E0EYrrgKdeWwLgScCw670e54gu0K
         4iW8m5PRmVs2ZnFexu8ZRg6aZ6D8MjX0DagA2jz6RQ7uDXfN3nbkmM8B5K7bJwO5QCf2
         WCrw==
X-Forwarded-Encrypted: i=1; AL+hErHuvK9oeYInil/69g1B2dyAxmigR6rGUMFWsrB1ecpL6jVkleDZ1wf79X2vQbz/e3r3AgY2pvAOcD2zOqcl@vger.kernel.org
X-Gm-Message-State: AB4q+uHOxRu5yKfPbRwZdtpMTa+oEo3lfGjr7Xzlg2atmrHSW//5dSLu
	W+HSYnhdspAibKciK9ZfE9j3fm2Hd8O+8c1NUGdTlaBhae+KJfnTtleEtFh+I9RW1eg=
X-Gm-Gg: AZFdTZcZkvj+uoN4Z62S5adU+JaDjFC5GtzwQrkLeu9lcnehpTHpalkT1LzXfp7MP3e
	zIza3R66K36VmB+YJgPf0z/9mdS25hW1Io8ExHP9gnxXq82+mBBdTDFDxN5Lmg0geisxP0pmKXm
	M0jzlrU32vZDz0OzptNCZg6TIYsXnunmQBWvdG6mgv4uGTZxdZoBtJm/fAA4x4rQOWvFV/Dhrz0
	8bc1DvDtUGR6xSZx/nJaEtTdsHx5jZa//SBxxKLEFfDfZS7G7gtyPColJE/TY4uPQmX9ldGdu3t
	TfkO66Rt7iz5/XXeKBbe4aQKSKgrQfL/e8AGZn/gDekzI9Wie1nBpxwnVAxvimmkk/dzAhJxmWm
	SZvznSjU27JbxXz84h/hjt8aw4Bo2tdjWVGSr8GVVxCgh9xeu1gZkmIa2PBKQfNFKR+jp0glSDu
	Ki55JV7ASqSL8QqgkETXktepKwu6Dy0SfiWonzN9DtnKJYEqk+QoqmyruxAEbZhDzPerbpwO7AY
	mnu4gCkm+m/7A57v5zz9sHtz+3XTnHT3Cpr8QI4y8F2v5Bjdr407coPNbyXZ+A28mNrh+Fr6JbP
	uYQoJBTQAoZvx8kOtnTh9CpXqb4=
X-Received: by 2002:ac8:5a47:0:b0:560:45f5:ff39 with SMTP id d75a77b69052e-5608f0b2bd2mr187382681cf.0.1798201651786;
        Fri, 25 Dec 2026 04:27:31 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5bc8sm157588336d6.6.2026.12.25.04.27.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:27:31 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
	Burke Cates <burke.cates@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	David Airlie <airlied@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	robin.clark@oss.qualcomm.com,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Xilin Wu <sophon@radxa.com>,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Date: Fri, 25 Dec 2026 07:27:24 -0500
Message-ID: <20261225122724.9187-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
References: <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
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

On Fri, 25 Dec 2026, Thorsten Leemhuis wrote:
> Sadly this missed 7.4 final. Wondering how many people will be affected
> by this -- and if the answer is "likely quite a few or many" I wonder if
> we should we ask the stable team to pick this up rather sooner that later.
>
> Burke, Liviu, what do you think?

Yes, please -- it is well worth getting into 7.4.y stable sooner rather
than later.

Without it, an otherwise recoverable DisplayPort hotplug hiccup turns
into an immediate EL1 synchronous external abort and often leads to an
unlogged hard reset. That is supremely annoying when it happens in the
middle of work, and on X1E laptops running stock 7.4 external monitor
hotplug triggers it easily.

The fix is small, low-risk, and has been tested day in and day out on my
daily driver across normal use and 12+ organic -16 hits.

Best,
Liviu

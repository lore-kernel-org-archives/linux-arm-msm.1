Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798154946;
	b=5OyWn2DrVfHYLcrSqpNSxCVoaqa0wHNfRzddzjyVxUXeZRno5v3sqjX9cb1lLulgjLhn
	 fGJNroOvp5lHtjqUOBY5pZQickENxzQNZHEWr4F7MrJ+oSCwR754XPQ0hjiWHqSSAe8ZE
	 ckGA5guj+DadQyIaOlk7PF5kvM6T4lYDrNCnf/IlKZpwXCHKGnCZRkb018PrMrMtaoPd3
	 vxN1rfuZKd6BzNHCQIO2tAHks6Tkn4iqhQ04cq+r7l/2qQ3Nk/PYtmzmV8+XrNfiIE2Dh
	 opFJEfEugSiBTtJqGVZb3z3j3H4Lby59/XJcXyY2KlHy6G8uI2pPwsKkbi6LV/iZY/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798154946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8Nu2zw222nlsJRHrgI+EZ94+fFzFmjERV7ObLbICEbc=;
	b=tu6Ms+svlW4peelbg/7Dsuu2FUIV7zZsyjSyvYy5ZRwtS+WX1tqSnBphWW7/WG1mU/RJ
	 fBOjZG14EFa4ayMc3IiikicSUbKnrABEaZr9sjci0/XV5yXBVLOWRtKixEUkU8/g4/QvG
	 jwHGcSCtw1klAqrFkEBtSiUGkl07lLQpoJutEDoWI7BFQUqZq9fRUMlQUxJNdWQFXtYOG
	 FHqoQf0QApec5VFejfb56qnIet6sljTJiTgvM6fNwJSBUfdWlhqfcIPzBcOrk50YF3KAq
	 jk644l+/0+kwmoOCSfydLp4wW5SqQx4Vqw4PCWLMpAsi3Z+tZVdFM3Dx/sC0exmCc/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=poKhGwza;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AB3606A320
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8AB3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=poKhGwza
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c649bfee7so234508385a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 15:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798154944; x=1798759744; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Nu2zw222nlsJRHrgI+EZ94+fFzFmjERV7ObLbICEbc=;
        b=poKhGwza5heoqCYAR52DcYRXYdmlqjCXU4fhzrSFU4W11KFprIKmhsPGsWHdMAJ3x1
         KIb8HZCKasj45YJ775P6EZpHVNro6M+NnMbtIuNj8KYgOxDM2ow9Kla8v6rZP1Eu9PY3
         +X8hi2V0GgeXO7b0nDrWhzS8GKUpn4//GjfXXQzGzoV32DlPk7xT4SmxnqCr/6uu/8c9
         RjO/fEYJm0ZbBwK1CQ62uxN7/eRjLYfI8Fzo3Z/AmCj027CtotWKvrPK5nDF5ShA2wRM
         jv67t0efx4TNPPDyC8TjnCyR0erpUpoS3z/GEQoeHE7qBK4p2jusylp3vn+Ge0fqeZ5x
         N55g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798154944; x=1798759744;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Nu2zw222nlsJRHrgI+EZ94+fFzFmjERV7ObLbICEbc=;
        b=eCnTCWizZJHWe+h+92mGFra6cvZLFXBp5N9dw/adAICOgU+rNtOgoh6gPErYgxGhcv
         r+u6B2UTQqevnqICoSYflW5pNY1X7mCE9xeu8FNw6D4BalgZNdwpu+pTsvfiRmf1PLdO
         w6spUTctHpkkDZrgAz/9kv6EXPPU/szXOzg9B7XqVsmlLg59xR83b9RTq93Bn0kNAUoO
         2yT/E4P1qCNST3A8EEG7f7ptnIkcVFWpkzHAvO36Qy6OIV3gtoDQ3NQr+OxdKqCswtaa
         He/Iub9DKueku5A1amywSjpEBFHPLl1XTNNNGCnSeqNs06EURtzJUhIQfmrhZj3VWY5l
         2xNQ==
X-Forwarded-Encrypted: i=1; AL+hErELsigPEuHztQ/CzCkM4zIdgde0jDcc5jBgrgGAP9Oz7W8XcNGwG/8OTeXSrhyMOkbr+yccV2PXjBp/nkBs@vger.kernel.org
X-Gm-Message-State: AB4q+uFwnsi52cP1/A0vY4ABUOu9VeCI1qWDx53Zu7w4SNawz3lYH1Zc
	hHk3GHcBkrR+CsGNLyWYimpEpOiu15NDyTm523jab27vcGNz4uwkQI7YvNkWunVtu70=
X-Gm-Gg: AZFdTZcTG/0D4y9dRZN+AaQjO+q4rcZ+WFPr0QL+GvE+Z7o14O1wyyJXTadQwk3dR5k
	TJ5EGsKxD347L29/AO0iQ3rjMOEt8AmHpCjP0kFXFrlHuzbnEjpyR0fjf9Z9/eoTlRS5vrF78nJ
	7+moVjSt6SEuSpW1qa52Bmme77N1GlWmiZCw0dzIoGGAXoDQSZsUbM9Xv5hJrzsQBEIwWeDh5MS
	ds9lKMpZaygbnLYJZBWA9jqmX6otbUOCLHnNwxwC5HShh6BsNnnYZ2IVOn5BC+mTSoskWk/I73j
	XhL2az25Q4tcP+I9J/RU4UmjS02/MqyQcKCc1uVbkwlq9o+LOE2mjaKofxujAj7J9JTZ2WbPcC3
	zt/8Z9YZd161/OK/NUIzWgpQ6Gjazzy2nHnU9xyCllOP5po0MF/Q8a7D3vJtS9YniFrsLW6xylr
	o4sCImiy1wx1qVxlbRKoVAZiCIGeWcib7V5tTCW+yDhyv6wTlD83ButHBhyP0EjjzItTO71Z7Qa
	3FVAcFhhH5tnk4I4/3Zoz4p1dhDmDVvR/PeB+qRlfWxpWKD0uf7iIg0rM50gY2vlo6Bu5zjOkOe
	79uN1JM18aI8V72ITBLuDcEAiGQ=
X-Received: by 2002:a05:620a:44cd:b0:94e:c429:1f15 with SMTP id af79cd13be357-95629a30f96mr1834215485a.2.1798154944550;
        Thu, 24 Dec 2026 15:29:04 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfafaadbsm1417784585a.30.2026.12.24.15.29.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:29:04 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Burke Cates <burke.cates@gmail.com>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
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
Date: Thu, 24 Dec 2026 18:28:57 -0500
Message-ID: <20261224232857.5670-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
References: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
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

On Fri, 4 Dec 2026 00:58:15 -0800, Burke Cates wrote:
> A Tested-by would help if you find the time.

Following up on my earlier status note: the organic
disp_cc_mdss_dptx1_link_clk -16 failure has now hit repeatedly on this
patched v7.4-rc5 kernel on Dell XPS 13 9345 (X1E80100) during external
DisplayPort hotplug stress testing (12+ occurrences across two builds:
7 times on 2026-12-24 during one hot-replug storm, and 5+ more times on
a later build). Every instance logged:

  disp_cc_mdss_dptx1_link_clk status stuck at 'off'
  Failed to enable clk 'ctrl_link': -16
  Unable to start link clocks. ret=-16
  Failed link training (rc=-16)
  DP display prepare failed, rc=-16

and survived post_disable cleanly with zero EL1 synchronous external
abort and zero reset.

Tested-by: Liviu Nicoara <lnicoara@thinkoid.org>

Best,
Liviu

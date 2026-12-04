Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425869;
	b=c59SHNsGrpB60IzSnohs1XdBAOYrJdUxv6IYxtXBSg4FxKy2CT/GwLmhT9Rf5m4hwIdo
	 +q5blGqzTCqkq+q4xzCo9u6A6C5/RyQoSYLQOHIaoVIcVIX1xDYM/5ltSx1Fe9cyRDTi+
	 kCj+/eQZsYSrTxXAoc2jkWXeSJ2rj1kTGihZHhkC7cP8Qtxk2JcfSMVBW4ajqJpQYCth2
	 M6R/4bi24I78qP2VhY/azcz6Ma/FXhAYksZCtpIkIeVzV2l1QLHWdaEx+WdrudL85Twwy
	 XkknB046rpp2reph9i0k1URrEpkhVD9TUvQbdpqolp+bwHbAAnLS4RxC6r/Et/nqbnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=17087cS6JwT7XkD2S/naCCIP6L6/tSUCFjPJ+HZsHAg=;
	b=UxSusHfqoMUrHTZiDmoEj6hg7zZ2x9xJThhXOOZ86zYmVSUhdnIwAg9E2fg0Rhu+ZnJ1
	 lBxvdv1iiflRvcdJlxrxPKXoUSya9XLYkkR22gYPXdxj+fZ4CFqx+psxpntEbAP0XMcvP
	 HwLismAU2b0z9oBnwfkoz3raCq5qVU8n8jq0EaulmUxxWRdAmSnC4JFm7bLofRgKSJ80/
	 KhqtvFK50GrUTQY26CBuElnUsPo48SFrEY/wuWAJiFLgRGuQHnDu3JV2XXLk0iZwLuwvF
	 pZ3qhwjdxLEOHDWxjStiopAIsqi9S0kDHZ7X1h1+8ApDVMFzHRVKpnU6Q0xK+Ghv2mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ioQD7B2w;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FAA1606A33E
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 23:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FAA1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ioQD7B2w
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so857770f8f.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 15:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425867; x=1797030667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=17087cS6JwT7XkD2S/naCCIP6L6/tSUCFjPJ+HZsHAg=;
        b=ioQD7B2w8ndlqD2X1QJw2836mUgD/TT52MMcLPC6cL6D8ugLWs1jdGZMw0tK4DWKI3
         Z30L+hxTnUsXaIQHdvMk6D7r1Bfr3bVhWiUSF+NukKnzMrERGrwEERFMI+Ac+EvTIuJm
         GwwHKsdZeadHhdM2GDnfmRFfwKSwun7iXGZ5Jx3JN++436kSgthW6bNrL9D/cjkL197q
         8bwxz3vcV2m+fvD0jyXYwiTPs7bl/ibcepya5rYUghqUEAMfS2WPclYK5yKuaWwk2mTI
         Ilcnjf6eoYGsN0RB2DJylJ1Bm2L+jbrxJIYBMg2irMGlL24jtby7/YhN2oFaWDcVH8+0
         bK7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425867; x=1797030667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=17087cS6JwT7XkD2S/naCCIP6L6/tSUCFjPJ+HZsHAg=;
        b=2MZGZBI1HXaV9xNzpVI1JeqxtZ+gxHSEu5BZJ3dTUTwYrgplCGneqv1IklnIuYRLDc
         Ci0bVev9Msd6a+0uiXl2o1xlB4sljRHu4zoh5nUQg2spVnfhcMkoAII6vVEDcSIo8gM8
         ZczqtNmPoZceLaQrcFamh6e7eSZKrx+nVd3HTTHrLdGWbjfhKkLesB2OpKMOGO/tMUMb
         A8qV0mTY0WQXVOKbEFzp4NFUuM2fFzrYFBFXKK7+jMshjwS6kwyK1e6Qz2zG5p8pS5C3
         2FTx+wUw3JYz8xhK7m6JTbkmbT2YIc6cPbWYudjkGuOATqKQMLcNLFg1dl/ihTZSw3nN
         rkVQ==
X-Forwarded-Encrypted: i=1; AL+hErF3+7OsKsL7zM1H5jcQE1uBBG7O/bpEobsd6IqyC2S6NFE/o4K3ci8eM5ssHlJn7hxV52VfP4jwLizT8gaB@vger.kernel.org
X-Gm-Message-State: AB4q+uFxLnTrTfoDQY0yXBcWszTd+zT6VyDSDUntYGE3ZsFn7tEOf4ae
	75dTAyNN1KQFGlhYHwtmuqZiM+O53VltKOwC0o1EDRbXKbjJ+1qShOra
X-Gm-Gg: AZFdTZfGp2umwOOv7KpcFB0zkB4SvU1LO8m1b/eZF+9wFhNKhDiHIL2sTVm3AEZpMB9
	nGjZw4lk+rgfig6khZu46qtrwQF5ZWklCUByNJPWmO4WFW6PmjznjViT0+vu7isarksv+fkf8D4
	HnXQ+0SCVQIWVhhE2tpW/bQFWZGhjEO4eNxR1R2Rx65Qx2FRaONlLrB7DMHcUT47/V8Qamogh0P
	KB3mwZHnReMVkeECDwAz5xISUYne44LpreKc3IL9Atx9z4futKLXim1DfvsfGoTT1OeV/34vKqL
	EztudViCbrzN7krNCclDISMPTqIQYR90A6MqKke7OF17bwVZO9CgQJT3vx9Y5vlwV1puBJD+S1s
	oqIVkRRN2bcu7lu7vW+7wm+55bt0NNaVS0U9QLjpeEhBgBs8gBlrf4/HZ2V0AmFcg1IrCybcHca
	b3TZqU/7MgZlQprZnuGuxuBpa5wCi8Z/bsJhhisfmpWE5UkK/UE3sqMfKabJXFNu3CainuW1bDS
	u6HvYtIyFMi6NgKki5nCNdqbX8jQOYw0H8AJGRmnwXBcZ8RwVRUZeM9pxaoPAcDDkzlYMSaFIWl
	NGaEwkAZMMQzwVjyuKSGmMStVgRDTDIhDpo7g4H8k5LBVWMyCqbUOnN1YNRcmI62NQAFeizv5qU
	=
X-Received: by 2002:a05:6000:3113:b0:4c0:a100:dc7f with SMTP id ffacd0b85a97d-4d1ea4b3bafmr6740097f8f.43.1796425867515;
        Fri, 04 Dec 2026 15:11:07 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm7707857f8f.28.2026.12.04.15.11.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:11:06 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/2] drm/msm/gem: use guard(gem_lock) in has_vma()
Date: Sat,  5 Dec 2026 02:10:58 +0300
Message-ID: <20261204231058.699120-3-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204231058.699120-1-vlwwwwww@gmail.com>
References: <20261204231058.699120-1-vlwwwwww@gmail.com>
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

Convert has_vma() from explicit msm_gem_lock()/msm_gem_unlock() to
guard(gem_lock)(obj) to match the rest of msm_gem.c while keeping the
preceding fix easy to backport to stable trees without guard(gem_lock).

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/gpu/drm/msm/msm_gem.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index aac5926fb..06b8bc44b 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -57,10 +57,10 @@ static bool has_vma(struct drm_gem_object *obj, struct drm_gpuvm *vm)
 {
 	struct drm_gpuvm_bo *vm_bo;
 
-	msm_gem_lock(obj);
+	guard(gem_lock)(obj);
+
 	vm_bo = drm_gpuvm_bo_find(vm, obj);
 	drm_gpuvm_bo_put(vm_bo);
-	msm_gem_unlock(obj);
 
 	return !!vm_bo;
 }
-- 
2.43.0


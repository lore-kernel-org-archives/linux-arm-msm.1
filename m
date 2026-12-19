Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693327;
	b=X6lv5onXYCh8L40qq+ITFIQv1D4T7s7sosInSDF5OsNstChGt1IqOz1CXvMdWmqNUi5I
	 llkxEWAGB/egBQQwTp5zltgsONReufO7HclFwWphglIIHaLgbFN+E+gkjN4Utk/BGSQZG
	 g5M8nq58zzkN3jgZBhYcjJt31JG6WwMN0dntBsGF8ghTrUIIgcRG3q9/6XSXMTRGTuc8Y
	 P4w3P5yYNSKRAZzSly/OnMsvHmj1fxUcXitrm6fMt3LYlVsT0TMJOX1zo97hn8SL86nwc
	 MFBCCsia+up3icCsKHtr/WfzzLqqw3wCoQkKr0szdyBmAJgXnFsj6aWAqlGE+yqhXEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693327;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gmgx+XR321lcemYtCGF8gCUwZCKIpoJIazs/Wb3jFy4=;
	b=CJTIXkjamqhq4YnpZyFkPKG6rUUKU480Cn9EI/jsPhPA/v+w9nMAYrmCwp9Ta3bRoIiR
	 LBaeiWF1aqfBlSMT1sI0iJURjk89U+uuP4eSahqUGqsv4G3g/P9EoT0vjbxdUPIQDXG3K
	 FFgovcg1EZ1Cl6MUXDySKFwtFEpu9u2G1dCnELLM+5kFBunlh9pa9W2wAHy3YubUnHo0y
	 6TWM5Ofl3QPiaWzEN1k61DAiH2Sc5bzVriy86j5gCUNEOLltsAUyT1gky4k7XxZzsox33
	 CMgac9Diw5SFuu+MY+GVB4WUP9h5KVrqF5lp6hYWBvmVrf4WD3gFJqSnzlyrrSJP/2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=softbase.tech;
	spf=pass smtp.mailfrom=softbase.tech;
	dkim=pass header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=okHOdc2b;
	arc=none smtp.remote-ip=109.224.244.108
Received: from mail-244108.protonmail.ch (mail-244108.protonmail.ch [109.224.244.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0856606A332
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 15:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0856606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=softbase.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=softbase.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=okHOdc2b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
	s=protonmail; t=1797693324; x=1797952524;
	bh=Gmgx+XR321lcemYtCGF8gCUwZCKIpoJIazs/Wb3jFy4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=okHOdc2bFG1wsQJLUeWR28y4t0YPZ9p9PgnJz+Q693jpIVDxzNq9r3Ujp6dDYokPG
	 OguKg742gEdyQSwW1evPq+mO4a0GDkUpsM09FsUMgARiV6mT/+XD7wQpI0CMvuGluX
	 EUd0Gg1XWfsKoTMsnrT0TKwtiOE1cX0rL7qoGn12Gx4zrGVWeeVLuFpSaj955zi4od
	 k2u3g04n36lljUvzrKidIVxwPKKYtQ1guvRC0Ac5/BTmvn4c8ojzU2p7E0SY3ozFkC
	 QnjTAPqjyGuBUlX4J86FKCBTUXzUgh+7BDKgllfzhLse1DIsN1+lfuKn6SqWg5fFr+
	 Cl1RLx5Cr80pw==
X-Pm-Submission-Id: 4js7PP0VGMz2SchD
From: "Beat M. Liechti" <beat@softbase.tech>
To: Zhongyuan Zhang <zhongyuan026@gmail.com>
Cc: dmitry.baryshkov@oss.qualcomm.com,
	robin.clark@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org
Subject: Re: [PATCH v3 0/2] drm/msm: fix CTL/LM swap on color management changes
Date: Sat, 19 Dec 2026 16:15:20 +0100
Message-ID: <20261219151520.13364-1-beat@softbase.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAOE8VumgR-7WaFxHutRsLMnrHkKZKJQYLHw94CNzZkhiKssLQA@mail.gmail.com>
References: <20261211065643.14520-1-beat@softbase.tech> <20261211070234.15862-1-beat@softbase.tech> <CAOE8VumgR-7WaFxHutRsLMnrHkKZKJQYLHw94CNzZkhiKssLQA@mail.gmail.com>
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

Hi Zhongyuan,

thank you for the thorough retest, and for the correction about the
TEST_ONLY commits.

That rejection is expected: without a LUT or CTM the CRTC has no DSPPs
reserved, and reserving them needs a modeset. Falling back to applying
the color in the compositor is the right reaction. I mention this in the
cover letter of v4, which I have just sent:
https://lore.kernel.org/r/20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech

v4 clears stale mixer state on resource assignment and checks for
reserved DSPPs instead of the old CTM/GAMMA_LUT values, so setting a LUT
again after clearing it needs no modeset. As that check changed, I
carried your Tested-by only on the msm_atomic_check() patch. Another
test on v4 would be much appreciated, if you have the time.

Kind regards,
Beat

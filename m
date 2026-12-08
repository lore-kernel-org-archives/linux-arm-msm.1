Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728530;
	b=qG5hBwrwKQF+vPASzMcvFhGE0mlaXmeWmFv186DEvABkXY6nvEIcMCabcBKRxvB9Pgn5
	 Y+/GhSEmzEBVBbgnophCSjzety3LXEgozR5kjxXPmjtnjid5oIOj46OTP1HxRfrm0wENU
	 7MBILb9k2lsWDIzfqlmc12lLisLtkkynoOehog4E5/tYeOK+MoYxBFAZRW5thO6IKUY29
	 pRgweIuB7OOA7PTsQLY3PadwsdqodpmcmmysWPpMqOBBiNIJamf7L1davN8zioltDzYhF
	 +pKhSIbgqAVEtIo217mTKj0dM6jsLw1Y2zaqkKsCHm7ziasXEGspMkZBhqpYKj89qXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YtwzQ9XHsMVUwRDqyAgeVMBQP0hjXbuSPUM/X93MQwY=;
	b=1uyegNm2ADf0z08cDqkYGwVvSAvUbI9Mzazcq6xProJBfLLg6kFLwOu+5gDxE5J0INfv
	 8kizzwlld6dULbwZuvsbvURJlMl5G7MraP9Qu77ijZgg9rEmHi9Zl4FCwkF8fj/c+di1P
	 xw03+oG5RdI9Xqy5ojPJpgyZNkFHam4IPJGJhdopuh3P1lrFi+l4aGOm68a6glQu1Wx+p
	 7I2Pkvwrf6EeDLVKuYuY8Gc+WwpUPyeCjxJutDJxv847otzVz6jli7wXHTUP0AXtKA/Uc
	 a5foCVfM3SRhdXbWihsnaVQ/lQjdIWHj/DqlT4tdXyed2gdvJvRFgTwLthqaPYK68wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQIgwvYj;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3507F606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3507F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQIgwvYj
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so895075b3a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728529; x=1797333329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YtwzQ9XHsMVUwRDqyAgeVMBQP0hjXbuSPUM/X93MQwY=;
        b=WQIgwvYjFDVo79JAJe8cf5BArTv/EEtoJeeXVb4zX7DYAc4hArtcIgE68YPp58+07G
         CMK8eyQRnLQqyUnn9yYpfkMekkGWMazNgzpLplnlN/7zHIVRyM5hvnBM5Xx7n+G9qIik
         wEbEH1qlDJQ4j+03ek4Q8Tk3OpyyI2TugTFd2kmFORmuL1lRKiadnxzoIMYgJrzT8p3/
         gWivrktVBaxQfYPib4HGESPylb8WjxyA9/tHSp9K6RfYGWAwirz3ZxOkzD90cNye7fMx
         WqzwdvZOQMXE/dQpznEq1pnIvFfw+j/77VYOkHeTgGnxxVsyrVY2a4G5E7DnQz5NR1P2
         +nNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728529; x=1797333329;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YtwzQ9XHsMVUwRDqyAgeVMBQP0hjXbuSPUM/X93MQwY=;
        b=o3W/baahoMX8OpOhnOaX6sXhmFHtpZkMghbkm6atWDcAxYH/pWXhQoACIzlnxCxa6W
         t4bHL3vlhRHjNeWqnkFPw7Gw/HCoOuSif7kDv1szLg+EZcrv0UBkiYzkMJElYh5oCCgI
         bw2DXEqjus0wDuO6FaB8zoCAPrJg5mJQ7AUlTbz0naHytasz10g4jOCuHq7mqptmW4iM
         s+I4eQ537bVFzLTeWxWWklWApsupi6dYG9c3gV/WlYeg0mndcz4l2laDkHZeOE3J8KKj
         IpDQQhOoIhhQZVzpFLkPfPap/1OgibqefMjCuwe+ZRj73AxzdO3woCmySxOrLXINU4td
         I0Lw==
X-Forwarded-Encrypted: i=1; AL+hErEA32y6dDwzXS6KEhtFQqjpt+IiNXQaISmy8W4A5N+DUB6DGjtrsPPMSqPCIRGqZQZgAq8DwyjNyCiWh9+T@vger.kernel.org
X-Gm-Message-State: APuU4Z+ag0DC/ynsXnhLr6qg0uAbjapr2ECPa9q4tW5p5iDq97UNtMLp
	OVRu3AW+FSqycdJAdx0A5uNeex9MwrhuqtVs5fsV4lCXqnpC2OupE3fQ
X-Gm-Gg: AZFdTZe1vyA4WnmBVHrkFvk3C7OroDAuQp4DMWkVyr3RxVvBG6wFIlJYHzrH+oPNmou
	DXzCc/HFETMadUaLMb9b2SkyAFEBH0dGZdoKd0XtwsCbDOmf2rBExNoZXhlrNJa2oHdTMXQRl6x
	JZq16UoGkDrjf9Kr9dkQmG2bLvTRRwXgPBm8igdM3UMLwuMZuaBbEFE2zpKW2/piDdaRrPv8Guk
	EoSPbARif+VNbSp28SdIlDFnoz+JOkTZ83s1jOa3x75bE3/T/lNQUgQSZ+AWsPJiHma6qZ7nZH1
	8CXYFRhJqFoncZ14ylE89pY+FTnNcamwO6JSFOdErgzQGhSjT3im9p8DFPsrlEkyNkC/5jL6BzH
	dgVU+bXveEV4qKQW7QUrADJir/FSHiBdT032erRK8pMFouVz+GyA93u7FUXWJWX2xD5wctSHE7m
	29iO9STIvC1E3KJoBZL26L922QsD+lpH7Ezc4lsvLMvI4oWZkbs5sSq9av3SluP6dLNrF3JhN8n
	Pag6nREg4z1JWqvyoumvUKF+xMNRh6PKOe/Ng/j//2fsDMg1MqJ/ZMWNKYUI0gs6xoS6DLhIUNS
	SVK3fgcy2KFIWXWfVWhVmDoR419a3X+1rGMpuglrqItK1fPRuH3qLSHOR+N3F521dDt5QCGhIFx
	vZ//M9uJIBUBIVHfbbHwC4EYS4CtT++bBDwHnASd4LX/O
X-Received: by 2002:a05:6a00:2d27:b0:8e1:cbec:c9cd with SMTP id d2e1a72fcca58-8e1cbeccacbmr5580561b3a.42.1796728529567;
        Tue, 08 Dec 2026 03:15:29 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f00f0d3sm7877203b3a.4.2026.12.08.03.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:15:29 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/2] ASoC: codecs: Use devm_clk_get_enabled()
Date: Tue,  8 Dec 2026 18:15:12 +0700
Message-ID: <20261208111514.59108-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

Use devm_clk_get_enabled() to simplify clock management and
remove manual clock cleanup in these codec drivers.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: codecs: inno_rk3036: Use devm_clk_get_enabled()
  ASoC: codecs: msm8916-wcd-digital: Use devm_clk_get_enabled()

 sound/soc/codecs/inno_rk3036.c         | 31 +++----------
 sound/soc/codecs/msm8916-wcd-digital.c | 61 ++++++--------------------
 2 files changed, 20 insertions(+), 72 deletions(-)

-- 
2.43.0


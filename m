Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785314;
	b=TwFYwz0lK007gQiU8UYwCqrpcirnY38OBTgdwZFOrOAtltQlfcP/kVBg9S4rc6zoyVik
	 SNqyRDAJtbwTH/wyP2kGHn5kTfeIaxNpr99gwmxUNwtbI1qGhfr04HdIIa8JWhQezIdNQ
	 Uk6Aq4O3trFeylNE0Ft2f2Zx8fDbCxJrywTPnDA8g1P7ts/kHYeCkxwgBuL9vndViWO/o
	 ajOyim6D1TUSGz0mCwgDbPbu9aSMZPzo+j/j0SjK/siofWKYytr0rM8M3xNywwUCAajPA
	 mM+yBZ2tGn8t420RziWQMGPOQJapvT44QlAZhQ8X6UD8jPSxiouODCFhEM5AECAzIbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o14doOoIOPYg2lhh+LXYLiY3QeB3WpAUdBPr8iH5iXc=;
	b=hiRRkg2SkeivnY+vWlt6NZcRp6feL6fljNbfvozguk/jWQZuKfELbqo8USaGx6Iktok2
	 mXcmZqb162zn6A4Y06ydB4+YpH1y6PLBBIfbfEOYNteoBGBzbq7MrNAVrkD+vamd+0/G8
	 kvzpjw6HgRR00rDSnyDSYCrgrzNeapFDeHtdZap5S2/a2Z4cxz8dwa0dBjLbQvylAOkOn
	 +840bVUrg27ITCrmTMBagIMPc09C6ngkWLZSgw5K9QZIxYRxMI+PHmCYlnDaGAaJR4fk6
	 +nQT1dVimRLv8n4gZsh2Pv/KkrKDHVAGgKT142tpgl3/mgX0VmomOJRhjqWfEaLxnqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XLmuqH5I;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C992606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 03:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C992606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XLmuqH5I
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e07f81c279so258838b3a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 19:01:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796785312; x=1797390112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o14doOoIOPYg2lhh+LXYLiY3QeB3WpAUdBPr8iH5iXc=;
        b=XLmuqH5IwDBNgLjy2yhW3FZnG/LPhdhMvmHq0GoFy7T8rizKpYNHVWe640yT4/Xfgm
         v9YYSLWFIfaNPOXUPUzGTQ7KvFRrfSwcs/RZV1lOnRK/g3b5aeg+t8p8Z9QsbUHrEgHd
         daNUSM75+2m/mnpzj00E/OzDkEBnQW5e46LEiCLwLw5CLDkJ02Bf0PfdvdGi3fex2kB7
         rLRBSZQlrk1G+ODLlSP2WEIYJ03Ui3Vgnkfkae59+4VyvtWnebMUc3J5Dui3pTvKxzJL
         L+c1M9uwXc8adEKxhjih9lSiEeN4jmC0Cf+R61qPFHIYXtYurY5HJd4U6plv87WMzQ0S
         XNaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785312; x=1797390112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o14doOoIOPYg2lhh+LXYLiY3QeB3WpAUdBPr8iH5iXc=;
        b=yregIYIeGlZy1EcWr/ITuxjmqF706Wo0aYkN++tbfktkLBjAKazrYOPQuR+iRZD/7p
         iWZ6+Dh61ryvPiKOe2woSE17DaVwms6/sr2vk0tHJQrzB1GqHZ8ll85Z/xouKKhBAa3z
         C4tTP0EqcuIx3lSbJAcujV0dwGHXW3QWOeYaGElBgRVlO0yDz9xbyD3i4E1uRiX3n+gK
         ZovqpWykS/0b1QzA98sgOJJ3W3E8UiZ5ow7BlZdT1o6nGMPfRmmWdLpz2bjYWZdw5Mss
         YPCqmRMGp+ZOdgzSogfurXm7sIBOL3Q6cpx9G5zc9fZQb8hvgs2VfXwmjXP2eRlbVqbu
         1m4A==
X-Forwarded-Encrypted: i=1; AL+hErHRlvP7cYxri5bpuDJc4SfJya3MLCcy1xHGMSYEdaXV07tvUtMhpuNNh4QX4GuIkR4ByDvdB5THqkjXMnGd@vger.kernel.org
X-Gm-Message-State: AB4q+uE1JLFAmPoLAZ8/W7mMJCA4QSng6emGzGiXNcRB6vLYkgCxhDdx
	Q48ccJRH1VzqL90SNqy/c2Fe5lXyKWusmiF7E5c5Fy+c9y4XfOS+y3m7
X-Gm-Gg: AZFdTZcjNyfu8GRYTDfbmduPlTOs2zQgwL8Zfqe8hdrrEgy4H4lNA5kDzYryDl6vLPc
	2h2X5DqIdJMNCku3NO7WQDeOlBZuiiTSM241rcHWGWtkUCOB45pSohk+f2wvaTbJvKeBmK91CiZ
	62QBYfTqSQNt3qQmVp64iKtG3tOTeGkTxRivvUqOtNC3XvK+GSvFizpUSJOuUQ5yi/XzqJaIXW+
	KsvLIC7u2xRREdP7YpIUYEE1B8xopHE0gspcGGMCyujYB1OmrRtQ3dQp4LpYhGdyS/VkU2IHPWY
	tulx6aVe+g5grZrB1/MBfcWXXuKoWediZleOldruZ/kH631M4kRgp/ylIEZGo4mgGOcyhWVBm1E
	xpZ/g/trivqlxsFPuA670oRCa43V/BJqfh7//6gvTUPbxhwaCwsifAWUwQilYhYh0kWZIQCHmCV
	P+kfBA54T4tcd8wGWcuiyxL26TcOpgx4m3ku5C/T4BAgehbIiJfJYfwRF0ddZY6NmgBR+DJ+mIT
	4b9Nc4Fr3CCXWrujayBY6/cdOJXJx75GmDAGcIuJNVwpAsezV0k66GqA/+FKe4zfDosU+b/Exj2
	uooDpg9I8x0kQnJNh/kqJNPy1D12Fp7Bh8FsrSWH
X-Received: by 2002:a05:6a00:1898:b0:8e1:40a4:f0ec with SMTP id d2e1a72fcca58-8e5001a581emr1717277b3a.42.1796785312560;
        Tue, 08 Dec 2026 19:01:52 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.160.121])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc17cc5esm699845b3a.36.2026.12.08.19.01.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:01:52 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Lee Jones <lee@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Abhijeet Dharmapurikar <quic_adharmap@quicinc.com>,
	Samuel Ortiz <sameo@linux.intel.com>,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mfd: qcom-pm8xxx: Use raw spinlock for SSBI regmap
Date: Wed,  9 Dec 2026 11:01:43 +0800
Message-ID: <20261209030143.222966-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208105431.EV1q0XES@linutronix.de>
References: <20261207065439.18991-1-shanshanzhang711@gmail.com> <20261208090233.214120-1-shanshanzhang711@gmail.com> <20261208105431.EV1q0XES@linutronix.de>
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

On 2026-12-08 11:54:31 [+0100], Sebastian Andrzej Siewior wrote:
> Worst case is 100us so the worst case is not short. The documented worst
> case is 20us. Might not be sort either.

Thanks for the explanation on IRQF_NO_THREAD.  I fixed the wording in
v3: the sentence now says "bounded udelay() polling" and states both
numbers (20us documented worst case, 100us poll timeout).  Your
Reviewed-by has been added as well.

v3:
https://lore.kernel.org/all/20261209030106.222878-1-shanshanzhang711@gmail.com/

Thanks,
ShanShanZhang

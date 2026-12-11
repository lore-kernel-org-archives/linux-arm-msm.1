Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005754;
	b=nBlnHqPFKdn9kQyh8qmDBonkHQHnKphv4ZvG5SFGNZIpRoNo1TnVPAIjwfbHr8Np7Dji
	 dwvwzsMtsLZSFZIWlITo6e44qMHu4I1z3oILk87uNr/wL7PJcJ/5E//n2UYLCdf9+C1vI
	 +c9niIJ0PG4/0L0hvuAG0MZt3F7ZPe24hfZqsUOu+o7zZVdDrt/l5lbrr2MhLw0PJfOIJ
	 K2HlB8gdmtwXUVGHzAG1DGz8nzQI8wtTOjN3T3GFe3+gfHD7hLEiw7IFlhKNjUI2H1hug
	 NhPN0dAz4a8Xx5QdofUWIsX4WFYiSbENzLHEl43HYrKGRT8kdqWJnzzgvwqVWgSYjbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I73+pr/8L95boXkQsgL/DgQC0diX2AT5DHPXZiWIfAs=;
	b=k7O4ROeGzqVByA8D6HVUm66vHFq/vJLzew3+mE/UU8wys0tNPp9h/erIPaHt98Fjl4iG
	 azvuEKHQWHTihEA65HO6X+zZ0oFUeR0IHom8jrq+Mlx5mtwXuZHmNrB2x4846TnFFRpIg
	 pAPLOzxeTpo7ewVrXcSKWOlpyuLYkBhuI+DEtjDV7LYrWPTIoLK0/wQRRFgt4yf18MQzH
	 Aok//f4dRNxeWzx19iS9Y4pZsG++7dWIEFopuaHA8K0kiVvPQzC7IteYdnyZOcrVoXKMF
	 vDlFolwbfCtRg2SZkrf/2pnHOHG4tXrznRh9RePPCnFMysMSnLNz58xaTuC3iAW7ctQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZ+R7upX;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A2A606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0A2A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZ+R7upX
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo606379f8f.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005752; x=1797610552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I73+pr/8L95boXkQsgL/DgQC0diX2AT5DHPXZiWIfAs=;
        b=bZ+R7upX5B4yx16O4nnwwMPAJ38+6H6lmH1YX48upCziOqGfuB29lYOWwYgSgyWvE+
         PffqvOBrHSXpSv1UVLjwDICuhuPKc1J+Ix0k2MIuR9fVyyHv3t9bRjMIJGUyGoBlmLPQ
         8aaVLA+6GCmf106TzDvY0SrvrLrAOMT0wAlQrnURuthmHEyhFAFnLKqphV/AQnjUd2yX
         8pBJC10tX8qpOBBAA3XBBxjHIezr1rQKGS5G2mZmORkm+m9FpAjksqI975FN3yX1ZZ6Y
         sVOqz2vN2X1gHIsFBOUG0sAPtuJWTytUkKT2zC3PbfixNvSah00PKEL5wObNePGeluv8
         Le8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005752; x=1797610552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I73+pr/8L95boXkQsgL/DgQC0diX2AT5DHPXZiWIfAs=;
        b=fN9S0+M4qyvde7KkE8Fw8qCfYpn1/n+ofc5zvqDuoNEI2zEgCMHbcHpTkV0ygFngMh
         X0V72ltXXH6FSrGdZKZJjMYjI2AWBJDy5ZWVdY03Vecnu9IHyBFcYGTqiDO/D1iIbJMu
         dL8KzJqtpwVyATgIjxcQyzW/x7LeG0EhgTKuRcnjhwZh58dfIq7Q2PyJ7lc6j3O45GZy
         DVwVjmRHMmNiDr8Wqw+pZNssBBW00sCRPR2NwSNKU526B4F1lMjTrHWAcxx5UvuBY83D
         3DRic1talpE1YIMMt7urmcng3bC/ErnzZWbReQkMjLbcDUCnOtUiIlUOqhQCO0qpz/O7
         szAA==
X-Forwarded-Encrypted: i=1; AL+hErGUlz4oes/FS9IrgIolvJssL5R0xdhj+GpTRbpiVKZxSv8go+YFmUQ8Cxs9/L85t3jZwG+L3aH6d1tX+A4y@vger.kernel.org
X-Gm-Message-State: AB4q+uFD2ZMcYGog24qYx8BIP0+R3neJ9LhZVr9lVZuioL+6Wu6eHB6y
	QgM3uUAeXvYsx5g3oLJuUZjQLzussBXnnEDM7fbXdqAvYIgOt1BXAIGN
X-Gm-Gg: AZFdTZem/hE5y5LJ+poxPNP1qAJloHQomT3R0XYVJpeVQKSyLU/77Bia8EZw6qCxKL7
	wfThQOfYO3ry+elzxFBUmql6J4Qpu8vFuW752gwc6FC+wyRUwMMFU89LOX3Q1YJ6D6PfpwxBIM9
	q5DI7E1I9Rd691z6efyxqA//esLd6RG4gR4u7nkpfhzIt6XnGTq2Pfbk81NqJSUaQg4a3Gr8pHG
	UMxKcuvnS/KIO/kmCfbxAaW4mX7rcqa5/3K9wUDD1nF2w27wUoC/GUXQhVcnL8PYKV1SGY4vRdE
	RndWPt/XGuNHplpDhzx26Lg0Kh8LLHrzyTAF76tb26IhGDWpXVXiL71R/GcKxUa67ZZc72yvjXH
	WYGtdNJo6wljFLJeP9G0NPeG4zMQnG7AVk1jwtVBD/6F5slHrkGE8gwq71P7s0UZt8uG8kNYLnh
	W9b2kj2gUx02REizxdXDWD7HItVBIe4ezSlLYTX8FNCyPNZe28daOT4hqQ/crsioxtC2WDUiO/P
	64c1SwovcCU6D2OtOP3OhhJyfrDjiRlkbuzL2iyFR/fgXvEfsDP3d0EnQAHXXQySqQ0g6iTzMvs
	8v6ZS0+hq1WOGAEuuY3107ZFftziI0EAL8cQv3cYl6pnFK1UphIXpJI3GrCoBJu5udXL3UIIM7c
	TbgH1cv9G8/Dx+Y6Pow==
X-Received: by 2002:a05:6000:2004:b0:4e2:b53c:87b9 with SMTP id ffacd0b85a97d-4e393813044mr4630208f8f.25.1797005751706;
        Fri, 11 Dec 2026 08:15:51 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3ea11bea0sm3490661f8f.5.2026.12.11.08.15.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:15:51 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/5] usb: typec: ucsi: glink: Handle a restart of the remote before the work runs
Date: Fri, 11 Dec 2026 18:15:41 +0200
Message-ID: <20261211161541.159-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <cb307493-e82c-49b2-b351-31cb4fa23734@oss.qualcomm.com>
References: <20261129134442.579-1-tvlad744@gmail.com> <20261129134442.579-2-tvlad744@gmail.com> <cb307493-e82c-49b2-b351-31cb4fa23734@oss.qualcomm.com>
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

On Fri, Dec 11, 2026 at 04:52:36PM +0100, Konrad Dybcio wrote:
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Hi Konrad,

Thanks for the review and for flagging the Sashiko report earlier. I
addressed all four Sashiko findings in v3 (ucsi_unregister() state
reset and lock in new patches 1-2, ucsi_glink state re-read,
ucsi_register() return check and Fixes tag in patch 3, and
QCOM_BATTMGR_TAOYAO in patch 7). Since patch 3 changed, I did not
carry your Reviewed-by onto it. Sending v3 now.

Best regards,
Vladyslav

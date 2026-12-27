Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798377098;
	b=f6kwcuSTP4Kjufw1ptKC8z8lqfZFW93/A07TjKMnytpSBSxB8Kkwb4OEXDD6yYKN21T7
	 0lyu0GFj70T1VtPrmVvFKwoLY/DMaaHbXOtodm7oHRyvNWDizDhhyoqjq150l/Gc0VkVE
	 bchInY7htTyJvSBMTrCydfdnH/GMrW+oZfSeRBN0TLsi06k6kPnLwUa55fjrLvHzbYnZ6
	 BmsWeQ1QXOqWU4QqZdZOIk2/VrnMnsArEmjSKQlEmwXQUlZZvBZ5w0pz9Jaxzuu76eSVr
	 QBTdY2LIwpgOrgiV9KJx+Gf39b+ChPYwjmGByMgKKpxMhXXcrjF9L13Q7MRH+lNzDIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dHRfIYWfkubHcmdOQQSf4ixe7yJtiFX6D9+BP/cUIMI=;
	b=DQ4w0+qFDFmhoFFxFvPfxnXo5gz79RE4CqUXF2NNX2Inc9NMQeXoze/CoBMYg0hcuBuI
	 qutb22ECnt+ZC+5JFxkaW9/CS1oU543QoIfMukO9c/2ZBmqde9cD6smyYxQtBRESG9JOv
	 6z/NCtjqZd7X6TAtOZIYFr7TvE/Ggb2JETw8cA6jQfRnU4Ovmd+rDa5/T16LA1/VX7R3R
	 GIRpdUd8+RvvvXar/Tq3jeVEqgW0LaD6YU4Yq9VnPcZBYlrBoTXusUXvweQjvqt+QUOaS
	 dYZkbNPK9othO1y8FTGxL+DjH6Qdwnj0LD5kRnleNGiWrnu1QxPF5hrmpZ9yRZU+eAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0ua+MD/R";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A24606A321
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 13:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A24606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ua+MD/R
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa42d64daso7605722eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 05:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798377097; x=1798981897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dHRfIYWfkubHcmdOQQSf4ixe7yJtiFX6D9+BP/cUIMI=;
        b=0ua+MD/RY3zOCEVX2Ni4ehuWB/ciy9GXFQ+cnXHy7Idi2MgBpTUAhtIkWMbDeF9XG0
         xTVt1WUQS9DuBt7X52GGY4rMUDKfIxCF45yJv2KxpC/Q1IwuU6wh9B4YSC6sq0H5Y6wS
         0f1h2cUZ+hnNFvLt37uRyvE3L/khvraViQkn49GSvRyImBCt9DTp1ogTuVrKUhRLHfjI
         2HrBnHX/L89aQJuqiROxfvGQp0jlt1KGduDzjEQTgDsaRIQhD6bXQe/rIOVMeiPYs/Hc
         wNLAlgHkatrWqiBqJfq2wxjoYYqmsv2pbhNM7qcYT7jJ9wlXZ1CVBrL51znhjyZ/6TII
         tkPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798377097; x=1798981897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dHRfIYWfkubHcmdOQQSf4ixe7yJtiFX6D9+BP/cUIMI=;
        b=yukCKBxiBJSEHLwk3ktr7LVFYQYptsrNpTNxzAakXbUuA9tumBWODNxblPo+gfNZZL
         1Pqk+A6XzQ1itywJPUqUG/0/fKodabDD77c7aKv0ZhRtcenDBevymMUToFigl1oWA6dU
         1qRuh7yVN++AQkl7TcivO14PbFo1P5dOMDJaWHzXfF/Cxmax8bbN8K4qux3cfxx71V3Q
         Dk54CTVNWawm/4zASjaXYLXfq8rr20MB2YtTWSYqqVepHsGCexGkZiDR3R3jUGDRgiC8
         oYKzU3jpTqgUExdrttUhZrFqsLdh8/ZS4U1aQzLvivkzwnJULl93Y5ATqIB7ijPBcRj6
         uO/w==
X-Forwarded-Encrypted: i=1; AL+hErH4H+28HRyTTnQhll+2/+UE000qmrJ7RyylLXR4k4g7YRBbNYFKUEq5x2zaEVKYv58/sViILNd14NqK/YS5@vger.kernel.org
X-Gm-Message-State: AB4q+uHn9j6E4tseTgWzHXEETUHkXMTNTmbN+ZsLHRdS+0tMeA79bYfP
	l/70AbtIXLcAMYiezg4BgPnakdKuTQQUQu+3mtNXwQvFVJQBMMQrzQQ9
X-Gm-Gg: AZFdTZfB9PEvS4ole54t8UbBfmEx2hZriomTQm31YKGHhGPjecuG/4hIIx7PCUAiS6B
	qqEYFDEfACQ4Inre+/w4wRLvy2UbX2u54uUKZpIBbUExz9quxmkOfsf9CJGg4nsLEv2W5Ca/SF4
	J5HDFTbf1DV18ynWVjYyTwe9kut9p5ADPtze/CbWVTCw/irTHahJAJLm/NH2tLRafCBOAkIkkj0
	Y0kgFKBXJf854uEJCqSyP0dhVVs4ukMEdUE17GQco2tsHdvqq/mtpRxbdzZ9P2LSA95irKo5M07
	qMXHk3ocmyHDvIYTVkx6V2TSVSZ3uCZ+2/1rN9dqTmcHni4EzdoXdVwetkI7q+qn6hJzgwy1USd
	tNODAIBalHzVtvJOJAEHF8JBDpjkZxBmmdkUcxar9TrtpQBex0W1C8FvHu9T46EeBbm9n5ZhWrY
	gY8OD2wXh17Fu3lJt/OXNzozcgcl3pdWuzsjpiL3LpDY+otrdfTm/OkVeUwt4HNk9qztb17bmOg
	nV6FkJhqrlu+xaDyymgO4ghJfubXlhAIhoxW6XpmlFyWigJjaoli/CNufYWv8cmAZDpwcjyuqAo
	N9AbFBxgDAGohQb/4CzXnaBAlt6R2xPQDQsMj+YndxtyLnWpzC+vU6lIf/go8WcsYrPWxBLdHdU
	1GWFQ2dAQI/GuATJgp6DwN2ojsC9cSMKVCg/O9MsV+ARB9RjWtec+MK1SHVCGJH7IC4+kqoYIJt
	o48UidDX0+5RL0TBr///6cf8BlVIRMi/9f
X-Received: by 2002:a05:7301:e81:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38b277ea270mr27266261eec.20.1798377097054;
        Sun, 27 Dec 2026 05:11:37 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm31761798eec.7.2026.12.27.05.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:11:36 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Troels Vognbjerg <hekatombe@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: glymur: Fix PDC extended SPI mapping
Date: Sun, 27 Dec 2026 18:41:31 +0530
Message-ID: <20261227131131.301-1-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261215-glymur-espi-fix-v1-1-a2681f511ba4@gmail.com>
References: <20261215-glymur-espi-fix-v1-1-a2681f511ba4@gmail.com>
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

On Tue, 15 Dec 2026, Troels Vognbjerg wrote:
> Correct the ESPI mapping in qcom,pdc-ranges so that lid open and
> close events are reported again.

With this patch on next-20261221, the lid of an HP OmniBook 5 16-bf1xxx
(Mahua) reports open and close.

Tested-by: Rahul Pon <theflyingrahul@gmail.com> # HP OmniBook 5 16 (Mahua)

Thanks,
Rahul

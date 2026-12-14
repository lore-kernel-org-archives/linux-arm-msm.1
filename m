Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214220;
	b=a2yhntb4NPHJkJtO12OoZ1Vnekas0UkgyBSQz/y3J7cLpzscwLZOn626so9472aDWfcO
	 +A0f/5uh7PZlXhUxzTRR6m4/jkEt2RIU2HjktDIxHZhRsNcCbBAQY5HcXlkY12hbCfMw3
	 8Hj/bJDSCyylTEhnK/bvt+Zy/zCWBbEfdtp9nGvwEdhBtU9uYiLLzPcYlKFWsLap/DAvL
	 vs17iUVqpD0K8wyGAA943xMYIow4f/mCOiRPzkgeFIU30Cy3QSmXukDhOC5rNzqOjazYE
	 CAusN0PN+cjhGwOBKgigXNHKV6d7cUoXpfa3F5MyF1qGmD6+p59LAu/lEZb2vJorPVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
	b=1iL5azRahXG1TxnyF6N2o5K1nywSBu89QpgTPIhVUZalaC3Hji16uLd4dJ128SOSDTG4
	 9Ct5kmFWz1fgB9uchVrmZHuYPcKzz9o5+cXwRUl7o4QrG2nwz4I2Nm380Us37ouuCO6r5
	 pRpbmm/ZHpv6JtZOMxkOyIONA9gd7Y0E15HuaeePVlEjt03V9RA03pICh4yApXJcD+IRk
	 jQfgw7bfI4fBAq+0/Dfecxjho6AQda2Bh/WnnMNb/9d6YAP2D7KHQEe63/L52rlhIr08I
	 pQ9AyMInvpgL34PJkRCndDH4iIh3XrzISCOFxzZHI0e42Yxxcm60gEqarsErTt9oJ+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7O0VFEw;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C644606A331
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C644606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7O0VFEw
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-499f20c7054so1416721fac.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 18:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214219; x=1797819019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
        b=T7O0VFEw9MP/B9gXCHz83gTrZ886TR0Ach1NMz1egjup5Exte1v8HZEtyCSmAo17wi
         SAfSdGroymMTDX9w+/PD6hcB/QfqifvyTHn5PixQvY+SWSTzzS71vaTfZaaYKoWtvxYE
         qGKRqt0M/hk17qvFgZzWOs8eaNt0ayfQhEbaciiUAgR8j7/DpuYGxQha5vZP54cGYiEV
         vIGnSBStVlBEMSsS3zUJVcVERktKzSVK/VU6Rgz1C2DFUV8sc7J3lfqgY0jrCPblkYzu
         rxOVQA5TFMjJVRt9SJf5jfR22RzvdoPA8I/b14bHG9Ti6JTEPeM53egN316DgYhawND0
         e9Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214219; x=1797819019;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
        b=Y/vcp1vqcWuX/P/mD/oNfjl6KtPK6S1A3GN8mwoe2OX7DkLlJ2C/4FfZyqqP/ey2rO
         Dr0NxG+BhfNsM7NCtCb6TDXJob9apW0HLZbTBKP4LiI4OZ0MUw6fk2RuusTNA44tWpor
         PdJnkjRF9y5tnB8czB7t+oa3tu3dtgo2FL1jrcGwdlSlWs5yzB4XflrcLygzvbOqShsm
         TxgCP25xHXlqbprGSGyeX6DzTDKDLzkJTSD+zms10MXY3NSFzdVeIUKyNigGzxOrd/dx
         1y+SP5Q44ggqzfHJWYj+ihNqmAF/m74exs4rCoK8NxwxVqjmb6jPldq3vKER8WgCzR91
         Czvg==
X-Forwarded-Encrypted: i=1; AL+hErHN23k0bTxJcRepdzctevUY6W0cn0BV2v5rYkQMLT436muFOek2CJv04fZ1nFK2Ee9K8PrrirJv3tb5t5oh@vger.kernel.org
X-Gm-Message-State: APuU4Z8T/p0boHrtZaZ94AACv0faZu8JRRg5nox/Ks+sH3lqjfeGJEJ6
	0tA6llMFByUiWAh4sl+Fhds4KnTEywV8/8mksfkRO1oXBI7mJlJvKwdk
X-Gm-Gg: AZFdTZd5AbLneRe0YhjdroJYGl/ecL//9cEqgx3dfoPRgcaY+ZNtHC4atzhGxsd5psf
	8/rzP6pWmhzn/BaGa7Cspw/shHVXFICE/xPD1ThIY0375u5xodPUImw/iXWtsRQflBDCovUVHvG
	3Oh80x6s3oIGT5vdpcGEO/pitbPPNGY1sHFfVVg4UBK21ykziwNp2byHTVsEUmB8W4ZpI6oOsEw
	+O8EwdpuJbzKwImaaa+83vF3G9s+5VPD+09sVwpfb0V8bApX1tj0oLAw1uXrOpT8tksjtgCWxWt
	qNBP2K+SLIurHR/9Wh8O6N/FbLysMkb+u9xldPhfb9CEbsbMyfxWJDZumNwKY1z1dYIuR5pFpcu
	NE7NvLVitaDWKh/b/sthtausUt7tt76RwMxL1Efei9JyJFhCeP6ISQvnZ71sgLjGWVkN5XRGzGd
	zmDCpqGa92qCHiNDS9lWwrN1RTp/36Kfayj51N6Gcl/VGvEUeEGaVvoC0cswQGU926gsG3VMkUB
	WT1hwBYHmF14d+gN/Vw//7bxzC6+j8Nx0vc2tBoPR6efjbaXZWxv+u3m/0L3lMxtznE+KUaljAm
	5A70v4IjBjfwO1QWXd/S/5dtt/G2orc8wMk3ALMsOLeW2JeafA558EZHHNViqWEkZBzM4otXV6S
	Jou9vcC7inWQi6uqgmn/IG0IMTkxMDyGR3KaJOdyXXQqbH9nQ2S8=
X-Received: by 2002:a05:6870:2c8f:b0:494:988d:1a50 with SMTP id 586e51a60fabf-4fef42e3e7cmr4594574fac.30.1797214219512;
        Sun, 13 Dec 2026 18:10:19 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5ba8c856sm3928046fac.14.2026.12.13.18.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:19 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: muzafferkadir@mainlining.org
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Krishna Manikandan <quic_mkrishn@quicinc.com>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	David Heidelberg <david@ixit.cz>,
	phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-clk@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-remoteproc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v9 3/8] dt-bindings: mailbox: qcom: Add MSM8952 APCS compatible
Date: Sun, 13 Dec 2026 21:10:15 -0500
Message-ID: <20261214021015.2367509-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201-msm8952-initial-support-v9-3-06eea7c97f69@mainlining.org>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org> <20261201-msm8952-initial-support-v9-3-06eea7c97f69@mainlining.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[3/8] dt-bindings: mailbox: qcom: Add MSM8952 APCS compatible
      commit: 7045c2c5d3eb

Best regards,
Jassi

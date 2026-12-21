Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828980;
	b=O7xU0apbW8tq6Z6ZigEY1LX4KxsNJv1gbPvB7cC/cBERGYlhW8m9cgYLMQKXMsDPZQSY
	 y2rewqVrAsPHbogsblFqQvJIvksVT5Dr+GU9qLPANkY+flF1h0TISFRUiIkFtfBmOV52M
	 2gr6S61YpZzWG1jyX0wNuftDKmdOviDizn0uGTgyhb5SFrOncXUNY56ZG03sauDTWR8JN
	 O0WDdmBh9xMGPL/w1RYk74muWSVRSxSPRvCx6VI5VOr+IdaqKonf7Dk/v8NcM2j4TSFAt
	 2ZWhf5iw4R9b5mE5l+yziJb51mb/8MjMNUxv/zw1zeq+DvwuHvSctstpoIxTDwa2eIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=gX+JM7vb4aW0w3LVI8Nkrp4zno3JGlTVcBodSs1wtME=;
	b=y2oQ3Ay+0ua2G4IGwqGWKbQIkr6qF2QhcnH8MftffJG4vgARhe3NoZRPEt35CvOEs7Wf
	 ydKVa/fCyqpKtZnfSio/8DwPn8h3N2NzpPv0m20f/btSlG3jHqtkf95dEXZdUtcgBT8Jf
	 rxh0IIT/b5utcOcO5lbo+d21HCYxVncqOJq2l+9RoMs+eAcYZlalbHOWVjoA0GTu5s3DD
	 2Ubrp6w1GWDe29L+0vmJPhbTl781QviSp7Gm8UWVO1BrjKtAH7JjCszTmWtv6hwY1ujwR
	 XE+3vsPTwCVlJaBh3dJpmP+chkuEwzUla0LTk/bhZw/HLRcY7jjDgknNtAVstw3Dl6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JweBMPL3;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B02606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22B02606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JweBMPL3
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b546061d58so9756680c88.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 20:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797828979; x=1798433779; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gX+JM7vb4aW0w3LVI8Nkrp4zno3JGlTVcBodSs1wtME=;
        b=JweBMPL3EpQ+xkBwnDCwFJ32ZeeBGLL7VNURuMlnALPWAr/uFa/spNndUTmRuzXOKC
         7GLFgosqwmIWSJfy3BNsxN87MkuHQnIEfl6eUVJvPv49LGNN6SHcEHevHB+OQdYMF4iM
         /dO9fUHD1cFzfwfrSLTBY1SOu/SblQ3G3CF+79wrg9bpL7VZIJbPFbOHT8gKSdJjm54t
         +R4me4oMSEICJlF8iw1osmw1OASGzszpH4iFsbjS8C0rDuh/+Jbx8Gic5PQ4iYSD3q0P
         IGEkkxuxXW08EjJGUAEnFQO/N2MkJ/QqUDB4SmYPfVSMSGQnbTKmReWmEkdB8K/Clc8r
         asSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828979; x=1798433779;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gX+JM7vb4aW0w3LVI8Nkrp4zno3JGlTVcBodSs1wtME=;
        b=njAXDi38Ro1vAmRYhBNWF8SRJl3Ki3cnpkIA3P2GcFjjQf2JyFa0DzVcWqMd1zIa1F
         eft0ZwrQ5rzih83I2MIoUyU/ZFdI/ImqdA+vnUVMIaiOFui90/xjocGHl8M1Uo7Meu4m
         2WF/xj9+MscVhHGsQc+d5Io/ASQL5hSJYQfDdpz79K4g/GtBop3/nkRRmXX8axij6xfx
         /l2d7un+t30hwBBqDm+7fsf6O2o+1hTqB1SOmCNXYe6F62dTPpUaaNLH6iHFCa4hXvWp
         pp1DUO4Dmkt03x0tG3sn1rjlcLss5UQE6MRAVPXHEdNZgrHpQ9a8cbnHgtXg9IVcN9qI
         /FLQ==
X-Forwarded-Encrypted: i=1; AL+hErGSx0TDOfizEm9Tdck2JlrNlt2tRV34JK0LHT021qT8Gp6h4u6dyb+Dn3Qv7zuY4LLhz7uY0RE5SmsTynp3@vger.kernel.org
X-Gm-Message-State: AB4q+uGMCVlm6LNwh07yUIQkdLDOENwfCs+EJnoIRi2G5L8exOxZXzIx
	ZTmmEfOJo1PTAP6nqwS4ykPYhBsYiHSkeZXlahbzKM52rbvatodJfaD1RjfzceyIGbY=
X-Gm-Gg: AZFdTZdjCpfT3bpRXnbEsr0bL0ZvTyK/MjQdSIJHCEQSnlZrbg+4Ufg8nCA1IXYM9n0
	QK0IJoQiLylOpQwvSreNgMS8eVOwRqJDs7BbLeGLjo3pVxQ9F69tMvjJXvILsf4Gq63c6N9PO4u
	UlbbsbXbnvHIZR/uS77uzeTdFMpsUf11VErmWrGp35Yk+E2/joa7DrTL6lrPQJvWVrguOGM/hsk
	BkX1xYsa9tF9XB7RjQMbjrGa4OyV+ZlscPmoaAFQRy5PcpKCYHBx03RT3z5zCF69F6pAGmaQlya
	HPSTG7No+63VJPBjd3y+cjLWdj+Qc8p2tFR3vkgpS9nRZZHFPyhPFEdOMc4Iq2Amb89J+ZTtFkN
	BvWlC3o4Z302nkBmax3YgBClPQ3Dq2ijeMSfMQZ1ZlGTfFoNf2x1aNxPRLlvLz14JKISrAFC0dX
	S05j5uSpBCJL2InQoaMe2vOperiYuZwk0lspknjBItP7cjNofyf5zNaVhyI6ya0LwwKRzco2f5x
	XHCYzpsYHukX7ZlDpIYus9umltDamHTwXk8trfwavOKT4LmAJRONdvk0X5iSM16RFnyBM7UXFPq
	LhPvtbuwYZk7btTNeKan4zxHfjDVrdUS4qblynfDf1bNghtK+qQ=
X-Received: by 2002:a05:701a:cbc6:20b0:1b7:7983:6b0a with SMTP id a92af1059eb24-1c1c1a16113mr5175151c88.7.1797828978994;
        Sun, 20 Dec 2026 20:56:18 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm20093652c88.12.2026.12.20.20.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:56:18 -0800 (PST)
Date: Mon, 21 Dec 2026 10:26:15 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Jordan Crouse <jordan@cosmicpenguin.net>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Jon Hunter <jonathanh@nvidia.com>,
	Romain Gantois <romain.gantois@bootlin.com>,
	Robert Marko <robimarko@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Ilia Lin <ilia.lin@kernel.org>,
	Harry Austen <hpausten@protonmail.com>,
	Yassine Oudjana <y.oudjana@protonmail.com>,
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
	mfd@lists.linux.dev, linux-clk@vger.kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
Subject: Re: [PATCH v16 48/70] cpufreq: qcom-hw: Add kerneldoc to some
 functions
Message-ID: <ayixb4IASHg-ya75@vireshk-B250M-D3H>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-48-1c47a84870e3@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219-cpr3-gfx-v16-48-1c47a84870e3@oss.qualcomm.com>

On 19-12-26, 01:05, Dmitry Baryshkov wrote:
> From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> 
> Some functions may not be very straightforward to understand:
> add kerneldoc to some ones in order to improve readability.
> 
> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> [db: document the cpu_dev parameter of qcom_cpufreq_update_opp()]
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/cpufreq/qcom-cpufreq-hw.c | 55 +++++++++++++++++++++++++++++++++++++++
>  1 file changed, 55 insertions(+)

Applied. Thanks.

-- 
viresh

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052125;
	b=HIHnR1JPw/dwPY0KMlobuaRS7IavJPUhhACm+5b5H/6PhAddf/6qoLepXA+SxvuDL0Vm
	 bsCNfhrRwxBwmfvV6jHwRmsU7rqq/7qye4lx7jEKWd8BFNoY3r7UiUEioC2mFXmkFERpi
	 mgk8Ju11a2v6HbnmyB/3/TX8PmnYMbktvvAOVePBclgoUExHfiP3dtWg+J6TWW1nuz9NW
	 bTMfubhlC/JSmJQRH05jRAwKSW0jZiZOBfBryihW3dSxHRD/KvY2x1YGkEeQF+0VlzX4U
	 p/rFXkaLrIopEUVYj2c8eQbMaanvlFZqbSMXoIehg2yLoiMz11rUtTwPv0qVeaP1d/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IsM2NO7V76UDKySIBXKdGAtTzDUqkkZBNel7avbrTuc=;
	b=kGw/NPDaFPzSNrr1N/FPG5t8+EHp5av5biiIv6W+7LnNCMG4aK7WGItfgiOkEUkBIu6R
	 WnsYaUkDqF5cGqLZqGXxsvDwGZ17hLGfxu6GPmI6ATD1Z9O5KWf6rcr4AVwGZXqR5/G+y
	 ZEtLkHlnpyZiVy4yh70BGmcOfvq1Cz+G/LtUTTBcBMV7hKwv5Onuf7+ApP7YAX3ZkT01S
	 kaHAjVxNylBVDi14wAvnrPZ73ebYr6jtjQVn9L3Vdq+0bqM4/pE/yQAeIyeGuXPFqOfGM
	 uYhdVINEiA4gLwpnwXsX0SSriggdu7B453cs1QEKyfLn+9EDrPuzOdlBHUi7mgIYtSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdjVdZsL;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B063D606A33A
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 15:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B063D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdjVdZsL
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3ae85add512so91112111fa.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052123; x=1796656923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsM2NO7V76UDKySIBXKdGAtTzDUqkkZBNel7avbrTuc=;
        b=BdjVdZsLIe98ozG2oOa21RUnBu3YM7ko1ypV670QR1lTMY9JtULb5QPyBsE83z3J12
         wnrlnMRtVgO9GAaU3QnJuzJUZIoZp2vhoLPRil4LEAdh48UckNS+NygPCCG4T2xDRXe2
         4emCimJc2LW46fI+iDb0Zi76RspnW4tifXYAXfBgsR3pjcV4GMZy8XfwQTnuHjJfbhFb
         ANcPJSUZcWUHFY9DghRdd9dZ4D+5LQmAWL06Uw4loErDK0mTaR/G2c0MlHWeTR4ieQ5G
         Fal/xfBTFOlTYaanKzhOxQp+VE/8iXyNXRyYtEWmF8jw89jPUNghRGpqUberx1WyS7rj
         BBgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052123; x=1796656923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsM2NO7V76UDKySIBXKdGAtTzDUqkkZBNel7avbrTuc=;
        b=oRXRjHMtPvRLXKx8QkjQ1+DgWalCnqD1HndbSe5pv/izJ8/WXsiQOOO73DFCGDSM18
         qECXC+Mq9dxtbfsZejIZJ9pxTGLv9Yh5sGLj1wpNoJhotGl6cpZV73lyhG4uUiZP08Qc
         mqALfRxLRrzbLekfFtYcEC9RS4/7vrMEwBjWy3yhx1DyAX9lrlsHN5sv3P5IW5X0bYQY
         VTY0KBj5V1ilJNR5BUNbv84lN7raJaelS6OF+1Lr4gNtVfluPfjR7QTUmazDNKyE0mOd
         o6AGdAcowc/GkNDL+5+3nrGv93Eke2x8fM/ezXccgNzzX3Ba+LiSluQ9Z3PuSXue51SW
         M9HQ==
X-Forwarded-Encrypted: i=1; AL+hErFpdKAsyc6h/HNcMY7g+aVIvzqf+hbTOQPQxw9OCZXQzMqQEQc8tdkHY0rl38Nl2KLelwDSRaMqIoKmmCEp@vger.kernel.org
X-Gm-Message-State: APuU4Z8GDY/02Fv8T5Y9NILv/RCqEuRaZqFn3hPHS9XAT0I22kzoIZi4
	KFZp5m0vYzdS/dCAt9BqilqALYL/tQBLxG56deXcqOvvWqIkuj/YHS1J
X-Gm-Gg: AZFdTZfCos0vRRn9XO9KMMQ2rwtw7F3AsRRdUYKIpl2HUoOugn3Fem0h5Rf/QKrLxSw
	z2Gu8zt/ovjzJKhRvVOvGsr6Ok94k54Q/MRjrDGfvTgbTk+zzwbZdlZWr5v1yVslkvq5vdG5jgv
	R1oHzJpzhJpwPAKqPODRCSB09zFvdvF6tAjj+lRRifeDuxKpZi4vvnmrxYPICO+EERft2j5HhAL
	Cova/g/oDV+V1QxbQfVh0rxq1bt7y1FxozU4bH1aAadFqIM5K8XaCRmxqVdA57tAxdkq+Cbnrnl
	D8vTWOj1XcxhioZ8KvZH5bzD8/LanKJvTxXohIggbYXVvc6bWSH+FASjmofCGCOpliemcCLQqkB
	EP2C6yfLaYCIHlPLEuZbxXWT4hpq6OEkZY1zHFI+niHMVlIj2iHmESi3SEhitlauloKVOPQ26nH
	YucJ8qXEBEaEWapVKwKu3u4G008x5ifGbIx+CHFvMnBMQmaYm8KxE93f5w3GzNRVnGnzWckObGb
	wd/1KiVxVCWdj/JgeGtz5d/VSvywKbNa23Qi0AHuLtAvR7IVjMpxuVTqw99YuPsYuKkhD6B1d5f
	nDgqGPIszAjaIi3dgv8wO8ujDkYLRt1n/bDXRZvxWvuti6G8QMPluPu300SM02lkYKOxOPNXx1Z
	y6QkqxY4pWdduKXI43DwCb6hz0Uj18WZj3ztDlhFpsmAJi+2N/n8lxnDOJMMSrHUocTIzt7Pl/g
	RKgUEWLBoJnfWo/po31/BcJKmd978ZCa6L9/WrDyaqaJ+K3kzaXV5l
X-Received: by 2002:a05:6512:304e:b0:5c1:4d5e:90e2 with SMTP id 2adb3069b0e04-5c1bc7c9f7fmr8785630e87.27.1796052122645;
        Mon, 30 Nov 2026 07:22:02 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff86c4sm8221636e87.22.2026.11.30.07.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:22:02 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 haptics driver
Date: Mon, 30 Nov 2026 17:21:56 +0200
Message-ID: <20261130152157.1120287-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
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

On Mon, 30 Nov 2026 01:13:50 +0100, David Heidelberg wrote:
> +	return pmi8998_haptics_write_masked(haptics, HAP_ILIM_CFG_REG,
> +					    HAP_ILIM_SEL_MASK, HAP_ILIM_SEL_1000_MA);

On PM660 only bit 0 of this register sticks: writing 2 reads back 0,
writing 3 reads back 1. So on PM660 this sets 400 mA. The downstream
qpnp-haptic driver also allows only 400 or 800 mA here (ILIM mask
BIT(0)). The stock DT of my phone uses 800 mA, which feels a bit
stronger.

Other than that it works on a Lenovo S5 Pro (PM660, ERM motor) with the
8/9 node: rumble, constant, sine and custom effects, gain, and unloading
the module while it plays.

Tested-by: Andrey Derkach <gabin278@gmail.com> # on PM660 (Lenovo S5 Pro, ERM)
